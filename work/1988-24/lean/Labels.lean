module
public import Homotopy
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FunProp

/-!
# From a nonvanishing homotopy to compatible vertex labels

Choose a largest absolute coordinate and record its index and sign.
Compactness gives one mesh size that works throughout the deformation.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open ModTwo
variable {n : ℕ}

private def pick (hn : 0 < n) (v : Fin n → ℝ) :=
  (Finset.exists_max_image Finset.univ v ⟨⟨0,hn⟩,Finset.mem_univ _⟩).choose

private def axis (hn : 0 < n) (v : Fin n → ℝ) := pick hn (fun i => ‖v i‖)

private theorem axis_norm (hn : 0 < n) (v : Fin n → ℝ) : |v (axis hn v)| = ‖v‖ := by
  rw [← Real.norm_eq_abs]
  apply le_antisymm (norm_le_pi_norm _ _)
  rw [pi_norm_le_iff_of_nonneg (norm_nonneg _)]
  intro i
  exact (Finset.exists_max_image Finset.univ (fun j => ‖v j‖)
    ⟨⟨0,hn⟩,Finset.mem_univ _⟩).choose_spec.2 i (Finset.mem_univ _)

private def label (hn : 0 < n) (v : Fin n → ℝ) : Label n :=
  (axis hn v, if v (axis hn v) < 0 then 1 else 0)

private theorem label_neg (hn : 0 < n) (v : Fin n → ℝ) (hv : v ≠ 0) :
    label hn (-v) = turn (label hn v) := by
  have ha : axis hn (-v) = axis hn v := by simp [axis]
  have hp := norm_pos_iff.mpr hv
  rw [← axis_norm hn v] at hp
  rcases lt_or_gt_of_ne (abs_pos.mp hp) with h|h
  · simp [label,turn,ha,h,h.not_gt,CharTwo.add_self_eq_zero]
  · simp [label,turn,ha,h,h.not_gt]

private theorem label_close (hn : 0 < n) (v w : Fin n → ℝ) (hd : dist v w < ‖v‖)
    (he : (label hn v).1 = (label hn w).1) : label hn v = label hn w := by
  change axis hn v = axis hn w at he
  have h := (dist_le_pi_dist v w (axis hn v)).trans_lt hd
  rw [Real.dist_eq, ← axis_norm hn v] at h
  have hsign : v (axis hn v) < 0 ↔ w (axis hn v) < 0 := by
    rcases le_or_gt (v (axis hn v)) 0 with hv|hv
    · rw [abs_of_nonpos hv,abs_lt] at h
      constructor <;> intro <;> linarith
    · rw [abs_of_pos hv,abs_lt] at h
      constructor <;> intro <;> linarith
  simp only [label,← he,hsign]

private theorem sphere_compact (n : ℕ) :
    IsCompact {x : Fin n → ℝ | (∑ j, |x j|) = 1} := by
  refine (isCompact_closedBall (0 : Fin n → ℝ) 1).of_isClosed_subset
    (isClosed_eq (by fun_prop) continuous_const) ?_
  intro x hx
  change (∑ j, |x j|) = 1 at hx
  rw [Metric.mem_closedBall,dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
  intro i
  rw [Real.norm_eq_abs, ← hx]
  exact Finset.single_le_sum (f := fun j => |x j|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)

private theorem sphere_ne {x : Fin n → ℝ} (hx : (∑ j, |x j|) = 1) : x ≠ 0 := by
  rintro rfl
  simp at hx

theorem compatible_labels (hn : 0 < n) (f : (Fin n → ℝ) → ℝ → (Fin n → ℝ))
    (hf : Continuous (Function.uncurry f)) (ho : ∀ x, f (-x) 0 = - f x 0)
    (he : ∀ x, f (-x) 1 = f x 1)
    (hz : ∀ x, x ≠ 0 → ∀ t ∈ Set.Icc (0 : ℝ) 1, f x t ≠ 0) :
    ∃ (a : (Fin n → ℝ) → ℝ → Label n) (ε : ℝ), 0 < ε ∧
    (∀ x, (∑ j, |x j|) = 1 → a (-x) 0 = turn (a x 0)) ∧ (∀ x, a (-x) 1 = a x 1) ∧
    ∀ x y, (∑ j, |x j|) = 1 → (∑ j, |y j|) = 1 → dist x y < ε →
      ∀ s ∈ Set.Icc (0 : ℝ) 1, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      dist s t < ε → (a x s).1 = (a y t).1 → a x s = a y t := by
  let S := {x : Fin n → ℝ | (∑ j, |x j|) = 1}
  let K := S ×ˢ Set.Icc (0 : ℝ) 1
  have hc : IsCompact K := (sphere_compact n).prod isCompact_Icc
  have hne : K.Nonempty := by
    let i : Fin n := ⟨0,hn⟩
    refine ⟨(fun j => if j = i then 1 else 0,0),?_,Set.left_mem_Icc.mpr zero_le_one⟩
    simp [S,abs_ite]
  obtain ⟨p,hp,hmin⟩ := hc.exists_isMinOn hne hf.norm.continuousOn
  have hpos : 0 < ‖Function.uncurry f p‖ :=
    norm_pos_iff.mpr (hz p.1 (sphere_ne hp.1) p.2 hp.2)
  obtain ⟨ε,hε,hu⟩ := Metric.uniformContinuousOn_iff.mp
    (hc.uniformContinuousOn_of_continuous hf.continuousOn) _ hpos
  refine ⟨fun x t => label hn (f x t),ε,hε,?_,?_,?_⟩
  · intro x hx
    simp only [ho]
    exact label_neg hn _ (hz x (sphere_ne hx) 0 (Set.left_mem_Icc.mpr zero_le_one))
  · intro x
    simp only [he]
  · intro x y hx hy hd s hs t ht hst heq
    have hxs : (x,s) ∈ K := ⟨hx,hs⟩
    have hyt : (y,t) ∈ K := ⟨hy,ht⟩
    have hxy := hu _ hxs _ hyt (by rw [Prod.dist_eq]; exact max_lt hd hst)
    exact label_close hn _ _ (hxy.trans_le (hmin hxs)) heq

/-- An odd map and an even map cannot be connected through maps
avoiding zero on the punctured space in the same dimension. -/
theorem odd_even_obstruction (hn : 0 < n) (f : (Fin n → ℝ) → ℝ → (Fin n → ℝ))
    (hf : Continuous (Function.uncurry f)) (ho : ∀ x, f (-x) 0 = - f x 0)
    (he : ∀ x, f (-x) 1 = f x 1)
    (hz : ∀ x, x ≠ 0 → ∀ t ∈ Set.Icc (0 : ℝ) 1, f x t ≠ 0) : False := by
  obtain ⟨a,ε,hε,ha,hb,hg⟩ := compatible_labels hn f hf ho he hz
  exact no_labels hn a ε hε ha hb hg

end Arnold1988_24
