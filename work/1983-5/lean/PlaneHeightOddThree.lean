module
public import PlaneHeightOddCorner
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # One common height in degree three modulo four -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan3
open Filter OddFan
open Heights hiding Q


local macro "in_new_support" : tactic =>
  `(tactic| (simp only [mem_S,E,P,Q,Prod.ext_iff,east,north,diag,both,
      Prod.fst_add,Prod.snd_add,Prod.fst_neg,Prod.snd_neg, and_true,true_and,or_true,true_or] <;> first | trivial | omega))

theorem keep_peak {d : ℕ} (hd : 7 ≤ d) (he : d%4=3) (p : Vertex)
    (hx : 0 < p.1) (hy : 0 < p.2) (hp : p.1+p.2 < (d:ℤ)-2) (hn : p ≠ R d 1) :
    ExposesOn d (S d) p (first (d-1) p) (second (d-1) p) := by
  have hn' : ¬(p.1=1 ∧ p.2=(d:ℤ)-3-1) := by
    intro h
    exact hn (Prod.ext h.1 h.2)
  refine restrict_old (low_peak (by omega) (by omega) p hx hy hp) (by in_new_support) ?_ ?_
  all_goals
    simp only [first,second,offsets]
    split_ifs <;> in_new_support

theorem keep_saddle {d : ℕ} (hd : 7 ≤ d) (he : d%4=3) (p : Vertex)
    (hx : 0 < p.1) (hy : 0 < p.2) (hp : p.1+p.2 ≤ (d:ℤ)-2) (hn : p ≠ Q d 1) :
    ExposesOn d (S d) p (sfirst (d-1) p) (ssecond (d-1) p) := by
  have hn' : ¬(p.1=1 ∧ p.2=(d:ℤ)-2-1) := by
    intro h
    exact hn (Prod.ext h.1 h.2)
  refine restrict_old (low_saddle (by omega) (by omega) p hx hy hp) (by in_new_support) ?_ ?_
  all_goals
    simp only [sfirst,ssecond,saddleOffsets]
    split_ifs <;> in_new_support

theorem all_exposed {d : ℕ} (hd : 7 ≤ d) (he : d%4=3) : Exposure d := by
  obtain ⟨H,h⟩ := simultaneous d (S d)
  refine ⟨H,fun p hx hy hp hn => h _ _ _ (keep_peak hd he p hx hy hp hn),
    fun p hx hy hp hn => h _ _ _ (keep_saddle hd he p hx hy hp hn),?_,
    h _ _ _ (corner_expose hd he)⟩
  intro i hl hr hi
  have hs : Start d i := ⟨by omega,by omega,hr,hi⟩
  refine ⟨h _ _ _ (restrict_old (left_face hs) ?_ ?_ ?_),?_,?_⟩
  · in_new_support
  · in_new_support
  · in_new_support
  · intro j h₀ h₁ h₂
    refine h _ _ _ (restrict_old (pair_face hs h₀ h₁ h₂) ?_ ?_ ?_) <;> in_new_support
  · intro ht
    refine ⟨h _ _ _ (restrict_old (first_star hs) ?_ ?_ ?_),
      h _ _ _ (restrict_old (second_star hs ht) ?_ ?_ ?_),
      h _ _ _ (restrict_old (third_star hs ht) ?_ ?_ ?_)⟩ <;> in_new_support

end Arnold1983_5.Plane.OddFan3
