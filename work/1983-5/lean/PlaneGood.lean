module
public import PlaneUpper

/-! # A regular critical point with a designated maximum condition -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

/-- Mark a regular critical point, requiring local maximality when requested. -/
def Good (p : Poly2) (x : Pt) (peak : Prop) : Prop :=
  critical p x ∧ nonsingular p x ∧ (peak → IsLocalMax (fun y => eval y p) x)

end Arnold1983_5.Plane
