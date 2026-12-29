module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp

/-! Basic coordinates for the one-focus construction, §3 of the manuscript. -/

@[expose] public section
noncomputable section
namespace Arnold1997_6

abbrev Plane := ℝ × ℝ
def v (p : Plane) : ℝ := p.2 + p.1^2
def R (p : Plane) : ℝ := 1 - p.1^6 - (1 - v p)^2
def region := {p : Plane | 0 < R p}
def oval := {p : Plane | R p = 0}
def closedRegion := {p : Plane | 0 ≤ R p}
def f0 (p : Plane) : ℝ := p.2^2/2 + p.1^2*p.2/2 + p.1^4/6
def K (e r : ℝ) := e^2*r^2/(2*(e^2+e*r+r^2))
def K1 (e r : ℝ) := e^3*r*(2*e+r)/(2*(e^2+e*r+r^2)^2)
def K2 (e r : ℝ) := e^3*(e^3-3*e*r^2-r^3)/(e^2+e*r+r^2)^3
def graph (F : Plane → ℝ) (e : ℝ) (p : Plane) := f0 p - F p * K e (R p)
def pd (w : Plane) (g : Plane → ℝ) (p : Plane) : ℝ := fderiv ℝ g p w
def X : Plane := (1,0)
def Y : Plane := (0,1)
def nx (p : Plane) := -6*p.1^5 + 4*p.1*(1 - v p)
def ny (p : Plane) := 2*(1 - v p)
def scale (e : ℝ) (p : Plane) := e/(e+R p)

end Arnold1997_6
