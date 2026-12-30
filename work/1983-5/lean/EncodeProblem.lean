module
public import EncodePolynomial
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.MetricSpace.Pseudo.Real

/-!
# Maximum points and the all-real condition of Arnold 1983-5

An admissible polynomial is real, in n variables, of total degree exactly d.
A maximum is a strict local maximum, tested in the actual topology of ℝⁿ.
In the all-real variant we require exactly (d-1)^n distinct real points at
which all the formal first derivatives vanish.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Filter Topology MvPolynomial
variable {n : ℕ}

def critical (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) : Prop :=
  ∀ i, eval x (pderiv i f) = 0

def allReal (d : ℕ) (f : MvPolynomial (Fin n) ℝ) : Prop :=
  ∃ x : Fin ((d-1)^n) → Fin n → ℝ, Function.Injective x ∧ ∀ y, critical f y ↔ ∃ j, y = x j

def feasible (n d k : ℕ) (full : Bool) : Prop :=
  ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧ (full = true → allReal d f) ∧
    ∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧
      ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → eval y f < eval (x i) f

namespace Encoding

/-- A sup-norm neighborhood uses finitely many strict polynomial inequalities. -/
theorem strictAt_iff (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) :
    (∀ᶠ y in 𝓝 x, y ≠ x → eval y f < eval x f) ↔
    ∃ r : ℝ, 0 < r ∧ ∀ y : Fin n → ℝ,
      (∀ i, -r < y i - x i ∧ y i - x i < r) → y ≠ x → eval y f < eval x f := by
  rw [Metric.eventually_nhds_iff]
  refine exists_congr fun r => and_congr_right fun hr => ?_
  simp only [dist_pi_lt_iff hr, Real.dist_eq, abs_lt]

end Encoding
end Arnold1983_5
