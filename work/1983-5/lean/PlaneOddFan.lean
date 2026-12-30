module
public import PlaneOddTile

/-! # The signed faces of the upper fan

An odd index i on the penultimate row serves up to four consecutive
intervals on the row below it. Between neighboring odd indices we use
the three unit triangles incident to the intermediate even point.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan
open Tiles
variable {U : Finset Vertex} {d : ℕ} {s : ℤ} {a b : ℝ} {H : Vertex → ℚ} {i j : ℤ}

def Fan (U : Finset Vertex) (d : ℕ) (s : ℤ) (H : Vertex → ℚ) : Prop :=
  ∀ i : ℤ, (d:ℤ)+s < 2*i → i ≤ (d:ℤ)-2 → i%2 = 1 →
    Exposed U H (P d i) (E d) (Q d (2*i-1-d)) ∧
    (∀ j : ℤ, 2*i-1-d ≤ j → j < 2*i+3-d → j < (d:ℤ)-2 →
      Exposed U H (P d i) (Q d j) (Q d (j+1))) ∧
    (i < (d:ℤ)-2 →
      Exposed U H (P d (i+1)) (E d) (P d i) ∧
      Exposed U H (P d (i+1)) (E d) (Q d (2*i+3-d)) ∧
      Exposed U H (P d i) (P d (i+1)) (Q d (2*i+3-d)))

private lemma rotate {p q t : Vertex} (e : Exposed U H p q t) :
    Exposed U H t p q := by
  obtain ⟨hp,hq,ht,u,v,h,hh⟩ := e
  refine ⟨ht,hp,hq,u,v,h,fun w hw => ?_⟩
  specialize hh w hw
  tauto

private lemma skew {p q : Vertex} (h : 0 < cross p q) : cross q p < 0 := by
  rw [show cross q p = -cross p q by unfold cross; ring]
  exact neg_neg_of_pos h

private lemma pq (hd : 5 ≤ d) (hj : j < (d:ℤ)-2) (h : j < i) :
    0 < cross (P d i) (Q d j) := by
  have hz : 0 ≤ (i-j-1) * ((d:ℤ)-2) := mul_nonneg (by omega) (by omega)
  rw [show cross (P d i) (Q d j) = (i-j-1)*((d:ℤ)-2) + ((d:ℤ)-2-j) by
    simp only [cross,P,Q]; ring]
  omega

private lemma qq (hd : 5 ≤ d) (j : ℤ) : 0 < cross (Q d (j+1)) (Q d j) := by
  simp only [cross,Q]
  ring_nf
  omega

private lemma pp (hd : 5 ≤ d) (i : ℤ) : 0 < cross (P d (i+1)) (P d i) := by
  simp only [cross,P]
  ring_nf
  omega

private lemma eqpos (hd : 5 ≤ d) (hj : j < (d:ℤ)-2) : 0 < cross (E d) (Q d j) := by
  simp only [cross,E,Q,zero_mul,sub_zero]
  exact mul_pos (by omega) (by omega)

private lemma ep (hd : 5 ≤ d) (hi : i < (d:ℤ)-1) : 0 < cross (E d) (P d i) := by
  simp only [cross,E,P,zero_mul,sub_zero]
  exact mul_pos (by omega) (by omega)

local macro "area" : tactic => `(tactic| (simp only [cross,P,Q,E]; ring))
local macro "parity" : tactic =>
  `(tactic| (simp only [EvenV,boundary,P,Q,E,Prod.fst_add,Prod.snd_add]; omega))

