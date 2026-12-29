module

public import Limits
public import Divisibility

/-!
# Fixed and varying events for three reversed blocks

The fixed-height law converges in total variation. This controls the error
for the set of divisors of the total size even as that set changes with n.
-/

@[expose] public section

namespace Arnold2002_8

open Filter Finset
open scoped Topology Real

/-- The limiting probability for each fixed number of cycles. At h = 0
both the probability and the right-hand side are zero. -/
theorem fixed_law (h : ℕ) :
    Tendsto (fun n => mass n h) atTop (𝓝 (6 / π^2 / (h : ℝ)^2)) := by
  rcases h.eq_zero_or_pos with rfl | hh
  · simp [mass_zero]
  · exact mass_limit divisible_limit divisible_bound h hh

private theorem error_bound {n : ℕ} (hn : 4 ≤ n) (h : ℕ) :
    |mass n h - 6 / π^2 / (h : ℝ)^2| ≤ 8 / (h : ℝ)^2 := by
  rcases h.eq_zero_or_pos with rfl | hh
  · simp [mass_zero]
  have upper (m : ℕ) (hm : 4 ≤ m) : mass m h ≤ 8 / (h : ℝ)^2 :=
    (mass_le_divisible m h).trans (divisible_bound m h hm hh)
  have upper_lim := le_of_tendsto (fixed_law h) ((eventually_ge_atTop 4).mono upper)
  exact abs_sub_le_iff.mpr ⟨(sub_le_self _ (by positivity)).trans (upper n hn),
    (sub_le_self _ (mass_nonneg n h)).trans upper_lim⟩

/-- Twice the total variation distance tends to zero. -/
theorem total_variation :
    Tendsto (fun n : ℕ => ∑' h : ℕ, |mass n h - 6 / π^2 / (h : ℝ)^2|) atTop (𝓝 0) := by
  rw [← tsum_zero (β := ℕ) (α := ℝ)]
  refine tendsto_tsum_of_dominated_convergence summable_mass_bound ?_ ?_
  · intro h
    have ht := ((fixed_law h).sub (tendsto_const_nhds (x := 6 / π^2 / (h : ℝ)^2))).abs
    rw [sub_self, abs_zero] at ht
    exact ht
  · filter_upwards [eventually_ge_atTop 4] with n hn h
    rw [Real.norm_eq_abs, abs_abs]
    exact error_bound hn h

/-- The equal-cycle test accepts exactly the heights dividing n.
The resulting probability has a moving main term with vanishing error. -/
theorem moving_law :
    Tendsto (fun n : ℕ => (∑' h : ℕ, if h ∣ n then mass n h else 0) -
      6 / π^2 * (∑ h ∈ n.divisors, 1 / (h : ℝ)^2)) atTop (𝓝 0) := by
  refine squeeze_zero_norm' ?_ total_variation
  filter_upwards [eventually_ge_atTop 4] with n hn
  have hn0 : n ≠ 0 := by omega
  have hsum : (∑' h : ℕ, if h ∣ n then mass n h else 0) = ∑ h ∈ n.divisors, mass n h := by
    rw [tsum_eq_sum (s := n.divisors)]
    · exact sum_congr rfl fun _ hh => ite_eq_left (Nat.dvd_of_mem_divisors hh)
    · exact fun h hh => ite_eq_right fun hd => hh (Nat.mem_divisors.mpr ⟨hd, hn0⟩)
  rw [hsum, mul_sum, ← sum_sub_distrib, Real.norm_eq_abs]
  simp only [mul_one_div]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  exact Summable.sum_le_tsum _ (fun _ _ => abs_nonneg _)
    (summable_mass_bound.of_nonneg_of_le (fun _ => abs_nonneg _) (error_bound hn))

end Arnold2002_8
