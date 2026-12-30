module

public import Distribution
public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import Mathlib.NumberTheory.ZetaValues
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Tactic.NormNum

/-!
# Fixed cycle counts for the reversal of three blocks

Möbius inversion changes divisibility of the gcd into equality. A uniform
summable bound allows two passages to the limit, first over the multiples
of a single height and then over all heights to normalize the distribution.
-/

@[expose] public section

namespace Arnold2002_8

open Filter Finset ArithmeticFunction
open scoped Topology Real ArithmeticFunction.Moebius

private theorem gcd_indicator {n h g : ℕ} (hh : 0 < h) (hg : 0 < g) (hgn : g < n) :
    (if g = h then (1 : ℝ) else 0) =
      ∑ k ∈ range n, if h * k ∣ g then (μ k : ℝ) else 0 := by
  by_cases hd : h ∣ g
  · obtain ⟨t, rfl⟩ := hd
    have ht := Nat.pos_of_mul_pos_left hg
    have htn := (Nat.le_mul_of_pos_left t hh).trans_lt hgn
    have hf : ((range n).filter fun k => h * k ∣ h * t) = t.divisors := by
      ext k
      simp only [mem_filter, mem_range, Nat.mem_divisors, Nat.mul_dvd_mul_iff_left hh]
      exact ⟨fun hk => ⟨hk.2, ht.ne'⟩, fun hk => ⟨(Nat.le_of_dvd ht hk.1).trans_lt htn, hk.1⟩⟩
    rw [← sum_filter, hf]
    simp only [Nat.mul_eq_left hh.ne']
    have hm := congrArg (fun f : ArithmeticFunction ℝ => f t) coe_moebius_mul_coe_zeta
    simpa only [coe_mul_zeta_apply, intCoe_apply, ArithmeticFunction.one_apply] using hm.symm
  · have hgh : g ≠ h := by rintro rfl; exact hd (dvd_refl _)
    rw [ite_eq_right hgh, eq_comm]
    exact sum_eq_zero fun k _ => ite_eq_right fun hk => hd ((dvd_mul_right h k).trans hk)

/-- The probability of exactly h cycles, expressed by a finite sum of
probabilities of divisibility of the cycle count. -/
theorem mass_eq_moebius (n h : ℕ) (hh : 0 < h) :
    mass n h = ∑ k ∈ range n, (μ k : ℝ) * divisible n (h * k) := by
  simp only [mass, divisible, multipleCount, natCast_card_filter, ← mul_div_assoc, ← sum_div]
  congr 1
  simp only [mul_sum, mul_ite, mul_one, mul_zero]
  rw [sum_comm (s := range n)]
  refine sum_congr rfl fun p hp => ?_
  exact gcd_indicator hh (gcd_range hp).1 (gcd_range hp).2

private noncomputable def weight : ℝ := ∑' k : ℕ, (μ k : ℝ) / (k : ℝ)^2

theorem summable_mass_bound : Summable (fun k : ℕ => 8 / (k : ℝ)^2) := by
  simpa only [mul_one_div] using hasSum_zeta_two.summable.mul_left 8

private theorem mass_limit_aux
    (lim : ∀ d : ℕ, 0 < d → Tendsto (fun n => divisible n d) atTop (𝓝 (1 / (d : ℝ)^2)))
    (bound : ∀ n d : ℕ, 4 ≤ n → 0 < d → divisible n d ≤ 8 / (d : ℝ)^2)
    (h : ℕ) (hh : 0 < h) :
    Tendsto (fun n => mass n h) atTop (𝓝 (weight / (h : ℝ)^2)) := by
  let f : ℕ → ℕ → ℝ := fun n k => if k < n then (μ k : ℝ) * divisible n (h * k) else 0
  have hf : (fun n => mass n h) = fun n => ∑' k, f n k := by
    funext n
    rw [mass_eq_moebius n h hh, tsum_eq_sum (s := range n)]
    · exact sum_congr rfl fun k hk => (ite_eq_left (mem_range.mp hk)).symm
    · exact fun k hk => ite_eq_right fun hkn => hk (mem_range.mpr hkn)
  rw [hf, weight, ← tsum_div_const]
  refine tendsto_tsum_of_dominated_convergence summable_mass_bound ?_ ?_
  · intro k
    by_cases hk : k = 0
    · subst k
      simp [f]
    have ht := (lim (h * k) (Nat.mul_pos hh (Nat.pos_of_ne_zero hk))).const_mul (μ k : ℝ)
    rw [Nat.cast_mul, mul_pow, mul_one_div, mul_comm ((h : ℝ)^2), div_mul_eq_div_div] at ht
    exact ht.congr' ((eventually_gt_atTop k).mono fun n hn => (ite_eq_left hn).symm)
  · filter_upwards [eventually_ge_atTop 4] with n hn k
    by_cases hk : k = 0
    · subst k
      simp [f]
    have hk' := Nat.pos_of_ne_zero hk
    by_cases hkn : k < n
    · have hm : ‖(μ k : ℝ)‖ ≤ 1 := by
        rw [Real.norm_eq_abs]
        exact_mod_cast (abs_moebius_le_one (n := k))
      dsimp only [f]
      rw [ite_eq_left hkn, norm_mul]
      refine (mul_le_of_le_one_left (norm_nonneg _) hm).trans ?_
      rw [Real.norm_of_nonneg (show 0 ≤ divisible n (h * k) by unfold divisible; positivity)]
      refine (bound n (h * k) hn (Nat.mul_pos hh hk')).trans ?_
      exact div_le_div_of_nonneg_left (by norm_num) (by positivity)
        (pow_le_pow_left₀ (by positivity) (Nat.cast_le.mpr (Nat.le_mul_of_pos_left k hh)) 2)
    · dsimp only [f]
      rw [ite_eq_right hkn, norm_zero]
      positivity

/-- Divisibility probabilities with this limit and uniform bound force the
fixed-height law. Summing the individual limits identifies the normalizing
constant from the total probability and the Basel series. -/
theorem mass_limit
    (lim : ∀ d : ℕ, 0 < d → Tendsto (fun n => divisible n d) atTop (𝓝 (1 / (d : ℝ)^2)))
    (bound : ∀ n d : ℕ, 4 ≤ n → 0 < d → divisible n d ≤ 8 / (d : ℝ)^2)
    (h : ℕ) (hh : 0 < h) :
    Tendsto (fun n => mass n h) atTop (𝓝 (6 / π^2 / (h : ℝ)^2)) := by
  have total : Tendsto (fun n => ∑' k, mass n k) atTop (𝓝 (weight * (π^2 / 6))) := by
    rw [← hasSum_zeta_two.tsum_eq, ← tsum_mul_left]
    refine tendsto_tsum_of_dominated_convergence summable_mass_bound ?_ ?_
    · intro k
      rw [mul_one_div]
      rcases k.eq_zero_or_pos with rfl | hk
      · simp [mass_zero]
      · exact mass_limit_aux lim bound k hk
    · filter_upwards [eventually_ge_atTop 4] with n hn k
      rw [Real.norm_of_nonneg (mass_nonneg n k)]
      rcases k.eq_zero_or_pos with rfl | hk
      · simp [mass_zero]
      · exact (mass_le_divisible n k).trans (bound n k hn hk)
  have prob : Tendsto (fun n => ∑' k, mass n k) atTop (𝓝 (1 : ℝ)) := by
    exact tendsto_const_nhds.congr' ((eventually_ge_atTop 4).mono fun n hn => (sum_mass n hn).symm)
  have normalize := tendsto_nhds_unique total prob
  rw [← mul_div_assoc, div_eq_iff (by norm_num : (6 : ℝ) ≠ 0), one_mul] at normalize
  have hw : weight = 6 / π^2 := (eq_div_iff (by positivity)).mpr normalize
  rw [← hw]
  exact mass_limit_aux lim bound h hh

end Arnold2002_8
