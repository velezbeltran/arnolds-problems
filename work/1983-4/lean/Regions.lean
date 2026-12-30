module
public import SweepDefs
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Data.Set.Card
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination

/-!
# Actual checkerboard regions

The sign cells are exactly the connected components of the complement.
Crossing an open edge changes the parity of the number of lines below
the point. This identifies counts of realized sign patterns with counts
of regions of the two colors, even for unbounded cells and parallel lines.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4

variable {n : ℕ} (m b : Fin n → ℝ)

abbrev Plane := ℝ × ℝ

/-- The complement of the graphs of the affine functions. -/
def offLines : Set Plane := {p | ∀ i, height m b i p.1 ≠ p.2}

/-- Labels of lines strictly below the point. -/
def below (p : Plane) : Finset (Fin n) :=
  Finset.univ.filter fun i => height m b i p.1 < p.2

def cell (s : Finset (Fin n)) : Set Plane :=
  {p | (∀ i ∈ s, height m b i p.1 < p.2) ∧ (∀ j ∉ s, p.2 < height m b j p.1)}

abbrev regionAt (p : Plane) := connectedComponentIn (offLines m b) p

/-- All connected components of the complement that have a point
where the number of lines below satisfies the given predicate. -/
def regions (P : ℕ → Prop) : Set (Set Plane) :=
  {R | ∃ p ∈ offLines m b, R = regionAt m b p ∧ P (below m b p).card}

/-- Distinct regions touching at a point of just one line. -/
def neighbors (p q : Plane) : Prop :=
  p ∈ offLines m b ∧ q ∈ offLines m b ∧ regionAt m b p ≠ regionAt m b q ∧
    ∃ z ∈ closure (regionAt m b p) ∩ closure (regionAt m b q),
      ∃! i, height m b i z.1 = z.2

def color (p : Plane) : ℕ := (below m b p).card % 2

variable {m b} {p q : Plane} {s : Finset (Fin n)}

@[simp] theorem mem_below {i : Fin n} :
    i ∈ below m b p ↔ height m b i p.1 < p.2 := by simp [below]

theorem mem_cell_iff : p ∈ cell m b s ↔ p ∈ offLines m b ∧ below m b p = s := by
  constructor
  · rintro ⟨h, g⟩
    refine ⟨fun i => ?_, Finset.ext fun i => ?_⟩
    · by_cases hi : i ∈ s
      · exact (h i hi).ne
      · exact (g i hi).ne'
    · rw [mem_below]
      exact ⟨fun hi => Classical.byContradiction fun hn => (g i hn).not_ge hi.le, h i⟩
  · rintro ⟨hp,rfl⟩
    exact ⟨fun _ hi => mem_below.mp hi, fun i hi =>
      lt_of_le_of_ne (le_of_not_gt (mt mem_below.mpr hi)) (hp i).symm⟩

theorem cell_nonempty : (cell m b s).Nonempty ↔ Realized m b s := by
  exact ⟨fun ⟨p,h⟩ => ⟨p.1,p.2,h⟩, fun ⟨x,y,h⟩ => ⟨(x,y),h⟩⟩

theorem mix_lt {x y z w a c : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) (hs : a + c = 1)
    (hx : x < y) (hz : z < w) : a*x + c*z < a*y + c*w := by
  rcases ha.eq_or_lt with h|h
  · have he : c = 1 := by linarith
    simpa [← h, he] using hz
  · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hx h) (mul_le_mul_of_nonneg_left hz.le hc)

theorem cell_convex (m b : Fin n → ℝ) (s : Finset (Fin n)) : Convex ℝ (cell m b s) := by
  intro p hp q hq a c ha hc hs
  have h (i : Fin n) : height m b i (a • p + c • q).1 =
      a * height m b i p.1 + c * height m b i q.1 := by
    change m i * (a * p.1 + c * q.1) + b i = a * (m i*p.1 + b i) + c * (m i*q.1 + b i)
    linear_combination -(b i)*hs
  constructor
  · intro i hi
    rw [h]
    exact mix_lt ha hc hs (hp.1 i hi) (hq.1 i hi)
  · intro i hi
    rw [h]
    exact mix_lt ha hc hs (hp.2 i hi) (hq.2 i hi)

private theorem cont_height (m b : Fin n → ℝ) (i : Fin n) :
    Continuous fun p : Plane => height m b i p.1 :=
  (continuous_const.mul continuous_fst).add continuous_const

