module
public import TraceCells
public import Mathlib.Data.Finset.Max
import Mathlib.Order.CountableDenseLinearOrder

/-! # Along a generic translate the cut regions alternate -/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Moving
open Finset
open scoped Classical

variable {n : ℕ} {m b : Fin n → ℝ} {i : Fin n} {s : Finset (Fin n)}

/-- Lines meeting line i. -/
def across (m : Fin n → ℝ) (i : Fin n) := univ.filter fun j => m j ≠ m i

/-- The labels below line i at the far left. -/
def before (m b : Fin n → ℝ) (i : Fin n) :=
  univ.filter fun j => m i < m j ∨ (m j = m i ∧ b j < b i)

def Regular (m b : Fin n → ℝ) (i : Fin n) : Prop :=
  (∀ j, j ≠ i → m j = m i → b j ≠ b i) ∧
  Set.InjOn (crossX m b i) (↑(across m i))

def prefixAt (a : Finset (Fin n)) (f : Fin n → ℝ) (t : Finset (Fin n)) : Prop :=
  t ⊆ a ∧ ∃ x : ℝ, ∀ j ∈ a, (j ∈ t → f j < x) ∧ (j ∉ t → x < f j)

private theorem prefix_unique {a t u : Finset (Fin n)} {f : Fin n → ℝ}
    (ht : prefixAt a f t) (hu : prefixAt a f u) (hc : t.card = u.card) : t = u := by
  obtain ⟨ht,x,hx⟩ := ht
  obtain ⟨hu,y,hy⟩ := hu
  rcases le_total x y with le|le
  · refine eq_of_subset_of_card_le (fun j hj => ?_) hc.ge
    by_contra hn
    exact ((hx j (ht hj)).1 hj).not_ge (le.trans ((hy j (ht hj)).2 hn).le)
  · symm
    refine eq_of_subset_of_card_le (fun j hj => ?_) hc.le
    by_contra hn
    exact ((hy j (hu hj)).1 hj).not_ge (le.trans ((hx j (hu hj)).2 hn).le)

private theorem prefix_exists {a : Finset (Fin n)} {f : Fin n → ℝ} (hinj : Set.InjOn f ↑a)
    (k : ℕ) (hk : k ≤ a.card) : ∃ t, prefixAt a f t ∧ t.card = k := by
  have H (r : ℕ) (hr : r ≤ a.card) :
      ∃ t ⊆ a, (∀ i ∈ t, ∀ j ∈ a \ t, f i < f j) ∧ t.card = r := by
    induction r with
    | zero => exact ⟨∅,by simp⟩
    | succ r ih =>
      obtain ⟨t,ht,hl,hc⟩ := ih (Nat.le_of_succ_le hr)
      obtain ⟨z,hz,hn⟩ := exists_mem_notMem_of_card_lt_card (show t.card < a.card by omega)
      obtain ⟨u,hu,hmin⟩ := (a \ t).exists_min_image f ⟨z,mem_sdiff.mpr ⟨hz,hn⟩⟩
      obtain ⟨hua,hut⟩ := mem_sdiff.mp hu
      refine ⟨insert u t,insert_subset hua ht,?_,by rw [card_insert_of_notMem hut,hc]⟩
      intro i hi j hj
      obtain ⟨hja,hjn⟩ := mem_sdiff.mp hj
      have hjt := mem_sdiff.mpr ⟨hja, fun h => hjn (mem_insert_of_mem h)⟩
      rcases mem_insert.mp hi with rfl|hi
      · exact lt_of_le_of_ne (hmin j hjt) fun e =>
          hjn (mem_insert.mpr (Or.inl (hinj hua hja e).symm))
      exact hl i hi j hjt
  obtain ⟨t,ht,hl,hc⟩ := H k hk
  obtain ⟨x,hx,hy⟩ := Order.exists_between_finsets (t.image f) ((a \ t).image f) (by
    intro y hy z hz
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hz
    exact hl i hi j hj)
  exact ⟨t,⟨ht,x,fun j hj => ⟨fun h => hx _ (mem_image_of_mem f h),
    fun h => hy _ (mem_image_of_mem f (mem_sdiff.mpr ⟨hj,h⟩))⟩⟩,hc⟩

private theorem reversed (m b : Fin n → ℝ) (i j : Fin n) :
    crossX m b j i = crossX m b i j := by
  unfold crossX
  rw [← neg_sub (b i), ← neg_sub (m j), neg_div_neg_eq]

private theorem sides (m b : Fin n → ℝ) (i j : Fin n)
    (hne : m j ≠ m i) (s : Finset (Fin n)) (x : ℝ) :
    ((j ∈ s → height m b j x < height m b i x) ∧
      (j ∉ s → height m b i x < height m b j x)) ↔
    ((j ∈ symmDiff (before m b i) s → crossX m b i j < x) ∧
      (j ∉ symmDiff (before m b i) s → x < crossX m b i j)) := by
  rcases hne.lt_or_gt with h|h
  · rw [← cross_lt h, ← lt_cross h,reversed m b i j]
    simp [mem_symmDiff,before,h.not_gt,h.ne]
  · rw [← lt_cross h, ← cross_lt h]
    simp [mem_symmDiff,before,h,and_comm]

