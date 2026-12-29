module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Calculus.DifferentialForm.Basic

/-!
# The disk assertion in Arnold, 1997-3 (printed page 118)

This statement is independent of the construction. We restrict the proposed
universal assertion to the closed unit disk and to forms extending smoothly
to the whole plane. A counterexample already in this class suffices.

We use the Euclidean disk given by its coordinate inequality. At a boundary
point p the tangent line to the circle consists of vectors perpendicular to p.
The wedge of two scalar one-forms is written out on an arbitrary ordered pair.
-/

@[expose] public section

open scoped ContDiff

namespace Arnold1997_3

/-- The printed vanishing assertion, specialized to globally smooth inputs. -/
def DiskAssertion : Prop :=
  let D := {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1}
  ∀ a b : (ℝ × ℝ) → (ℝ × ℝ) [⋀^Fin 1]→L[ℝ] ℝ,
    ContDiff ℝ ∞ a →
    ContDiff ℝ ∞ b →
    (∀ p ∈ frontier D, a p ≠ 0) →
    (∀ p ∈ frontier D, ∀ v : ℝ × ℝ,
      p.1 * v.1 + p.2 * v.2 = 0 → a p ![v] = 0) →
    (∀ p ∈ D, ∀ v : Fin 2 → ℝ × ℝ,
      extDeriv a p v = a p ![v 0] * b p ![v 1] - a p ![v 1] * b p ![v 0]) →
    ∃ p ∈ D, extDeriv b p = 0

end Arnold1997_3
