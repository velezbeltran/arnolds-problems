module
public import PlaneHeightLift
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # The coarse triangular subdivision and its hexagons -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights
open Filter


def hex (p : Vertex) : Set Vertex :=
  {q | q = p ∨ q = p+east ∨ q = p+north ∨ q = p+diag ∨
    q = p-east ∨ q = p-north ∨ q = p-diag}

theorem shifted {H : Height} {S T : Set Vertex} (p : Vertex) (u v c : ℚ)
    (h : ∀ q ∈ S, c + u * ((q.1:ℚ) - p.1) + v * ((q.2:ℚ) - p.2) ≤ H q ∧
      (c + u * ((q.1:ℚ) - p.1) + v * ((q.2:ℚ) - p.2) = H q ↔ q ∈ T)) :
    Cuts S H T := by
  refine ⟨u,v,c-u*p.1-v*p.2,fun q hq => ?_⟩
  rw [show c-u*p.1-v*p.2+u*q.1+v*q.2 =
    c+u*((q.1:ℚ)-p.1)+v*((q.2:ℚ)-p.2) by ring]
  exact h q hq

theorem grid_gap {T : Set Vertex} (p : Vertex) (a b c : ℚ)
    (h : ∀ q : Vertex, c + a * ((q.1:ℚ)-p.1) + b * ((q.2:ℚ)-p.2) ≤ Q (q-p)
      + (if center q then 1 else 0) ∧
      (c + a * ((q.1:ℚ)-p.1) + b * ((q.2:ℚ)-p.2) =
        Q (q-p) + (if center q then 1 else 0) ↔ q ∈ T)) :
    Cuts Set.univ grid T := by
  refine shifted p (2*p.1+p.2+a) (p.1+2*p.2+b) (Q p+c) ?_
  intro q _
  obtain ⟨hle,he⟩ := h q
  rw [← he]
  simp only [grid, Q, Prod.fst_sub, Prod.snd_sub, Int.cast_sub] at *
  exact ⟨by linarith only [hle], by constructor <;> intro heq <;> linarith only [heq]⟩

private theorem small_integer (x : ℤ) (h : x^2 ≤ 2) : x = 0 ∨ x = 1 ∨ x = -1 := by
  by_contra h'
  by_cases h'' : x ≥ 0
  · have : x ≥ 2 := by omega
    nlinarith
  · have : x ≤ -2 := by omega
    nlinarith

private theorem small_norm (a b : ℤ) (h : a^2+a*b+b^2 ≤ 1) :
    (a=0 ∧ b=0) ∨ (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) ∨ (a=1 ∧ b= -1) ∨
    (a= -1 ∧ b=0) ∨ (a=0 ∧ b= -1) ∨ (a= -1 ∧ b=1) := by
  have ha := small_integer a (by nlinarith [sq_nonneg (a+b)])
  have hb := small_integer b (by nlinarith [sq_nonneg (a+b)])
  rcases ha with rfl|rfl|rfl <;> rcases hb with rfl|rfl|rfl <;> norm_num at *

theorem grid_hex (p : Vertex) (hp : center p) : Cuts Set.univ grid (hex p) := by
  apply grid_gap p 0 0 1
  intro q
  simp only [zero_mul,add_zero,hex,Set.mem_ofPred_eq]
  by_cases h : Q (q-p) ≤ 1
  · have hs : (q.1-p.1)^2+(q.1-p.1)*(q.2-p.2)+(q.2-p.2)^2 ≤ 1 := by
      unfold Q at h
      exact_mod_cast h
    have hq := small_norm _ _ hs
    have hh : q ∈ hex p := by
      simp only [hex, Set.mem_ofPred_eq, Prod.ext_iff,east,north,diag,
        Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub]
      omega
    suffices he : Q (q-p) + (if center q then (1:ℚ) else 0) = 1 by
      exact ⟨he.ge,iff_of_true he.symm hh⟩
    rcases hh with rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · simp [hp,Q]
    all_goals
      have hp' := hp
      simp only [center] at hp'
      rw [ite_eq_right (by simp only [center, Prod.fst_add, Prod.snd_add,Prod.fst_sub,
        Prod.snd_sub, east,north,diag]; omega)]
      norm_num [Q, east,north,diag]

  · have hi : 0 ≤ if center q then (1:ℚ) else 0 := by split <;> norm_num
    refine ⟨by linarith, iff_of_false (by linarith) ?_⟩
    rintro (rfl|rfl|rfl|rfl|rfl|rfl|rfl)
    all_goals
      apply h
      norm_num [Q,east,north,diag]

