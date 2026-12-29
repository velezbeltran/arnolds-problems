module
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Tactic

/-! # Coordinates for the derivative of Arnold's family -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open scoped ComplexConjugate
variable {n k : ℕ}

abbrev Coeff (n : ℕ) := Fin n → ℂ
abbrev Aux (k : ℕ) := ℝ × Coeff k
def mode (a : ℂ) (j : ℕ) (z : Circle) : ℝ := (a*(z:ℂ)^j).re
def wave (a : Coeff n) (z : Circle) : ℝ := ∑ i, mode (a i) (i.val+1) z
def D (a : Coeff n) (z : Circle) : ℝ := wave a z + mode Complex.I (n+1) z
def chord (c : Circle) (s : ℝ) (z : Circle) : ℝ := s - mode (conj (c:ℂ)) 1 z
def weight (c : Circle) (p : Aux k) (z : Circle) : ℝ :=
  p.1 + wave p.2 z + mode (-2*Complex.I*(c:ℂ)) (k+1) z

def slope (g : Circle → ℝ) (z : Circle) : ℝ :=
  deriv (fun t : ℝ => g (z * Circle.exp t)) 0

def chamber (n r : ℕ) : Set (Coeff n) :=
  {a | {z | D a z = 0}.ncard = r ∧ ∀ z, D a z = 0 → slope (D a) z ≠ 0}

end Arnold2001_5
