module
public import StationaryPolynomial
import Mathlib.Tactic.FunProp

/-!
# Persistence of local maxima under perturbations

A sufficiently small continuous perturbation retains one local maximum
in each of any finite list of disjoint neighborhoods of strict maxima.
No nondegeneracy assumption is needed. The particular perturbation
below shifts each partial derivative by a pure power.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Filter Topology Metric MvPolynomial

namespace Bound
open Arnold1983_4

variable {n d k : ℕ}

/-- A continuous perturbation retains a local maximum inside any
neighborhood of the given strict maximum when the parameter is small. -/
theorem persists {F : ℝ → (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (hc : Continuous (fun z : ℝ × (Fin n → ℝ) => F z.1 z.2))
    (hm : ∀ᶠ y in 𝓝 x, y ≠ x → F 0 y < F 0 x)
    {U : Set (Fin n → ℝ)} (hu : U ∈ 𝓝 x) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∃ y ∈ U, IsLocalMax (F t) y := by
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp (hm.and (eventually_mem_set.mpr hu))
  have boundary : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ y ∈ sphere x r, F t y < F t x := by
    apply (isCompact_sphere x r).eventually_forall_of_forall_eventually
    intro y hy
    have hyx : y ≠ x := by
      rintro rfl
      simp at hy
      exact hr.ne hy
    have hc' : Continuous (fun z : ℝ × (Fin n → ℝ) => F z.1 x) :=
      hc.comp (continuous_fst.prodMk continuous_const)
    exact hc.continuousAt.eventually_lt hc'.continuousAt
      ((hs (sphere_subset_closedBall hy)).1 hyx)
  filter_upwards [boundary] with t ht
  have hct : Continuous (F t) := hc.comp (continuous_const.prodMk continuous_id)
  have hx : x ∈ closedBall x r := mem_closedBall_self hr.le
  obtain ⟨y, hy, hmax⟩ := (isCompact_closedBall x r).exists_isMaxOn ⟨x,hx⟩ hct.continuousOn
  have hi : y ∈ ball x r := by
    refine mem_ball.mpr ((mem_closedBall.mp hy).lt_of_ne fun he => ?_)
    exact (ht y (mem_sphere.mpr he)).not_ge (hmax hx)
  exact ⟨y, (hs hy).2, hmax.isLocalMax (mem_of_superset
    (isOpen_ball.mem_nhds hi) ball_subset_closedBall)⟩

/-- The same perturbation works for any specified finite list. The new
local maxima are distinct. -/
theorem simultaneous {F : ℝ → (Fin n → ℝ) → ℝ} {x : Fin k → Fin n → ℝ}
    (hc : Continuous (fun z : ℝ × (Fin n → ℝ) => F z.1 z.2)) (hi : Function.Injective x)
    (hm : ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → F 0 y < F 0 (x i)) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∃ y : Fin k → Fin n → ℝ, Function.Injective y ∧
      ∀ i, IsLocalMax (F t) (y i) := by
  obtain ⟨U, hu, hd⟩ := (Set.finite_range x).t2_separation
  have h : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ i, ∃ y ∈ U (x i), IsLocalMax (F t) y :=
    eventually_all.mpr fun i => persists hc (hm i) ((hu _).2.mem_nhds (hu _).1)
  filter_upwards [h] with t ht
  choose y hy hmax using ht
  refine ⟨y, ?_, hmax⟩
  intro i j hij
  apply hi
  apply hd.elim (Set.mem_range_self i) (Set.mem_range_self j)
  exact fun hdis => Set.disjoint_left.mp hdis (hy i) (hij.symm ▸ hy j)

theorem pderiv_degree {f : MvPolynomial (Fin n) ℝ} (hd : f.totalDegree ≤ d) (i : Fin n) :
    (pderiv i f).totalDegree ≤ d - 1 := by
  apply Finset.sup_le
  intro m hm
  have ht : m + Finsupp.single i 1 ∈ f.support := by
    rw [mem_support_iff]
    intro hz
    exact mem_support_iff.mp hm (by rw [coeff_pderiv, hz, zero_mul])
  have hl : Finsupp.degree (m + Finsupp.single i 1) ≤ d := (le_totalDegree ht).trans hd
  rw [map_add, Finsupp.degree_single] at hl
  change Finsupp.degree m ≤ d - 1
  omega

/-- Subtract a small multiple of the power sum. This perturbation is
only a counting device and may raise the total degree. -/
def perturb (f : MvPolynomial (Fin n) ℝ) (D : ℕ) (t : ℝ) :=
  f - C t * ∑ i : Fin n, X i ^ (D+1)

theorem continuous_perturb (f : MvPolynomial (Fin n) ℝ) (D : ℕ) :
    Continuous (fun z : ℝ × (Fin n → ℝ) => eval z.2 (perturb f D z.1)) := by
  have hf : Continuous (fun x => eval x f) := (Stationary.differentiable_eval f).continuous
  simp only [perturb, map_sub, map_mul, map_sum, map_pow, eval_C, eval_X]
  fun_prop

theorem pderiv_perturb (f : MvPolynomial (Fin n) ℝ) (D : ℕ) (t : ℝ) (i : Fin n) :
    pderiv i (perturb f D t) = pderiv i f - C (t * (D+1:ℕ)) * X i ^ D := by
  simp [perturb, map_sum, pderiv_X, Pi.single_apply, mul_ite, mul_assoc]

end Bound
end Arnold1983_5
