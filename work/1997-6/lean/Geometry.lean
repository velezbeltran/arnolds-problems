module

public import Model
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The domain and its parabolic oval

For one focus the defining function is R = 1 - x⁶ - (1 - v)², where v = y + x².
Keeping x fixed and rescaling the vertical displacement from v = 1 transforms
R into a positive factor times the defining function of a round disk. The
change and its inverse are smooth everywhere, even at the origin.
-/

@[expose] public section

open scoped ContDiff
open Metric

namespace Arnold1997_6

noncomputable section

def width (x : ℝ) := Real.sqrt (1 + x^2 + x^4)

theorem width_pos (x : ℝ) : 0 < width x := by
  unfold width
  positivity

theorem width_smooth : ContDiff ℝ ∞ width :=
  ContDiff.sqrt (f := fun x : ℝ => 1 + x^2 + x^4) (by fun_prop) (by intro x; positivity)

def toRound (p : Plane) : ℂ :=
  Complex.equivRealProdCLM.symm (p.1, (v p - 1) / width p.1)

def fromRound (z : ℂ) : Plane :=
  (z.re, z.im * width z.re + 1 - z.re^2)

theorem toRound_smooth : ContDiff ℝ ∞ toRound := by
  refine Complex.equivRealProdCLM.symm.contDiff.comp
    (f := fun p : Plane => (p.1, (v p - 1) / width p.1)) ?_
  refine contDiff_fst.prodMk (ContDiff.div (by unfold v; fun_prop)
    (width_smooth.comp contDiff_fst) ?_)
  exact fun p => (width_pos p.1).ne'

theorem fromRound_smooth : ContDiff ℝ ∞ fromRound := by
  exact Complex.reCLM.contDiff.prodMk
    (((Complex.imCLM.contDiff.mul (width_smooth.comp Complex.reCLM.contDiff)).add
      contDiff_const).sub (Complex.reCLM.contDiff.pow 2))

