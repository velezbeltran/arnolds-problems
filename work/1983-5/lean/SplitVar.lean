module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Rename
public import Mathlib.Basic.Real.Basic

/-!
# Reading a distinguished coordinate as a univariate variable

The variable `none` becomes `X` and all `some i` enter the coefficients.
Evaluating the integer coefficients and then the new variable is equivalent
to evaluating all coordinates at once.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial
variable {α : Type}

def splitVar (p : MvPolynomial (Option α) ℤ) : Polynomial (MvPolynomial α ℤ) :=
  optionEquivLeft ℤ α p

theorem splitVar_eval (p : MvPolynomial (Option α) ℤ) (x : α → ℝ) (y : ℝ) :
    ((splitVar p).map (MvPolynomial.aeval (R := ℤ) x)).eval y =
      MvPolynomial.aeval (fun i : Option α => i.elim y x) p := by
  unfold splitVar
  induction p using MvPolynomial.induction_on with
  | C c => simp
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp => cases i <;> simp [hp]

end Arnold1983_5
