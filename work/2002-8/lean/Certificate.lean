module

public import Bridge
public import Conjugacy
public import Asymptotics
public import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Linarith

/-!
# Both proportions for three reversed blocks (Arnold 2002-8, p. 144)

All statements below concern the permutation of the original n positions.
The proof of the two different subsequential limits also proves failure
of convergence through unrestricted totals.
-/

@[expose] public section

namespace Arnold2002_8
open Filter Finset
open scoped Topology Real

/-- The equal-orbit test is exactly conjugacy to a modular translation. -/
theorem cyclic_is_rotation (n : ℕ) :
    cyclicProb n = proportion n (fun {m} σ => ∃ k : Fin m, IsConj σ (addRotation k)) := by
  classical
  unfold cyclicProb proportion
  congr 3
  refine @filter_congr _ _ _ (fun _ => Classical.propDecidable _) (fun _ => Classical.propDecidable _) _ ?_
  rintro ⟨a,b,c⟩ h
  obtain ⟨ha,hb,hc,_⟩ := mem_compositions.mp h
  exact uniform_iff_rotation (n := a+b+c) (by omega) (reversal a b c)

/-- Limiting probability of any fixed number of cycles. -/
theorem fixed_cycles (h : ℕ) :
    Tendsto (fun n => proportion n (fun σ => numberOfCycles σ = h)) atTop
      (𝓝 (6 / π^2 / (h : ℝ)^2)) := by
  simp only [cycle_distribution]
  exact fixed_law h

/-- Probability of one cycle for a uniformly sampled positive composition. -/
theorem transitive_limit : Tendsto transitiveProb atTop (𝓝 (6 / π^2)) := by
  rw [funext transitive_eq]
  simpa using fixed_law 1

/-- The difference between the cyclic probability and the moving divisor
sum tends to zero through unrestricted totals. -/
theorem cyclic_asymptotic : Tendsto (fun n : ℕ =>
    cyclicProb n - 6 / π^2 * (∑ h ∈ n.divisors, 1 / (h : ℝ)^2)) atTop (𝓝 0) := by
  simp only [cyclic_eq]
  exact moving_law

/-- On prime totals, the two events coincide. -/
theorem prime_limit :
    Tendsto cyclicProb (atTop ⊓ 𝓟 {p | Nat.Prime p}) (𝓝 (6 / π^2)) := by
  refine (transitive_limit.mono_left inf_le_left).congr' ?_
  exact eventually_inf_principal.mpr (Eventually.of_forall fun p hp => (prime_eq p hp).symm)

private theorem factorial_grows : Tendsto Nat.factorial atTop atTop :=
  tendsto_atTop_mono Nat.self_le_factorial tendsto_id

/-- Every fixed positive h eventually divides m!, so the divisor sum
tends to the entire Basel sum. -/
private theorem factorial_sum :
    Tendsto (fun m : ℕ => ∑ h ∈ m.factorial.divisors, 1 / (h : ℝ)^2)
      atTop (𝓝 (π^2 / 6)) := by
  let f := fun (m h : ℕ) => if h ∈ m.factorial.divisors then (1 : ℝ) / h^2 else 0
  have e (m : ℕ) : (∑' h, f m h) = ∑ h ∈ m.factorial.divisors, 1 / (h : ℝ)^2 := by
    rw [tsum_eq_sum (s := m.factorial.divisors)]
    · exact sum_congr rfl fun _ hh => ite_eq_left hh
    · exact fun _ hh => ite_eq_right hh
  rw [← funext e, ← hasSum_zeta_two.tsum_eq]
  refine tendsto_tsum_of_dominated_convergence hasSum_zeta_two.summable ?_ ?_
  · intro h
    rcases h.eq_zero_or_pos with rfl | hh
    · simp [f]
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop h] with m hm
    exact (ite_eq_left (Nat.mem_divisors.mpr
      ⟨Nat.dvd_factorial hh hm, (Nat.factorial_pos m).ne'⟩)).symm
  · refine Eventually.of_forall fun m h => ?_
    dsimp only [f]
    split
    · exact le_of_eq (Real.norm_of_nonneg (by positivity))
    · rw [norm_zero]
      positivity

theorem factorial_limit :
    Tendsto (fun m : ℕ => cyclicProb m.factorial) atTop (𝓝 1) := by
  have h := (cyclic_asymptotic.comp factorial_grows).add (factorial_sum.const_mul (6 / π^2))
  simpa only [Function.comp_apply, sub_add_cancel, zero_add, div_mul_div_cancel₀
    (by positivity : π^2 ≠ 0), div_self (by norm_num : (6:ℝ) ≠ 0)] using h

private theorem constant_lt_one : 6 / π^2 < 1 := by
  have h := hasSum_zeta_two.summable.sum_le_tsum ({1,2} : Finset ℕ)
    (fun i _ => by positivity)
  rw [hasSum_zeta_two.tsum_eq] at h
  norm_num at h
  apply (div_lt_iff₀ (by positivity : 0 < π^2)).mpr
  linarith

theorem cyclic_no_limit : ¬ ∃ L : ℝ, Tendsto cyclicProb atTop (𝓝 L) := by
  rintro ⟨L,hL⟩
  have : (atTop ⊓ 𝓟 {p | Nat.Prime p}).NeBot :=
    frequently_iff_neBot.mp (frequently_atTop.mpr Nat.exists_infinite_primes)
  have hp := tendsto_nhds_unique prime_limit (hL.mono_left inf_le_left)
  have hf := tendsto_nhds_unique (hL.comp factorial_grows) factorial_limit
  exact constant_lt_one.ne (hp.trans hf)

/-- The two numerical questions, with the oscillation stated explicitly. -/
theorem three_block_answer :
    Tendsto transitiveProb atTop (𝓝 (6 / π^2)) ∧
    Tendsto (fun n : ℕ => cyclicProb n -
      6 / π^2 * (∑ h ∈ n.divisors, 1 / (h : ℝ)^2)) atTop (𝓝 0) ∧
    Tendsto cyclicProb (atTop ⊓ 𝓟 {p | Nat.Prime p}) (𝓝 (6 / π^2)) ∧
    Tendsto (fun m : ℕ => cyclicProb m.factorial) atTop (𝓝 1) ∧
    ¬ ∃ L : ℝ, Tendsto cyclicProb atTop (𝓝 L) :=
  ⟨transitive_limit, cyclic_asymptotic, prime_limit, factorial_limit, cyclic_no_limit⟩

end Arnold2002_8
