module
public import PlaneGlue
public import PlaneWedgeBase
public import PlanePair

/-! # Appending any number of pairs along the last two homogeneous layers -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane

def InDegree (d : ℕ) (w : Vertex) : Prop :=
  0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ (d:ℤ)

namespace Wedge

def side (d j : ℕ) (w : Vertex) : ℤ :=
  2*w.1 - (2*(j:ℤ)+1)*(w.1+w.2-((d:ℤ)-2))

theorem side_eq (d j : ℕ) (w : Vertex) :
    line (1-2*(j:ℤ)) (-(2*(j:ℤ)+1)) ((2*(j:ℤ)+1)*((d:ℤ)-2)) w = side d j w := by
  unfold line side
  ring

structure Block (d j : ℕ) (S : Finset Vertex) (c : Vertex → ℝ) : Prop where
  faces : Mesh S c (2*j) (4*j)
  low : p d ∈ S
  high : r d j ∈ S
  cl : c (p d) = 1/((d:ℝ)-2)
  ch : 0 < c (r d j)
  deg : ∀ w ∈ S, InDegree d w
  edge : ∀ w ∈ S, side d j w ≤ 0 ∧ (side d j w = 0 → w = p d ∨ w = r d j)

variable {d j : ℕ} {S : Finset Vertex} {c : Vertex → ℝ}

theorem start_block (hd : 5 ≤ d) (ho : d%2=1) : ∃ c, Block d 1 (start d) c := by
  obtain ⟨c,h,hp,hr⟩ := start_mesh hd ho
  refine ⟨c,h,by simp [start],by simp [start],hp,hr,?_,?_⟩
  · intro w hw
    simp only [start,Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [InDegree,p,q,r,s] <;> omega
  · intro w hw
    simp only [start,Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp only [side,p,q,r,s,Prod.ext_iff] <;> ring_nf <;> first | omega | simp

theorem Block.append (b : Block d j S c) (hd : 5 ≤ d) (ho : d%2=1)
    (hj : 1 ≤ j) (h : 2*j+3 ≤ d) : ∃ S c, Block d (j+1) S c := by
  obtain ⟨e,m,hp,hr,he⟩ := pair_mesh hd ho hj h b.ch
  have lo : ∀ w ∈ pair d j, 0 ≤ side d j w ∧ (side d j w = 0 → w = p d ∨ w = r d j) := by
    intro w hw
    simp only [pair,Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl|rfl|rfl|rfl <;>
      simp only [side,p,q,r,s,Prod.ext_iff] <;> ring_nf <;> first | omega | simp
  obtain ⟨g,hg,gs,gt⟩ := Mesh.join (x := p d) (y := r d j) (by simp [p,r])
    (1-2*(j:ℤ)) (-(2*(j:ℤ)+1)) ((2*(j:ℤ)+1)*((d:ℤ)-2))
    b.faces m b.low b.high (by simp [pair]) (by simp [pair]) (b.cl.trans hp.symm) hr.symm
    (by simpa only [side_eq] using b.edge) (by simpa only [side_eq] using lo)
  refine ⟨S ∪ pair d j,g,?_,Finset.mem_union_left _ b.low,Finset.mem_union_right _ (by simp [pair]),
    (gs _ b.low).trans b.cl,?_,?_,?_⟩
  · simpa only [Nat.mul_add,Nat.mul_one] using hg
  · rwa [gt _ (by simp [pair] : r d (j+1) ∈ pair d j)]
  · intro w hw
    rcases Finset.mem_union.mp hw with hw|hw
    · exact b.deg w hw
    simp only [pair,Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl|rfl|rfl|rfl <;> simp only [InDegree,p,q,r,s] <;> omega
  · intro w hw
    rcases Finset.mem_union.mp hw with hw|hw
    · have hw0 := (b.edge w hw).1
      have hx := (b.deg w hw).1
      have hy : 0 ≤ w.1+w.2-((d:ℤ)-2) := by
        by_contra! hh
        have hv := mul_neg_of_pos_of_neg (by omega : 0 < 2*(j:ℤ)+1) hh
        unfold side at hw0
        omega
      have eq : side d (j+1) w = side d j w - 2*(w.1+w.2-((d:ℤ)-2)) := by
        unfold side
        push_cast
        ring
      refine ⟨by omega,fun hh => Or.inl ?_⟩
      have hz : w.1+w.2-((d:ℤ)-2) = 0 := by omega
      unfold side at hw0
      rw [hz,mul_zero] at hw0
      simp only [p,Prod.ext_iff]
      omega
    simp only [pair,Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl|rfl|rfl|rfl <;>
      simp only [side,p,q,r,s,Prod.ext_iff] <;> ring_nf <;> first | omega | simp

theorem blocks (hd : 5 ≤ d) (ho : d%2=1) (hj : 1 ≤ j) (h : 2*j+1 ≤ d) :
    ∃ S c, Block d j S c := by
  induction j, hj using Nat.le_induction with
  | base => exact ⟨_,start_block hd ho⟩
  | succ i hi ih =>
    obtain ⟨_,_,b⟩ := ih (by omega)
    exact b.append hd ho hi (by omega)

end Wedge
end Arnold1983_5.Plane
