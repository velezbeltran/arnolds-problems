import Certificate
import Mathlib.Tactic.NormNum

/-!
Sanity checks from the independent review. These use the exported declarations,
with no access to private helper definitions. The axiom check fails on any
change to the expected dependencies of the main theorem.
-/

open Arnold1997_3 Filter
open scoped Topology

example : ¬ DiskAssertion := not_diskAssertion

/-- info: 'Arnold1997_3.not_diskAssertion' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1997_3.not_diskAssertion

#print axioms Arnold1997_3.disk_counterexample
#print axioms Arnold1997_3.boundary_velocity

-- The product norm's unit ball would incorrectly include (1,1).
example : (1, 0) ∈ frontier disk ∧ (0, 0) ∉ frontier disk ∧ (1, 1) ∉ disk := by
  rw [frontier_disk]
  norm_num [disk, circle, s]

-- Nonvanishing applies on the boundary. The interior zero is allowed.
example : alpha (0, 0) = 0 := by
  apply ContinuousLinearMap.ext
  intro v
  simp [alpha, s, ds_eval]

example (p : ℝ × ℝ) (hp : p ∈ frontier disk) :
    (asAlternating ∘ alpha) p ![p] = -2 := by
  rw [frontier_disk] at hp
  exact alpha_radial hp

example (p v : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) :
    alpha p v = 0 ↔ p.1 * v.1 + p.2 * v.2 = 0 := by
  have h : p ∈ circle := hp
  rw [alpha_on_circle h]
  change -(fderiv ℝ s p v) = 0 ↔ _
  rw [ds_apply]
  simp

example (γ : ℝ → ℝ × ℝ) (v : ℝ × ℝ) (t : ℝ) (hd : HasDerivAt γ v t)
    (hb : ∀ᶠ r in 𝓝 t, γ r ∈ frontier disk) :
    (asAlternating ∘ alpha) (γ t) ![v] = 0 := by
  have hp : γ t ∈ frontier disk := hb.self_of_nhds
  rw [frontier_disk] at hp
  apply alpha_tangent _ hp v
  rw [ds_apply, boundary_velocity hd hb, mul_zero]

example (p u v : ℝ × ℝ) :
    extDeriv (asAlternating ∘ alpha) p ![u, v] =
      (asAlternating ∘ alpha) p ![u] * (asAlternating ∘ beta) p ![v]
      - (asAlternating ∘ alpha) p ![v] * (asAlternating ∘ beta) p ![u] := by
  rw [extDeriv_on_pair, d_alpha]
  rfl

example (p : ℝ × ℝ) :
    extDeriv (asAlternating ∘ beta) p ![(1, 0), (0, 1)] = 2 ∧
    extDeriv (asAlternating ∘ beta) p ![(0, 1), (1, 0)] = -2 := by
  norm_num [extDeriv_on_pair, d_beta]
