module
public import Gap
public import Interior
public import Density
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # Uniform sampling of ordered tuples in a dilated region -/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset Filter Topology
open scoped Classical
variable {n : ℕ}

def Admissible (b : Vec n) : Prop := Valid b ∧ 0 < conductor b

def points (D : Set (Fin n → ℝ)) (R : ℝ) : Set (Vec n) :=
  {b | Admissible b ∧ (fun i => (b i : ℝ)/R) ∈ D}

/-- A bounded region in the positive orthant, with an interior point.
No assumption about the measure of the boundary is needed. -/
structure Region (D : Set (Fin n → ℝ)) : Prop where
  pos : ∀ x ∈ D, ∀ i, 0 < x i
  bounded : ∃ A : ℝ, 0 < A ∧ ∀ x ∈ D, ∀ i, x i ≤ A
  inside : (interior D).Nonempty

variable {D : Set (Fin n → ℝ)} {R : ℝ}

theorem point_bound {A : ℝ} (ha : ∀ x ∈ D, ∀ i, x i ≤ A)
    (hR : 0 < R) {b : Vec n} (hb : b ∈ points D R) (i : Fin n) :
    b i < ⌈A*R⌉₊ + 1 := by
  exact Nat.lt_succ_of_le (Nat.cast_le.mp (((div_le_iff₀ hR).mp (ha _ hb.2 i)).trans
    (Nat.le_ceil (A*R))))

theorem points_finite (h : Region D) (hR : 0 < R) : (points D R).Finite := by
  obtain ⟨A,_,ha⟩ := h.bounded
  let F : Finset (Vec n) := Fintype.piFinset fun _ => range (⌈A*R⌉₊+1)
  exact F.finite_toSet.subset (fun _ hb =>
    Fintype.mem_piFinset.mpr fun i => mem_range.mpr (point_bound ha hR hb i))

/-- Theorems about samples use positive scales and bounded regions. -/
def sample (D : Set (Fin n → ℝ)) (R : ℝ) : Finset (Vec n) :=
  if h : (points D R).Finite then h.toFinset else ∅

theorem mem_sample (h : Region D) (hR : 0 < R) {b : Vec n} :
    b ∈ sample D R ↔ Admissible b ∧ (fun i => (b i : ℝ)/R) ∈ D := by
  rw [sample, dite_eq_left (points_finite h hR), Set.Finite.mem_toFinset]
  rfl

/-- Each tuple has equal mass. Repeated generators are allowed. -/
def probability (s : Finset (Vec n)) (P : Vec n → Prop) : ℝ :=
  ((s.filter P).card : ℝ) / s.card

private def strip (M T : ℕ) (i : Fin n) : Finset (Vec n) :=
  Fintype.piFinset fun j => range (if j = i then M else T)

private theorem strip_card (M T : ℕ) (i : Fin n) :
    (strip M T i).card = M*T^(n-1) := by
  rw [strip, Fintype.card_piFinset]
  simp only [card_range]
  rw [← prod_erase_mul _ _ (mem_univ i), ite_eq_left rfl, mul_comm]
  congr 1
  calc
    _ = ∏ _j ∈ univ.erase i, T := prod_congr rfl fun _ hj => ite_eq_right (mem_erase.mp hj).1
    _ = _ := by simp [card_erase_of_mem]

theorem strip_bound {S : Finset (Vec n)} {M T : ℕ}
    (hu : ∀ b ∈ S, ∀ i, b i < T) (hl : ∀ b ∈ S, ∃ i, b i < M) :
    S.card ≤ n*M*T^(n-1) := by
  have hs : S ⊆ univ.biUnion (strip M T) := by
    intro b hb
    obtain ⟨i,hi⟩ := hl b hb
    refine mem_biUnion.mpr ⟨i,mem_univ _,Fintype.mem_piFinset.mpr fun j => mem_range.mpr ?_⟩
    by_cases h : j = i
    · simpa [h] using hi
    · simpa [h] using hu b hb j
  apply (card_le_card hs).trans
  apply card_biUnion_le.trans
  simp [strip_card, mul_assoc]

/-- Events confined to arbitrarily thin coordinate strips are rare. -/
def Thin (D : Set (Fin n → ℝ)) (P : Vec n → Prop) : Prop :=
  ∀ η : ℝ, 0 < η → ∀ᶠ R : ℝ in atTop, ∀ b ∈ sample D R, P b →
    ∃ i, (b i : ℝ) < η*R

theorem thin_of_min {P : Vec n → Prop} (h : Region D) (M : ℕ)
    (hm : ∀ b : Vec n, Admissible b → (∀ i, M ≤ b i) → ¬P b) :
    Thin D P := by
  intro η hη
  filter_upwards [eventually_gt_atTop 0, eventually_ge_atTop ((M:ℝ)/η)] with R hr hl
  intro b hb hp
  by_contra! hn
  apply hm b ((mem_sample h hr).mp hb).1 _ hp
  intro i
  exact Nat.cast_le.mp (((div_le_iff₀ hη).mp hl).trans (by rw [mul_comm]; exact hn i))

