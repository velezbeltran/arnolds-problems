module
public import PlaneHeightOdd
public import PlaneOddThreeBase
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # The exceptional corner in degree three modulo four -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan3
open Filter OddFan
open Heights hiding Q


def inner (d : ℕ) := (↑(S d) : Set Vertex) ∩ low d
def corner (d : ℕ) := inner d ∩ block d (-2)
def edge (d : ℕ) := triSet (R d 1) (Q d 2) (R d 0)

theorem subset_S (d : ℕ) : (↑(S d) : Set Vertex) ⊆ OddFan.S d := by
  intro p hp
  have h := (mem_S d p).mp hp
  rw [Finset.mem_coe,OddFan.mem_S]
  simp only [E,Prod.ext_iff] at *
  omega

theorem cover_corner {d : ℕ} {p : Vertex} (hp : p ∈ corner d) :
    p = R d 1 ∨ p = Q d 2 ∨ p = R d 0 ∨ p = (0,(d:ℤ)-4) := by
  obtain ⟨⟨hs,_,hl⟩,hb⟩ := hp
  have h := (mem_S d p).mp hs
  simp only [block, Set.mem_ofPred_eq, J,
    ite_eq_right (show p.1+p.2 ≠ (d:ℤ)-1 by omega)] at hb
  simp only [E,Prod.ext_iff,R,Q] at *
  omega

theorem corner_sub {d : ℕ} (hd : 7 ≤ d) : edge d ⊆ corner d := by
  intro p hp
  simp only [edge,triSet,Set.mem_ofPred_eq] at hp
  rcases hp with h|h|h <;> rw [h]
  all_goals
    simp only [corner, inner, low, block, Set.mem_inter_iff, Set.mem_ofPred_eq, Finset.mem_coe,
      mem_S,OddFan.mem_S, R,Q,E,J,Prod.ext_iff]
    split <;> omega

theorem corner_grid {d : ℕ} (he : d%4=3) : Cuts (corner d) (fine d) (edge d) := by
  let t := (d:ℚ)-3
  refine ⟨t+2,2*t+1,-t^2-t,fun p hp => ?_⟩
  have hl := hp.1.2.2
  rw [fine,ite_eq_right (by omega),ite_eq_right (by omega)]
  have hm := cover_corner hp
  have hc : ¬center p := by
    simp only [R,Q,Prod.ext_iff] at hm
    simp only [center]
    omega
  rw [grid,ite_eq_right hc]
  rcases hm with h|h|h|h
  · rw [h]
    have ht : -t^2-t+(t+2)*(R d 1).1+(2*t+1)*(R d 1).2 = Heights.Q (R d 1)+0 := by
      simp [t,R,Heights.Q]
      ring
    exact ⟨ht.le,iff_of_true ht (Or.inl rfl)⟩
  · rw [h]
    have ht : -t^2-t+(t+2)*(Q d 2).1+(2*t+1)*(Q d 2).2 = Heights.Q (Q d 2)+0 := by
      simp [t,Q,Heights.Q]
      ring
    exact ⟨ht.le,iff_of_true ht (Or.inr (Or.inl rfl))⟩
  · rw [h]
    have ht : -t^2-t+(t+2)*(R d 0).1+(2*t+1)*(R d 0).2 = Heights.Q (R d 0)+0 := by
      simp [t,R,Heights.Q]
      ring
    exact ⟨ht.le,iff_of_true ht (Or.inr (Or.inr rfl))⟩
  · rw [h]
    have ht : -t^2-t+(t+2)*0+(2*t+1)*((↑((d:ℤ)-4)):ℚ) < Heights.Q (0,(d:ℤ)-4)+0 := by
      simp [t,Heights.Q]
      linarith
    simp only [Int.cast_zero]
    exact ⟨ht.le,iff_of_false ht.ne (by simp [edge,triSet,R,Q])⟩

theorem corner_expose {d : ℕ} (hd : 7 ≤ d) (he : d%4=3) :
    ExposesOn d (S d) (R d 1) (Q d 2) (R d 0) := by
  have hr : Cuts (S d) (ridge d) (inner d) := by
    obtain ⟨a,b,c,h⟩ := (ridge_low d).restrict (subset_S d)
    refine ⟨a,b,c,fun p hp => ?_⟩
    simpa only [inner,Set.mem_inter_iff,hp,true_and] using h p hp
  refine refine_block (U:=inner d) (fun _ hw => hw.1) hr
    ((coarse_low d (k:=-2) (by omega)).restrict (fun _ hw => hw.2)) (corner_sub hd) ?_
  have hs : (corner d).Finite := (S d).finite_toSet.subset fun _ hw => hw.1.1
  apply Cuts.refine hs (corner_grid he) (Set.Subset.refl _)
  apply interp
  norm_num [R,Q]
  ring_nf
  norm_num

theorem restrict_old {d : ℕ} {p q r : Vertex} (h : Exposes d p q r)
    (hp : p ∈ S d) (hq : q ∈ S d) (hr : r ∈ S d) : ExposesOn d (S d) p q r := by
  filter_upwards [h] with x hx
  filter_upwards [hx] with y hy
  filter_upwards [hy] with z hz
  obtain ⟨_,_,_,a,b,c,hh⟩ := hz
  exact ⟨hp,hq,hr,a,b,c,fun w hw => hh w (subset_S d hw)⟩

end Arnold1983_5.Plane.OddFan3
