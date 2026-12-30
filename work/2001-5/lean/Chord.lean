module
public import Model

/-!
# An oriented secant of the circle

The zero with positive angular derivative comes first. The formulas for
the oriented normal work for antipodal endpoints and need no angle lift.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5

open scoped ComplexConjugate
open Complex
variable {c u v : Circle} {s : ℝ}

structure ChordData (c : Circle) (s : ℝ) (u v : Circle) : Prop where
  range : s ∈ Set.Ioo (-1) 1
  ne : u ≠ v
  zeros : ∀ z, chord c s z = 0 ↔ z = u ∨ z = v
  pos : 0 < slope (chord c s) u
  neg : slope (chord c s) v < 0

private def coord (c z : Circle) : ℂ := conj (c:ℂ) * z

private theorem coord_sq (c z : Circle) : (coord c z).re^2 + (coord c z).im^2 = 1 := by
  rw [sq,sq,← normSq_apply]
  simp [coord]

private theorem coord_mul (c z : Circle) : (c:ℂ) * coord c z = z := by
  rw [coord, ← mul_assoc, ← Circle.coe_inv_eq_conj, Circle.coe_inv, mul_inv_cancel₀ c.coe_ne_zero,
    one_mul]

private theorem coord_inj (c : Circle) : Function.Injective (coord c) := by
  intro u v h
  apply Circle.ext
  rw [← coord_mul c u, ← coord_mul c v, h]

private theorem chord_eq (c : Circle) (s : ℝ) (z : Circle) :
    chord c s z = s - (coord c z).re := by simp only [chord, mode, coord, pow_one]

theorem chord_self (c : Circle) (s : ℝ) : chord c s c = s - 1 := by
  rw [chord_eq, coord, ← Circle.coe_inv_eq_conj, Circle.coe_inv,
    inv_mul_cancel₀ c.coe_ne_zero, one_re]

theorem chord_neg_self (c : Circle) (s : ℝ) : chord c s (-c) = s + 1 := by
  rw [chord_eq, coord, Circle.coe_neg, mul_neg, ← Circle.coe_inv_eq_conj, Circle.coe_inv,
    inv_mul_cancel₀ c.coe_ne_zero, neg_re, one_re, sub_neg_eq_add]

private theorem chord_deriv (c : Circle) (s : ℝ) (z : Circle) :
    HasDerivAt (fun t : ℝ => chord c s (z * Circle.exp t)) (coord c z).im 0 := by
  have he (t : ℝ) : chord c s (z * Circle.exp t) =
      s - ((coord c z).re * Real.cos t - (coord c z).im * Real.sin t) := by
    rw [chord_eq, coord, Circle.coe_mul, ← mul_assoc, Circle.coe_exp, mul_re,
      exp_ofReal_mul_I_re, exp_ofReal_mul_I_im]
    rfl
  simp only [he]
  simpa using (((Real.hasDerivAt_cos 0).const_mul (coord c z).re).sub
    ((Real.hasDerivAt_sin 0).const_mul (coord c z).im)).const_sub s

theorem chord_hasDerivAt (c : Circle) (s : ℝ) (z : Circle) :
    HasDerivAt (fun t : ℝ => chord c s (z * Circle.exp t)) (slope (chord c s) z) 0 := by
  rw [slope, (chord_deriv c s z).deriv]
  exact chord_deriv c s z

private theorem slope_eq (c : Circle) (s : ℝ) (z : Circle) :
    slope (chord c s) z = (coord c z).im := (chord_deriv c s z).deriv

private theorem dist_pos (h : u ≠ v) : 0 < ‖(v:ℂ) - u‖ :=
  norm_pos_iff.mpr (sub_ne_zero.mpr (mt Circle.coe_inj.mp h.symm))

open scoped Classical in
def center (u v : Circle) : Circle :=
  if h : u ≠ v then
    ⟨I * ((v:ℂ) - u) / ↑‖(v:ℂ)-u‖, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_div, norm_mul, norm_I, one_mul, norm_real, Real.norm_of_nonneg (norm_nonneg _),
        div_self (dist_pos h).ne'])⟩
  else 1

def level (u v : Circle) : ℝ := (conj (center u v : ℂ) * u).re

theorem center_coe (h : u ≠ v) : (center u v : ℂ) = I * ((v:ℂ)-u) / ↑‖(v:ℂ)-u‖ := by
  simp [center,h]

