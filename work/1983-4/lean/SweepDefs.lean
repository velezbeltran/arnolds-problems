module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Fintype.Fin

/-!
# Sign patterns for affine line arrangements

Use the graphs of real affine functions. A point off all the lines records
the set of lines strictly below it. The two checkerboard colors are the
parities of the cardinality of that set.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4

variable {n : ℕ}

/-- Height of the line with label i at abscissa x. -/
def height (m b : Fin n → ℝ) (i : Fin n) (x : ℝ) : ℝ := m i * x + b i

/-- A sign pattern is realized by some point lying on none of the lines. -/
def Realized (m b : Fin n → ℝ) (s : Finset (Fin n)) : Prop :=
  ∃ x y : ℝ, (∀ i ∈ s, height m b i x < y) ∧ (∀ j ∉ s, y < height m b j x)

/-- Abscissa of the crossing of i and j, used only when the slopes differ. -/
def crossX (m b : Fin n → ℝ) (i j : Fin n) : ℝ := (b i - b j) / (m j - m i)

/-- Number of lines strictly below the crossing plus one. -/
def rank (m b : Fin n → ℝ) (i j : Fin n) : ℕ :=
  (Finset.univ.filter fun k => height m b k (crossX m b i j) <
    height m b i (crossX m b i j)).card + 1

end Arnold1983_4
