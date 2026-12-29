module
public import EndpointCount
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# Sharpness of the limiting lower endpoint for triples

All three coordinates lie in [q,2q] and tend to infinity together. The
finite ratios lie below four ninths with an explicitly controlled error.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9.Triple
open Filter Topology

theorem growth : Tendsto q atTop atTop :=
  tendsto_atTop_mono (fun m => show m ≤ q m by unfold q; omega) tendsto_id

theorem error {m : ℕ} (hm : 0 < m) :
    (4 / 9 : ℝ) - (represented (q m) (a m) (K m) : ℝ) / K m =
    (9*(m : ℝ)^2 + 5*m) / (18 * K m) := by
  have hk : 0 < (K m : ℝ) := Nat.cast_pos.mpr (K_pos hm)
  have h : 8*K m = 18*represented (q m) (a m) (K m) + (9*m^2 + 5*m) := by
    linarith only [K_formula hm, count_formula hm]
  have he : 8*(K m : ℝ) = 18*(represented (q m) (a m) (K m) : ℝ) +
      (9*(m : ℝ)^2 + 5*m) := by exact_mod_cast h
  field_simp
  linarith

theorem estimate {m : ℕ} (hm : 0 < m) :
    0 < (4 / 9 : ℝ) - (represented (q m) (a m) (K m) : ℝ) / K m ∧
    (4 / 9 : ℝ) - (represented (q m) (a m) (K m) : ℝ) / K m ≤ 1 / (m : ℝ) := by
  have hk : 0 < (K m : ℝ) := Nat.cast_pos.mpr (K_pos hm)
  rw [error hm]
  constructor
  · positivity
  · have mh : 0 < (m : ℝ) := Nat.cast_pos.mpr hm
    rw [div_le_div_iff₀ (by positivity) mh]
    have h0 : 9*m^3 + 5*m^2 ≤ 18*K m := by
      have h1 : m^2 ≤ m^3 := by nlinarith [Nat.mul_le_mul_left (m^2) hm]
      linarith only [h1, K_lower hm, Nat.zero_le (m^3)]
    have h1 : 9*(m : ℝ)^3 + 5*(m : ℝ)^2 ≤ 18*(K m : ℝ) := by exact_mod_cast h0
    linarith

theorem endpoint :
    Tendsto (fun m => (represented (q m) (a m) (K m) : ℝ) / K m)
      atTop (𝓝 (4 / 9 : ℝ)) := by
  have h : Tendsto (fun m => (4 / 9 : ℝ) - (represented (q m) (a m) (K m) : ℝ) / K m)
      atTop (𝓝 0) := by
    apply squeeze_zero' _ _ tendsto_one_div_atTop_nhds_zero_nat
    · exact (eventually_gt_atTop 0).mono fun _ hm => (estimate hm).1.le
    · exact (eventually_gt_atTop 0).mono fun _ hm => (estimate hm).2
  simpa only [sub_sub_cancel,sub_zero] using (tendsto_const_nhds (x := (4/9 : ℝ))).sub h

end Arnold1999_9.Triple
