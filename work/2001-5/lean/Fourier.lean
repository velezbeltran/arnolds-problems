module
public import Model
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Function.LocallyIntegrable

/-!
# Fourier coordinates and the zero-mean condition

Use normalized Haar measure on the circle. A positive weight allows
exactly one chord with a prescribed normal and weighted mean zero.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open MeasureTheory MeasureTheory.Measure
open scoped ComplexConjugate Real
variable {n k : ℕ}

local instance : MeasurableSpace Circle := borel Circle
local instance : BorelSpace Circle := ⟨rfl⟩
local notation "μ" => (haarMeasure ⊤ : Measure Circle)
local instance : IsProbabilityMeasure μ := IsProbabilityMeasure.mk haarMeasure_self

def avg (f : Circle → ℝ) : ℝ := ∫ z, f z ∂μ

private theorem integrable_circle {E : Type*} [NormedAddCommGroup E] {f : Circle → E}
    (hf : Continuous f) : Integrable f μ :=
  hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem avg_const (b : ℝ) : avg (fun _ => b) = b := by
  simp [avg]

theorem avg_add {f g : Circle → ℝ} (hf : Continuous f) (hg : Continuous g) :
    avg (fun z => f z + g z) = avg f + avg g :=
  integral_add (integrable_circle hf) (integrable_circle hg)

theorem avg_sub {f g : Circle → ℝ} (hf : Continuous f) (hg : Continuous g) :
    avg (fun z => f z - g z) = avg f - avg g :=
  integral_sub (integrable_circle hf) (integrable_circle hg)

theorem avg_pos {f : Circle → ℝ} (hf : Continuous f) (hp : ∀ z, 0 < f z) : 0 < avg f :=
  integral_pos_of_integrable_nonneg_ne_zero hf (integrable_circle hf)
    (fun z => (hp z).le) (hp 1).ne'

theorem avg_lt {f g : Circle → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hle : ∀ z, f z ≤ g z) {z : Circle} (hz : f z < g z) : avg f < avg g := by
  rw [← sub_pos, ← avg_sub hg hf]
  exact integral_pos_of_integrable_nonneg_ne_zero (hg.sub hf) (integrable_circle (hg.sub hf))
    (fun t => sub_nonneg.mpr (hle t)) (sub_pos.mpr hz).ne'

private theorem power_half_turn {j : ℕ} (hj : 0 < j) :
    (Circle.exp (π/j) : ℂ)^j = -1 := by
  have hj' : (j : ℝ) ≠ 0 := by positivity
  rw [← Circle.coe_pow, ← Circle.exp_natCast_mul, mul_div_cancel₀ _ hj',
    Circle.coe_exp, Complex.exp_pi_mul_I]

theorem avg_mode (a : ℂ) {j : ℕ} (hj : 0 < j) : avg (mode a j) = 0 := by
  apply integral_eq_zero_of_mul_left_eq_neg (g := Circle.exp (π/j))
  intro z
  unfold mode
  rw [Circle.coe_mul, mul_pow, power_half_turn hj, neg_one_mul, mul_neg, Complex.neg_re]

theorem avg_wave (a : Coeff n) : avg (wave a) = 0 := by
  unfold avg wave
  rw [integral_finsetSum _ (fun i _ => integrable_circle (by unfold mode; fun_prop))]
  exact Finset.sum_eq_zero fun i _ => avg_mode (a i) (Nat.succ_pos _)

theorem avg_D (a : Coeff n) : avg (D a) = 0 := by
  unfold D
  rw [avg_add (by unfold wave mode; fun_prop) (by unfold mode; fun_prop), avg_wave,
    avg_mode _ (Nat.succ_pos _), zero_add]

private theorem avg_pow {j : ℕ} (hj : 0 < j) : (∫ z : Circle, (z:ℂ)^j ∂μ) = 0 := by
  apply integral_eq_zero_of_mul_left_eq_neg (g := Circle.exp (π/j))
  intro z
  rw [Circle.coe_mul, mul_pow, power_half_turn hj, neg_one_mul]

