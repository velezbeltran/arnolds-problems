module

public import Counts
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Ring

/-!
# The probability of divisibility of the cycle count

The two triangles counted in `Counts` differ by a single diagonal. A square
on each side of their doubled areas gives a squeeze for fixed divisors.
For summation over changing divisors we also prove a uniform bound.
-/

@[expose] public section

namespace Arnold2002_8

open Filter Topology

private theorem triangle_bounds {n d : ℕ} (hn : 0 < n) (hd : 0 < d) :
    let m := (n-1)/d
    (m-1)^2 ≤ 2 * multipleCount n d ∧ 2 * multipleCount n d ≤ m * (m+1) := by
  let m := (n-1)/d
  have h : m - 1 ≤ m := Nat.sub_le _ _
  have k : m - 1 ≤ m + 1 := by omega
  rw [multipleCount_eq hn hd]
  change (m-1)^2 ≤ (if d ∣ n then m*(m-1) else m*(m+1)) ∧
    (if d ∣ n then m*(m-1) else m*(m+1)) ≤ m*(m+1)
  rw [sq]
  split
  · exact ⟨Nat.mul_le_mul_right _ h, Nat.mul_le_mul_left _ k⟩
  · exact ⟨Nat.mul_le_mul h k, le_rfl⟩

private theorem count_squeeze {n d : ℕ} (hn : 0 < n) (hd : 0 < d) :
    (n - 2*d)^2 ≤ 2 * multipleCount n d * d^2 ∧
    2 * multipleCount n d * d^2 ≤ (n+d)^2 := by
  let m := (n-1)/d
  have hm : m*d ≤ n - 1 := Nat.div_mul_le_self _ _
  have hnext : n - 1 < m*d + d := Nat.lt_div_mul_add hd
  obtain ⟨hl, hu⟩ := triangle_bounds hn hd
  constructor
  · calc
      _ ≤ ((m-1) * d)^2 := Nat.pow_le_pow_left (by rw [Nat.sub_mul, Nat.one_mul]; omega) _
      _ = (m-1)^2 * d^2 := mul_pow _ _ _
      _ ≤ _ := Nat.mul_le_mul_right _ hl
  · calc
      _ ≤ (m+1)^2 * d^2 := by
        rw [sq (m+1)]
        exact Nat.mul_le_mul_right _ (hu.trans (Nat.mul_le_mul_right _ (Nat.le_succ m)))
      _ = ((m+1) * d)^2 := (mul_pow _ _ _).symm
      _ ≤ _ := Nat.pow_le_pow_left (by rw [Nat.add_mul, Nat.one_mul]; omega) _

private noncomputable def scaled (n d : ℕ) : ℝ :=
  2 * (multipleCount n d : ℝ) * (d : ℝ)^2 / (n : ℝ)^2

private theorem scaled_limit (d : ℕ) (hd : 0 < d) :
    Tendsto (fun n => scaled n d) atTop (𝓝 1) := by
  have small (k : ℝ) : Tendsto (fun n : ℕ => k / n) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have lo : Tendsto (fun n : ℕ => (1 - 2*(d : ℝ) / n)^2) atTop (𝓝 1) := by
    simpa using ((tendsto_const_nhds (x := (1 : ℝ))).sub (small (2*d))).pow 2
  have hi : Tendsto (fun n : ℕ => (1 + (d : ℝ) / n)^2) atTop (𝓝 1) := by
    simpa using ((tendsto_const_nhds (x := (1 : ℝ))).add (small d)).pow 2
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' lo hi ?_ ?_
  · filter_upwards [eventually_ge_atTop (2*d)] with n hn
    have hn' : 0 < n := by omega
    have hnR : (n : ℝ) ≠ 0 := by positivity
    have h : ((n - 2*d : ℕ) : ℝ)^2 ≤ 2 * (multipleCount n d : ℝ) * (d : ℝ)^2 := by
      exact_mod_cast (count_squeeze hn' hd).1
    rw [Nat.cast_sub hn, Nat.cast_mul, Nat.cast_ofNat] at h
    rw [show (1:ℝ) - 2*d/n = (n - 2*(d:ℝ))/n by rw [sub_div, div_self hnR], div_pow]
    exact div_le_div_of_nonneg_right h (sq_nonneg _)
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have hnR : (n : ℝ) ≠ 0 := by positivity
    have h : 2 * (multipleCount n d : ℝ) * (d : ℝ)^2 ≤ ((n : ℝ) + d)^2 := by
      exact_mod_cast (count_squeeze hn hd).2
    rw [show (1:ℝ) + d/n = (n + (d:ℝ))/n by rw [add_div, div_self hnR], div_pow]
    exact div_le_div_of_nonneg_right h (sq_nonneg _)

/-- The gcd of the two coordinates is divisible by each fixed positive
integer `d` with limiting probability `1 / d²`. -/
theorem divisible_limit (d : ℕ) (hd : 0 < d) :
    Tendsto (fun n => divisible n d) atTop (𝓝 (1 / (d : ℝ)^2)) := by
  have lim := ((scaled_limit d hd).div (scaled_limit 1 Nat.one_pos) one_ne_zero).div_const
    ((d : ℝ)^2)
  rw [div_one] at lim
  refine lim.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have num : multipleCount n 1 = (pairs n).card := by simp [multipleCount]
  have dn : (n : ℝ)^2 ≠ 0 := by positivity
  have dd : (d : ℝ)^2 ≠ 0 := by positivity
  simp only [Pi.div_apply, scaled, num, Nat.cast_one, one_pow, mul_one, divisible]
  rw [div_div_div_cancel_right₀ dn, mul_div_right_comm, mul_div_cancel_right₀ _ dd,
    mul_div_mul_left _ _ two_ne_zero]

/-- This summable majorant is uniform in both `n` and `d`. -/
theorem divisible_bound (n d : ℕ) (hn : 4 ≤ n) (hd : 0 < d) :
    divisible n d ≤ 8 / (d : ℝ)^2 := by
  let m := (n-1)/d
  have hm : m*d ≤ n := (Nat.div_mul_le_self _ _).trans (Nat.sub_le _ _)
  have hn' : 0 < n := by omega
  have bound : multipleCount n d ≤ m^2 := by
    apply Nat.le_of_mul_le_mul_left _ Nat.zero_lt_two
    refine (triangle_bounds hn' hd).2.trans ?_
    change m*(m+1) ≤ 2*m^2
    by_cases h : m = 0
    · simp [h]
    calc
      _ ≤ m*(2*m) := Nat.mul_le_mul_left _ (by omega)
      _ = _ := by ring
  have denom : n^2 ≤ 8 * (pairs n).card := by
    calc
      _ ≤ (2*(n-1)) * (2*(n-2)) := by
        rw [sq]
        exact Nat.mul_le_mul (by omega) (by omega)
      _ = 4*((n-1)*(n-2)) := by ring
      _ = 8*(pairs n).card := by rw [← pairs_card]; ring
  have pos : 0 < (pairs n).card := by
    have : 0 < n^2 := by positivity
    omega
  have goal : multipleCount n d * d^2 ≤ 8 * (pairs n).card := by
    calc
      _ ≤ m^2 * d^2 := Nat.mul_le_mul_right _ bound
      _ = (m*d)^2 := (mul_pow _ _ _).symm
      _ ≤ n^2 := Nat.pow_le_pow_left hm _
      _ ≤ _ := denom
  unfold divisible
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  exact_mod_cast goal

end Arnold2002_8
