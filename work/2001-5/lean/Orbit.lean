module
public import Dominant
public import Rotation

/-!
# A path realizing the cyclic coefficient symmetry

Interpolate on a cylinder of coefficients, with the upper end containing
the factored example of the desired count. The bottom circle consists
of a single strong lower harmonic and the prescribed top harmonic.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Complex
open scoped ComplexConjugate
namespace Dominant
variable {n m d : ℕ}

private def family (i : Fin n) (b : Coeff n) (p : Circle × unitInterval) : Coeff n :=
  fun j => (if i=j then (amp n : ℂ)*(I*(p.1:ℂ)) else 0) + (p.2.val : ℂ) * b j

private theorem continuous_family (i : Fin n) (b : Coeff n) : Continuous (family i b) := by
  apply continuous_pi
  intro j
  unfold family
  by_cases h : i = j <;> simp only [h,ite_true,ite_false] <;> fun_prop

private theorem wave_family (i : Fin n) (b : Coeff n) (p : Circle × unitInterval) (z : Circle) :
    wave (family i b p) z =
    amp n * mode (I * p.1) (i.val+1) z + p.2.val * wave b z := by
  simp only [wave, family, mode, add_mul, add_re, Finset.sum_add_distrib]
  congr 1
  · simp [ite_mul, apply_ite Complex.re, mul_assoc]
  · rw [Finset.mul_sum]
    simp [mul_assoc]

private theorem mix_family (i : Fin n) (hi : i.val+1=m) (hd : m+d=n+1)
    (b : Coeff n) (hb : ∀ z : Circle, wave b z = (I * (z:ℂ)^m * conj ((z:ℂ)^d)).re)
    (p : Circle × unitInterval) : D (family i b p) = mix n m d p.1 p.2.val := by
  funext z
  rw [D, wave_family, hi, hb, mix, ← hd]
  simp only [mode, pow_add, ← mul_assoc I, one_mul, mul_re, mul_im, conj_re, conj_im]
  ring

private theorem top_member (i : Fin n) (hm : 0 < m) {b : Coeff n}
    (he : D (family i b (1,1)) = mix n m d 1 1) :
    family i b (1,1) ∈ chamber n (2*m) := by
  apply chamber_of_factor hm (g := fun z => amp n + 2 * mode 1 d z)
  · intro z
    have h : |mode 1 d z| ≤ 1 := by simpa [mode] using abs_re_le_norm ((z:ℂ)^d)
    unfold amp
    linarith [(abs_le.mp h).1]
  · intro z
    exact (((hasDerivAt_mode 1 d z).const_mul 2).const_add _).differentiableAt
  · intro z
    rw [he]
    simp only [mix, Circle.coe_one, mul_one]
    ring

private theorem bottom_rotate (i : Fin n) (b : Coeff n) :
    family i b (turn n ^ (i.val+1),0) = rotate (family i b (1,0)) := by
  funext j
  by_cases h : i = j
  · subst j
    simp [family, rotate, mul_assoc]
  · simp [family, rotate, h]

end Dominant
open Dominant

theorem spin_joined {n m : ℕ} (hm : 0 < m) (hn : m ≤ n) :
    ∃ a : ↥(chamber n (2*m)), Joined a (spin a) := by
  let d := n+1-m
  have hd : m+d=n+1 := by unfold d; omega
  let i : Fin n := ⟨m-1,by omega⟩
  have hi : i.val+1=m := by unfold i; simp [Nat.sub_add_cancel hm]
  obtain ⟨b,hb⟩ := lower_product hn (show d ≤ n by omega)
  have he := mix_family i hi hd b hb
  have hc := continuous_family i b
  have hs : Set.range (Dominant.family i b) ⊆ chamber n (2*m) := by
    apply subset_chamber_of_preconnected (isPreconnected_range hc) _
      (Set.mem_range_self (1,1)) (top_member i hm (he (1,1)))
    rintro _ ⟨p,rfl⟩
    rw [he]
    exact simple_mix hm hd p.1 p.2.property
  let f : Circle → ↥(chamber n (2*m)) :=
    fun u => ⟨Dominant.family i b (u,0),hs (Set.mem_range_self _)⟩
  have hf : Continuous f :=
    (hc.comp (continuous_id.prodMk continuous_const)).subtype_mk (fun _ => hs (Set.mem_range_self _))
  have heq : f (turn n ^ (i.val+1)) = spin (f 1) := Subtype.ext (bottom_rotate i b)
  exact ⟨f 1,heq ▸ (PathConnectedSpace.joined 1 (turn n ^ (i.val+1))).map hf⟩

end Arnold2001_5
