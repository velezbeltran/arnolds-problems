module
public import EncodeSimple
public import StationaryPolynomial
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.Algebra.Order.Star.Real
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The second derivative test for real polynomials

The Hessian of a polynomial is computed by formal differentiation.
Two uses of the one-dimensional mean value theorem on a line identify
the change from a critical value with a quadratic form evaluated at
an intermediate point. Compactness of the sphere makes strict
negativity uniform in the direction.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Matrix Filter Topology Metric Arnold1983_4.Stationary
variable {n : ℕ} {f : MvPolynomial (Fin n) ℝ} {x : Fin n → ℝ}

/-- The Jacobian of the gradient in the ordinary coordinate basis. -/
def hess (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => eval x (pderiv j (pderiv i f))

theorem hess_hermitian (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) :
    (hess f x).IsHermitian := by
  unfold IsHermitian
  ext i j
  simp only [hess, conjTranspose_apply, of_apply, star_trivial]
  rw [pderiv_comm]

theorem nonsingular_iff : nonsingular f x ↔ Function.Injective (-hess f x).mulVec := by
  constructor
  · intro h v w hEq
    rw [neg_mulVec, neg_mulVec, neg_inj] at hEq
    apply sub_eq_zero.mp
    apply h
    intro i
    exact congrFun ((mulVec_sub (hess f x) v w).trans (sub_eq_zero.mpr hEq)) i
  · intro h v hv
    apply h
    rw [mulVec_zero, neg_mulVec, neg_eq_zero]
    exact funext hv

theorem critical_of_localMax (h : IsLocalMax (fun y => eval y f) x) :
    critical f x := by
  intro i
  rw [eval_pderiv, h.fderiv_eq_zero]
  rfl

namespace Curvature
private def first (f : MvPolynomial (Fin n) ℝ) (x v : Fin n → ℝ) :=
  ∑ i, eval x (pderiv i f) * v i

private theorem first_eq (f : MvPolynomial (Fin n) ℝ) (x v : Fin n → ℝ) :
    first f x v = fderiv ℝ (fun y => eval y f) x v := by
  have he : ∑ i, v i • (Pi.single i 1 : Fin n → ℝ) = v := by
    simp only [← Pi.single_smul, smul_eq_mul, mul_one, Finset.univ_sum_single]
  calc
    first f x v = fderiv ℝ (fun y => eval y f) x
        (∑ i, v i • (Pi.single i 1 : Fin n → ℝ)) := by
      simp only [first, eval_pderiv, map_sum, map_smul, smul_eq_mul, mul_comm]
    _ = _ := by rw [he]

private theorem deriv_line (f : MvPolynomial (Fin n) ℝ) (x v : Fin n → ℝ) (t : ℝ) :
    HasDerivAt (fun s : ℝ => eval (x + s • v) f) (first f (x+t • v) v) t := by
  have hd := ((hasDerivAt_id' t).smul_const v).const_add x
  simp only [one_smul] at hd
  rw [first_eq]
  exact (differentiable_eval f _).hasFDerivAt.comp_hasDerivAt t hd

/-- The second variation, with sign reversed for maxima. -/
private def quad (f : MvPolynomial (Fin n) ℝ) (x v : Fin n → ℝ) :=
  star v ⬝ᵥ ((-hess f x) *ᵥ v)

private theorem quad_eq (f : MvPolynomial (Fin n) ℝ) (x v : Fin n → ℝ) :
    quad f x v = -(∑ i, v i * first (pderiv i f) x v) := by
  simp only [quad, neg_mulVec, dotProduct_neg, star_trivial]
  rfl

private theorem deriv_first (f : MvPolynomial (Fin n) ℝ) (x v : Fin n → ℝ) (t : ℝ) :
    HasDerivAt (fun s : ℝ => first f (x+s • v) v) (-quad f (x+t • v) v) t := by
  rw [quad_eq, neg_neg]
  apply HasDerivAt.fun_sum (A := fun i (s : ℝ) => eval (x+s • v) (pderiv i f) * v i)
  intro i _
  rw [mul_comm]
  exact (deriv_line (pderiv i f) x v t).mul_const (v i)

private theorem intermediate (hc : critical f x) (v : Fin n → ℝ) {b : ℝ} (hb : 0 < b) :
    ∃ t ∈ Set.Ioo 0 b, ∃ c ∈ Set.Ioo 0 t,
      eval (x + b • v) f - eval x f = -quad f (x + c • v) v * t * b := by
  obtain ⟨t, ht, hd⟩ := exists_hasDerivAt_eq_slope
    (fun s : ℝ => eval (x + s • v) f) (fun s => first f (x+s • v) v) hb
    (fun s _ => (deriv_line f x v s).continuousAt.continuousWithinAt)
    (fun s _ => deriv_line f x v s)
  obtain ⟨c, he, hq⟩ := exists_hasDerivAt_eq_slope
    (fun s : ℝ => first f (x + s • v) v) (fun s => -quad f (x+s • v) v) ht.1
    (fun s _ => (deriv_first f x v s).continuousAt.continuousWithinAt)
    (fun s _ => deriv_first f x v s)
  refine ⟨t,ht,c,he,?_⟩
  have hz : first f x v = 0 := by simp [first, show ∀ i, eval x (pderiv i f) = 0 from hc]
  rw [zero_smul, add_zero, sub_zero] at hd
  rw [zero_smul, add_zero, hz, sub_zero, sub_zero] at hq
  rw [hq, div_mul_cancel₀ _ ht.1.ne', hd, div_mul_cancel₀ _ hb.ne']

private theorem quad_cont (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) :
    Continuous (fun z : ℝ × (Fin n → ℝ) => quad f (x + z.1 • z.2) z.2) := by
  simp only [quad_eq, first]
  apply Continuous.neg
  apply continuous_finsetSum
  intro i _
  refine (continuous_apply i |>.comp continuous_snd).mul ?_
  apply continuous_finsetSum
  intro j _
  exact ((differentiable_eval (pderiv j (pderiv i f))).continuous.comp
    (by fun_prop : Continuous fun z : ℝ × (Fin n → ℝ) => x + z.1 • z.2)).mul
      ((continuous_apply j).comp continuous_snd)

private theorem quad_nonneg (hm : IsLocalMax (fun y => eval y f) x) (v : Fin n → ℝ) :
    0 ≤ quad f x v := by
  by_contra! h
  have hcont : Continuous (fun s : ℝ => quad f (x + s • v) v) :=
    (quad_cont f x).comp (continuous_id.prodMk continuous_const)
  have hi : ∀ᶠ s : ℝ in 𝓝 0, quad f (x + s • v) v < 0 :=
    hcont.continuousAt.eventually_lt continuousAt_const (by simpa using h)
  obtain ⟨δ,hδ,hsmall⟩ := Metric.eventually_nhds_iff.mp hi
  have hpath : Tendsto (fun s : ℝ => x + s • v) (𝓝 0) (𝓝 x) := by
    have hu : ContinuousAt (fun s : ℝ => x + s • v) 0 := by fun_prop
    simpa using hu.tendsto
  have hb : ∀ᶠ s : ℝ in 𝓝[>] 0, 0 < s := self_mem_nhdsWithin
  obtain ⟨b, hb₀, hbδ, hm'⟩ := (hb.and
    (((eventually_lt_nhds hδ).and (hpath.eventually hm)).filter_mono nhdsWithin_le_nhds)).exists
  obtain ⟨t, ht, c, hc, he⟩ := intermediate (critical_of_localMax hm) v hb₀
  have hlt : quad f (x + c • v) v < 0 :=
    hsmall (by rw [Real.dist_eq, sub_zero, abs_of_pos hc.1]; exact hc.2.trans (ht.2.trans hbδ))
  exact (sub_nonpos.mpr hm').not_gt (he.symm ▸ mul_pos (mul_pos (neg_pos.mpr hlt) ht.1) hb₀)

theorem semidefinite (hm : IsLocalMax (fun y => eval y f) x) :
    (-hess f x).PosSemidef :=
  posSemidef_iff_dotProduct_mulVec.mpr ⟨(hess_hermitian f x).neg, quad_nonneg hm⟩

private theorem uniform (hp : (-hess f x).PosDef) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∀ v ∈ sphere (0 : Fin n → ℝ) 1, 0 < quad f (x + t • v) v := by
  apply (isCompact_sphere (0 : Fin n → ℝ) 1).eventually_forall_of_forall_eventually
  intro v hv
  have hv' : v ≠ 0 := by
    rintro rfl
    simp at hv
  apply continuousAt_const.eventually_lt (quad_cont f x).continuousAt
  simpa only [zero_smul, add_zero, quad] using hp.dotProduct_mulVec_pos hv'

end Curvature

open Curvature in
theorem strict_of_pos (hc : critical f x) (hp : (-hess f x).PosDef) :
    ∀ᶠ y in 𝓝 x, y ≠ x → eval y f < eval x f := by
  obtain ⟨δ, hδ, hl⟩ := Metric.eventually_nhds_iff.mp (uniform hp)
  refine Metric.eventually_nhds_iff.mpr ⟨δ,hδ,?_⟩
  intro y hy hne
  let b := ‖y - x‖
  have hb : 0 < b := norm_pos_iff.mpr (sub_ne_zero.mpr hne)
  have hlt : b < δ := by simpa only [dist_eq_norm] using hy
  let v := b⁻¹ • (y - x)
  have hv : v ∈ sphere (0 : Fin n → ℝ) 1 := by
    rw [mem_sphere, dist_zero_right]
    dsimp only [v]
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hb)]
    exact inv_mul_cancel₀ hb.ne'
  have hxy : x + b • v = y := by
    unfold v
    rw [smul_inv_smul₀ hb.ne', add_sub_cancel]
  obtain ⟨t, ht, c, he, hchange⟩ := intermediate hc v hb
  have hpos : 0 < quad f (x + c • v) v :=
    hl (by rw [Real.dist_eq, sub_zero, abs_of_pos he.1]; exact he.2.trans (ht.2.trans hlt)) v hv
  rw [hxy] at hchange
  apply sub_neg.mp
  rw [hchange]
  exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (neg_neg_of_pos hpos) ht.1) hb

theorem maximum_iff :
    (IsLocalMax (fun y => eval y f) x ∧ nonsingular f x) ↔
      (critical f x ∧ (-hess f x).PosDef) := by
  constructor
  · rintro ⟨hm, hn⟩
    exact ⟨critical_of_localMax hm, (Curvature.semidefinite hm).posDef_iff_mulVec_injective.mpr
      (nonsingular_iff.mp hn)⟩
  · rintro ⟨hc,hp⟩
    refine ⟨?_, nonsingular_iff.mpr hp.mulVec_injective⟩
    filter_upwards [strict_of_pos hc hp] with y hy
    rcases eq_or_ne y x with rfl | h
    · exact le_rfl
    · exact (hy h).le

end Arnold1983_5