private theorem pos_shift (x : ℤ) : x ≤ x^2 := by
  by_cases h : 1 ≤ x
  · nlinarith
  · have : x ≤ 0 := by omega
    nlinarith

private theorem small_std (a b : ℤ) (h : a^2+a*b+b^2 ≤ a+b) :
    (a=0 ∧ b=0) ∨ (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) := by
  have hz (x : ℤ) (hx : x^2 ≤ x) : x=0 ∨ x=1 := by
    by_contra hh
    by_cases hx' : x < 0
    · nlinarith
    · have : 2 ≤ x := by omega
      nlinarith
  have ha := pos_shift a
  have hb := pos_shift b
  have hc := pos_shift (a+b)
  have h1 := hz a (by linarith)
  have h2 := hz b (by linarith)
  have h3 := hz (a+b) (by linarith)
  omega

theorem grid_outer (p : Vertex)
    (hp : ¬center p) (he : ¬center (p+east)) (hn : ¬center (p+north)) :
    Cuts Set.univ grid (triSet p (p+east) (p+north)) := by
  apply grid_gap p 1 1 0
  intro q
  simp only [zero_add, one_mul]
  have same (ht : q ∈ triSet p (p+east) (p+north)) :
      ((q.1:ℚ)-p.1) + ((q.2:ℚ)-p.2) = Q (q-p) + if center q then 1 else 0 := by
    rcases ht with rfl|rfl|rfl
    · simp [Q,hp]
    · rw [ite_eq_right he]
      simp [Q,east]
    · rw [ite_eq_right hn]
      simp [Q,north]
  by_cases h : Q (q-p) ≤ ((q.1:ℚ)-p.1) + ((q.2:ℚ)-p.2)
  · have hs : ((q.1-p.1))^2+((q.1-p.1))*((q.2-p.2))+((q.2-p.2))^2 ≤
        (q.1-p.1)+(q.2-p.2) := by
      simp only [Q, Prod.fst_sub, Prod.snd_sub] at h
      push_cast at h

      exact_mod_cast h
    have hs' := small_std _ _ hs
    have ht : q ∈ triSet p (p+east) (p+north) := by
      simp only [triSet,Set.mem_ofPred_eq,Prod.ext_iff,east,north,
        Prod.fst_add, Prod.snd_add]
      omega
    exact ⟨(same ht).le,iff_of_true (same ht) ht⟩
  · have hi : 0 ≤ if center q then (1:ℚ) else 0 := by split <;> norm_num
    exact ⟨by linarith,⟨fun _ => by exfalso; linarith,same⟩⟩

theorem grid_inner (p : Vertex)
    (hp : ¬center p) (he : ¬center (p-east)) (hn : ¬center (p-north)) :
    Cuts Set.univ grid (triSet p (p-east) (p-north)) := by
  apply grid_gap p (-1) (-1) 0
  intro q
  simp only [zero_add, neg_mul, one_mul]
  have same (ht : q ∈ triSet p (p-east) (p-north)) :
      -((q.1:ℚ)-p.1) + -((q.2:ℚ)-p.2) = Q (q-p) + if center q then 1 else 0 := by
    rcases ht with rfl|rfl|rfl
    · simp [Q,hp]
    · rw [ite_eq_right he]
      simp [Q,east]
    · rw [ite_eq_right hn]
      simp [Q,north]
  by_cases h : Q (q-p) ≤ -((q.1:ℚ)-p.1) + -((q.2:ℚ)-p.2)
  · have hs : (-(q.1-p.1))^2+(-(q.1-p.1))*(-(q.2-p.2))+(-(q.2-p.2))^2 ≤
        -(q.1-p.1)+-(q.2-p.2) := by
      simp only [Q, Prod.fst_sub, Prod.snd_sub] at h
      push_cast at h
      simp only [neg_sq, neg_mul_neg]
      exact_mod_cast h
    have hs' := small_std _ _ hs
    have ht : q ∈ triSet p (p-east) (p-north) := by
      simp only [triSet,Set.mem_ofPred_eq,Prod.ext_iff,east,north,
        Prod.fst_sub, Prod.snd_sub]
      omega
    exact ⟨(same ht).le,iff_of_true (same ht) ht⟩
  · have hi : 0 ≤ if center q then (1:ℚ) else 0 := by split <;> norm_num
    exact ⟨by linarith,⟨fun _ => by exfalso; linarith,same⟩⟩

end Arnold1983_5.Plane.Heights
