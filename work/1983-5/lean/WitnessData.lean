module
public import EncodeSimple
public import Mathlib.Analysis.Matrix.PosDef

/-!
# Threshold witnesses for maximum counts

One list certifies k critical points with negative definite Hessian.
In full mode a second list also certifies the required number of
nonsingular critical points. Points in the two lists may coincide.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial

namespace Encoding

/-- The matrix of second partial derivatives, with row i coming from ∂ᵢf. -/
def hessAt {n : ℕ} (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => eval x (pderiv j (pderiv i f))

end Encoding
open Encoding

def witnessTarget (n d k : ℕ) (full : Bool) : Prop :=
  ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧
    (∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧
      ∀ i, critical f (x i) ∧ (-hessAt f (x i)).PosDef) ∧
    (full = true → ∃ y : Fin ((d-1)^n) → Fin n → ℝ, Function.Injective y ∧
      ∀ i, critical f (y i) ∧ nonsingular f (y i))

end Arnold1983_5
