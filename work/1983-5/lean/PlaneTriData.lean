module
public import PlanePatchBase

/-! # Hypotheses for nonradial trinomial cells -/

@[expose] public section
namespace Arnold1983_5.Plane

def cross (a b : Vertex) : ℤ := a.1 * b.2 - a.2 * b.1

def EvenV (a : Vertex) : Prop := a.1 % 2 = 0 ∧ a.2 % 2 = 0

def TriHyp (c : Vertex → ℝ) (a b d : Vertex) (k : ℕ) (peak : Prop) : Prop :=
  (0 ≤ a.1 ∧ 0 ≤ a.2 ∧ 0 ≤ b.1 ∧ 0 ≤ b.2 ∧ 0 ≤ d.1 ∧ 0 ≤ d.2) ∧
  (c a ≠ 0 ∧ c b ≠ 0 ∧ c d ≠ 0) ∧
  (cross b d ≠ 0 ∧ cross d a ≠ 0 ∧ cross a b ≠ 0) ∧
  cross a b + cross b d + cross d a = k ∧
  (peak → 0 < cross b d ∧ cross d a < 0 ∧ cross a b < 0) ∧
  ((k = 1 ∧ (peak →
    (EvenV a ∧ 0 < c a) ∨ (EvenV b ∧ c b < 0) ∨ (EvenV d ∧ c d < 0) ∨
      (EvenV (a+b+d) ∧ 0 < c a * c b * c d))) ∨
    (k = 2 ∧ peak ∧ ¬EvenV a ∧ EvenV b ∧ EvenV d ∧ c b < 0 ∧ c d < 0))

end Arnold1983_5.Plane
