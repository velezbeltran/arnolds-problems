module
public import PlaneHeightLift
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # The two highest rows -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights
open Filter


theorem mesh_roof {d : ℕ} (he : d%2=0) {q : Vertex} (hq : q ∈ strip d) :
    mesh d q = roof d q := by
  obtain ⟨hs,hq⟩ := hq
  have hm := (mem_support _ _).mp hs
  unfold mesh
  split
  · rfl
  · have nc : ¬center q := by unfold center; omega
    have ne : q.1 ≠ (d:ℤ) := by omega
    have h : (q.2:ℚ) = (d:ℚ) - 1 - q.1 := by
      exact_mod_cast (show q.2 = (d:ℤ) - 1 - q.1 by omega)
    rw [grid,ite_eq_right nc,roof,ite_eq_right ne,Q,h]
    ring

/-- Integer gap from a plane with prescribed slope along the top edge. -/
def gap (d : ℕ) (i a b : ℤ) (q : Vertex) : ℤ :=
  (q.1-i)^2 + b*(q.1-i) - a*(q.1+q.2-((d:ℤ)-1)) - if q.1=(d:ℤ) then 4 else 0

theorem gap_cut {T : Set Vertex} {d : ℕ} (he : d%2=0) (i a b : ℤ)
    (h : ∀ q ∈ strip d, 0 ≤ gap d i a b q ∧ (gap d i a b q = 0 ↔ q ∈ T)) :
    Cuts (strip d) (mesh d) T := by
  refine ⟨-(d-1:ℚ)+2*i-b+a,a,(d-1:ℚ)^2-(i:ℚ)^2+b*i-a*(d-1:ℚ),?_⟩
  intro q hq
  obtain ⟨hle,heq⟩ := h q hq
  have hr :
      (d-1:ℚ)^2-(i:ℚ)^2+b*i-a*(d-1:ℚ) + (-(d-1:ℚ)+2*i-b+a)*q.1 + a*q.2 =
        roof d q - (gap d i a b q:ℚ) := by
    unfold roof gap
    split <;> push_cast <;> ring
  rw [hr, mesh_roof he hq, ← heq]
  have hl : 0 ≤ (gap d i a b q:ℚ) := by exact_mod_cast hle
  exact ⟨by linarith, by simp⟩

private theorem small_gap {d : ℕ} {i a b : ℤ}
    (hi : i < (d:ℤ)) (ha : 0 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    {q : Vertex} (hq : q ∈ strip d) :
    q.1-i= -1 ∨ q.1-i=0 ∨ q.1-i=1 ∨ q.1-i=2 ∨ ((q.1-i ≤ -2 ∨ 3 ≤ q.1-i) ∧ 0 < gap d i a b q) := by
  obtain ⟨hs,hq⟩ := hq
  have hm := (mem_support _ _).mp hs
  have hq' : q.1+q.2-((d:ℤ)-1) ≤ 1 := by omega
  have ha' : a*(q.1+q.2-((d:ℤ)-1)) ≤ 1 := by
    have : q.1+q.2-((d:ℤ)-1) = 0 ∨ q.1+q.2-((d:ℤ)-1) = 1 := by omega
    rcases this with h|h <;> rw [h] <;> linarith
  by_cases hn : q.1-i ≤ -2
  · right; right; right; right
    refine ⟨Or.inl hn,?_⟩
    rw [gap,ite_eq_right (by omega)]
    nlinarith [sq_nonneg (q.1-i+2),mul_nonneg (sub_nonneg.mpr hb.2)
      (show 0 ≤ i-q.1 by omega)]
  by_cases hp : 3 ≤ q.1-i
  · right; right; right; right
    refine ⟨Or.inr hp,?_⟩
    have hc : (if q.1 = (d:ℤ) then (4:ℤ) else 0) ≤ 4 := by split <;> omega
    unfold gap
    nlinarith [sq_nonneg (q.1-i-3),mul_nonneg (sub_nonneg.mpr hb.1)
      (show 0 ≤ q.1-i by omega)]
  omega

local macro "check_strip" i:term:max a:term:max b:term:max : tactic =>
  `(tactic| (intro q hq
             have h' := small_gap (i := $i) (a := $a) (b := $b) (by omega) (by omega) (by omega) hq
             obtain ⟨hs,hq⟩ := hq
             have hm := (mem_support _ _).mp hs
             simp only [triSet, Set.mem_ofPred_eq, Prod.ext_iff, east,north,diag,
               Prod.fst_add,Prod.snd_add,Prod.fst_sub,Prod.snd_sub]
             rcases h' with h|h|h|h|h
             all_goals first
               | exact ⟨h.2.le,iff_of_false (by omega) (by omega)⟩
               | (rw [gap,h]; split <;> norm_num <;> omega)))

theorem strip_odd {d : ℕ} (he : d%2=0) (p : Vertex)
    (hr : p.1+p.2=(d:ℤ)-1) (hi : p.1 < (d:ℤ)-2) (hp : p.1%2=1) :
    Cuts (strip d) (mesh d) (triSet p (p+(-1,2)) (p+east)) := by
  apply gap_cut he p.1 1 0
  check_strip p.1 1 0

theorem strip_end {d : ℕ} (he : d%2=0) (p : Vertex)
    (hr : p.1+p.2=(d:ℤ)-1) (hi : p.1 = (d:ℤ)-2) :
    Cuts (strip d) (mesh d) (triSet p (p+north) (p+(2,-1))) := by
  apply gap_cut he p.1 0 0
  check_strip p.1 0 0

theorem strip_even {d : ℕ} (he : d%2=0) (p : Vertex)
    (hr : p.1+p.2=(d:ℤ)-1) (hi : p.1 < (d:ℤ)-2) (hp : p.1%2=0) :
    Cuts (strip d) (mesh d) (triSet p (p+north) (p+diag)) := by
  apply gap_cut he p.1 0 (-1)
  check_strip p.1 0 (-1)

theorem strip_top {d : ℕ} (he : d%2=0) (p : Vertex)
    (hr : p.1+p.2=(d:ℤ)) (hi : p.1 ≤ (d:ℤ)-2) (hp : p.1%2=0) :
    Cuts (strip d) (mesh d) (triSet p (p-east) (p-north)) := by
  apply gap_cut he p.1 0 1
  check_strip p.1 0 1

end Arnold1983_5.Plane.Heights