/-- A smooth global change of coordinates. Its vertical scaling uses
1 - x⁶ = (1 - x²)(1 + x² + x⁴). -/
def straighten : Plane ≃ₜ ℂ where
  toFun := toRound
  invFun := fromRound
  left_inv := by
    intro p
    change (p.1, (v p - 1) / width p.1 * width p.1 + 1 - p.1^2) = p
    simp [v, div_mul_cancel₀ _ (width_pos _).ne']
  right_inv := by
    intro z
    apply Complex.ext <;> simp [toRound, fromRound, v, Complex.equivRealProdCLM_symm_apply,
      mul_div_cancel_right₀ _ (width_pos _).ne']
  continuous_toFun := toRound_smooth.continuous
  continuous_invFun := fromRound_smooth.continuous

theorem smooth_straighten : ContDiff ℝ ∞ straighten := toRound_smooth
theorem smooth_straighten_symm : ContDiff ℝ ∞ straighten.symm := fromRound_smooth

theorem radial_identity (p : Plane) :
    R p = (1 - ‖straighten p‖^2) * (width p.1)^2 := by
  change R p = (1 - ‖toRound p‖^2) * (width p.1)^2
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  simp only [toRound, Complex.equivRealProdCLM_symm_apply, Complex.add_re, Complex.add_im,
    Complex.ofReal_re, Complex.ofReal_im, Complex.mul_I_re, Complex.mul_I_im,
    neg_zero, add_zero, zero_add]
  rw [show (v p - 1) / width p.1 * ((v p - 1) / width p.1) = (v p - 1)^2 / (width p.1)^2
      by rw [← sq, div_pow], sub_mul, add_mul, div_mul_cancel₀ _ (pow_ne_zero 2 (width_pos _).ne')]
  rw [show (width p.1)^2 = 1 + p.1^2 + p.1^4 by unfold width; exact Real.sq_sqrt (by positivity)]
  unfold R
  ring

theorem region_preimage : region = straighten ⁻¹' ball 0 1 := by
  ext p
  change 0 < R p ↔ straighten p ∈ ball 0 1
  have h : 0 < (width p.1)^2 := pow_pos (width_pos _) _
  rw [radial_identity, mul_pos_iff_of_pos_right h, sub_pos, mem_ball, dist_zero_right,
    ← sq_lt_sq₀ (norm_nonneg _) zero_le_one, one_pow]

theorem closedRegion_preimage : closedRegion = straighten ⁻¹' closedBall 0 1 := by
  ext p
  change 0 ≤ R p ↔ straighten p ∈ closedBall 0 1
  have h : 0 < (width p.1)^2 := pow_pos (width_pos _) _
  rw [radial_identity, mul_nonneg_iff_of_pos_right h, sub_nonneg, mem_closedBall, dist_zero_right,
    ← sq_le_sq₀ (norm_nonneg _) zero_le_one, one_pow]

theorem oval_preimage : oval = straighten ⁻¹' sphere 0 1 := by
  ext p
  change R p = 0 ↔ straighten p ∈ sphere 0 1
  have h : 0 < (width p.1)^2 := pow_pos (width_pos _) _
  rw [radial_identity, mul_eq_zero, or_iff_left h.ne', sub_eq_zero, mem_sphere, dist_zero_right,
    ← sq_eq_sq₀ (norm_nonneg _) zero_le_one, one_pow, eq_comm]

theorem compact_closedRegion : IsCompact closedRegion := by
  rw [closedRegion_preimage, straighten.isCompact_preimage]
  exact isCompact_closedBall _ _

theorem open_region : IsOpen region := by
  rw [region_preimage, straighten.isOpen_preimage]
  exact isOpen_ball

theorem frontier_region : frontier region = oval := by
  rw [region_preimage, oval_preimage, ← straighten.preimage_frontier, frontier_ball _ one_ne_zero]

theorem closure_region : closure region = closedRegion := by
  rw [region_preimage, closedRegion_preimage, ← straighten.preimage_closure,
    closure_ball _ one_ne_zero]

theorem bounded_region : Bornology.IsBounded region := by
  exact compact_closedRegion.isBounded.subset (closure_region ▸ subset_closure)

theorem compact_oval : IsCompact oval := by
  rw [oval_preimage, straighten.isCompact_preimage]
  exact isCompact_sphere _ _

def regionDisk : region ≃ₜ ball (0 : ℂ) 1 :=
  (Homeomorph.setCongr (region_preimage.trans (congrFun straighten.image_symm _).symm)).trans
    (straighten.symm.image _).symm

def ovalCircle : oval ≃ₜ sphere (0 : ℂ) 1 :=
  (Homeomorph.setCongr (oval_preimage.trans (congrFun straighten.image_symm _).symm)).trans
    (straighten.symm.image _).symm

theorem connected_region : IsConnected region := by
  rw [region_preimage, straighten.isConnected_preimage]
  exact isConnected_ball zero_lt_one

theorem connected_oval : IsConnected oval := by
  rw [oval_preimage, straighten.isConnected_preimage]
  exact isConnected_sphere (by simp [Complex.rank_real_complex]) _ zero_le_one

/-- A connected subset of the positive locus meeting both sides of the oval
would contain a zero of R by the intermediate value theorem. -/
theorem region_component (D : Plane → ℝ) (hpos : ∀ p ∈ region, 0 < D p)
    (hz : ∀ p ∈ oval, D p = 0) (p : Plane) (hp : p ∈ region) :
    connectedComponentIn {q | 0 < D q} p = region := by
  have sub : region ⊆ {q | 0 < D q} := fun x hx => hpos x hx
  apply Set.Subset.antisymm _ (connected_region.isPreconnected.subset_connectedComponentIn hp sub)
  intro q hq
  change 0 < R q
  by_contra! h
  have hR : Continuous R := by unfold R v; fun_prop
  obtain ⟨r, hr, he⟩ := isPreconnected_connectedComponentIn.intermediate_value
    hq (mem_connectedComponentIn (sub hp)) hR.continuousOn
    (show (0 : ℝ) ∈ Set.Icc (R q) (R p) from ⟨h, le_of_lt hp⟩)
  have hpos' : 0 < D r := connectedComponentIn_subset _ _ hr
  exact hpos'.ne' (hz r he)

/-- At a horizontal normal the oval equation forces x⁶ = 1. -/
theorem normal_ne_zero : ∀ p ∈ oval, nx p ≠ 0 ∨ ny p ≠ 0 := by
  intro p hp
  by_cases hy : ny p = 0
  · left
    have hv : 1 - v p = 0 := by unfold ny at hy; linarith
    change 1 - p.1^6 - (1 - v p)^2 = 0 at hp
    have hx : p.1 ≠ 0 := by
      intro he
      norm_num [he, hv] at hp
    unfold nx
    rw [hv, mul_zero, add_zero]
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ hx)
  · exact Or.inr hy

/-- A positive determinant prevents the vertical entry from changing sign.
Adjoining the contact point alone preserves connectedness and gives a fixed
positive test value without restricting any other boundary point. -/
theorem positive_vertical (xx xy yy : Plane → ℝ) (hyy : Continuous yy) (hz : yy 0 = 1)
    (hD : ∀ p ∈ region, 0 < xx p * yy p - xy p ^ 2) : ∀ p ∈ region, 0 < yy p := by
  have h0 : (0 : Plane) ∈ closure region := by
    rw [closure_region]
    change 0 ≤ R 0
    norm_num [R, v]
  have hc : IsPreconnected (insert (0 : Plane) region) :=
    connected_region.isPreconnected.subset_closure (Set.subset_insert ..)
      (Set.insert_subset h0 subset_closure)
  intro p hp
  by_contra! hy
  obtain ⟨q,hq,hey⟩ := hc.intermediate_value (Set.mem_insert_of_mem _ hp)
    (Set.mem_insert _ _) hyy.continuousOn
    (show (0 : ℝ) ∈ Set.Icc (yy p) (yy 0) from ⟨hy, by rw [hz]; exact zero_le_one⟩)
  rcases Set.mem_insert_iff.mp hq with rfl | hq
  · exact one_ne_zero (hz.symm.trans hey)
  · have := hD q hq
    rw [hey, mul_zero, zero_sub] at this
    exact (neg_nonpos.mpr (sq_nonneg _)).not_gt this

end
end Arnold1997_6
