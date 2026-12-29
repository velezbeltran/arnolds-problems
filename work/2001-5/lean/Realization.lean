module
public import Morse
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

/-! # Every allowed critical-point count occurs -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped Real ComplexConjugate
open Complex
variable {n r : ℕ}

theorem sine_card {m : ℕ} (hm : 0 < m) :
    {z | mode I m z = 0}.ncard = 2*m := by
  have he : {z | mode I m z = 0} = {z : Circle | z^(2*m) = 1} := by
    ext z
    simp only [mem_ofPred_eq, mode, mul_re, I_re, I_im, zero_mul, one_mul, zero_sub,
      neg_eq_zero]
    rw [← conj_eq_iff_im]
    have hu : (z:ℂ)^m * conj ((z:ℂ)^m) = 1 := by
      rw [← Circle.coe_pow, mul_conj, Circle.normSq_coe, ofReal_one]
    rw [← mul_right_inj' (pow_ne_zero m z.coe_ne_zero),hu]
    rw [show z^(2*m) = z^m * z^m by rw [two_mul, pow_add], eq_comm]
    exact ⟨fun h => Circle.ext (by simpa only [Circle.coe_mul,Circle.coe_pow,
      Circle.coe_one] using h),fun h => by
      simpa only [Circle.coe_mul,Circle.coe_pow,Circle.coe_one] using congrArg (fun z : Circle => (z : ℂ)) h⟩
  rw [he,ncard_ofPred]
  let : NeZero (2*m) := ⟨by omega⟩
  let e : {z : Circle // z^(2*m) = 1} ≃ rootsOfUnity (2*m) Circle :=
    { toFun := fun z => ⟨toUnits z.val,(mem_rootsOfUnity' _ _).mpr z.property⟩
      invFun := fun z => ⟨(z.val:Circle),(mem_rootsOfUnity' _ _).mp z.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => Subtype.ext (Units.ext rfl) }
  exact (Nat.card_congr e).trans (HasEnoughRootsOfUnity.natCard_rootsOfUnity Circle _)

/-- A positive multiplier preserves every simple zero of a single harmonic. -/
theorem chamber_of_factor {a : Coeff n} {m : ℕ} (hm : 0 < m) {g : Circle → ℝ}
    (hp : ∀ z, 0 < g z)
    (hd : ∀ z : Circle, DifferentiableAt ℝ (fun t : ℝ => g (z * Circle.exp t)) 0)
    (he : ∀ z, D a z = mode I m z * g z) : a ∈ chamber n (2*m) := by
  have hz (z : Circle) : D a z = 0 ↔ mode I m z = 0 := by
    rw [he, mul_eq_zero, or_iff_left (hp z).ne']
  refine ⟨?_,?_⟩
  · simp only [hz]; exact sine_card hm
  intro z h
  have hm' : ((z:ℂ)^m).im = 0 := by simpa [mode] using (hz z).mp h
  have hr : ((z:ℂ)^m).re ≠ 0 :=
    fun h0 => pow_ne_zero m z.coe_ne_zero (Complex.ext h0 hm')
  have hs : mode (I * m * I) m z ≠ 0 := by
    simp [mode,hm.ne',hr]
  have hder := ((hasDerivAt_mode I m z).mul (hd z).hasDerivAt).deriv
  unfold slope
  simp only [he]
  change deriv ((fun t : ℝ => mode I m (z * Circle.exp t)) *
    fun t : ℝ => g (z * Circle.exp t)) 0 ≠ 0
  rw [hder]
  simp only [Circle.exp_zero, mul_one, (hz z).mp h, zero_mul, add_zero]
  exact mul_ne_zero hs (hp z).ne'

private theorem sine_coeff {j : ℕ} (hj : j ≤ n) :
    ∃ a : Coeff n, wave a = mode I j := by
  cases j with
  | zero =>
    refine ⟨0,?_⟩
    ext z
    simp [wave,mode]
  | succ j =>
    let i : Fin n := ⟨j,hj⟩
    refine ⟨fun k => if i = k then I else 0,?_⟩
    ext z
    simp [wave, mode, ite_mul, apply_ite Complex.re, i]

theorem lower_product {m d : ℕ} (hm : m ≤ n) (hd : d ≤ n) :
    ∃ b : Coeff n, ∀ z, wave b z = (I * (z:ℂ)^m * conj ((z:ℂ)^d)).re := by
  rcases le_total d m with h | h
  · obtain ⟨b,hb⟩ := sine_coeff (show m-d ≤ n by omega)
    refine ⟨b, fun z => ?_⟩
    have he : (z:ℂ)^m * conj ((z:ℂ)^d) = (z:ℂ)^(m-d) := by
      conv_lhs => lhs; rw [← Nat.sub_add_cancel h, pow_add]
      rw [mul_assoc,mul_conj]; simp
    rw [hb,mul_assoc,he]; rfl
  · obtain ⟨b,hb⟩ := sine_coeff (show d-m ≤ n by omega)
    refine ⟨-b, fun z => ?_⟩
    have he : (z:ℂ)^m * conj ((z:ℂ)^d) = conj ((z:ℂ)^(d-m)) := by
      conv_lhs => rhs; arg 2; rw [← Nat.sub_add_cancel h, pow_add, mul_comm]
      rw [map_mul,← mul_assoc,mul_conj]; simp
    have hx : wave (-b) z = -(wave b z) := by simp [wave,mode]
    rw [hx,hb,mul_assoc,he]
    simp only [mode,mul_re,I_re,I_im,conj_im,zero_mul,one_mul,zero_sub,neg_neg]

theorem zero_mem_maximal (n : ℕ) : (0 : Coeff n) ∈ chamber n (2*(n+1)) := by
  apply chamber_of_factor (g := fun _ => 1) (by omega : 0 < n+1)
  · exact fun _ => zero_lt_one
  · exact fun _ => differentiableAt_const _
  · intro z
    simp [D,wave,mode]

/-- The negative sine of frequency m times 4+2 cos((n+1-m)t) has the prescribed
top term and only simple zeros. The frequency difference can have either sign. -/
theorem chamber_nonempty {m : ℕ} (hm : 0 < m) (hn : m ≤ n+1) :
    (chamber n (2*m)).Nonempty := by
  rcases hn.eq_or_lt with rfl | hlt
  · exact ⟨_,zero_mem_maximal n⟩
  let d := n+1-m
  have hd : m+d = n+1 := by unfold d; omega
  obtain ⟨a,ha⟩ := sine_coeff (show m ≤ n by omega)
  obtain ⟨b,hb⟩ := lower_product (show m ≤ n by omega) (show d ≤ n by omega)
  let c : Coeff n := fun i => 4 * a i + b i
  refine ⟨c,chamber_of_factor hm (g := fun z => 4 + 2 * mode 1 d z) ?_ ?_ ?_⟩
  · intro z
    have h : |mode 1 d z| ≤ 1 := by
      simpa [mode] using abs_re_le_norm ((z:ℂ)^d)
    linarith [(abs_le.mp h).1]
  · intro z
    exact (((hasDerivAt_mode 1 d z).const_mul 2).const_add 4).differentiableAt
  · intro z
    have he : wave c z = 4 * wave a z + wave b z := by
      unfold wave c mode
      rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun i _ => ?_)
      rw [add_mul,mul_assoc]
      simp
    rw [D,he,ha,hb,← hd]
    simp only [mode, pow_add, ← mul_assoc I, one_mul]
    simp only [mul_re, mul_im, conj_re, conj_im]
    ring

end Arnold2001_5
