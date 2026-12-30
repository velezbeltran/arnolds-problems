module
public import PlaneGood

/-! # Data for plane polynomials on several scales -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

abbrev Vertex := ℤ × ℤ

def Exposed (S : Finset Vertex) (H : Vertex → ℚ) (a b c : Vertex) : Prop :=
  a ∈ S ∧ b ∈ S ∧ c ∈ S ∧ ∃ u v h : ℚ, ∀ w ∈ S,
    h + u * w.1 + v * w.2 ≤ H w ∧
      (h + u * w.1 + v * w.2 = H w ↔ w = a ∨ w = b ∨ w = c)

def term (a : Vertex) (c : ℝ) : Poly2 := C c * X 0 ^ a.1.toNat * X 1 ^ a.2.toNat

def tri (c : Vertex → ℝ) (a b d : Vertex) : Poly2 :=
  term a (c a) + term b (c b) + term d (c d)

end Arnold1983_5.Plane
