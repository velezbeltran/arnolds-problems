module
public import SweepEvents
public import Mathlib.Tactic.LinearCombination

/-! # The affine determinant at a crossing -/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Generic
variable {n : ℕ}

def bracket (m b : Fin n → ℝ) (i j k : Fin n) : ℝ :=
  (m k - m i)*(b i - b j) + (b k - b i)*(m j - m i)

theorem bracket_of_tie {m b : Fin n → ℝ} {i j k : Fin n} {x : ℝ}
    (hij : height m b i x = height m b j x)
    (hki : height m b k x = height m b i x) : bracket m b i j k = 0 := by
  unfold bracket
  unfold height at hij hki
  linear_combination (m k - m i)*hij + (m j - m i)*hki

end Arnold1983_4.Generic
