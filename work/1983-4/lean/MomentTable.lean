module
public import MomentSamples
public import HermiteSignature

/-!
# Hermite signatures give the moment tables

Apply the signature theorem to the quotient by the stationary equations.
The identities count distinct points, regardless of local multiplicity.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Stationary
open MvPolynomial RealZeros
open scoped QuotientGroup Classical

variable {n : ℕ} (c : Fin n → Fin n)

def tables (J : Finset (Fin n × Fin n)) : ℤ :=
  Hermite.signature (Ideal.Quotient.mk (system c) (realPoly (weightPoly c J)))

theorem tables_eq (J : Finset (Fin n × Fin n)) :
    tables c J = ∑ x ∈ samples c, ∏ e ∈ J, sgn (aeval x (p c e)) := by
  rw [tables, Hermite.signature_eq, ← sum_weightPoly, sum_points]
  refine Finset.sum_congr rfl ?_
  intro χ _
  rw [← aeval_realPoly, coordinates_eval]

end Arnold1983_4.Stationary