theorem cut_prefix (hr : Regular m b i) :
    Cut m b i s ↔ prefixAt (across m i) (crossX m b i) (symmDiff (before m b i) s) := by
  constructor
  · rintro ⟨hi,x,hx⟩
    refine ⟨?_,x,fun j hj => ?_⟩
    · intro j hj
      simp only [across,mem_filter,mem_univ,true_and]
      intro e
      by_cases h : j = i
      · subst j
        simp [mem_symmDiff,before,hi] at hj
      have hs := hx j h
      simp only [height,e,add_lt_add_iff_left] at hs
      simp only [mem_symmDiff,before,mem_filter,mem_univ,e,lt_self_iff_false,
        true_and,false_or] at hj
      rcases hj with ⟨h1,h2⟩|⟨h1,h2⟩
      · exact h1.not_ge (hs.2 h2).le
      · exact h2 (hs.1 h1)
    · have hne : m j ≠ m i := (mem_filter.mp hj).2
      exact (sides m b i j hne s x).mp (hx j (fun h => hne (congrArg m h)))
  · rintro ⟨sub,x,hx⟩
    have agree (j) (h : m j = m i) : j ∈ s ↔ b j < b i := by
      have nh : j ∉ symmDiff (before m b i) s :=
        fun hj => (mem_filter.mp (sub hj)).2 h
      simp only [mem_symmDiff,before,mem_filter,mem_univ,h,lt_self_iff_false,
        true_and,false_or] at nh
      exact ⟨fun h1 => Classical.byContradiction fun h2 => nh (Or.inr ⟨h1,h2⟩),
        fun h1 => Classical.byContradiction fun h2 => nh (Or.inl ⟨h1,h2⟩)⟩
    refine ⟨fun h => lt_irrefl _ ((agree i rfl).mp h),x,?_⟩
    intro j hj
    by_cases h : m j = m i
    · simp only [height,h,add_lt_add_iff_left]
      exact ⟨(agree j h).mp,fun hn => lt_of_le_of_ne (le_of_not_gt (mt (agree j h).mpr hn))
        (hr.1 j hj h).symm⟩
    exact (sides m b i j h s x).mpr (hx j (mem_filter.mpr ⟨mem_univ _,h⟩))

theorem weight_symm (u v : Finset (Fin n)) :
    weight (symmDiff u v) = weight u * weight v := by
  have hd : Disjoint (u \ v) (v \ u) := disjoint_left.mpr fun _ h j =>
    (mem_sdiff.mp h).2 (mem_sdiff.mp j).1
  unfold weight
  rw [symmDiff_def, card_union_of_disjoint hd, ← pow_add,
    ← card_sdiff_add_card_inter u v, ← card_sdiff_add_card_inter v u, inter_comm v u,
    show (u \ v).card + (u ∩ v).card + ((v \ u).card + (u ∩ v).card) =
      (u \ v).card + (v \ u).card + 2*(u ∩ v).card by omega, pow_add _ _ (2*(u ∩ v).card), pow_mul]
  simp

/-- Count the signs on the consecutive intervals of a transversal.
Only the starting sign and the number of nonparallel lines matter. -/
theorem trace_sum (hr : Regular m b i) :
    (∑ s ∈ omitted i, both m b i s) =
      ∑ k ∈ range ((across m i).card + 1), weight (before m b i) * (-1 : ℤ)^k := by
  unfold both
  rw [← sum_filter]
  let f := fun s => symmDiff (before m b i) s
  refine sum_bij (fun s _ => (f s).card) ?_ ?_ ?_ ?_
  · intro s hs
    have h := (cut_prefix hr).mp (mem_filter.mp hs).2
    exact mem_range.mpr (Nat.lt_succ_of_le (card_le_card h.1))
  · intro s hs t ht he
    have e := prefix_unique ((cut_prefix hr).mp (mem_filter.mp hs).2)
      ((cut_prefix hr).mp (mem_filter.mp ht).2) he
    simpa [f] using congrArg f e
  · intro k hk
    obtain ⟨t,hp,hc⟩ := prefix_exists hr.2 k (Nat.le_of_lt_succ (mem_range.mp hk))
    have eq : f (f t) = t := symmDiff_symmDiff_cancel_left _ _
    have hcut : Cut m b i (f t) := (cut_prefix hr).mpr (by change prefixAt _ _ (f (f t)); rwa [eq])
    exact ⟨f t,mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _,hcut.1⟩,hcut⟩,congrArg card eq |>.trans hc⟩
  · intro s _
    change weight s = weight (before m b i) * weight (f s)
    rw [← weight_symm]
    exact congrArg weight (symmDiff_symmDiff_cancel_left _ _).symm

end Arnold1983_4.Moving
