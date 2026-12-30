module
public import Model

/-! # A family of factored derivatives with fixed top frequency -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
variable {n : ℕ}

/-- The sine factor vanishes at both ends of the real diameter.
Each level in the open interval contributes two additional zeros. -/
def comb (t : Fin n → ℝ) (z : Circle) : ℝ :=
  mode Complex.I 1 z * ∏ i, (2*((z:ℂ).re - t i))

end Arnold2001_5
