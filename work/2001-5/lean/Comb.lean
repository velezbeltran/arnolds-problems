module
public import Factor
public import CombModel
import Mathlib.MeasureTheory.Measure.Haar.Unique

/-!
# Realizing the simultaneous collision in the given coefficient space

Each additional level multiplies the derivative by twice a shifted
cosine. Oddness under inversion removes the constant mode at every step.
The leading harmonic retains its prescribed phase and amplitude.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open MeasureTheory MeasureTheory.Measure
variable {n : ℕ}

local instance : MeasurableSpace Circle := borel Circle
local instance : BorelSpace Circle := ⟨rfl⟩

private theorem avg_comb (t : Fin n → ℝ) : avg (comb t) = 0 := by
  have ho (z : Circle) : comb t z⁻¹ = -comb t z := by
    simp only [comb, mode, pow_one, Complex.I_mul_re, Circle.coe_inv_eq_conj,
      Complex.conj_re, Complex.conj_im, neg_neg, neg_mul]
  have h := integral_inv_eq_self (comb t) (haarMeasure ⊤ : Measure Circle)
  simp only [ho, integral_neg] at h
  unfold avg
  linarith only [h]

private theorem double_weight (a : Coeff n) (z : Circle) :
    weight 1 ((-2:ℝ) • ((0,a) : Aux n)) z = -2 * D a z := by
  have hs : synth n ((-2:ℝ) • ((0,a) : Aux n)) z = (-2:ℝ) * wave a z := by
    rw [map_smul,Pi.smul_apply,synth_apply,smul_eq_mul]
    simp
  change synth n ((-2:ℝ) • ((0,a) : Aux n)) z + _ = _
  rw [hs, D, mul_add, Circle.coe_one, mul_one]
  congr 1
  unfold mode
  rw [mul_assoc]
  simp

theorem comb_realized (t : Fin n → ℝ) : ∃ a : Coeff n, D a = comb t := by
  induction n with
  | zero =>
    refine ⟨0, ?_⟩
    funext z
    simp [D,wave,comb]
  | succ n ih =>
    obtain ⟨a,ha⟩ := ih (fun i => t i.succ)
    let p : Aux n := (-2:ℝ) • ((0,a) : Aux n)
    have he : (fun z => chord 1 (t 0) z * weight 1 p z) = comb t := by
      funext z
      rw [show weight 1 p z = -2 * D a z from double_weight a z, ha]
      have hh : chord 1 (t 0) z = t 0 - (z:ℂ).re := by simp [chord,mode]
      rw [hh, comb, comb, Fin.prod_univ_succ]
      ring
    have hz : avg (fun z => chord 1 (t 0) z * weight 1 p z) = 0 := by rw [he,avg_comb]
    exact ⟨_, (funext (lowerData_eq hz)).trans he⟩

def combCoeff (t : Fin n → ℝ) : Coeff n := (comb_realized t).choose

theorem comb_spec (t : Fin n → ℝ) (z : Circle) : D (combCoeff t) z = comb t z :=
  congrFun (comb_realized t).choose_spec z

theorem continuous_combCoeff (n : ℕ) : Continuous (@combCoeff n) := by
  have hc : Continuous (fun t : Fin n → ℝ => ((0,combCoeff t) : Aux n)) := by
    apply (LinearMap.isClosedEmbedding_of_injective
      (LinearMap.ker_eq_bot.mpr (synth_injective n))).isEmbedding.continuous_iff.mpr
    apply continuous_pi
    intro z
    have he (t : Fin n → ℝ) : wave (combCoeff t) z = comb t z - mode Complex.I (n+1) z :=
      eq_sub_of_add_eq (comb_spec t z)
    simp only [Function.comp_apply,synth_apply, zero_add,he, comb]
    fun_prop
  exact hc.snd

end Arnold2001_5
