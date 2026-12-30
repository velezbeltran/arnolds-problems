module
public import PlaneMesh
import Mathlib.Tactic.FinCases

/-! # Joining two triangular faces and one four-point face -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
namespace Mesh

open Finset
variable {a b c d e : Vertex} {S : Finset Vertex} {g : Vertex → ℝ} {H : Vertex → ℚ}

private lemma separate (hf : ({a,b,c,d,e} : Finset Vertex).card = 5) :
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ a ≠ e ∧ b ≠ c ∧ b ≠ d ∧ b ≠ e ∧
      c ≠ d ∧ c ≠ e ∧ d ≠ e := by
  have ha := card_insert_le a ({b,c,d,e} : Finset Vertex)
  have hb := card_insert_le b ({c,d,e} : Finset Vertex)
  have hc := card_insert_le c ({d,e} : Finset Vertex)
  have hd := card_insert_le d ({e} : Finset Vertex)
  have he := card_singleton e
  have na : a ∉ ({b,c,d,e} : Finset Vertex) := by
    intro h
    have := card_insert_of_mem h
    omega
  have nb : b ∉ ({c,d,e} : Finset Vertex) := by
    intro h
    have := card_insert_of_mem h
    omega
  have nc : c ∉ ({d,e} : Finset Vertex) := by
    intro h
    have := card_insert_of_mem h
    omega
  have nd : d ∉ ({e} : Finset Vertex) := by
    intro h
    have := card_insert_of_mem h
    omega
  simp only [mem_insert,mem_singleton,not_or] at na nb nc nd
  exact ⟨na.1,na.2.1,na.2.2.1,na.2.2.2,nb.1,nb.2.1,nb.2.2,nc.1,nc.2,nd⟩

private def weak (m : Mark S H g True) : Mark S H g False :=
  ⟨m.vertices,m.x,m.sub,m.size,m.face,m.nx,m.ny,⟨m.good.1,m.good.2.1,False.elim⟩⟩

private lemma assemble (p q : Mark S H g True) (r s : Mark S H g False)
    (pq : p.vertices ≠ q.vertices) (pr : p.vertices ≠ r.vertices) (qr : q.vertices ≠ r.vertices)
    (qs : q.vertices = s.vertices) (hne : q.x ≠ s.x) :
    Mesh S g 2 4 := by
  have ps : p.vertices ≠ s.vertices := qs ▸ pq
  have sr : s.vertices ≠ r.vertices := qs ▸ qr
  refine ⟨H,⟨![p,q],?_⟩,⟨![weak p,weak q,r,s],?_⟩⟩
  · intro i j hv hx
    fin_cases i <;> fin_cases j
    · rfl
    · exact (pq hv).elim
    · exact (pq hv.symm).elim
    · rfl
  · intro i j hv hx
    fin_cases i <;> fin_cases j <;> simp [weak] at hv hx <;> grind

/-- Two adjacent triangles each contribute a single point. The remaining
face contributes a pair, with one marked as a maximum. -/
theorem star
    (hf : ({a,b,c,d,e} : Finset Vertex).card = 5)
    (ht : Exposed {a,b,c,d,e} H a b c)
    (hu : Exposed {a,b,c,d,e} H a b e)
    (hv : Heights.Cuts (↑({a,b,c,d,e} : Finset Vertex)) H (↑({b,c,d,e} : Finset Vertex)))
    (hp : BasePoints (tri g a b c) True 1)
    (hs : BasePoints (tri g a b e) False 1)
    (hq : ∃ x y : Pt, x ≠ y ∧ (x 0 ≠ 0 ∧ x 1 ≠ 0 ∧ Good (model {b,c,d,e} g) x True) ∧
      (y 0 ≠ 0 ∧ y 1 ≠ 0 ∧ Good (model {b,c,d,e} g) y False)) :
    Mesh {a,b,c,d,e} g 2 4 := by
  obtain ⟨ab,ac,ad,ae,bc,bd,be,cd,ce,de⟩ := separate hf
  obtain ⟨p,_,gp⟩ := hp
  obtain ⟨r,_,gr⟩ := hs
  obtain ⟨x,y,hxy,hx,hy⟩ := hq
  let P : Seed {a,b,c,d,e} H g True :=
    ⟨a,b,c,p 0,ab,ac,bc,ht,(gp 0).1,(gp 0).2.1,(gp 0).2.2⟩
  let R : Seed {a,b,c,d,e} H g False :=
    ⟨a,b,e,r 0,ab,ae,be,hu,(gr 0).1,(gr 0).2.1,(gr 0).2.2⟩
  have sub : ({b,c,d,e} : Finset Vertex) ⊆ {a,b,c,d,e} := subset_insert _ _
  have size : 3 ≤ ({b,c,d,e} : Finset Vertex).card := by simp [bc,bd,be,cd,ce,de]
  let Q : Mark {a,b,c,d,e} H g True :=
    ⟨{b,c,d,e},x,sub,size,hv,hx.1,hx.2.1,hx.2.2⟩
  let T : Mark {a,b,c,d,e} H g False :=
    ⟨{b,c,d,e},y,sub,size,hv,hy.1,hy.2.1,hy.2.2⟩
  refine assemble P.mark Q R.mark T ?_ ?_ ?_ rfl hxy
  · change ({a,b,c} : Finset Vertex) ≠ {b,c,d,e}
    intro h
    have h' : a ∈ ({b,c,d,e} : Finset Vertex) := h ▸ mem_insert_self _ _
    simp [ab,ac,ad,ae] at h'
  · change ({a,b,c} : Finset Vertex) ≠ {a,b,e}
    intro h
    have h' : c ∈ ({a,b,e} : Finset Vertex) := h ▸ (show c ∈ ({a,b,c} : Finset Vertex) by simp)
    simp [ac.symm,bc.symm,ce] at h'
  · change ({b,c,d,e} : Finset Vertex) ≠ {a,b,e}
    intro h
    have h' : a ∈ ({b,c,d,e} : Finset Vertex) := h.symm ▸ mem_insert_self _ _
    simp [ab,ac,ad,ae] at h'

end Mesh
end Arnold1983_5.Plane
