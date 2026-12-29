module

public import Statement
public import Disk
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Calculus.FDeriv.Equiv
import Mathlib.Tactic.Linarith

/-!
# Arnold 1997-3: a counterexample using mathlib's exterior derivative

Statement.lean defines the assertion without importing the witnesses.
Here we identify the actual boundary, check velocities of curves there, and
connect the explicit calculation in Disk.lean to the alternating-map API.
-/

@[expose] public section

noncomputable section
open scoped ContDiff Topology
open Filter

namespace Arnold1997_3

/-- Radial expansion excludes every point of the circle from the interior. -/
theorem frontier_disk : frontier disk = circle := by
  have hs : Continuous s := by unfold s; fun_prop
  have closed : IsClosed disk := isClosed_le hs continuous_const
  rw [closed.frontier_eq]
  ext p
  constructor
  · rintro ⟨hp, h⟩
    change s p ≤ 1 at hp
    change s p = 1
    rcases hp.eq_or_lt with h₁ | h₁
    · exact h₁
    · have sub : {q | s q < 1} ⊆ disk :=
        fun q hq => show s q ≤ 1 from (show s q < 1 from hq).le
      exact (h (interior_maximal sub (isOpen_lt hs continuous_const) h₁)).elim
  · intro hp
    change s p = 1 at hp
    refine ⟨show s p ≤ 1 from hp.le, ?_⟩
    intro hin
    have lim : Tendsto (fun t : ℝ => t • p) (𝓝[>] 1) (𝓝 p) := by
      have hc : Continuous (fun t : ℝ => t • p) := by fun_prop
      simpa only [one_smul] using (hc.continuousWithinAt
        (s := Set.Ioi 1) (x := 1)).tendsto
    have hgt : ∀ᶠ t : ℝ in 𝓝[>] 1, 1 < t := self_mem_nhdsWithin
    obtain ⟨t, ht, ht'⟩ := (hgt.and (lim.eventually
      (show ∀ᶠ q in 𝓝 p, q ∈ disk from mem_interior_iff_mem_nhds.mp hin))).exists
    change s (t • p) ≤ 1 at ht'
    have rad : s (t • p) = t ^ 2 * s p := by
      simp [s]
      ring
    rw [rad, hp, mul_one] at ht'
    nlinarith

/-- Every differentiable curve locally contained in the boundary has
velocity perpendicular to the radius, as required in the statement. -/
theorem boundary_velocity {γ : ℝ → Plane} {v : Plane} {t : ℝ}
    (hγ : HasDerivAt γ v t) (hb : ∀ᶠ r in 𝓝 t, γ r ∈ frontier disk) :
    (γ t).1 * v.1 + (γ t).2 * v.2 = 0 := by
  rw [frontier_disk] at hb
  have h : HasDerivAt (s ∘ γ) 0 t :=
    (hasDerivAt_const t (1 : ℝ)).congr_of_eventuallyEq hb
  have eq := ((hasFDerivAt_s (γ t)).comp_hasDerivAt t hγ).unique h
  rw [ds_eval] at eq
  exact (mul_eq_zero.mp eq).resolve_left two_ne_zero

/-- Bundle a continuous linear functional as an alternating one-form. -/
def asAlternating : Covector ≃ₗᵢ[ℝ] (Plane [⋀^Fin 1]→L[ℝ] ℝ) :=
  ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)

/-- Expand the two terms in the definition of the exterior derivative. -/
theorem extDeriv_on_pair (a : OneForm) (p : Plane) (v : Fin 2 → Plane) :
    extDeriv (asAlternating ∘ a) p v = d a p (v 0) (v 1) := by
  rw [extDeriv, asAlternating.comp_fderiv,
      ContinuousAlternatingMap.alternatizeUncurryFin_apply, Fin.sum_univ_two]
  change (-1 : ℤ)^0 • (fderiv ℝ a p (v 0) (v 1)) +
         (-1 : ℤ)^1 • (fderiv ℝ a p (v 1) (v 0)) = _
  simp [d, sub_eq_add_neg]

/-- Refute the disk assertion with the two explicit smooth forms. -/
theorem not_diskAssertion : ¬ DiskAssertion := by
  intro claim
  have nz : ∀ p ∈ frontier disk, (asAlternating ∘ alpha) p ≠ 0 := by
    rw [frontier_disk]
    intro p hp h
    apply alpha_nonzero p hp
    exact asAlternating.injective (h.trans (map_zero asAlternating).symm)
  have tangent : ∀ p ∈ frontier disk, ∀ v : Plane,
      p.1 * v.1 + p.2 * v.2 = 0 → (asAlternating ∘ alpha) p ![v] = 0 := by
    rw [frontier_disk]
    intro p hp v hv
    exact alpha_tangent p hp v (by rw [ds_apply, hv, mul_zero])
  obtain ⟨p, _, hz⟩ := claim (asAlternating ∘ alpha) (asAlternating ∘ beta)
    (asAlternating.contDiff.comp smooth_alpha) (asAlternating.contDiff.comp smooth_beta)
    nz tangent (by
      intro p _ v
      rw [extDeriv_on_pair, d_alpha]
      rfl)
  have h : extDeriv (asAlternating ∘ beta) p ![(1, 0), (0, 1)] = 2 := by
    rw [extDeriv_on_pair, d_beta]
    simp
  rw [hz] at h
  exact two_ne_zero h.symm

end Arnold1997_3