theorem continuousAt_center (h : u ≠ v) :
    ContinuousAt (fun q : Circle × Circle => center q.1 q.2) (u,v) := by
  have hg : Continuous (fun q : Circle × Circle => (q.2:ℂ) - q.1) := by fun_prop
  have hp : (v:ℂ) - u ≠ 0 := norm_pos_iff.mp (dist_pos h)
  have hdiv : ContinuousAt (fun q : Circle × Circle =>
      I * ((q.2:ℂ) - q.1) / (‖(q.2:ℂ)-q.1‖:ℂ)) (u,v) := by
    exact (continuousAt_const.mul hg.continuousAt).div
      (continuous_ofReal.comp hg.norm).continuousAt (by simp [hp])
  refine (Topology.IsInducing.continuousAt_iff Topology.IsInducing.subtypeVal).mpr ?_
  refine hdiv.congr_of_eventuallyEq ?_
  filter_upwards [hg.continuousAt.eventually_ne hp] with q hq
  exact center_coe (fun he => hq (by rw [he, sub_self]))

theorem continuousAt_level (h : u ≠ v) :
    ContinuousAt (fun q : Circle × Circle => level q.1 q.2) (u,v) := by
  unfold level
  have h' := continuousAt_center h
  fun_prop

private theorem chord_of_coord (hu : (coord c u).re = s) (hv : (coord c v).re = s)
    (hpos : 0 < (coord c u).im) (hneg : (coord c v).im < 0) : ChordData c s u v := by
  have hua := coord_sq c u
  have hva := coord_sq c v
  rw [hu] at hua
  rw [hv] at hva
  have him : (coord c u).im = -(coord c v).im := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (show (coord c u).im^2 = (coord c v).im^2 by linarith)
      with h | h
    · linarith
    · exact h
  refine ⟨?_, ?_, ?_, by rwa [slope_eq], by rwa [slope_eq]⟩
  · have hr : s^2 < 1 := by linarith [sq_pos_of_pos hpos]
    exact abs_lt.mp ((sq_lt_one_iff_abs_lt_one _).mp hr)
  · rintro rfl
    linarith
  · intro z
    rw [chord_eq, sub_eq_zero]
    constructor
    · intro hz
      have hza := coord_sq c z
      rw [← hz] at hza
      have heq : (coord c z).im^2 = (coord c u).im^2 := by linarith
      rcases sq_eq_sq_iff_eq_or_eq_neg.mp heq with he | he
      · exact Or.inl (coord_inj c (Complex.ext (hz.symm.trans hu.symm) he))
      · exact Or.inr (coord_inj c (Complex.ext (hz.symm.trans hv.symm) (by linarith)))
    · rintro (rfl | rfl)
      · exact hu.symm
      · exact hv.symm

private theorem coord_diff (c u v : Circle) :
    I * ((v : ℂ)-u) = (c:ℂ)*(I*(coord c v - coord c u)) := by
  rw [mul_left_comm (c:ℂ), mul_sub (c:ℂ), coord_mul, coord_mul]

