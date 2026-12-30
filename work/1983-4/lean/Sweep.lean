module
public import SweepDefs
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Card
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Tactic.Linarith

/-!
# Counting regions by the vertical sweep

At a generic abscissa far to the left there is exactly one sign pattern
of each possible rank. Every other pattern starts at a crossing. The
proof identifies the left endpoint of its range of abscissas from a
finite maximum, without any assumption on the relative abscissas of
different crossings.
-/

@[expose] public section
noncomputable section

namespace Arnold1983_4

open Finset

variable {n : ℕ} {m b : Fin n → ℝ} {i j : Fin n} {x : ℝ} {s : Finset (Fin n)}

theorem cross_lt (hm : m i < m j) :
    crossX m b i j < x ↔ height m b i x < height m b j x := by
  unfold crossX height
  rw [div_lt_iff₀ (sub_pos.mpr hm)]
  constructor <;> intro h <;> linarith

theorem lt_cross (hm : m i < m j) :
    x < crossX m b i j ↔ height m b j x < height m b i x := by
  unfold crossX height
  rw [lt_div_iff₀ (sub_pos.mpr hm)]
  constructor <;> intro h <;> linarith

theorem cross_le (hm : m i < m j) :
    crossX m b i j ≤ x ↔ height m b i x ≤ height m b j x := by
  rw [← not_lt, lt_cross hm, not_lt]

theorem cross_eq (hm : m i < m j) :
    height m b i (crossX m b i j) = height m b j (crossX m b i j) :=
  le_antisymm ((cross_le hm).mp le_rfl) (not_lt.mp fun h => lt_irrefl _ ((cross_lt hm).mpr h))

private def Gap (m b : Fin n → ℝ) (s : Finset (Fin n)) (x : ℝ) : Prop :=
  ∀ i ∈ s, ∀ j ∉ s, height m b i x < height m b j x

private theorem gap_of_realized (h : Realized m b s) : ∃ x, Gap m b s x := by
  obtain ⟨x, y, hlo, hhi⟩ := h
  exact ⟨x, fun i hi j hj => (hlo i hi).trans (hhi j hj)⟩

private theorem realized_of_gap (h : Gap m b s x) : Realized m b s := by
  let f := fun i => height m b i x
  obtain ⟨y, hlo, hhi⟩ := Order.exists_between_finsets (s.image f) (sᶜ.image f) (by
    intro u hu v hv
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hu
    obtain ⟨j, hj, rfl⟩ := mem_image.mp hv
    exact h i hi j (mem_compl.mp hj))
  exact ⟨x, y, fun i hi => hlo _ (mem_image_of_mem f hi),
    fun j hj => hhi _ (mem_image_of_mem f (mem_compl.mpr hj))⟩

/-! ## Patterns present before every crossing -/

private def Initial (m : Fin n → ℝ) (s : Finset (Fin n)) : Prop :=
  ∀ i ∈ s, ∀ j ∉ s, m j ≤ m i

private theorem before_all (m b : Fin n → ℝ) :
    ∃ x : ℝ, ∀ i j, x < crossX m b i j := by
  let f := fun p : Fin n × Fin n => crossX m b p.1 p.2
  obtain ⟨x, _, hx⟩ := Order.exists_between_finsets ∅ (univ.image f) (by simp)
  exact ⟨x, fun i j => hx _ (mem_image_of_mem f (mem_univ (i, j)))⟩

private theorem initial_gap (h : Realized m b s) (hi : Initial m s)
    (hx : ∀ i j, x < crossX m b i j) : Gap m b s x := by
  obtain ⟨z, hz⟩ := gap_of_realized h
  intro i his j hjs
  rcases (hi i his j hjs).lt_or_eq with hlt | he
  · exact (lt_cross hlt).mp (hx j i)
  · have h' := hz i his j hjs
    unfold height at h' ⊢
    rw [he] at h' ⊢
    linarith

private theorem initial_of_gap (h : Gap m b s x)
    (hx : ∀ i j, x < crossX m b i j) : Initial m s := by
  intro i hi j hj
  exact not_lt.mp fun hij => (hx i j).not_ge ((cross_lt hij).mpr (h i hi j hj)).le

private theorem distinct_heights (hd : ∀ i j, m i = m j → b i = b j → i = j)
    (hx : ∀ i j, x < crossX m b i j) :
    Function.Injective (fun i => height m b i x) := by
  intro i j he
  rcases lt_trichotomy (m i) (m j) with h | h | h
  · exact (((lt_cross h).mp (hx i j)).ne he.symm).elim
  · apply hd _ _ h
    change height m b i x = height m b j x at he
    unfold height at he
    rwa [h, add_right_inj] at he
  · exact (((lt_cross h).mp (hx j i)).ne he).elim

