module
public import Sweep
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Tactic.Linarith

/-!
# Hypotheses for ordinary crossings in the affine sweep

Parallel classes of any size are permitted.
-/

@[expose] public section
noncomputable section

namespace Arnold1983_4.Wiring
variable {n : ℕ}

/-- A third graph cannot pass through a crossing of two graphs. -/
def NoThree (m b : Fin n → ℝ) : Prop :=
  ∀ i j k, m i < m j →
    height m b k (crossX m b i j) = height m b i (crossX m b i j) → k = i ∨ k = j

/-- A slope and intercept together determine at most one label. -/
def Distinct (m b : Fin n → ℝ) : Prop := ∀ i j, m i = m j → b i = b j → i = j

end Arnold1983_4.Wiring