theorem chord_data (h : u ≠ v) : ChordData (center u v) (level u v) u v := by
  let c := center u v
  have hd := dist_pos h
  have he : I * (coord c v - coord c u) = (‖(v:ℂ)-u‖:ℂ) := by
    apply mul_left_cancel₀ c.coe_ne_zero
    rw [← coord_diff]
    conv_rhs => rw [show (c:ℂ) = _ from center_coe h, div_mul_cancel₀ _ (by exact_mod_cast hd.ne')]
  have hr := congrArg Complex.im he
  have hi := congrArg Complex.re he
  rw [I_mul_im, sub_re, ofReal_im, sub_eq_zero] at hr
  rw [I_mul_re, sub_im, ofReal_re] at hi
  have h1 := coord_sq c u
  have h2 := coord_sq c v
  rw [hr] at h2
  have hsum : (coord c u).im = -(coord c v).im := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (show (coord c u).im^2 = (coord c v).im^2 by linarith)
      with hh | hh
    · linarith
    · exact hh
  exact chord_of_coord (c := c) (s := level u v) rfl hr (by linarith) (by linarith)

theorem ChordData.center_eq (h : ChordData c s u v) : center u v = c := by
  have hu := (h.zeros u).mpr (Or.inl rfl)
  have hv := (h.zeros v).mpr (Or.inr rfl)
  rw [chord_eq, sub_eq_zero] at hu hv
  have hp := h.pos
  have hn := h.neg
  rw [slope_eq] at hp hn
  let r := (coord c u).im - (coord c v).im
  have hr : 0 < r := by unfold r; linarith
  have he : I * ((v:ℂ)-u) = (c:ℂ)*(r:ℂ) := by
    rw [coord_diff]
    congr 1
    apply Complex.ext
    · rw [I_mul_re, sub_im, ofReal_re, neg_sub]
    · rw [I_mul_im, sub_re, ofReal_im, ← hu, ← hv, sub_self]
  have he' := congrArg norm he
  rw [norm_mul, norm_I, one_mul, norm_mul, c.norm_coe, one_mul, norm_real,
    Real.norm_of_nonneg hr.le] at he'
  apply Circle.ext
  rw [center_coe h.ne, he, he', mul_div_cancel_right₀ _ (by exact_mod_cast hr.ne')]

theorem ChordData.level_eq (h : ChordData c s u v) : level u v = s := by
  have hu := (h.zeros u).mpr (Or.inl rfl)
  rw [chord_eq, sub_eq_zero] at hu
  rw [level, h.center_eq]
  exact hu.symm

private def unitPt (s r : ℝ) (h : s^2 + r^2 = 1) : Circle :=
  ⟨⟨s,r⟩,mem_sphere_zero_iff_norm.mpr (by
    rw [Complex.norm_def, normSq_apply]
    change Real.sqrt (s*s + r*r) = 1
    rw [← sq, ← sq, h, Real.sqrt_one])⟩

private theorem coord_mul_left (c z : Circle) : coord c (c*z) = z := by
  rw [coord, Circle.coe_mul, ← mul_assoc, ← Circle.coe_inv_eq_conj, Circle.coe_inv,
    inv_mul_cancel₀ c.coe_ne_zero, one_mul]

theorem chord_exists (c : Circle) (hs : s ∈ Set.Ioo (-1) 1) :
    ∃ u v, ChordData c s u v := by
  have hh : 0 < 1 - s^2 :=
    sub_pos.mpr ((sq_lt_one_iff_abs_lt_one _).mpr (abs_lt.mpr hs))
  let r := Real.sqrt (1-s^2)
  have hr : 0 < r := Real.sqrt_pos.mpr hh
  have hp : s^2 + r^2 = 1 := by unfold r; rw [Real.sq_sqrt hh.le]; ring
  have hn : s^2 + (-r)^2 = 1 := by rw [neg_sq, hp]
  refine ⟨c * unitPt s r hp, c * unitPt s (-r) hn, chord_of_coord ?_ ?_ ?_ ?_⟩
  · rw [coord_mul_left]; rfl
  · rw [coord_mul_left]; rfl
  · rw [coord_mul_left]; exact hr
  · rw [coord_mul_left]; exact neg_lt_zero.mpr hr

theorem chord_neg (c : Circle) (s : ℝ) (z : Circle) : chord (-c) (-s) z = -chord c s z := by
  simp only [chord, mode, Circle.coe_neg, map_neg, neg_mul, neg_re]
  ring

theorem center_swap (h : u ≠ v) : center v u = -center u v := by
  apply Circle.ext
  rw [center_coe h.symm, Circle.coe_neg, center_coe h, norm_sub_rev (u:ℂ),
    ← neg_sub (v:ℂ), mul_neg, neg_div]

theorem level_swap (h : u ≠ v) : level v u = -level u v := by
  have he := ((chord_data h).zeros v).mpr (Or.inr rfl)
  rw [chord_eq, sub_eq_zero] at he
  rw [he, level, center_swap h, Circle.coe_neg, map_neg, neg_mul, neg_re]
  rfl

theorem ChordData.unique {u' v' : Circle} (h : ChordData c s u v)
    (h' : ChordData c s u' v') : u = u' ∧ v = v' := by
  constructor
  · rcases (h'.zeros u).mp ((h.zeros u).mpr (Or.inl rfl)) with he | he
    · exact he
    · have := h.pos
      rw [he] at this
      exact (this.not_ge h'.neg.le).elim
  · rcases (h'.zeros v).mp ((h.zeros v).mpr (Or.inr rfl)) with he | he
    · have := h.neg
      rw [he] at this
      exact (this.not_ge h'.pos.le).elim
    · exact he

end Arnold2001_5
