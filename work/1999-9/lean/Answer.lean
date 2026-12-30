module
public import Domains
public import Family

/-!
# Arnold 1999-9. The proposed concentration fails in every dimension n ≥ 3

The deterministic bound requires only a sufficiently large least generator.
For uniform sampling we allow bounded regions in the positive orthant with
nonempty interior, including all the Jordan domains of the manuscript.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Filter Topology MeasureTheory
variable {n : ℕ}

/-- A fixed gap above 1/n for every sufficiently large primitive tuple. -/
theorem deterministic_gap (hn : 3 ≤ n) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ M : ℕ, ∀ b : Vec n, Valid b → (∀ i, M ≤ b i) →
      0 < conductor b ∧ 1/(n:ℝ) + δ ≤ fraction b ∧ fraction b ≤ 1/2 := by
  cases n with
  | zero => omega
  | succ d =>
    have hd : 2 ≤ d := by omega
    refine ⟨gap d,gap_pos hd,threshold d,?_⟩
    intro b hb hm
    refine ⟨positive_conductor hb (fun i => le_trans (by unfold threshold; omega) (hm i)),?_⟩
    simpa using uniform_gap hd hb hm

/-- A single positive radius works for all the allowed sampling regions.
Even the probability of the *closed* neighborhood tends to zero. -/
theorem arnold_refutation (hn : 3 ≤ n) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ D : Set (Fin n → ℝ), Region D →
      (∀ᶠ R : ℝ in atTop, (sample D R).Nonempty) ∧
      Tendsto (fun R => probability (sample D R)
        (fun b => |fraction b - 1/(n:ℝ)| ≤ ε)) atTop (𝓝 0) := by
  obtain ⟨δ,hδ,M,hm⟩ := deterministic_gap hn
  refine ⟨δ/2,half_pos hδ,fun D h => ⟨sample_nonempty hn h,?_⟩⟩
  apply thin_probability hn h
  apply thin_of_min h M
  intro b hb hmin hp
  linarith only [(hm b hb.1 hmin).2.1, (abs_le.mp hp).2,hδ]

/-- Uniform sampling of primitive ordered tuples with positive conductor
in a dilated bounded positive-volume Jordan region. -/
theorem jordan_refutation (hn : 3 ≤ n) {D : Set (Fin n → ℝ)}
    (hp : ∀ x ∈ D, ∀ i, 0 < x i) (hb : Bornology.IsBounded D)
    (hv : 0 < volume D) (hf : volume (frontier D) = 0) :
    ∃ ε : ℝ, 0 < ε ∧ Tendsto (fun R => probability (sample D R)
      (fun b => |fraction b - 1/(n:ℝ)| ≤ ε)) atTop (𝓝 0) := by
  obtain ⟨ε,hε,h⟩ := arnold_refutation hn
  exact ⟨ε,hε,(h D (region_of_jordan hp hb hv hf)).2⟩

theorem no_concentration (hn : 3 ≤ n) {D : Set (Fin n → ℝ)} (h : Region D) :
    ¬ (∀ ε : ℝ, 0 < ε → Tendsto (fun R => probability (sample D R)
      (fun b => |fraction b - 1/(n:ℝ)| ≤ ε)) atTop (𝓝 1)) := by
  obtain ⟨ε,hε,he⟩ := arnold_refutation hn
  intro hc
  exact zero_ne_one (tendsto_nhds_unique (he D h).2 (hc ε hε))

/-- Deterministic limits along growing triples with bounded ratios.
This definition does not refer to the support of a probability law. -/
def tripleLimits : Set ℝ :=
  {r | ∃ (b : ℕ → Vec 3) (C : ℕ), 1 ≤ C ∧
    Tendsto (fun m => fraction (b m)) atTop (𝓝 r) ∧
    ∀ M : ℕ, ∀ᶠ m in atTop, Admissible (b m) ∧ (∀ i, M ≤ b m i) ∧
      (∀ i j, b m i ≤ C*b m j)}

theorem triple_extrema : IsLeast tripleLimits (4/9) ∧ IsGreatest tripleLimits (1/2) := by
  have bounds (r : ℝ) (hr : r ∈ tripleLimits) : 4/9 ≤ r ∧ r ≤ 1/2 := by
    obtain ⟨b,C,hC,ht,hb⟩ := hr
    constructor
    · apply le_of_forall_pos_le_add
      intro ε hε
      obtain ⟨M,hm⟩ := comparable_triples hC hε
      apply sub_le_iff_le_add.mp
      exact ge_of_tendsto ht ((hb M).mono fun _ h => (hm _ h.1 h.2.1 h.2.2).1)
    · exact le_of_tendsto ht ((hb 0).mono fun _ h => fraction_upper h.1.1 h.1.2)
  refine ⟨⟨?_,fun r hr => (bounds r hr).1⟩,⟨?_,fun r hr => (bounds r hr).2⟩⟩
  · refine ⟨Triple.family,2,by decide,Triple.family_limit,?_⟩
    intro M
    filter_upwards [eventually_gt_atTop 0, tendsto_atTop.mp Triple.growth M] with m hm hq
    have h := Triple.family_range hm
    exact ⟨⟨Triple.family_valid hm,Triple.family_pos hm⟩,
      fun i => hq.trans (h i).1,fun i j => (h i).2.trans (Nat.mul_le_mul_left _ (h j).1)⟩
  · refine ⟨Triple.upper,2,by decide,Triple.upper_limit,?_⟩
    intro M
    filter_upwards [eventually_ge_atTop 2, eventually_ge_atTop M] with m hm hM
    have h := Triple.upper_range hm
    exact ⟨⟨Triple.upper_valid hm,Triple.upper_pos hm⟩,
      fun i => hM.trans (h i).1,fun i j => (h i).2.trans (Nat.mul_le_mul_left _ (h j).1)⟩

end Arnold1999_9
