module
public import Sampling
public import TripleLarge
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-! # The sampling domain and the extra estimate for three generators -/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Filter Topology MeasureTheory

theorem region_of_jordan {n : ℕ} {D : Set (Fin n → ℝ)}
    (hp : ∀ x ∈ D, ∀ i, 0 < x i) (hb : Bornology.IsBounded D)
    (hv : 0 < volume D) (hf : volume (frontier D) = 0) : Region D := by
  refine ⟨hp,?_,?_⟩
  · obtain ⟨C,hC⟩ := hb.exists_norm_le
    exact ⟨max 1 C, lt_of_lt_of_le zero_lt_one (le_max_left _ _), fun x hx i =>
      (Real.le_norm_self _).trans ((norm_le_pi_norm x i).trans
        ((hC x hx).trans (le_max_right _ _)))⟩
  · by_contra hn
    have hsub : D ⊆ frontier D := fun x hx => ⟨subset_closure hx,fun hi => hn ⟨x,hi⟩⟩
    exact hv.ne' (measure_mono_null hsub hf)

/-- A common lower scale and a bounded ratio of generators give a
uniform estimate on all sufficiently large ordered triples. -/
theorem comparable_triples {C : ℕ} (hC : 1 ≤ C) {ε : ℝ} (hε : 0 < ε) :
    ∃ M : ℕ, ∀ b : Vec 3, Admissible b → (∀ i, M ≤ b i) → (∀ i j, b i ≤ C*b j) →
      4/9 - ε ≤ fraction b ∧ fraction b ≤ 1/2 := by
  obtain ⟨M,hm⟩ := triple_large hC hε
  refine ⟨M,?_⟩
  intro b hb hmin hc
  refine ⟨?_,fraction_upper hb.1 hb.2⟩
  obtain ⟨q,a,_,ha,hg,⟨j,hj⟩,he,_,hK,hr⟩ := split_tuple hb.1
  rw [fraction, hr]
  apply hm q a _ (by rw [← hj]; exact hmin j) ha _ hg ((hK _).mp (valid_conductor hb.1))
  intro i
  obtain ⟨k,hk⟩ := he i
  rw [← hk, ← hj]
  exact hc k j

theorem triple_probability {D : Set (Fin 3 → ℝ)} (h : Region D) {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun R => probability (sample D R)
      (fun b => fraction b < 4/9 - ε ∨ 1/2 < fraction b)) atTop (𝓝 0) := by
  apply thin_probability (by decide) h
  intro η hη
  obtain ⟨A,hA,ha⟩ := h.bounded
  obtain ⟨C,hC⟩ := exists_nat_gt (A/η)
  have hc : 0 < C := Nat.cast_pos.mp (lt_trans (by positivity : (0:ℝ) < A/η) hC)
  obtain ⟨M,hm⟩ := comparable_triples hc hε
  filter_upwards [eventually_gt_atTop 0, eventually_ge_atTop ((M:ℝ)/η)] with R hr hl
  intro b hb hp
  by_contra! hn
  obtain ⟨hv,hd⟩ := (mem_sample h hr).mp hb
  have hlo : ∀ i, M ≤ b i := fun i =>
    Nat.cast_le.mp (((div_le_iff₀ hη).mp hl).trans (by rw [mul_comm]; exact hn i))
  have hhi (i j) : b i ≤ C*b j := by
    have h1 := (div_le_iff₀ hr).mp (ha _ hd i)
    have h2 := (div_lt_iff₀ hη).mp hC
    have hu : (b i : ℝ) ≤ (C:ℝ)*b j := calc
      _ ≤ A*R := h1
      _ ≤ (C:ℝ)*η*R := by gcongr
      _ ≤ _ := by rw [mul_assoc]; gcongr; exact hn j
    exact_mod_cast hu
  obtain ⟨hlow,hup⟩ := hm b hv hlo hhi
  exact hp.elim hlow.not_gt hup.not_gt

end Arnold1999_9
