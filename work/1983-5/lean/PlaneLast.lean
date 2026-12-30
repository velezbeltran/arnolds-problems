module
public import PlaneFirst
public import PlanePairShift
public import PlaneOddCap
public import PlaneTail
public import PlaneSectors

/-! # Attainment in degrees congruent to three modulo four -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Wedge OddFan OddFan3

private theorem final_edge {d : ℕ} (hd : 7 ≤ d) {A : Finset Vertex}
    (da : ∀ w ∈ A, 0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ (d:ℤ))
    (sa : ∀ w ∈ A, 5*(w.1+w.2-((d:ℤ)-2)) ≤ 2*(w.1-2)) :
    ∀ w ∈ A ∪ pairShift d 2 ∪ cap d, InDegree d w ∧
      0 ≤ side d 2 w ∧ (side d 2 w = 0 → w = p d ∨ w = r d 2) := by
  intro w hw
  rcases Finset.mem_union.mp hw with hw|hw
  · rcases Finset.mem_union.mp hw with hw|hw
    · exact ⟨da w hw,by have := sa w hw; simp only [side]; omega⟩
    simp only [pairShift,Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl|rfl|rfl|rfl <;>
      simp [InDegree,side,pShift,qShift,r,s,p] <;> omega
  simp only [cap,Bridge.support,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl|rfl <;> simp [InDegree,side,R,Q,P,r,p] <;> omega

theorem three_mod_four_witness {d : ℕ} (hd : 7 ≤ d) (he : d%4=3) :
    witnessTarget 2 d (target d) true := by
  have ho : d%2=1 := by omega
  have h₂ : (2:ℝ) < d := by exact_mod_cast (show 2 < d by omega)
  have hb : 0 < 1/(2*((d:ℝ)-2)) := by positivity
  obtain ⟨U,c,b⟩ := blocks (j := 2) (by omega) ho (by decide) (by omega)
  obtain ⟨k,hk,k₀,k₂,k₅,kx⟩ := cap_mesh hd ho b.ch
  obtain ⟨g,hg,g₂,g₅,g₇⟩ := pair_mesh_shift hd ho (by decide : 2 ≤ 2) (by omega) b.ch hb
  obtain ⟨A,f,hf,ao,ax,ay,la,da,f₇,f₂,fx⟩ := tail_mesh hd he g₇ hb
  have b' : pairShift d 2 =
      ({(2,(d:ℤ)-4),(4,(d:ℤ)-5),(5,(d:ℤ)-5),(6,(d:ℤ)-6),(7,(d:ℤ)-7)} : Finset Vertex) := by
    unfold pairShift pShift qShift r s
    ring_nf
  have c' : cap d =
      ({(0,(d:ℤ)-3),(0,(d:ℤ)-2),(1,(d:ℤ)-3),(2,(d:ℤ)-4),(5,(d:ℤ)-5),(3,(d:ℤ)-4)} :
        Finset Vertex) := by
    unfold cap Bridge.support Q P R
    ring_nf
  simp only [Q,R,r,pShift] at k₀ k₂ k₅ kx g₂ g₅ g₇ f₇
  ring_nf at k₀ k₂ k₅ kx g₂ g₅ g₇ f₇ f₂ fx
  obtain ⟨u,hu,u₀,u₅⟩ := sectors hf hg hk ao ax ay la b' c'
    (by ring_nf; rw [f₂,g₂]) (by ring_nf; rw [f₂,k₂]) (by ring_nf; rw [fx,kx])
    (by ring_nf; exact f₇) (by ring_nf; rw [g₅,k₅])
  let V := A ∪ pairShift d 2 ∪ cap d
  have hv : p d ∈ V := by simp [V,c',p]
  have hy : r d 2 ∈ V := by
    have h : r d 2 = (5,(d:ℤ)-5) := by unfold r; ring_nf
    simp [V,c',h]
  have cx : c (p d) = u (p d) := by
    rw [b.cl,p,u₀]
    ring_nf
    exact k₀.symm
  have cy : c (r d 2) = u (r d 2) := by
    have h : r d 2 = (5,(d:ℤ)-5) := by unfold r; ring_nf
    rw [h,u₅]
    ring_nf
    exact k₅.symm
  have edge := final_edge hd da fun w hw => (la w hw).2.1
  obtain ⟨_,h,_,_⟩ := Mesh.join (x := p d) (y := r d 2) (by simp [p,r])
    (1-2*(2:ℤ)) (-(2*(2:ℤ)+1)) ((2*(2:ℤ)+1)*((d:ℤ)-2))
    b.faces hu b.low b.high hv hy cx cy
    (by
      intro w hw
      rw [show line (1-2*(2:ℤ)) (-(2*(2:ℤ)+1)) ((2*(2:ℤ)+1)*((d:ℤ)-2)) w = side d 2 w
        from side_eq d 2 w]
      exact b.edge w hw) (by
      intro w hw
      rw [show line (1-2*(2:ℤ)) (-(2*(2:ℤ)+1)) ((2*(2:ℤ)+1)*((d:ℤ)-2)) w = side d 2 w
        from side_eq d 2 w]
      exact (edge w hw).2)
  obtain ⟨h₁,h₂',_⟩ := odd_sizes (by omega : 5 ≤ d) ho
  have hv' : 6 ≤ (d-1)*(d-3) := by
    exact (by decide : 6 ≤ 6*4).trans (Nat.mul_le_mul (by omega) (by omega))
  rw [show 2*2 + ((d-1)*(d-3)/2-3 + (d-7) + 2 + 3) = target d by omega,
    show 4*2 + ((d-1)*(d-3)-5 + 2*(d-7) + 4 + 5) = (d-1)^2 by omega] at h
  apply h.witness (by omega)
  intro w hw
  exact (Finset.mem_union.mp hw).elim (b.deg w) (fun hw => (edge w hw).1)

end Arnold1983_5.Plane
