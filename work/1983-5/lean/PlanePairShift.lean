module
public import PlanePair
public import PlaneWedgeShift

/-! # Angular pairs beginning two lattice steps along the lower edge -/

@[expose] public section
namespace Arnold1983_5.Plane
open Wedge

theorem pair_mesh_shift {d j : ℕ} (hd : 7 ≤ d) (ho : d%2=1)
    (hj : 2 ≤ j) (h : 2*j+3 ≤ d) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∃ c, Mesh (pairShift d j) c 2 4 ∧ c (pShift d) = b ∧
      c (r d j) = a ∧ 0 < c (r d (j+1)) := by
  have hp : Pair.base d 1 = pShift d := by
    simp only [Pair.base,pShift,Prod.mk.injEq]
    omega
  have hq : Pair.mid d j 1 = qShift d j := by
    simp only [Pair.mid,qShift,Prod.mk.injEq]
    omega
  simpa only [Pair.cell,hp,hq,pairShift] using
    Pair.mesh (g := 1) (by omega) ho hj h ha hb

end Arnold1983_5.Plane