private theorem strip_estimate (hn : 1 ≤ n) {A η : ℝ} (hA : 0 < A) (hη : 0 < η)
    (hr : 1 ≤ R) (hl : 1 ≤ η*R) {S : Finset (Vec n)}
    (hu : ∀ b ∈ S, ∀ i, b i < ⌈A*R⌉₊ + 1)
    (hs : ∀ b ∈ S, ∃ i, (b i : ℝ) < η*R) :
    (S.card : ℝ) ≤ (2*n*(A+2)^(n-1))*η*R^n := by
  have hr' : 0 < R := by linarith
  have hb : ∀ b ∈ S, ∃ i, b i < ⌈η*R⌉₊ := by
    intro b h
    obtain ⟨i,hi⟩ := hs b h
    exact ⟨i,Nat.cast_lt.mp (hi.trans_le (Nat.le_ceil _))⟩
  have hm : (⌈η*R⌉₊ : ℝ) ≤ 2*η*R := by linarith [Nat.ceil_lt_add_one (by positivity : 0 ≤ η*R)]
  have ht : (⌈A*R⌉₊ : ℝ)+1 ≤ (A+2)*R := by
    linarith [Nat.ceil_lt_add_one (by positivity : 0 ≤ A*R)]
  calc
    _ ≤ (n:ℝ)*⌈η*R⌉₊*(⌈A*R⌉₊+1:ℝ)^(n-1) := by exact_mod_cast strip_bound hu hb
    _ ≤ (n:ℝ)*(2*η*R)*((A+2)*R)^(n-1) := by gcongr
    _ = _ := by
      rw [mul_pow, show R^n = R^(n-1)*R by rw [← pow_succ, Nat.sub_add_cancel hn]]
      ring

/-- Uniformly many primitive tuples survive the conductor restriction. -/
theorem sample_growth (hn : 3 ≤ n) (h : Region D) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ R : ℝ in atTop, c*R^n ≤ (sample D R).card := by
  obtain ⟨L,B,hL,T,hi⟩ := interior_grid h.pos h.inside
  obtain ⟨δ,hδ,U,hu⟩ := grid_density hn B
  refine ⟨δ/(L:ℝ)^n,by positivity,?_⟩
  filter_upwards [eventually_gt_atTop 0, eventually_ge_atTop (T:ℝ),
    eventually_ge_atTop ((L:ℝ)*U)] with R hr ht hU
  obtain ⟨t,b,hl,hb,hB,hd⟩ := hi R ht
  have ht' : U ≤ t := Nat.cast_le.mp (le_of_mul_le_mul_left (hU.trans hl) (by positivity))
  have hsub : (grid b t).filter Valid ⊆ sample D R := by
    intro x hx
    obtain ⟨hx,hv⟩ := mem_filter.mp hx
    have hs := mem_grid.mp hx
    have hk : 0 < conductor x := by
      cases n with
      | zero => omega
      | succ n => exact positive_conductor hv fun i => (hb i).trans (hs i).1
    exact (mem_sample h hr).mpr ⟨⟨hv,hk⟩,hd x hs⟩
  calc
    _ ≤ δ/(L:ℝ)^n*((L:ℝ)*t)^n := by gcongr
    _ = δ*(t:ℝ)^n := by rw [mul_pow]; field_simp
    _ ≤ _ := (hu t b ht' hb hB).trans (Nat.cast_le.mpr (card_le_card hsub))

theorem sample_nonempty (hn : 3 ≤ n) (h : Region D) :
    ∀ᶠ R : ℝ in atTop, (sample D R).Nonempty := by
  obtain ⟨c,hc,hl⟩ := sample_growth hn h
  filter_upwards [hl, eventually_gt_atTop 0] with R hs hr
  exact card_pos.mp (Nat.cast_pos.mp (lt_of_lt_of_le (by positivity) hs))

theorem thin_probability {P : Vec n → Prop} (hn : 3 ≤ n) (h : Region D)
    (hp : Thin D P) :
    Tendsto (fun R => probability (sample D R) P) atTop (𝓝 0) := by
  obtain ⟨A,hA,ha⟩ := h.bounded
  obtain ⟨c,hc,hl⟩ := sample_growth hn h
  refine tendsto_order.mpr ⟨fun x hx => Eventually.of_forall fun R =>
    hx.trans_le (by unfold probability; positivity),?_⟩
  intro ε hε
  have hn' : 0 < n := by omega
  let C := 2*(n:ℝ)*(A+2)^(n-1)
  have hC : 0 < C := by unfold C; positivity
  let η := ε*c/(2*C)
  have hη : 0 < η := by unfold η; positivity
  filter_upwards [eventually_ge_atTop 1, eventually_ge_atTop (1/η), hl, hp η hη]
    with R hr hR hs hm
  have hr' : 0 < R := by linarith
  have h1 : 1 ≤ η*R := by rw [mul_comm]; exact (div_le_iff₀ hη).mp hR
  have hs' : 0 < ((sample D R).card : ℝ) := lt_of_lt_of_le (by positivity) hs
  have hu := strip_estimate (n := n) (by omega) hA hη hr h1
    (S := (sample D R).filter P)
    (fun _ hb => point_bound ha hr' ((mem_sample h hr').mp (mem_filter.mp hb).1))
    (fun _ hb => hm _ (mem_filter.mp hb).1 (mem_filter.mp hb).2)
  rw [probability, div_lt_iff₀ hs']
  refine hu.trans_lt ?_
  calc
    C*η*R^n = (ε/2)*(c*R^n) := by unfold η; field_simp
    _ < ε*(c*R^n) := mul_lt_mul_of_pos_right (half_lt_self hε) (by positivity)
    _ ≤ _ := mul_le_mul_of_nonneg_left hs hε.le

end Arnold1999_9
