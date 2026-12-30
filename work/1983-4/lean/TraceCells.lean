module
public import Regions
public import Sweep
public import Mathlib.Data.Finset.SymmDiff
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Tactic.LinearCombination

/-!
# Traces of the other lines on one moving line

A cell of the arrangement with line i deleted meets that line exactly
when both choices for the missing sign are realized.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4
open Finset
open scoped Classical

variable {n : ℕ} {m b : Fin n → ℝ} {i : Fin n} {s : Finset (Fin n)}

def weight (s : Finset (Fin n)) : ℤ := (-1 : ℤ)^s.card

def excess (m b : Fin n → ℝ) : ℤ :=
  ∑ s : Finset (Fin n), if Realized m b s then weight s else 0

namespace Moving

def frozen (m b : Fin n → ℝ) (i : Fin n) (s : Finset (Fin n)) : Set Plane :=
  {p | ∀ j, j ≠ i →
    (j ∈ s → height m b j p.1 < p.2) ∧ (j ∉ s → p.2 < height m b j p.1)}

def Cut (m b : Fin n → ℝ) (i : Fin n) (s : Finset (Fin n)) : Prop :=
  i ∉ s ∧ ∃ x, (x, height m b i x) ∈ frozen m b i s

theorem avoid_low (h : Realized m b s) (hi : i ∉ s) :
    ∃ p ∈ frozen m b i s, p.2 < height m b i p.1 := by
  obtain ⟨x,y,lo,up⟩ := h
  exact ⟨(x,y), fun j _ => ⟨lo j,up j⟩,up i hi⟩

theorem avoid_high (h : Realized m b (insert i s)) :
    ∃ p ∈ frozen m b i s, height m b i p.1 < p.2 := by
  obtain ⟨x,y,lo,up⟩ := h
  refine ⟨(x,y),fun j hj => ⟨fun h => lo j (mem_insert_of_mem h),fun h => up j ?_⟩,
    lo i (mem_insert_self _ _)⟩
  simpa [hj] using h

theorem frozen_convex (m b : Fin n → ℝ) (i : Fin n) (s : Finset (Fin n)) :
    Convex ℝ (frozen m b i s) := by
  intro p hp q hq a c ha hc hs j hj
  have h : height m b j (a • p + c • q).1 =
      a * height m b j p.1 + c * height m b j q.1 := by
    change m j * (a * p.1 + c * q.1) + b j = a * (m j*p.1 + b j) + c * (m j*q.1 + b j)
    linear_combination -(b j)*hs
  rw [h]
  exact ⟨fun h => mix_lt ha hc hs ((hp j hj).1 h) ((hq j hj).1 h),
    fun h => mix_lt ha hc hs ((hp j hj).2 h) ((hq j hj).2 h)⟩

theorem low_of_frozen {p : Plane} (hi : i ∉ s)
    (hp : p ∈ frozen m b i s) (h : p.2 ≤ height m b i p.1) : Realized m b s := by
  let f := fun j => height m b j p.1
  have lower (j) (hj : j ∈ s) : f j < p.2 :=
    (hp j (by rintro rfl; contradiction)).1 hj
  have upper (j) (hj : j ∉ s) : p.2 ≤ f j := by
    by_cases hji : j = i
    · subst j; exact h
    exact ((hp j hji).2 hj).le
  obtain ⟨y,lo,up⟩ := Order.exists_between_finsets (s.image f) (sᶜ.image f) (by
    intro a ha b hb
    obtain ⟨j,hj,rfl⟩ := mem_image.mp ha
    obtain ⟨k,hk,rfl⟩ := mem_image.mp hb
    exact (lower j hj).trans_le (upper k (mem_compl.mp hk)))
  exact ⟨p.1,y,fun _ hj => lo _ (mem_image_of_mem f hj),
    fun _ hj => up _ (mem_image_of_mem f (mem_compl.mpr hj))⟩

theorem high_of_frozen {p : Plane} (hp : p ∈ frozen m b i s)
    (h : height m b i p.1 ≤ p.2) : Realized m b (insert i s) := by
  let f := fun j => height m b j p.1
  have lower (j) (hj : j ∈ insert i s) : f j ≤ p.2 := by
    by_cases hji : j = i
    · subst j; exact h
    exact ((hp j hji).1 ((mem_insert.mp hj).resolve_left hji)).le
  have upper (j) (hj : j ∉ insert i s) : p.2 < f j := by
    simp only [mem_insert,not_or] at hj
    exact (hp j hj.1).2 hj.2
  obtain ⟨y,lo,up⟩ := Order.exists_between_finsets
      ((insert i s).image f) ((insert i s)ᶜ.image f) (by
    intro a ha b hb
    obtain ⟨j,hj,rfl⟩ := mem_image.mp ha
    obtain ⟨k,hk,rfl⟩ := mem_image.mp hb
    exact (lower j hj).trans_lt (upper k (mem_compl.mp hk)))
  exact ⟨p.1,y,fun _ hj => lo _ (mem_image_of_mem f hj),
    fun _ hj => up _ (mem_image_of_mem f (mem_compl.mpr hj))⟩

theorem cut_iff (hi : i ∉ s) : Cut m b i s ↔ Realized m b s ∧ Realized m b (insert i s) := by
  constructor
  · rintro ⟨_,x,hx⟩
    exact ⟨low_of_frozen hi hx le_rfl, high_of_frozen hx le_rfl⟩
  · rintro ⟨hl,hh⟩
    obtain ⟨p,hp,lp⟩ := avoid_low hl hi
    obtain ⟨q,hq,hq'⟩ := avoid_high hh
    have hc : Continuous (fun z : Plane => height m b i z.1) :=
      (continuous_const.mul continuous_fst).add continuous_const
    obtain ⟨z,hz,he⟩ := (frozen_convex m b i s).isPreconnected.intermediate_value₂ hp hq
      continuous_snd.continuousOn hc.continuousOn lp.le hq'.le
    refine ⟨hi,z.1,?_⟩
    change z.2 = height m b i z.1 at he
    rwa [← he,Prod.mk.eta]

def omitted (i : Fin n) : Finset (Finset (Fin n)) := univ.filter fun s => i ∉ s

def value (m b : Fin n → ℝ) (s : Finset (Fin n)) :=
  if Realized m b s then weight s else 0

def both (m b : Fin n → ℝ) (i : Fin n) (s : Finset (Fin n)) :=
  if Cut m b i s then weight s else 0

theorem decompose (m b : Fin n → ℝ) (i : Fin n) :
    excess m b = ∑ s ∈ omitted i, (value m b s + value m b (insert i s)) := by
  unfold excess
  rw [← sum_filter_add_sum_filter_not _ (fun s => i ∈ s),add_comm,sum_add_distrib]
  refine congrArg (fun x => (∑ s ∈ omitted i, value m b s) + x) ?_
  symm
  refine sum_bij' (fun s _ => insert i s) (fun s _ => s.erase i) ?_ ?_ ?_ ?_ ?_
  · intro s _; simp
  · intro s _; simp [omitted]
  · intro s hs; exact erase_insert (mem_filter.mp hs).2
  · intro s hs; exact insert_erase (mem_filter.mp hs).2
  · intros; rfl

end Moving
end Arnold1983_4