private theorem avg_cross (j k : ℕ) :
    (∫ z : Circle, (z:ℂ)^j * conj ((z:ℂ)^k) ∂μ) = if j = k then 1 else 0 := by
  have hi (z : Circle) : conj (z:ℂ) = (z:ℂ)⁻¹ := by
    rw [← Circle.coe_inv_eq_conj, Circle.coe_inv]
  rcases lt_trichotomy j k with h | rfl | h
  · rw [ite_eq_right h.ne]
    apply integral_eq_zero_of_mul_left_eq_neg (g := Circle.exp (π/((k-j:ℕ):ℝ)))
    intro z
    have ht (w : Circle) : (w:ℂ)^j * conj ((w:ℂ)^k) = ((w:ℂ)^(k-j))⁻¹ := by
      rw [map_pow, hi, inv_pow, pow_sub₀ _ (Circle.coe_ne_zero w) h.le, mul_inv_rev, inv_inv]
    rw [ht, ht, Circle.coe_mul, mul_pow, power_half_turn (Nat.sub_pos_of_lt h),
      neg_one_mul, inv_neg]
  · have ht (z : Circle) : (z:ℂ)^j * conj ((z:ℂ)^j) = 1 := by
      rw [map_pow, hi, inv_pow, mul_inv_cancel₀ (pow_ne_zero _ (Circle.coe_ne_zero _))]
    simp only [ht, ite_true]
    simp
  · rw [ite_eq_right h.ne']
    have ht (z : Circle) : (z:ℂ)^j * conj ((z:ℂ)^k) = (z:ℂ)^(j-k) := by
      rw [map_pow, hi, inv_pow, pow_sub₀ _ (Circle.coe_ne_zero z) h.le]
    simp only [ht]
    exact avg_pow (Nat.sub_pos_of_lt h)

/-- Twice the conjugate of the coefficient at a positive frequency,
using the complex Fourier normalization. -/
private def extract (f : Circle → ℝ) (j : ℕ) : ℂ :=
  ∫ z : Circle, (z:ℂ)^j * ((2*f z : ℝ):ℂ) ∂μ

private theorem extract_mode (a : ℂ) {j : ℕ} (hj : 0 < j) (k : ℕ) :
    extract (mode a k) j = if j = k then conj a else 0 := by
  have hex (z : Circle) : (z:ℂ)^j * ((2*mode a k z : ℝ):ℂ) =
      a*(z:ℂ)^(j+k) + conj a*((z:ℂ)^j * conj ((z:ℂ)^k)) := by
    unfold mode
    rw [← Complex.add_conj, map_mul, pow_add]
    ring
  unfold extract
  simp only [hex]
  rw [integral_add (integrable_circle (by fun_prop)) (integrable_circle (by fun_prop)),
    integral_const_mul, integral_const_mul, avg_pow (by omega : 0 < j+k), avg_cross]
  split <;> simp

private theorem extract_wave (a : Coeff n) (i : Fin n) :
    extract (wave a) (i.val+1) = conj (a i) := by
  unfold extract wave
  simp only [Finset.mul_sum, Complex.ofReal_sum]
  rw [integral_finsetSum _ (fun j _ => integrable_circle (by unfold mode; fun_prop))]
  change (∑ j : Fin n, extract (mode (a j) (j.val+1)) (i.val+1)) = _
  simp [extract_mode, Fin.ext_iff.symm]

theorem wave_injective : Function.Injective (@wave n) := by
  intro a b h
  funext i
  apply (starRingEnd ℂ).injective
  rw [← extract_wave, ← extract_wave, h]

theorem aux_injective : Function.Injective (fun p : Aux k => fun z => p.1 + wave p.2 z) := by
  intro a b h
  have he := congrArg avg h
  change avg (fun z => a.1 + wave a.2 z) = avg (fun z => b.1 + wave b.2 z) at he
  have hmean (p : Aux k) : avg (fun z => p.1 + wave p.2 z) = p.1 := by
    rw [avg_add continuous_const (by unfold wave mode; fun_prop), avg_const, avg_wave, add_zero]
  rw [hmean, hmean] at he
  refine Prod.ext he (wave_injective (funext fun z => ?_))
  have hz : a.1 + wave a.2 z = b.1 + wave b.2 z := congrFun h z
  exact add_left_cancel (he ▸ hz : b.1 + wave a.2 z = b.1 + wave b.2 z)

/-- The projected barycenter of a weighted circle. -/
def balance (c : Circle) (W : Circle → ℝ) : ℝ :=
  avg (fun z => mode (conj (c:ℂ)) 1 z * W z) / avg W

theorem balance_iff (c : Circle) (s : ℝ) {W : Circle → ℝ} (hw : Continuous W)
    (hp : ∀ z, 0 < W z) :
    avg (fun z => chord c s z * W z) = 0 ↔ s = balance c W := by
  unfold balance chord
  simp only [sub_mul]
  rw [avg_sub (f := fun z => s * W z) (g := fun z => mode (conj (c:ℂ)) 1 z * W z)
    (continuous_const.mul hw) (by unfold mode; fun_prop), eq_div_iff (avg_pos hw hp).ne',
    sub_eq_zero]
  unfold avg
  rw [integral_const_mul]

theorem balance_mem (c : Circle) {W : Circle → ℝ} (hw : Continuous W) (hp : ∀ z, 0 < W z) :
    balance c W ∈ Set.Ioo (-1) 1 := by
  let F := mode (conj (c:ℂ)) 1
  have hf : Continuous F := by unfold F mode; fun_prop
  have hb (z : Circle) : -1 ≤ F z ∧ F z ≤ 1 := by
    apply abs_le.mp
    unfold F mode
    exact (Complex.abs_re_le_norm _).trans (by simp)
  have hunit : conj (c:ℂ) * (c:ℂ) = 1 := by
    rw [← Circle.coe_inv_eq_conj, ← Circle.coe_mul, inv_mul_cancel, Circle.coe_one]
  have h1 : F c = 1 := by unfold F mode; rw [pow_one, hunit, Complex.one_re]
  have h2 : F (-c) = -1 := by unfold F mode; rw [pow_one, Circle.coe_neg, mul_neg, hunit]; simp
  unfold balance
  rw [Set.mem_Ioo, lt_div_iff₀ (avg_pos hw hp), div_lt_iff₀ (avg_pos hw hp),
    neg_one_mul, one_mul]
  constructor
  · have hg : avg (fun z => -W z) = -avg W := integral_neg _
    rw [← hg]
    apply avg_lt hw.neg (hf.mul hw) _ (z := c)
    · change -W c < F c * W c
      rw [h1, one_mul]
      linarith [hp c]
    · intro z
      simpa only [neg_one_mul] using! mul_le_mul_of_nonneg_right (hb z).1 (hp z).le
  · apply avg_lt (hf.mul hw) hw _ (z := -c)
    · change F (-c) * W (-c) < W (-c)
      rw [h2, neg_one_mul]
      linarith [hp (-c)]
    · intro z
      simpa only [one_mul] using! mul_le_mul_of_nonneg_right (hb z).2 (hp z).le

theorem continuous_avg {X : Type*} [TopologicalSpace X] {W : X → Circle → ℝ}
    (hw : Continuous (Function.uncurry W)) : Continuous (fun x => avg (W x)) := by
  have hl : LipschitzWith 1 (fun f : C(Circle, ℝ) => avg f) := by
    apply LipschitzWith.of_dist_le_mul
    intro f g
    rw [dist_eq_norm_sub, ← avg_sub f.continuous g.continuous]
    have hi : ∀ᵐ z ∂μ, ‖f z - g z‖ ≤ dist f g :=
      Filter.Eventually.of_forall fun z => by
        rw [← dist_eq_norm_sub]
        exact ContinuousMap.dist_apply_le_dist z
    simpa [avg] using norm_integral_le_of_norm_le_const hi
  let F : X → C(Circle, ℝ) := fun x => ⟨W x, hw.comp (continuous_const.prodMk continuous_id)⟩
  exact hl.continuous.comp (ContinuousMap.continuous_of_continuous_uncurry F hw)

theorem continuous_balance {X : Type*} [TopologicalSpace X] {c : X → Circle} {W : X → Circle → ℝ}
    (hc : Continuous c) (hw : Continuous (Function.uncurry W)) (hp : ∀ x z, 0 < W x z) :
    Continuous (fun x => balance (c x) (W x)) := by
  unfold balance
  apply Continuous.div (continuous_avg ?_) (continuous_avg hw)
  · exact fun x => (avg_pos (hw.comp (continuous_const.prodMk continuous_id)) (hp x)).ne'
  · unfold Function.uncurry mode
    exact Continuous.mul (by fun_prop) hw

end Arnold2001_5
