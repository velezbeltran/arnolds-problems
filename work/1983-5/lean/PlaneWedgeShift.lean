module
public import PlaneWedge

/-! # Angular pairs based at the second point of the lower row -/
@[expose] public section
namespace Arnold1983_5.Plane.Wedge

def pShift (d : ℕ) : Vertex := (2,(d:ℤ)-4)
def qShift (d j : ℕ) : Vertex := ((j:ℤ)+2,(d:ℤ)-3-j)
def pairShift (d j : ℕ) : Finset Vertex :=
  {pShift d, qShift d j, r d j, s d j, r d (j+1)}

end Arnold1983_5.Plane.Wedge
