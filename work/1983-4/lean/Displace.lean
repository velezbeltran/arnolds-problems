module
public import TraceCount
public import Mathlib.Tactic.FunProp

/-! # Two small parallel translations have average excess equal to the original -/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Moving
open Finset Filter Topology
open scoped Classical

variable {n : ℕ} {m b a d : Fin n → ℝ} {i : Fin n} {s : Finset (Fin n)}

structure SmallMove (m b : Fin n → ℝ) (i : Fin n) (a : Fin n → ℝ) : Prop where
  fixed : ∀ j, j ≠ i → a j = b j
  keep : ∀ s, Realized m b s → Realized m a s
  initial : before m a i = before m b i
  reg : Regular m a i

theorem SmallMove.frozen_eq (h : SmallMove m b i a) : frozen m a i s = frozen m b i s := by
  ext p
  change (∀ j, j ≠ i → _) ↔ (∀ j, j ≠ i → _)
  exact forall_congr' fun j => forall_congr' fun hj => by simp only [height,h.fixed j hj]

theorem SmallMove.no_new_below (h : SmallMove m b i a) (le : a i ≤ b i) (hi : i ∉ s) :
    Realized m a s ↔ Realized m b s := by
  refine ⟨?_,h.keep s⟩
  intro hr
  obtain ⟨p,hp,hs⟩ := avoid_low hr hi
  rw [h.frozen_eq] at hp
  exact low_of_frozen hi hp (hs.le.trans (add_le_add_right le _))

theorem SmallMove.no_new_above (h : SmallMove m b i a) (le : b i ≤ a i) :
    Realized m a (insert i s) ↔ Realized m b (insert i s) := by
  refine ⟨?_,h.keep _⟩
  intro hr
  obtain ⟨p,hp,hs⟩ := avoid_high hr
  rw [h.frozen_eq] at hp
  exact high_of_frozen hp ((add_le_add_right le _).trans hs.le)

private theorem old_choice (hi : i ∉ s) (hs : (frozen m b i s).Nonempty) :
    Realized m b s ∨ Realized m b (insert i s) := by
  obtain ⟨p,hp⟩ := hs
  rcases le_total p.2 (height m b i p.1) with h|h
  · exact .inl (low_of_frozen hi hp h)
  · exact .inr (high_of_frozen hp h)

private theorem local_average (up : SmallMove m b i a) (down : SmallMove m b i d)
    (ha : b i ≤ a i) (hd : d i ≤ b i) (hi : i ∉ s) :
    (value m a s + value m a (insert i s)) + (value m d s + value m d (insert i s)) =
      2 * (value m b s + value m b (insert i s)) + both m a i s - both m d i s := by
  have hw : weight (insert i s) = -weight s := by
    rw [weight,card_insert_of_notMem hi,pow_succ,weight,mul_neg_one]
  have hup := up.no_new_above (s := s) ha
  have hdn := down.no_new_below hd hi
  have ho : Realized m a s → Realized m b s ∨ Realized m b (insert i s) := by
    intro r
    obtain ⟨p,hp,_⟩ := avoid_low r hi
    rw [up.frozen_eq] at hp
    exact old_choice hi ⟨p,hp⟩
  have hl : Realized m d (insert i s) → Realized m b s ∨ Realized m b (insert i s) := by
    intro r
    obtain ⟨p,hp,_⟩ := avoid_high r
    rw [down.frozen_eq] at hp
    exact old_choice hi ⟨p,hp⟩
  have hu := up.keep s
  have hn := down.keep (insert i s)
  simp only [value,both,cut_iff hi,hup,hdn,hw]
  by_cases h : Realized m b s
  · by_cases g : Realized m b (insert i s)
    · simp [h,g,hu h,hn g]
    · simp only [h,hu h,g,true_and,and_false, ite_true,ite_false]
      split <;> omega
  · by_cases g : Realized m b (insert i s)
    · simp only [h,g,hn g,and_true,ite_true,ite_false]
      split <;> omega
    · have no := fun (e : Realized m b s ∨ Realized m b (insert i s)) => e.elim h g
      simp [h,g,mt ho no,mt hl no]

theorem average (up : SmallMove m b i a) (down : SmallMove m b i d)
    (ha : b i ≤ a i) (hd : d i ≤ b i) :
    excess m a + excess m d = 2 * excess m b := by
  rw [decompose m a i,decompose m d i,decompose m b i,← sum_add_distrib]
  trans ∑ s ∈ omitted i,
    (2 * (value m b s + value m b (insert i s)) + both m a i s - both m d i s)
  · exact sum_congr rfl fun _ hs => local_average up down ha hd (mem_filter.mp hs).2
  rw [sum_sub_distrib,sum_add_distrib,← mul_sum,trace_sum up.reg,trace_sum down.reg,
    up.initial,down.initial,add_sub_cancel_right]

end Arnold1983_4.Moving
