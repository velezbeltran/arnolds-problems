module
public import Realization
public import OpenChamber

/-!
# A connected family dominated by one lower harmonic

The high frequency is fixed, the phase of the strong mode is free, and
a weaker difference frequency can be switched on and off. The size and
slope estimates exclude a double root throughout this entire family.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
namespace Dominant
open Complex
open scoped ComplexConjugate
variable {n m d : ℕ}

def amp (n : ℕ) : ℝ := 10*((n:ℝ)+1)

private theorem mode_bound {a : ℂ} (ha : ‖a‖ = 1) (j : ℕ) (z : Circle) :
    |mode a j z| ≤ 1 := by
  simpa [mode,ha] using abs_re_le_norm (a * (z:ℂ)^j)

private theorem derivative_bound {a : ℂ} (ha : ‖a‖ = 1) (j : ℕ) (z : Circle) :
    |mode (a * j * I) j z| ≤ j := by
  simpa [mode,ha] using abs_re_le_norm (a * (j:ℂ) * I * (z:ℂ)^j)

private theorem weighted_bound {x y X Y : ℝ} {t : ℝ} (ht : t ∈ Set.Icc (0:ℝ) 1)
    (hx : |x| ≤ X) (hy : |y| ≤ Y) :
    |t*x+(1-t)*y| ≤ X+Y := by
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul,abs_of_nonneg ht.1,abs_of_nonneg (sub_nonneg.mpr ht.2)]
  exact add_le_add ((mul_le_of_le_one_left (abs_nonneg _) ht.2).trans hx)
    ((mul_le_of_le_one_left (abs_nonneg _) (sub_le_self _ ht.1)).trans hy)

private theorem incompatible {z : ℂ} (hz : ‖z‖ = 1) (hm : 0 < m)
    (hx : |amp n * z.re| ≤ 3)
    (hy : |amp n * (-(m:ℝ)*z.im)| ≤ 3*((n:ℝ)+1)) : False := by
  have hn : 0 < (n:ℝ)+1 := by positivity
  have hm' : (1:ℝ) ≤ m := by exact_mod_cast hm
  unfold amp at hx hy
  rw [abs_mul, abs_of_pos (by positivity)] at hx
  rw [abs_mul, abs_of_pos (by positivity),abs_mul, abs_neg, abs_of_pos (by positivity)] at hy
  have hr : |z.re| ≤ 3/10 := by
    nlinarith [mul_nonneg (Nat.cast_nonneg (α:=ℝ) n) (abs_nonneg z.re)]
  have hi : |z.im| ≤ 3/10 := by
    have hs : |z.im| ≤ (m:ℝ) * |z.im| := le_mul_of_one_le_left (abs_nonneg _) hm'
    apply le_of_mul_le_mul_left _ hn
    linarith only [hy, mul_le_mul_of_nonneg_left hs hn.le]
  have hsq : z.re^2 + z.im^2 = 1 := by
    rw [sq,sq,← normSq_apply, normSq_eq_norm_sq, hz, one_pow]
  have r := abs_le.mp hr
  have i := abs_le.mp hi
  nlinarith

def mix (n m d : ℕ) (u : Circle) (t : ℝ) (z : Circle) : ℝ :=
  amp n * mode (I * u) m z + (t * (2 * mode I m z * mode 1 d z) +
    (1-t) * mode I (n+1) z)

private theorem mix_slope (n m d : ℕ) (u : Circle) (t : ℝ) (z : Circle) :
    slope (mix n m d u t) z = amp n * mode (I * u * m * I) m z +
      (t * (2 * mode (I * m * I) m z * mode 1 d z +
          2 * mode I m z * mode (1 * d * I) d z) +
        (1-t) * mode (I * ((n+1 : ℕ):ℂ) * I) (n+1) z) := by
  have hf := (hasDerivAt_mode (I * u) m z).const_mul (amp n)
  have hg := (((hasDerivAt_mode I m z).const_mul 2).mul (hasDerivAt_mode 1 d z)).const_mul t
  have hh := (hasDerivAt_mode I (n+1) z).const_mul (1-t)
  simpa only [slope,mix,Pi.add_def,Pi.mul_def,Circle.exp_zero,mul_one]
    using (hf.add (hg.add hh)).deriv

private theorem twice_mul {x y X : ℝ} (hx : |x| ≤ X) (hy : |y| ≤ 1) :
    |2*x*y| ≤ 2*X := by
  rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
  exact (mul_le_of_le_one_right (by positivity) hy).trans (by gcongr)

theorem simple_mix (hm : 0 < m) (hd : m+d=n+1) (u : Circle) {t : ℝ}
    (ht : t ∈ Set.Icc (0:ℝ) 1) (z : Circle) (hz : mix n m d u t z = 0) :
    slope (mix n m d u t) z ≠ 0 := by
  intro hs
  unfold mix at hz
  rw [mix_slope] at hs
  apply incompatible (z := I * (u:ℂ) * (z:ℂ)^m) (n:=n) (by simp) hm
  · have hb := weighted_bound ht
      (twice_mul (mode_bound norm_I m z) (mode_bound norm_one d z))
      (mode_bound norm_I (n+1) z)
    change |amp n * mode (I * u) m z| ≤ 3
    rw [eq_neg_of_add_eq_zero_left hz,abs_neg]
    linarith only [hb]
  · have he : -(m:ℝ) * (I * (u:ℂ) * (z:ℂ)^m).im = mode (I * u * m * I) m z := by
      simp [mode]; ring
    have hb : |2 * mode (I * m * I) m z * mode 1 d z +
          2 * mode I m z * mode (1 * d * I) d z| ≤ 2*m + 2*(d:ℝ) := by
      apply (abs_add_le _ _).trans
      apply add_le_add (twice_mul (derivative_bound norm_I m z) (mode_bound norm_one d z))
      rw [mul_right_comm]
      exact twice_mul (derivative_bound norm_one d z) (mode_bound norm_I m z)
    have hh := weighted_bound ht hb (derivative_bound norm_I (n+1) z)
    rw [he,eq_neg_of_add_eq_zero_left hs,abs_neg]
    have hd' : (m:ℝ) + d = n+1 := by exact_mod_cast hd
    refine hh.trans ?_
    push_cast
    linarith only [hd']

end Dominant

end Arnold2001_5
