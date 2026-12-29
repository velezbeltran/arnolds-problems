module

public import Statement

/-! Pointwise genericity conditions for parabolic data in the two slope charts.
In an adapted frame u,w the six entries are the three second derivatives,
the third derivatives uuu and uuw, and the fourth derivative uuuu. -/

@[expose] public section
noncomputable section
namespace Arnold1997_6

abbrev Jet := ℝ × ℝ × ℝ × ℝ × ℝ × ℝ

def jet (f : Plane → ℝ) (p u w : Plane) : Jet :=
  (pd u (pd u f) p, pd u (pd w f) p, pd w (pd w f) p,
   pd u (pd u (pd u f)) p, pd w (pd u (pd u f)) p, pd u (pd u (pd u (pd u f))) p)

def GoodJet (j : Jet) : Prop :=
  let (a,b,c,k,t,d) := j
  a = 0 → b = 0 → k = 0 → t ≠ 0 ∧ c*d ≠ 3*t^2 ∧ 8*c*d ≠ 25*t^2

def GeneralAt (f : Plane → ℝ) (p : Plane) : Prop :=
  (xx f p ≠ 0 ∨ xy f p ≠ 0 ∨ yy f p ≠ 0) ∧
  (∀ m : ℝ, GoodJet (jet f p (1,m) Y)) ∧
  (∀ m : ℝ, GoodJet (jet f p (m,1) X))

end Arnold1997_6