theorem regionAt_eq_cell (hp : p ∈ offLines m b) :
    regionAt m b p = cell m b (below m b p) := by
  have inside := mem_connectedComponentIn hp
  apply Set.Subset.antisymm
  · intro q hq
    apply mem_cell_iff.mpr
    refine ⟨connectedComponentIn_subset _ _ hq, Finset.ext fun i => ?_⟩
    rw [mem_below, mem_below]
    have prevent : ∀ u ∈ regionAt m b p, ∀ v ∈ regionAt m b p,
        height m b i u.1 < u.2 → height m b i v.1 < v.2 := by
      intro u hu v hv lt
      by_contra notlt
      obtain ⟨z,hz,he⟩ := isPreconnected_connectedComponentIn.intermediate_value₂ hu hv
        (cont_height m b i).continuousOn continuous_snd.continuousOn lt.le (le_of_not_gt notlt)
      exact connectedComponentIn_subset (offLines m b) p hz i he
    exact ⟨prevent q hq p inside, prevent p inside q hq⟩
  · exact (cell_convex m b _).isPreconnected.subset_connectedComponentIn
      (mem_cell_iff.mpr ⟨hp,rfl⟩) (fun _ h => (mem_cell_iff.mp h).1)

theorem same_color (hp : p ∈ offLines m b) (hq : q ∈ regionAt m b p) :
    color m b q = color m b p := by
  rw [regionAt_eq_cell hp] at hq
  unfold color
  rw [(mem_cell_iff.mp hq).2]

theorem closure_side (hp : p ∈ offLines m b) {z : Plane}
    (hz : z ∈ closure (regionAt m b p)) {j : Fin n} (hj : height m b j z.1 ≠ z.2) :
    j ∈ below m b p ↔ height m b j z.1 < z.2 := by
  rw [regionAt_eq_cell hp] at hz
  constructor
  · intro h
    exact lt_of_le_of_ne (closure_minimal (s := cell m b (below m b p))
      (fun _ hx => (hx.1 j h).le) (isClosed_le (cont_height m b j) continuous_snd) hz) hj
  · intro h
    by_contra hn
    exact h.not_ge (closure_minimal (s := cell m b (below m b p))
      (fun _ hx => (hx.2 j hn).le) (isClosed_le continuous_snd (cont_height m b j)) hz)

private theorem parity_erase {s t : Finset (Fin n)} {i : Fin n} (hne : s ≠ t)
    (he : s.erase i = t.erase i) : s.card % 2 ≠ t.card % 2 := by
  have hc := congrArg Finset.card he
  by_cases hs : i ∈ s <;> by_cases ht : i ∈ t
  · apply False.elim (hne _)
    simpa [Finset.insert_erase hs, Finset.insert_erase ht] using
      congrArg (insert i) he
  · rw [Finset.card_erase_of_mem hs, Finset.erase_eq_of_notMem ht] at hc
    have := Finset.card_pos.mpr ⟨i,hs⟩
    omega
  · rw [Finset.card_erase_of_mem ht, Finset.erase_eq_of_notMem hs] at hc
    have := Finset.card_pos.mpr ⟨i,ht⟩
    omega
  · exact False.elim (hne (by simpa [hs,ht] using he))

/-- Distinct components meeting along an open edge have different colors. -/
theorem neighbors_color (h : neighbors m b p q) : color m b p ≠ color m b q := by
  obtain ⟨hp,hq,hne,z,⟨hzp,hzq⟩,i,_,hu⟩ := h
  rw [regionAt_eq_cell hp, regionAt_eq_cell hq] at hne
  apply parity_erase (i := i) (fun he => hne (congrArg (cell m b) he))
  ext j
  by_cases hj : j = i
  · simp [hj]
  · have hs : height m b j z.1 ≠ z.2 := fun e => hj (hu j e)
    simp only [Finset.mem_erase, closure_side hp hzp hs, closure_side hq hzq hs]

open scoped Classical in
theorem count_regions (m b : Fin n → ℝ) (P : ℕ → Prop) [DecidablePred P] :
    (regions m b P).ncard =
      (Finset.univ.filter fun s => Realized m b s ∧ P s.card).card := by
  let U := Finset.univ.filter fun s => Realized m b s ∧ P s.card
  have mem (s) : s ∈ U ↔ Realized m b s ∧ P s.card := by simp [U]
  have e : regions m b P = cell m b '' (↑U : Set (Finset (Fin n))) := by
    ext R
    constructor
    · rintro ⟨p,hp,rfl,h⟩
      exact ⟨below m b p,(mem _).mpr ⟨cell_nonempty.mp ⟨p,mem_cell_iff.mpr ⟨hp,rfl⟩⟩,h⟩,
        (regionAt_eq_cell hp).symm⟩
    · rintro ⟨s,hs,rfl⟩
      obtain ⟨hr,hc⟩ := (mem s).mp hs
      obtain ⟨p,hp⟩ := cell_nonempty.mpr hr
      obtain ⟨ho,rfl⟩ := mem_cell_iff.mp hp
      exact ⟨p,ho,(regionAt_eq_cell ho).symm,hc⟩
  have inj : Set.InjOn (cell m b) ↑U := by
    intro s hs t _ h
    obtain ⟨p,hp⟩ := cell_nonempty.mpr ((mem s).mp hs).1
    exact (mem_cell_iff.mp hp).2.symm.trans (mem_cell_iff.mp (h ▸ hp : p ∈ cell m b t)).2
  rw [e, inj.ncard_image, Set.ncard_coe_finset]

end Arnold1983_4
