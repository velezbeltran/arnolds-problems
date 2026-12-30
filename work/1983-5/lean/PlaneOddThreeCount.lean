module
public import PlaneOddThreeBase
public import PlaneOddCount

/-! # Counting the triangles after shifting the start of the fan

The two omitted points on the row of degree d−2 and the first point on
the row of degree d−1 cease to index maxima. The second omitted point
still indexes a saddle.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan3
open OddFan
open Tiles (Tile family merge mem_inner)
open Finset

variable {d : ℕ} {a b : ℝ}

def color (d : ℕ) (a b : ℝ) := palette d 2 a b

private lemma corner {H : Vertex → ℚ} (hU : Positive (S d)) (ha : 0 < a) (hb : 0 < b)
    (hd : 7 ≤ d) (he : d%4 = 3)
    (e : Exposed (S d) H (R d 1) (Q d 2) (R d 0)) :
    Tile (S d) H (color d a b) (R d 1) True 1 := by
  apply peak hU ha hb (by omega) e
  · simp only [Tiles.boundary,R]; omega
  · simp only [cross,R,Q]; ring_nf; omega
  · simp only [cross,R,Q]; ring
  · exact Or.inr (Or.inr (Or.inl ⟨by simp only [EvenV,R]; omega,Or.inl rfl⟩))

private def region (d : ℕ) := Tiles.inner (d-1) ∪ row d
private def front (d : ℕ) :=
  ((region d).erase (P d ((d:ℤ)/2+1))).erase (Q d 1)

private lemma mem_front (hd : 7 ≤ d) (he : d%4 = 3) (p : Vertex) :
    p ∈ front d ↔ (0 < p.1 ∧ 0 < p.2 ∧ p.1+p.2 ≤ (d:ℤ)-2 ∧ p ≠ Q d 1) ∨
      (p.1+p.2 = (d:ℤ)-1 ∧ (d:ℤ)+2 < 2*p.1 ∧ p.1 ≤ (d:ℤ)-2) := by
  simp only [front,region,mem_erase,mem_union,mem_inner,mem_row,P,Q,Ne,Prod.ext_iff]
  omega

private lemma counts (hd : 7 ≤ d) (he : d%4 = 3) :
    ((front d).erase (Q d 2)).card = (d-1)*(d-3)/2-3 ∧
    ((front d).erase (Q d 2)).card + (front d).card = (d-1)*(d-3)-5 := by
  have hm : P d ((d:ℤ)/2+1) ∈ region d := by
    simp only [region,mem_union,mem_inner,mem_row,P]
    omega
  have h1 : Q d 1 ∈ (region d).erase (P d ((d:ℤ)/2+1)) := by
    simp only [mem_erase,region,mem_union,mem_inner,mem_row,P,Q,Ne,Prod.ext_iff]
    omega
  have h2 : Q d 2 ∈ front d := by
    simp only [mem_front hd he,Q,Ne,Prod.ext_iff]
    omega
  have h : (region d).card * 2 = (d-1)*(d-3) :=
    inner_card (by omega) (by omega)
  rw [card_erase_of_mem h2]
  unfold front at *
  rw [card_erase_of_mem h1,card_erase_of_mem hm]
  have hh := card_pos.mpr (show (((region d).erase (P d ((d:ℤ)/2+1))).erase (Q d 1)).Nonempty
    from ⟨_,h2⟩)
  rw [card_erase_of_mem h1,card_erase_of_mem hm] at hh
  omega

theorem seeds_of (hd : 7 ≤ d) (he : d % 4 = 3) (ha : 0 < a) (hb : 0 < b)
    (e : Exposure d) :
    ∃ H, Seeds (S d) H (color d a b) True ((d-1)*(d-3)/2-3) ∧
      Seeds (S d) H (color d a b) False ((d-1)*(d-3)-5) := by
  obtain ⟨H,lo,ls,fan,extra⟩ := e
  have hU : Positive (S d) := by
    intro p hp
    obtain ⟨hx,hy,_⟩ := (mem_S _ _).mp hp
    exact ⟨hx,hy⟩
  have hf : Fan (S d) d 2 H := fan
  have pair (p : Vertex) (hp : p ∈ front d) :
      (p ≠ Q d 2 → Tile (S d) H (color d a b) p True 1) ∧
      Tile (S d) H (color d a b) p False 1 := by
    rcases (mem_front hd he p).mp hp with ⟨hx,hy,ht,h1⟩ | ⟨ht,hi,hu⟩
    · refine ⟨?_,lower_saddle hU ha hb hx hy ht (ls p hx hy ht h1)⟩
      intro h2
      by_cases hlow : p.1+p.2 < (d:ℤ)-2
      · by_cases hr : p = R d 1
        · rw [hr]
          exact corner hU ha hb hd he extra
        · exact lower_peak hU ha hb (by omega) hx hy hlow (lo p hx hy hlow hr)
      · have hq : Q d p.1 = p := Prod.ext rfl (by dsimp [Q]; omega)
        have hj : 2 < p.1 := by
          simp only [Q,Ne,Prod.ext_iff] at h1 h2
          omega
        rw [←hq]
        exact topQ hU ha hb (by omega) (Or.inr rfl) (by omega) hf hj (by omega)
    · have hq : P d p.1 = p := Prod.ext rfl (by dsimp [P]; omega)
      rw [←hq]
      have hh := topP hU ha hb (by omega) (Or.inr rfl) (by omega) hf hi hu
      exact ⟨fun _ => hh.1,hh.2⟩
  have peaks := family ((front d).erase (Q d 2)) (fun _ => 1)
    (fun p hp => (pair p (mem_erase.mp hp).2).1 (mem_erase.mp hp).1)
  have saddles := family (front d) (fun _ => 1) (fun p hp => (pair p hp).2)
  have all := merge peaks saddles
  simp only [sum_const,nsmul_eq_mul,Nat.cast_id,mul_one] at peaks all
  obtain ⟨hm,hn⟩ := counts hd he
  rw [hm] at peaks
  rw [hn] at all
  exact ⟨H,peaks.seeds,all⟩

end Arnold1983_5.Plane.OddFan3
