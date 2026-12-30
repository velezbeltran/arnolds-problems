module
public import Morse
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# The exact discriminant for the second harmonic

Solving the two equations for degeneracy in the derivative coefficients
gives a cubic parametrization. The same map on the whole plane straightens
the discriminant to a circle without singling out a branch of its inverse.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Complex

theorem D_two (a : Coeff 1) (z : Circle) :
    D a z = (a 0).re * (z:ℂ).re - (a 0).im * (z:ℂ).im - 2*(z:ℂ).re*(z:ℂ).im := by
  simp [D, wave, mode, pow_two]
  ring

theorem slope_two (a : Coeff 1) (z : Circle) :
    slope (D a) z = -(a 0).re * (z:ℂ).im - (a 0).im * (z:ℂ).re -
      2*(z:ℂ).re^2 + 2*(z:ℂ).im^2 := by
  simp [slope_D, mode, pow_two]
  ring

theorem double_zero_iff (a : Coeff 1) (z : Circle) :
    D a z = 0 ∧ slope (D a) z = 0 ↔
      (a 0).re = 2*(z:ℂ).im^3 ∧ (a 0).im = -2*(z:ℂ).re^3 := by
  rw [D_two, slope_two]
  have h := z.normSq_coe
  rw [normSq_apply] at h
  constructor
  · rintro ⟨hf,hg⟩
    constructor
    · linear_combination (z:ℂ).re * hf - (z:ℂ).im * hg - (a 0).re * h
    · linear_combination -(z:ℂ).im * hf - (z:ℂ).re * hg - (a 0).im * h
  · rintro ⟨ha,hb⟩
    rw [ha, hb]
    constructor
    · linear_combination (2*(z:ℂ).re*(z:ℂ).im) * h
    · linear_combination (2*((z:ℂ).re^2 - (z:ℂ).im^2)) * h

theorem cube_onto : Function.Surjective (fun x : ℝ => x^3) := by
  intro y
  let b := |y|+1
  have hp : 1 ≤ b := by unfold b; simp
  have hb : |y| ≤ b^3 :=
    (le_add_of_nonneg_right (by norm_num : (0 : ℝ) ≤ 1)).trans
      (le_self_pow₀ hp (by decide))
  obtain ⟨x,_,hx⟩ := intermediate_value_Icc (show -b ≤ b by linarith)
    (show Continuous (fun x : ℝ => x^3) by fun_prop).continuousOn
    (show y ∈ Set.Icc ((-b)^3) (b^3) from ⟨by rw [Odd.neg_pow (by decide)]
                                              exact (abs_le.mp hb).1, (abs_le.mp hb).2⟩)
  exact ⟨x,hx⟩

def realCube : ℝ ≃ₜ ℝ :=
  (StrictMono.orderIsoOfSurjective _ (Odd.strictMono_pow (n:=3) (by decide)) cube_onto).toHomeomorph

@[simp] theorem realCube_apply (x : ℝ) : realCube x = x^3 := rfl

def astroidChart : ℂ ≃ₜ Coeff 1 where
  toFun z _ := ⟨2*z.im^3, -2*z.re^3⟩
  invFun a := ⟨realCube.symm ((a 0).im/(-2)), realCube.symm ((a 0).re/2)⟩
  left_inv z := by
    apply Complex.ext
    · change realCube.symm (-2*z.re^3/(-2)) = z.re
      rw [show -2*z.re^3/(-2) = realCube z.re by rw [realCube_apply]; ring,
        Homeomorph.symm_apply_apply]
    · change realCube.symm (2*z.im^3/2) = z.im
      rw [show 2*z.im^3/2 = realCube z.im by rw [realCube_apply]; ring,
        Homeomorph.symm_apply_apply]
  right_inv a := by
    funext i
    rw [Subsingleton.elim i 0]
    apply Complex.ext
    · change 2*realCube (realCube.symm ((a 0).re/2)) = (a 0).re
      rw [Homeomorph.apply_symm_apply]; ring
    · change -2*realCube (realCube.symm ((a 0).im/(-2))) = (a 0).im
      rw [Homeomorph.apply_symm_apply]; ring
  continuous_toFun := by simp only [Complex.mk_eq_add_mul_I]; fun_prop
  continuous_invFun := by simp only [Complex.mk_eq_add_mul_I]; fun_prop

