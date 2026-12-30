module
public import PlaneOddFan
public import PlaneTileCount

/-! # Counting the critical points of the lower Newton triangle

Every interior lattice point labels one maximum and one saddle. Both
counts equal half the product of the two intercepts decreased by one.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan
open Tiles Finset
variable {d : ℕ} {a b : ℝ}

def row (d : ℕ) : Finset Vertex :=
  (S d).filter fun p => p.1+p.2 = (d:ℤ)-1 ∧ 0 < p.2

lemma mem_row (p : Vertex) :
    p ∈ row d ↔ p.1+p.2 = (d:ℤ)-1 ∧ (d:ℤ) < 2*p.1 ∧ p.1 ≤ (d:ℤ)-2 := by
  simp only [row,mem_filter,mem_S,E,Prod.ext_iff]
  omega

private lemma row_card (hd : 5 ≤ d) (he : d % 2 = 1) :
    (row d).card = (d-3)/2 := by
  rw [←card_range ((d-3)/2)]
  symm
  apply card_bij (fun (i : ℕ) _ => P d ((d:ℤ)/2+1+i))
  · intro i hi
    rw [mem_range] at hi
    rw [mem_row]
    dsimp [P]
    omega
  · intro i _ j _ hij
    simp only [P,Prod.mk.injEq] at hij
    omega
  · intro p hp
    rw [mem_row] at hp
    exact ⟨(p.1-(d:ℤ)/2-1).toNat,mem_range.mpr (by omega),
      Prod.ext (by dsimp [P]; omega) (by dsimp [P]; omega)⟩

lemma inner_card (hd : 5 ≤ d) (he : d % 2 = 1) :
    (Tiles.inner (d-1) ∪ row d).card * 2 = (d-1)*(d-3) := by
  have h : Disjoint (Tiles.inner (d-1)) (row d) := by
    apply disjoint_left.mpr
    intro p hp hq
    rw [mem_inner] at hp
    rw [mem_row] at hq
    omega
  rw [card_union_of_disjoint h,row_card hd he,add_mul,triangle_card,
    Nat.sub_sub,Nat.sub_sub]
  change (d-2)*(d-3) + (d-3)/2*2 = (d-1)*(d-3)
  rw [show (d-3)/2*2 = d-3 by omega,←Nat.succ_mul,show (d-2).succ = d-1 by omega]

theorem seeds_of (hd : 5 ≤ d) (he : d % 4 = 1) (ha : 0 < a) (hb : 0 < b)
    (e : Exposure d) :
    ∃ H, Seeds (S d) H (color d a b) True ((d-1)*(d-3)/2) ∧
      Seeds (S d) H (color d a b) False ((d-1)*(d-3)) := by
  obtain ⟨H,lo,ls,fan⟩ := e
  have hU : Positive (S d) := by
    intro p hp
    obtain ⟨hx,hy,_⟩ := (mem_S _ _).mp hp
    exact ⟨hx,hy⟩
  have hf : Fan (S d) d 0 H := by simpa only [Fan,add_zero] using fan
  let V := Tiles.inner (d-1) ∪ row d
  have pair (p : Vertex) (hp : p ∈ V) :
      Tile (S d) H (color d a b) p True 1 ∧ Tile (S d) H (color d a b) p False 1 := by
    rcases mem_union.mp hp with hp | hp
    · obtain ⟨hx,hy,ht⟩ := (mem_inner p).mp hp
      refine ⟨?_,lower_saddle hU ha hb hx hy (by omega) (ls p hx hy (by omega))⟩
      by_cases hlow : p.1+p.2 < (d:ℤ)-2
      · exact lower_peak hU ha hb (by omega) hx hy hlow (lo p hx hy hlow)
      · have hq : Q d p.1 = p := Prod.ext rfl (by dsimp [Q]; omega)
        rw [←hq]
        exact topQ hU ha hb hd (Or.inl rfl) (by omega) hf hx (by omega)
    · obtain ⟨hs,hi,hu⟩ := (mem_row p).mp hp
      have hq : P d p.1 = p := Prod.ext rfl (by dsimp [P]; omega)
      rw [←hq]
      exact topP hU ha hb hd (Or.inl rfl) (by omega) hf (by omega) hu
  have peaks := family V (fun _ => 1) (fun p hp => (pair p hp).1)
  have saddles := family V (fun _ => 1) (fun p hp => (pair p hp).2)
  have hv : (∑ _p ∈ V, 1 : ℕ)*2 = (d-1)*(d-3) := by
    simpa only [V,sum_const,nsmul_eq_mul,Nat.cast_id,mul_one] using inner_card hd (by omega)
  refine ⟨H,?_,?_⟩
  · rw [show (d-1)*(d-3)/2 = ∑ _p ∈ V, 1 by omega]
    exact peaks.seeds
  · rw [←hv,mul_two]
    exact merge peaks saddles

end Arnold1983_5.Plane.OddFan
