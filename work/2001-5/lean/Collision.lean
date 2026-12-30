module
public import CombModel
public import DegreeTwo

/-! # The order of contact at the common collision -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped Real
variable {n r : ℕ}

theorem collision_formula (n : ℕ) (z : Circle) :
    comb (fun _ : Fin n => 1) z = -(z:ℂ).im * (2*((z:ℂ).re - 1))^n := by
  simp [comb,mode]

theorem collision_zeros (n : ℕ) (z : Circle) :
    comb (fun _ : Fin n => 1) z = 0 ↔ z = 1 ∨ z = -1 := by
  rw [collision_formula, ← real_axis]
  constructor
  · intro h
    rcases mul_eq_zero.mp h with hm | hp
    · exact neg_eq_zero.mp hm
    · have hne : n ≠ 0 := by intro e; simp [e] at hp
      have he := sub_eq_zero.mp ((mul_eq_zero.mp ((pow_eq_zero_iff hne).mp hp)).resolve_left
        (by norm_num))
      nlinarith [unit_circle_eq z]
  · intro h
    rw [h,neg_zero,zero_mul]

private theorem collision_deriv (n : ℕ) (z : Circle) (hz : (z:ℂ).im = 0) :
    slope (comb (fun _ : Fin n => 1)) z = -(z:ℂ).re * (2*((z:ℂ).re - 1))^n := by
  have h := (hasDerivAt_mode Complex.I 1 z).fun_mul
    ((((hasDerivAt_mode 1 1 z).sub_const 1).const_mul 2).fun_pow n)
  simpa [slope,comb,mode,hz] using h.deriv

theorem collision_slope {n : ℕ} (hn : 0 < n) :
    slope (comb (fun _ : Fin n => 1)) 1 = 0 := by
  rw [collision_deriv n 1 (by simp)]
  simp [zero_pow hn.ne']

theorem antipode_slope (n : ℕ) :
    slope (comb (fun _ : Fin n => 1)) (-1) = (-4)^n := by
  rw [collision_deriv n (-1) (by simp)]
  norm_num

theorem antipode_simple (n : ℕ) :
    slope (comb (fun _ : Fin n => 1)) (-1) ≠ 0 := by
  rw [antipode_slope]
  exact pow_ne_zero _ (by norm_num)

private theorem collision_ratio (n : ℕ) {x : ℝ} (hx : x ≠ 0) :
    comb (fun _ : Fin n => 1) (Circle.exp x) / x^(2*n+1) =
      -(Real.sin x / x) * (-(2*Real.sin (x/2) / x)^2)^n := by
  have hc : 2*(Real.cos x - 1) = -(2*Real.sin (x/2))^2 := by
    have ht := Real.cos_two_mul (x/2)
    rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)] at ht
    nlinarith [Real.sin_sq (x/2)]
  rw [collision_formula, Circle.coe_exp, Complex.exp_ofReal_mul_I_re,
    Complex.exp_ofReal_mul_I_im, hc,pow_succ x (2*n),pow_mul x,div_pow,
    ← neg_div (x^2),div_pow]
  field_simp

/-- A nonzero leading coefficient at order 2n+1. At the antipodal
point the other zero remains simple, so the full count is accounted for. -/
theorem collision_order (n : ℕ) :
    Tendsto (fun x : ℝ => comb (fun _ : Fin n => 1) (Circle.exp x) / x^(2*n+1))
      (𝓝[≠] 0) (𝓝 ((-1:ℝ)^(n+1))) := by
  have h1 : Tendsto (fun x : ℝ => Real.sin x / x) (𝓝[≠] 0) (𝓝 1) := by
    have h := (Real.hasDerivAt_sin 0).tendsto_slope
    rw [show _root_.slope Real.sin 0 = fun x => Real.sin x / x by
      ext x; simp [slope_def_field]] at h
    simpa using h
  have h2 : Tendsto (fun x : ℝ => 2*Real.sin (x/2) / x) (𝓝[≠] 0) (𝓝 1) := by
    have h := ((((hasDerivAt_id' (0:ℝ)).div_const 2).sin).const_mul 2).tendsto_slope
    rw [show _root_.slope (fun x : ℝ => 2*Real.sin (x/2)) 0 =
       fun x => 2*Real.sin (x/2)/x by ext x; simp [slope_def_field]] at h
    norm_num at h
    exact h
  have h := h1.neg.mul (((h2.pow 2).neg).pow n)
  rw [one_pow, ← pow_succ'] at h
  apply h.congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  exact (collision_ratio n hx).symm

end Arnold2001_5
