module
public import PlaneAngular
public import PlaneMesh
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Topology.Order.IntermediateValue

/-! # Two maxima on the four-point face of the bridge

For the angular variable t the two roots are separated by −2.
The sign of the derivative of the quadratic equation at either
root agrees with that of (t+1)(t+2).
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Bridge
open Polynomial
variable {n : ℕ} {f : Poly2}

private def A (n : ℕ) : Polynomial ℝ :=
  (X+1)*(X+C 2)*C (2*(n:ℝ))⁻¹

private def P (n : ℕ) : Polynomial ℝ :=
  C (2-(n:ℝ))*X^2 + C (3-6*(n:ℝ))*X - C (6*(n:ℝ))

private theorem eval_P (n : ℕ) (t : ℝ) :
    (P n).eval t = (2-(n:ℝ))*t^2 + (3-6*(n:ℝ))*t - 6*(n:ℝ) := by simp [P]

private theorem angular (n : ℕ) :
    angularD n (A n) (X^3) = X^2 * P n * C (2*(n:ℝ))⁻¹ := by
  apply Polynomial.funext
  intro x
  simp [angularD,A,P,derivative_mul]
  ring

private theorem roots (hn : 5 ≤ n) :
    ∃ t u : ℝ, t < -2 ∧ -2 < u ∧ u < -1 ∧ (P n).eval t = 0 ∧ (P n).eval u = 0 := by
  have hn' : (5:ℝ) ≤ n := by exact_mod_cast hn
  have h₁ : (P n).eval (-12) < 0 := by rw [eval_P]; linarith
  have h₂ : 0 < (P n).eval (-2) := by rw [eval_P]; linarith
  have h₃ : (P n).eval (-1) < 0 := by rw [eval_P]; linarith
  obtain ⟨t,⟨_,ht⟩,h⟩ := intermediate_value_Ioo (show (-12:ℝ) ≤ -2 by norm_num)
    (P n).continuous.continuousOn (show 0 ∈ Set.Ioo _ _ from ⟨h₁,h₂⟩)
  obtain ⟨u,⟨h₂',h₃'⟩,h'⟩ := intermediate_value_Ioo' (show (-2:ℝ) ≤ -1 by norm_num)
    (P n).continuous.continuousOn (show 0 ∈ Set.Ioo _ _ from ⟨h₃,h₂⟩)
  exact ⟨t,u,ht,h₂',h₃',h,h'⟩

private theorem positive (hn : 5 ≤ n) {t : ℝ} (ht : t < -1) (hp : (P n).eval t = 0) :
    0 < (A n).eval t * (derivative (P n)).eval t := by
  have hn' : (5:ℝ) ≤ n := by exact_mod_cast hn
  have h₂ : 0 < (P n).eval (-2) := by rw [eval_P]; linarith
  have h : (P n).eval (-2) =
      (P n).eval t + (-2-t) * (derivative (P n)).eval t + (2-(n:ℝ)) * (-2-t)^2 := by
    simp [P,derivative_mul]
    ring
  rw [h,hp,zero_add] at h₂
  have he : 0 < (-2-t) * (derivative (P n)).eval t :=
    h₂.trans_le (add_le_of_nonpos_right
      (mul_nonpos_of_nonpos_of_nonneg (by linarith) (sq_nonneg _)))
  have hm : 0 < -(t+1) := by linarith
  have hk : 0 < (2*(n:ℝ))⁻¹ := by positivity
  convert mul_pos (mul_pos hm he) hk using 1
  simp [A]
  ring

