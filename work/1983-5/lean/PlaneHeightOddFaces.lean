module
public import PlaneHeightOddTable
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Unit triangles of the upper fan -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan
open Filter Heights


local macro "fan_det" : tactic =>
  `(tactic| norm_num [E,P,Q,k] <;> ring_nf <;> norm_num)

local macro "fan_check" : tactic =>
  `(tactic| (all_goals
    try
      intro t ht ht'
      have h₀ : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
      rcases h₀ with h|h|h|h|h <;> subst t
    all_goals norm_num [triSet, E,P,Q,k, Prod.ext_iff] <;> omega))

variable {d : ℕ} {i : ℤ}

theorem left_face (h : Start d i) : Exposes d (P d i) (E d) (Q d (2*i-1-d)) := by
  have hl := h.left
  have hr := h.right
  refine fan_expose h (fan_P h (by omega)) (fan_E d i)
    (fan_Q h (by unfold k; omega)) (by fan_det) ?_
  apply check h 0 (-6) 0
  fan_check

theorem first_star (h : Start d i) : Exposes d (P d (i+1)) (E d) (P d i) := by
  refine fan_expose h (fan_P h (by omega)) (fan_E d i)
    (fan_P h (by omega)) (by fan_det) ?_
  apply check h (-31/4) (7/4) 0
  fan_check

theorem second_star (h : Start d i) (hi : i < (d:ℤ)-2) :
    Exposes d (P d (i+1)) (E d) (Q d (2*i+3-d)) := by
  have hl := h.mod
  have hr := h.odd
  refine fan_expose h (fan_P h (by omega)) (fan_E d i)
    (fan_Q h (by unfold k; omega)) (by fan_det) ?_
  apply check h (-10) (5/2) 0
  fan_check

theorem third_star (h : Start d i) (hi : i < (d:ℤ)-2) :
    Exposes d (P d i) (P d (i+1)) (Q d (2*i+3-d)) := by
  have hl := h.mod
  have hr := h.odd
  refine fan_expose h (fan_P h (by omega)) (fan_P h (by omega))
    (fan_Q h (by unfold k; omega)) (by fan_det) ?_
  apply check h (-25/4) (7/4) (-3/2)
  fan_check

theorem pair_face (h : Start d i) {j : ℤ}
    (hl : 2*i-1-d ≤ j) (hr : j < 2*i+3-d) (hj : j < (d:ℤ)-2) :
    Exposes d (P d i) (Q d j) (Q d (j+1)) := by
  refine fan_expose h (fan_P h (by omega))
    (fan_Q h (by unfold k; omega)) (fan_Q h (by unfold k; omega)) (by fan_det) ?_
  have hj' : j=k d i ∨ j=k d i+1 ∨ j=k d i+2 ∨ j=k d i+3 := by unfold k; omega
  rcases hj' with rfl|rfl|rfl|rfl
  · apply check h (9/2) (-3/2) (-9)
    fan_check
  · apply check h (7/2) (-1/2) (-9)
    fan_check
  · apply check h (1/2) (1/2) (-7)
    fan_check
  · apply check h (-9/2) (3/2) (-3)
    fan_check

end Arnold1983_5.Plane.OddFan