theorem double_zero_chart (a : Coeff 1) (z : Circle) :
    D a z = 0 ∧ slope (D a) z = 0 ↔ a = astroidChart z := by
  rw [double_zero_iff]
  constructor
  · rintro ⟨hr,hi⟩
    funext i
    rw [Subsingleton.elim i 0]
    exact Complex.ext hr hi
  · rintro rfl
    exact ⟨rfl,rfl⟩

def gauge (a : Coeff 1) : ℝ := ‖astroidChart.symm a‖

theorem continuous_gauge : Continuous gauge := astroidChart.symm.continuous.norm

@[simp] theorem gauge_chart (w : ℂ) : gauge (astroidChart w) = ‖w‖ := by
  rw [gauge, Homeomorph.symm_apply_apply]

theorem astroid_iff (a : Coeff 1) :
    (∃ z : Circle, D a z = 0 ∧ slope (D a) z = 0) ↔ gauge a = 1 := by
  simp only [double_zero_chart]
  constructor
  · rintro ⟨z,rfl⟩
    exact (gauge_chart z).trans z.norm_coe
  · intro h
    exact ⟨⟨astroidChart.symm a,mem_sphere_zero_iff_norm.mpr h⟩,
      (astroidChart.apply_symm_apply a).symm⟩

theorem astroid_simple {a : Coeff 1} (h : gauge a ≠ 1) (z : Circle) (hz : D a z = 0) :
    slope (D a) z ≠ 0 :=
  fun he => h ((astroid_iff a).mp ⟨z,hz,he⟩)