private theorem gap_unique {t : Finset (Fin n)}
    (hs : Gap m b s x) (ht : Gap m b t x) (hc : s.card = t.card) : s = t := by
  refine eq_of_subset_of_card_le ?_ hc.ge
  intro i hi
  by_contra hni
  have hnt : ¬t ⊆ s := fun hts => hni ((eq_of_subset_of_card_le hts hc.le).symm ▸ hi)
  obtain ⟨j, hj, hnj⟩ := Finset.not_subset.mp hnt
  exact (hs i hi j hnj).not_ge (ht j hj i hni).le

private theorem gap_exists
    (hinj : Function.Injective (fun i => height m b i x)) (k : ℕ) (hk : k ≤ n) :
    ∃ s, Gap m b s x ∧ s.card = k := by
  induction k with
  | zero =>
    exact ⟨∅, by simp [Gap], card_empty⟩
  | succ k ih =>
    obtain ⟨s, hgap, hcard⟩ := ih (Nat.le_of_succ_le hk)
    have hlt : s.card < (univ : Finset (Fin n)).card := by
      rw [hcard, card_fin]
      exact hk
    obtain ⟨a, _, ha⟩ := exists_mem_notMem_of_card_lt_card hlt
    obtain ⟨i, hi, hmin⟩ := sᶜ.exists_min_image (fun i => height m b i x)
      ⟨a, mem_compl.mpr ha⟩
    refine ⟨insert i s, ?_, by rw [card_insert_of_notMem (mem_compl.mp hi), hcard]⟩
    intro u hu j hj
    have hjs : j ∉ s := fun h => hj (mem_insert.mpr (.inr h))
    rcases mem_insert.mp hu with rfl | hus
    · exact lt_of_le_of_ne (hmin j (mem_compl.mpr hjs)) fun he =>
        hj (mem_insert.mpr (.inl (hinj he).symm))
    · exact hgap u hus j hjs

/-! ## Patterns that start at a crossing -/

private def Start (m b : Fin n → ℝ) (s : Finset (Fin n)) (i j : Fin n) : Prop :=
  m i < m j ∧ i ∈ s ∧ j ∉ s ∧
    ∀ k ∈ s, ∀ l ∉ s, height m b k (crossX m b i j) ≤ height m b l (crossX m b i j)

private theorem Start.not_initial (hs : Start m b s i j) : ¬Initial m s :=
  fun h => hs.1.not_ge (h i hs.2.1 j hs.2.2.1)

