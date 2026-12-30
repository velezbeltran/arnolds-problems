module
public import PlanePatchBase

/-! # Exponents in the final two rows -/
@[expose] public section
namespace Arnold1983_5.Plane
namespace Wedge
def p (d : ℕ) : Vertex := (0,(d:ℤ)-2)
def q (d j : ℕ) : Vertex := ((j:ℤ)+1,(d:ℤ)-2-j)
def r (d j : ℕ) : Vertex := (2*(j:ℤ)+1,(d:ℤ)-2*j-1)
def s (d j : ℕ) : Vertex := (2*(j:ℤ)+2,(d:ℤ)-2*j-2)
def pair (d j : ℕ) : Finset Vertex := {p d, q d j, r d j, s d j, r d (j+1)}
end Wedge

end Arnold1983_5.Plane