def astroidInterior : {a : Coeff 1 // gauge a < 1} ≃ₜ ℂ :=
  (astroidChart.symm.subtype (q := fun z => z ∈ Metric.ball (0:ℂ) 1)
    fun _ => mem_ball_zero_iff.symm).trans Homeomorph.unitBall.symm

/-- Radius one is the lower endpoint of the exterior. Its excess is positive
and the logarithm converts that excess into a free real coordinate. -/
def outsideUnitCircle : {z : ℂ // 1 < ‖z‖} ≃ₜ Circle × ℝ where
  toFun z :=
    (⟨z.val/(‖z.val‖:ℂ),mem_sphere_zero_iff_norm.mpr (by
      rw [norm_div, norm_real, Real.norm_of_nonneg (norm_nonneg _),
        div_self (zero_lt_one.trans z.property).ne'])⟩,Real.log (‖z.val‖-1))
  invFun p :=
    ⟨(p.1:ℂ) * ((Real.exp p.2 + 1 : ℝ) : ℂ), by
      rw [norm_mul, Circle.norm_coe, one_mul, norm_real, Real.norm_of_nonneg (by positivity)]
      exact lt_add_of_pos_left _ (Real.exp_pos _)⟩
  left_inv z := by
    apply Subtype.ext
    change z.val/(‖z.val‖:ℂ) * ((Real.exp (Real.log (‖z.val‖-1)) + 1 : ℝ) : ℂ) = z.val
    rw [Real.exp_log (sub_pos.mpr z.property), sub_add_cancel, div_mul_cancel₀]
    exact_mod_cast (zero_lt_one.trans z.property).ne'
  right_inv p := by
    have hp : ‖(p.1:ℂ)*((Real.exp p.2 + 1 : ℝ):ℂ)‖ = Real.exp p.2 + 1 := by
      rw [norm_mul, Circle.norm_coe, one_mul, norm_real, Real.norm_of_nonneg (by positivity)]
    apply Prod.ext
    · apply Circle.ext
      change (p.1:ℂ)*((Real.exp p.2 + 1 : ℝ):ℂ) /
        (‖(p.1:ℂ)*((Real.exp p.2 + 1 : ℝ):ℂ)‖:ℂ) = _
      rw [hp, mul_div_cancel_right₀ _ (by exact_mod_cast (show 0 < Real.exp p.2 + 1 by positivity).ne')]
    · change Real.log (‖(p.1:ℂ)*((Real.exp p.2 + 1 : ℝ):ℂ)‖ - 1) = _
      rw [hp, add_sub_cancel_right, Real.log_exp]
  continuous_toFun := by
    apply Continuous.prodMk
    · apply Continuous.subtype_mk
      exact continuous_subtypeVal.div (continuous_ofReal.comp continuous_subtypeVal.norm)
        fun z => ofReal_ne_zero.mpr (zero_lt_one.trans z.property).ne'
    · exact (continuous_subtypeVal.norm.sub continuous_const).log
        fun z => (sub_pos.mpr z.property).ne'
  continuous_invFun := by
    apply Continuous.subtype_mk
    fun_prop

def astroidExterior : {a : Coeff 1 // 1 < gauge a} ≃ₜ Circle × ℝ :=
  (astroidChart.symm.subtype (q := fun z => 1 < ‖z‖) fun _ => Iff.rfl).trans outsideUnitCircle

@[simp] theorem astroidChart_re (w : ℂ) : (astroidChart w 0).re = 2*w.im^3 := rfl

@[simp] theorem astroidChart_im (w : ℂ) : (astroidChart w 0).im = -2*w.re^3 := rfl

theorem astroid_interior_eq :
    {a : Coeff 1 | gauge a < 1} = astroidChart.symm ⁻¹' Metric.ball (0:ℂ) 1 := by
  ext a
  exact mem_ball_zero_iff.symm

theorem astroid_exterior_eq :
    {a : Coeff 1 | 1 < gauge a} = astroidChart.symm ⁻¹' (Metric.closedBall (0:ℂ) 1)ᶜ := by
  ext a
  simp [gauge]

theorem astroid_boundary_eq :
    {a : Coeff 1 | gauge a = 1} = astroidChart.symm ⁻¹' Metric.sphere (0:ℂ) 1 := by
  ext a
  exact mem_sphere_zero_iff_norm.symm

theorem frontier_inside :
    frontier {a : Coeff 1 | gauge a < 1} = {a : Coeff 1 | gauge a = 1} := by
  rw [astroid_interior_eq, ← Homeomorph.preimage_frontier, frontier_ball _ one_ne_zero,
    ← astroid_boundary_eq]

theorem frontier_outside :
    frontier {a : Coeff 1 | 1 < gauge a} = {a : Coeff 1 | gauge a = 1} := by
  rw [astroid_exterior_eq, ← Homeomorph.preimage_frontier, frontier_compl,
    frontier_closedBall _ one_ne_zero, ← astroid_boundary_eq]

theorem closure_inside :
    closure {a : Coeff 1 | gauge a < 1} = {a : Coeff 1 | gauge a ≤ 1} := by
  rw [astroid_interior_eq, ← Homeomorph.preimage_closure, closure_ball _ one_ne_zero]
  ext a
  exact mem_closedBall_zero_iff

def astroidClosed : {a : Coeff 1 // gauge a ≤ 1} ≃ₜ Metric.closedBall (0:ℂ) 1 :=
  astroidChart.symm.subtype (q := fun z => z ∈ Metric.closedBall (0:ℂ) 1)
    fun _ => mem_closedBall_zero_iff.symm

def astroidBoundary : {a : Coeff 1 // gauge a = 1} ≃ₜ Circle :=
  astroidChart.symm.subtype (q := fun z => z ∈ Metric.sphere (0:ℂ) 1)
    fun _ => mem_sphere_zero_iff_norm.symm

end Arnold2001_5