private theorem exists_start (h : Realized m b s) (hn : ¬ Initial m s) :
    ∃ i j, Start m b s i j := by
  -- The possible lower bounds on x are precisely the oriented pairs in ps.
  let ps := univ.filter fun p : Fin n × Fin n =>
    p.1 ∈ s ∧ p.2 ∉ s ∧ m p.1 < m p.2
  have hp : ps.Nonempty := by
    by_contra hnone
    apply hn
    intro i hi j hj
    exact not_lt.mp fun hlt =>
      hnone ⟨(i, j), mem_filter.mpr ⟨mem_univ _, hi, hj, hlt⟩⟩
  obtain ⟨⟨i, j⟩, hmem, hmax⟩ :=
    ps.exists_max_image (fun p => crossX m b p.1 p.2) hp
  obtain ⟨_, hi, hj, hm⟩ := mem_filter.mp hmem
  obtain ⟨x, hx⟩ := gap_of_realized h
  have hx' : crossX m b i j < x := (cross_lt hm).mpr (hx i hi j hj)
  refine ⟨i, j, hm, hi, hj, ?_⟩
  intro k hk l hl
  rcases lt_or_ge (m k) (m l) with hkl | hlk
  · exact (cross_le hkl).mp (hmax (k, l) (mem_filter.mpr ⟨mem_univ _, hk, hl, hkl⟩))
  · have h' := hx k hk l hl
    have hmul := mul_nonneg (sub_nonneg.mpr hlk) (sub_nonneg.mpr hx'.le)
    unfold height at h' ⊢
    linarith

/-- Just after the crossing, the less steep of its two lines belongs to the new pattern. -/
private def incoming (m b : Fin n → ℝ) (i j : Fin n) : Finset (Fin n) :=
  insert i (univ.filter fun k =>
    height m b k (crossX m b i j) < height m b i (crossX m b i j))

private theorem incoming_card (m b : Fin n → ℝ) (i j : Fin n) :
    (incoming m b i j).card = rank m b i j := by
  unfold incoming rank
  exact card_insert_of_notMem (by simp)

private theorem mem_incoming {k : Fin n} :
    k ∈ incoming m b i j ↔
      k = i ∨ height m b k (crossX m b i j) < height m b i (crossX m b i j) := by
  simp [incoming]

private theorem incoming_start (b : Fin n → ℝ) (hm : m i < m j) :
    Start m b (incoming m b i j) i j := by
  refine ⟨hm, mem_insert_self _ _, ?_, ?_⟩
  · intro hj
    rcases mem_incoming.mp hj with he | hlt
    · exact hm.ne (congrArg m he.symm)
    · exact hlt.ne (cross_eq hm).symm
  · intro k hk l hl
    have h₂ : height m b i (crossX m b i j) ≤ height m b l (crossX m b i j) :=
      not_lt.mp fun h => hl (mem_incoming.mpr (.inr h))
    rcases mem_incoming.mp hk with rfl | hlt
    · exact h₂
    · exact hlt.le.trans h₂

private def NoTriple (m b : Fin n → ℝ) : Prop :=
  ∀ i j k, m i < m j → height m b k (crossX m b i j) = height m b i (crossX m b i j) →
    k = i ∨ k = j

private theorem Start.tie (hs : Start m b s i j) (ht : NoTriple m b)
    {k l : Fin n} (hk : k ∈ s) (hl : l ∉ s)
    (he : height m b k (crossX m b i j) = height m b l (crossX m b i j)) :
    k = i ∧ l = j := by
  obtain ⟨hm, hi, hj, hgap⟩ := hs
  have hek : height m b k (crossX m b i j) = height m b i (crossX m b i j) :=
    le_antisymm ((hgap k hk j hj).trans (cross_eq hm).ge) ((hgap i hi l hl).trans he.ge)
  exact ⟨(ht i j k hm hek).resolve_right (fun hkj => hj (hkj ▸ hk)),
    (ht i j l hm (he.symm.trans hek)).resolve_left (fun hli => hl (hli.symm ▸ hi))⟩

private theorem Start.eq_incoming (hs : Start m b s i j) (ht : NoTriple m b) :
    s = incoming m b i j := by
  apply Finset.ext
  intro k
  rw [mem_incoming]
  constructor
  · intro hk
    have hle := (hs.2.2.2 k hk j hs.2.2.1).trans (cross_eq hs.1).ge
    rcases hle.lt_or_eq with hlt | he
    · exact .inr hlt
    · exact .inl (hs.tie ht hk hs.2.2.1 (he.trans (cross_eq hs.1))).1
  · rintro (rfl | hlt)
    · exact hs.2.1
    · exact by_contra fun hk => hlt.not_ge (hs.2.2.2 i hs.2.1 k hk)

private theorem Start.unique (hs : Start m b s i j) (ht : NoTriple m b)
    {k l : Fin n} (hs' : Start m b s k l) : k = i ∧ l = j := by
  have he : crossX m b i j = crossX m b k l := le_antisymm
    ((cross_le hs.1).mpr (hs'.2.2.2 i hs.2.1 j hs.2.2.1))
    ((cross_le hs'.1).mpr (hs.2.2.2 k hs'.2.1 l hs'.2.2.1))
  apply hs.tie ht hs'.2.1 hs'.2.2.1
  rw [he]
  exact cross_eq hs'.1

private theorem right_sample (m b : Fin n → ℝ) (x₀ : ℝ) :
    ∃ x : ℝ, x₀ < x ∧ ∀ i j, x₀ < crossX m b i j → x < crossX m b i j := by
  let f := fun p : Fin n × Fin n => crossX m b p.1 p.2
  let ps := univ.filter (fun p => x₀ < f p)
  obtain ⟨x, hlo, hhi⟩ := Order.exists_between_finsets {x₀} (ps.image f) (by
    intro u hu v hv
    obtain rfl := mem_singleton.mp hu
    obtain ⟨p, hp, rfl⟩ := mem_image.mp hv
    exact (mem_filter.mp hp).2)
  exact ⟨x, hlo _ (mem_singleton_self _), fun i j hij =>
    hhi _ (mem_image_of_mem f (show (i, j) ∈ ps from mem_filter.mpr ⟨mem_univ _, hij⟩))⟩

private theorem Start.realized (hs : Start m b s i j) (ht : NoTriple m b) :
    Realized m b s := by
  obtain ⟨x, hx, hx'⟩ := right_sample m b (crossX m b i j)
  refine realized_of_gap (x := x) ?_
  intro k hk l hl
  rcases (hs.2.2.2 k hk l hl).lt_or_eq with hlt | he
  · rcases lt_trichotomy (m k) (m l) with hm | hm | hm
    · exact (cross_lt hm).mp (((cross_lt hm).mpr hlt).trans hx)
    · unfold height at hlt ⊢
      rw [hm] at hlt ⊢
      linarith
    · exact (lt_cross hm).mp (hx' l k ((lt_cross hm).mpr hlt))
  · obtain ⟨rfl, rfl⟩ := hs.tie ht hk hl he
    exact (cross_lt hs.1).mp hx

/-! ## The two bijections -/

open scoped Classical

private theorem initial_count (m b : Fin n → ℝ)
    (hd : ∀ i j, m i = m j → b i = b j → i = j)
    (P : ℕ → Prop) [DecidablePred P] :
    ((univ.filter fun s => Realized m b s ∧ P s.card).filter (Initial m)).card =
      ((range (n + 1)).filter P).card := by
  obtain ⟨x, hx⟩ := before_all m b
  refine card_bij (fun s _ => s.card) ?_ ?_ ?_
  · intro s hs
    obtain ⟨_, _, hp⟩ := mem_filter.mp (mem_filter.mp hs).1
    exact mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (by
      simpa using s.card_le_univ)), hp⟩
  · intro s hs t ht he
    obtain ⟨hsr, hsi⟩ := mem_filter.mp hs
    obtain ⟨htr, hti⟩ := mem_filter.mp ht
    exact gap_unique (initial_gap (mem_filter.mp hsr).2.1 hsi hx)
      (initial_gap (mem_filter.mp htr).2.1 hti hx) he
  · intro k hk
    obtain ⟨hr, hp⟩ := mem_filter.mp hk
    obtain ⟨s, hgap, hc⟩ :=
      gap_exists (distinct_heights hd hx) k (Nat.le_of_lt_succ (mem_range.mp hr))
    refine ⟨s, mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _, realized_of_gap hgap, ?_⟩,
      initial_of_gap hgap hx⟩, hc⟩
    rwa [hc]

private theorem crossing_count (m b : Fin n → ℝ)
    (ht : NoTriple m b) (P : ℕ → Prop) [DecidablePred P] :
    ((univ.filter fun s => Realized m b s ∧ P s.card).filter (fun s => ¬Initial m s)).card =
      (univ.filter fun p : Fin n × Fin n => m p.1 < m p.2 ∧ P (rank m b p.1 p.2)).card := by
  symm
  refine card_bij (fun p _ => incoming m b p.1 p.2) ?_ ?_ ?_
  · intro p hp
    obtain ⟨_, hm, hr⟩ := mem_filter.mp hp
    have hs := incoming_start b hm
    exact mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _, hs.realized ht,
      (incoming_card m b p.1 p.2).symm ▸ hr⟩, hs.not_initial⟩
  · intro p hp q hq he
    have hs := incoming_start b (mem_filter.mp hp).2.1
    have hs' := incoming_start b (mem_filter.mp hq).2.1
    change incoming m b p.1 p.2 = incoming m b q.1 q.2 at he
    rw [he] at hs
    obtain ⟨he₁, he₂⟩ := hs'.unique ht hs
    exact Prod.ext he₁ he₂
  · intro s hs
    obtain ⟨hs', hn⟩ := mem_filter.mp hs
    obtain ⟨_, hreal, hp⟩ := mem_filter.mp hs'
    obtain ⟨i, j, h⟩ := exists_start hreal hn
    have he := h.eq_incoming ht
    refine ⟨(i, j), mem_filter.mpr ⟨mem_univ _, h.1, ?_⟩, he.symm⟩
    rwa [he, incoming_card] at hp

/-- For any predicate on the number of lines below a point, count the realized
sign patterns satisfying it. There is one initial pattern per rank and one new
pattern per nonparallel pair. The smaller slope is listed first in that pair.
Triple points are excluded but simultaneous crossings at different heights
and arbitrary parallel families are allowed. -/
theorem sweep_count (m b : Fin n → ℝ)
    (hd : ∀ i j, m i = m j → b i = b j → i = j)
    (ht : ∀ i j k, m i < m j →
      height m b k (crossX m b i j) = height m b i (crossX m b i j) → k = i ∨ k = j)
    (P : ℕ → Prop) [DecidablePred P] :
    (univ.filter fun s => Realized m b s ∧ P s.card).card =
      ((range (n + 1)).filter P).card +
      (univ.filter fun p : Fin n × Fin n => m p.1 < m p.2 ∧ P (rank m b p.1 p.2)).card := by
  rw [← initial_count m b hd P, ← crossing_count m b ht P]
  exact (card_filter_add_card_filter_not (Initial m)).symm

end Arnold1983_4