private theorem at_root (hn : 5 ≤ n) (ho : Odd n)
    (hf : ∀ t y : ℝ, MvPolynomial.eval ![t*y,y] f =
      y^n * ((t+1)*(t+2)/(2*(n:ℝ)) + y*t^3))
    {t : ℝ} (ht : t < -1) (hp : (P n).eval t = 0) :
    ∃ y : ℝ, y ≠ 0 ∧ Good f ![t*y,y] True := by
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr (by omega)
  have he (t y : ℝ) : MvPolynomial.eval ![t*y,y] f =
      y^n * ((A n).eval t + y*(X^3 : Polynomial ℝ).eval t) := by
    simp [hf,A,div_eq_mul_inv]
  have hpos := positive hn ht hp
  have ha : (A n).eval t ≠ 0 := left_ne_zero_of_mul hpos.ne'
  have hb : (X^3 : Polynomial ℝ).eval t < 0 := by
    simp only [eval_pow,eval_X]
    exact (show Odd 3 by decide).pow_neg (by linarith)
  let k := -(n:ℝ) / (((n:ℝ)+1) * (X^3 : Polynomial ℝ).eval t)
  have hk : 0 < k := div_pos_of_neg_of_neg (neg_lt_zero.mpr hn')
    (mul_neg_of_pos_of_neg (by positivity) hb)
  let y := k * (A n).eval t
  have hy : y ≠ 0 := mul_ne_zero hk.ne' ha
  have hy' : y = -(n:ℝ) * (A n).eval t / (((n:ℝ)+1) * (X^3 : Polynomial ℝ).eval t) := by
    dsimp [y,k]
    ring
  have hD : (angularD n (A n) (X^3)).eval t = 0 := by simp [angular,hp]
  have hD' : 0 < y * (derivative (angularD n (A n) (X^3))).eval t := by
    rw [angular,derivative_mul,derivative_mul]
    simp only [eval_add,eval_mul,eval_pow,eval_X,hp,mul_zero,zero_add,add_zero,eval_C,
      derivative_C]
    have hsq := sq_pos_of_ne_zero (show t ≠ 0 by linarith)
    have hc : 0 < (2*(n:ℝ))⁻¹ := by positivity
    convert mul_pos (mul_pos hk hpos) (mul_pos hsq hc) using 1
    dsimp [y]
    ring
  refine ⟨y,hy,good_angular_of_sign (by omega) he ha hb.ne hD
    (right_ne_zero_of_mul hD'.ne') hy' (fun _ => ⟨?_,hD'⟩)⟩
  have hyA : 0 < y * (A n).eval t := by
    simpa only [y,pow_two,mul_assoc] using mul_pos hk (sq_pos_of_ne_zero ha)
  obtain ⟨j,hj⟩ := ho
  rw [congrArg (fun k : ℕ => y^k) hj,pow_succ,pow_mul,mul_assoc]
  exact mul_pos (pow_pos (sq_pos_of_ne_zero hy) _) hyA

theorem two_peaks (hn : 5 ≤ n) (ho : Odd n)
    (hf : ∀ t y : ℝ, MvPolynomial.eval ![t*y,y] f =
      y^n * ((t+1)*(t+2)/(2*(n:ℝ)) + y*t^3)) :
    BasePoints f True 2 := by
  obtain ⟨t,u,ht,h₀,hu,hpt,hpu⟩ := roots hn
  obtain ⟨x,hx,hgx⟩ := at_root hn ho hf (by linarith) hpt
  obtain ⟨y,hy,hgy⟩ := at_root hn ho hf hu hpu
  have hne : (![t*x,x] : Pt) ≠ ![u*y,y] := by
    intro h
    have ha : x = y := congrFun h 1
    have hb : t*x = u*y := congrFun h 0
    rw [ha] at hb
    exact (ht.trans h₀).ne (mul_right_cancel₀ hy hb)
  refine ⟨![![t*x,x],![u*y,y]],?_,?_⟩
  · intro i j hi
    fin_cases i <;> fin_cases j
    · rfl
    · exact False.elim (hne hi)
    · exact False.elim (hne hi.symm)
    · rfl
  · intro i
    fin_cases i
    · exact ⟨mul_ne_zero (by linarith) hx,hx,hgx⟩
    · exact ⟨mul_ne_zero (by linarith) hy,hy,hgy⟩

end Arnold1983_5.Plane.Bridge
