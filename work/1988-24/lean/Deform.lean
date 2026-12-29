module
public import Labels
public import Slice
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A lower bound from cubic polynomials

Restrict to matrices parametrized by x and a corner entry t. The cubic
vector is affine in t. The two coefficients give an odd map and an
even map which are joined by a nonvanishing linear interpolation.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
variable {V E : Type} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {m : ℕ}

private theorem interpolation {p q : Fin m → ℝ} {A B : ℝ}
    (h : ∀ t : ℝ, ∑ i, (p i + t * q i)^2 = A + t^2 * B) (s : ℝ) :
    ∑ i, ((1-s)*p i + s*q i)^2 = (1-s)^2 * A + s^2 * B := by
  have eq :
    ∑ i, ((1-s)*p i + s*q i)^2 =
        ∑ i, (((1-s)^2-s^2) * (p i + 0*q i)^2 +
          s/2 * (p i + 1*q i)^2 + (s^2-s/2) * (p i + (-1)*q i)^2) := by
            apply Finset.sum_congr rfl
            intro i _
            ring
  rw [eq, Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, ← Finset.mul_sum, h, h, h]
  ring

/-- Zero padding does not change the obstruction. -/
private theorem parity_bound (f : E → ℝ → Fin m → ℝ)
    (hf : Continuous (Function.uncurry f))
    (ho : ∀ x, f (-x) 0 = -f x 0) (he : ∀ x, f (-x) 1 = f x 1)
    (hz : ∀ x, x ≠ 0 → ∀ t : ℝ, f x t ≠ 0) (hd : 0 < Module.finrank ℝ E) :
    Module.finrank ℝ E < m := by
  by_contra! hm
  let n := Module.finrank ℝ E
  let e : (Fin n → ℝ) ≃L[ℝ] E := ContinuousLinearEquiv.ofFinrankEq (by simp [n])
  let pad : (Fin m → ℝ) → (Fin n → ℝ) :=
    fun v i => if h : i.val < m then v ⟨i.val,h⟩ else 0
  have hpad : Continuous pad := by
    refine continuous_pi fun i => ?_
    by_cases h : i.val < m
    · simpa only [pad,h,↓reduceDIte] using
        (continuous_apply (A := fun _ : Fin m => ℝ) (⟨i.val,h⟩ : Fin m))
    · simp [pad,h,continuous_const]
  apply odd_even_obstruction hd (fun x t => pad (f (e x) t))
  · exact hpad.comp (hf.comp ((e.continuous.comp continuous_fst).prodMk continuous_snd))
  · intro x
    rw [map_neg,ho]
    ext i
    by_cases h : i.val < m <;> simp [pad,h]
  · intro x
    rw [map_neg,he]
  · intro x hx t _ h
    apply hz (e x) ((map_ne_zero_iff e e.injective).mpr hx) t
    funext i
    have eq := congrFun h (i.castLE hm)
    simpa [pad,i.isLt] using eq

theorem cubic_bound [IsTopologicalAddGroup V] {c : Fin m → V → ℝ} (hc : ∀ i, IsForm 3 (c i))
    (L : E →L[ℝ] V) (z : V) (hd : 0 < Module.finrank ℝ E)
    (h : ∀ x : E, x ≠ 0 → ∃ A B : ℝ, 0 < A ∧ 0 < B ∧
      ∀ t : ℝ, ∑ i, c i (L x + t • z) ^ 2 = A + t^2 * B) :
    Module.finrank ℝ E < m := by
  let C : E → Fin m → ℝ := fun x i => c i (L x)
  let Q : E → Fin m → ℝ := fun x i => c i (L x + z) - C x i
  let f : E → ℝ → Fin m → ℝ := fun x s i => (1-s) * C x i + s * Q x i
  have odd (i : Fin m) (y : V) : c i (-y) = -c i y := by
    simpa [pow_succ] using (hc i).2 (-1) y
  have aff (x : E) (hx : x ≠ 0) (i : Fin m) (t : ℝ) :
      c i (L x + t • z) = C x i + t * Q x i := by
    obtain ⟨_,_,_,_,ht⟩ := h x hx
    exact slice_linear (fun j => (hc j).1) (L x) z ht i t
  refine parity_bound f ?_ ?_ ?_ ?_ hd
  · refine continuous_pi fun i => ?_
    have hi := (hc i).1.continuous
    simp only [Function.uncurry,f,C,Q]
    fun_prop
  · intro x
    ext i
    simp [f,C,odd]
  · intro x
    by_cases hx : x = 0
    · simp [hx]
    ext i
    have eq := aff x hx i (-1)
    have en : -L x + z = -(L x + (-1 : ℝ) • z) := by simp [add_comm]
    simp only [f, Q, C, map_neg,en,odd,eq,one_mul,sub_self,zero_mul,zero_add]
    ring
  · intro x hx s hs
    obtain ⟨A,B,hA,hB,ht⟩ := h x hx
    have hsq : ∀ t : ℝ, ∑ i, (C x i + t * Q x i)^2 = A + t^2 * B := by
      intro t
      simpa only [aff x hx] using ht t
    have eq : ∑ i, (f x s i)^2 = (1-s)^2 * A + s^2 * B := interpolation hsq s
    rw [hs] at eq
    simp only [Pi.zero_apply,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,
      Finset.sum_const_zero] at eq
    by_cases h0 : s = 0
    · simp [h0, hA.ne] at eq
    · exact (add_pos_of_nonneg_of_pos (mul_nonneg (sq_nonneg _) hA.le)
        (mul_pos (sq_pos_of_ne_zero h0) hB)).ne eq

end Arnold1988_24