theorem topQ (hU : Positive U) (ha : 0 < a) (hb : 0 < b) (hd : 5 ≤ d)
    (hs : s = 0 ∨ s = 2) (he : ((d:ℤ)+s)%4 = 1)
    (h : Fan U d s H) (hj : s < j) (hu : j < (d:ℤ)-2) :
    Tile U H (palette d s a b) (Q d j) True 1 := by
  let i := ((d:ℤ)+s)/2 + 1 + 2*((j-1-s)/4)
  have hi : (d:ℤ)+s < 2*i ∧ i ≤ (d:ℤ)-2 ∧ i%2 = 1 ∧ j < i := by
    unfold i
    omega
  have hf := (h i hi.1 hi.2.1 hi.2.2.1).2.1 (j-1)
    (by unfold i; omega) (by unfold i; omega) (by omega)
  rw [sub_add_cancel] at hf
  apply peak hU ha hb (by omega) (rotate hf)
  · parity
  · exact ⟨pq hd (by omega) (by omega),
      skew (by simpa only [sub_add_cancel] using qq hd (j-1)),skew (pq hd hu hi.2.2.2)⟩
  · area
  · parity

private theorem fan_odd (hU : Positive U) (ha : 0 < a) (hb : 0 < b) (hd : 5 ≤ d)
    (hs : s = 0 ∨ s = 2) (he : ((d:ℤ)+s)%4 = 1)
    (h : Fan U d s H) (hi : (d:ℤ)+s < 2*i) (hu : i ≤ (d:ℤ)-2) (ho : i%2 = 1) :
    Tile U H (palette d s a b) (P d i) True 1 ∧
    Tile U H (palette d s a b) (P d i) False 1 := by
  obtain ⟨first,strip,side⟩ := h i hi hu ho
  constructor
  · apply peak hU ha hb (by omega) first
    · parity
    · exact ⟨eqpos hd (by omega),skew (pq hd (by omega) (by omega)),skew (ep hd (by omega))⟩
    · area
    · parity
  · by_cases hlast : i = (d:ℤ)-2
    · have e := strip (i-1) (by omega) (by omega) (by omega)
      apply saddle hU ha hb e
      · rw [sub_add_cancel]
        refine ⟨skew (by simpa only [sub_add_cancel] using qq hd (i-1)),?_,
          pq hd (by omega) (by omega)⟩
        simp only [cross,Q,P]
        rw [hlast]
        ring_nf
        omega
      · area
    · apply saddle hU ha hb (reverse (side (by omega)).2.2)
      · exact ⟨skew (pq hd (by omega) (by omega)),pp hd i,pq hd (by omega) (by omega)⟩
      · area

private theorem fan_even (hU : Positive U) (ha : 0 < a) (hb : 0 < b) (hd : 5 ≤ d)
    (hs : s = 0 ∨ s = 2) (he : ((d:ℤ)+s)%4 = 1)
    (h : Fan U d s H) (hi : (d:ℤ)+s < 2*i) (hu : i < (d:ℤ)-2) (ho : i%2 = 1) :
    Tile U H (palette d s a b) (P d (i+1)) True 1 ∧
    Tile U H (palette d s a b) (P d (i+1)) False 1 := by
  obtain ⟨first,second,_⟩ := (h i hi hu.le ho).2.2 hu
  constructor
  · apply peak hU ha hb (by omega) first
    · parity
    · exact ⟨ep hd (by omega),skew (pp hd i),skew (ep hd (by omega))⟩
    · area
    · parity
  · apply saddle hU ha hb (reverse second)
    · exact ⟨skew (eqpos hd (by omega)),ep hd (by omega),pq hd (by omega) (by omega)⟩
    · area

theorem topP (hU : Positive U) (ha : 0 < a) (hb : 0 < b) (hd : 5 ≤ d)
    (hs : s = 0 ∨ s = 2) (he : ((d:ℤ)+s)%4 = 1)
    (h : Fan U d s H) (hi : (d:ℤ)+s < 2*i) (hu : i ≤ (d:ℤ)-2) :
    Tile U H (palette d s a b) (P d i) True 1 ∧
    Tile U H (palette d s a b) (P d i) False 1 := by
  by_cases ho : i%2 = 1
  · exact fan_odd hU ha hb hd hs he h hi hu ho
  · simpa only [sub_add_cancel] using
      fan_even hU ha hb hd hs he h (i := i-1) (by omega) (by omega) (by omega)

end Arnold1983_5.Plane.OddFan
