module
public import StationaryInteger
public import ReductionTrace
public import MomentTable

/-!
# Integral matrices for checkerboard moment tables

The stationary equations, the edge weights and the reduction of
monomials are integral. Taking coefficient sign changes on the
resulting integer matrices gives the exact sums over real samples.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Stationary
open MvPolynomial Reduction Hermite
open scoped Classical

variable {n : ℕ} (c : Fin n → Fin n) (J : Finset (Fin n × Fin n))

/-- Integer Hermite matrix on the basis of monomials with each exponent below 2H+1. -/
def matrix : Matrix (Fin (2*n) → Fin (2*H c+1)) (Fin (2*n) → Fin (2*H c+1)) ℤ :=
  integerMatrix (fun i => pderiv i ((h c)^2)) (pderiv_degree (homogeneous_h c))
    (weightPoly c J)

/-- Compute the table for J solely from signs of integer coefficients. -/
theorem tables_matrix : tables c J = integerVariations (matrix c J) := by
  let B : Module.Basis (Fin (2*n) → Fin (2*H c+1)) ℝ (AlgebraAt c) :=
    basis (rhs c) (rhs_degree c)
  rw [tables, ← variations_map, ← variations_traceMatrix B]
  congr 1
  ext a b
  exact (integerMatrix_apply (fun i => pderiv i ((h c)^2))
    (pderiv_degree (homogeneous_h c)) (weightPoly c J) a b).symm

end Arnold1983_4.Stationary
