module
public import PlaneScale
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stationary points on two or three consecutive homogeneous layers

In the chart (t y, y), a polynomial with two consecutive homogeneous
layers is yⁿ (A(t) + y B(t)). Eliminate the radial derivative to get
one angular polynomial. Its simple roots away from A B = 0 give
nonsingular stationary points with an explicit maximum test.
For three layers use reciprocal radius z = 1/y. The same two
polynomial differential operators give the corresponding test.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial Arnold1983_4.Stationary
open Polynomial (derivative)

/-- The equation for stationary directions away from the zeros of both layers. -/
def angularD (n : ℕ) (A B : Polynomial ℝ) : Polynomial ℝ :=
  Polynomial.C ((n:ℝ)+1) * derivative A * B -
    Polynomial.C (n:ℝ) * A * derivative B

namespace Angular

variable {f : Poly2} {n : ℕ} {A B : Polynomial ℝ} {t y : ℝ}

/-- Differentiation with respect to t at fixed y. -/
def T (f : Poly2) := X 1 * pderiv 0 f

/-- Radial differentiation multiplied by y. -/
def R (f : Poly2) := X 0 * pderiv 0 f + X 1 * pderiv 1 f

def Layers3 (f : Poly2) (n : ℕ) (A B E : Polynomial ℝ) : Prop :=
  ∀ t y : ℝ, eval ![t*y,y] f = y^n * (A.eval t + y * B.eval t + y^2 * E.eval t)

def Layers (f : Poly2) (n : ℕ) (A B : Polynomial ℝ) : Prop :=
  ∀ t y : ℝ, eval ![t*y,y] f = y^n * (A.eval t + y * B.eval t)

private theorem expand (u v : ℝ) :
    u • (Pi.single 0 1 : Pt) + v • (Pi.single 1 1 : Pt) = ![u,v] := by
  funext i
  rcases show i = 0 ∨ i = 1 by omega with hi|hi <;> simp [hi]

theorem along {u v : ℝ → ℝ} {u' v' r : ℝ} (f : Poly2)
    (hu : HasDerivAt u u' r) (hv : HasDerivAt v v' r) :
    HasDerivAt (fun t => eval ![u t,v t] f)
      (u' * eval ![u r,v r] (pderiv 0 f) + v' * eval ![u r,v r] (pderiv 1 f)) r := by
  have hs : HasDerivAt (fun t => (![u t,v t] : Pt)) (![u',v'] : Pt) r := by
    simpa only [expand] using
      (hu.smul_const (Pi.single 0 1 : Pt)).fun_add (hv.smul_const (Pi.single 1 1 : Pt))
  have h := (differentiable_eval f _).hasFDerivAt.comp_hasDerivAt r hs
  rw [← expand u' v',map_add,map_smul,map_smul,smul_eq_mul,smul_eq_mul] at h
  rw [eval_pderiv,eval_pderiv]
  exact h

variable {E : Polynomial ℝ}

theorem Layers3.tangent (he : Layers3 f n A B E) :
    Layers3 (T f) n (derivative A) (derivative B) (derivative E) := by
  intro t y
  have h := along f ((hasDerivAt_id' t).mul_const y) (hasDerivAt_const t y)
  rw [show (fun r => eval ![r*y,y] f) =
    (fun r => y^n * (A.eval r + y * B.eval r + y^2 * E.eval r)) from
    funext (fun r => he r y)] at h
  simpa [T] using h.unique ((((A.hasDerivAt t).fun_add ((B.hasDerivAt t).const_mul y)).fun_add
    ((E.hasDerivAt t).const_mul (y^2))).const_mul (y^n))

theorem Layers3.radial (he : Layers3 f n A B E) :
    Layers3 (R f) n (Polynomial.C (n:ℝ) * A) (Polynomial.C ((n:ℝ)+1) * B)
      (Polynomial.C ((n:ℝ)+2) * E) := by
  intro t y
  have h := along f ((hasDerivAt_id' y).const_mul t) (hasDerivAt_id' y)
  rw [show (fun r => eval ![t*r,r] f) =
    (fun r => r^n * (A.eval t + r * B.eval t + r^2 * E.eval t)) from funext (he t)] at h
  have hd := h.unique (((hasDerivAt_id' y).fun_pow n).fun_mul
    ((((hasDerivAt_id' y).mul_const (B.eval t)).const_add (A.eval t)).fun_add
      (((hasDerivAt_id' y).fun_pow 2).mul_const (E.eval t))))
  simp [R]
  cases n with
  | zero =>
    simp at hd ⊢
    linear_combination y * hd
  | succ k =>
    simp [pow_succ] at hd ⊢
    linear_combination y * hd

theorem Layers.three (he : Layers f n A B) : Layers3 f n A B 0 := by
  intro t y
  simp [he t y]

theorem Layers.tangent (he : Layers f n A B) :
    Layers (T f) n (derivative A) (derivative B) := by
  intro t y
  simpa using he.three.tangent t y

theorem Layers.radial (he : Layers f n A B) :
    Layers (R f) n (Polynomial.C (n:ℝ) * A) (Polynomial.C ((n:ℝ)+1) * B) := by
  intro t y
  simpa using he.three.radial t y

theorem entries (f : Poly2) (t y : ℝ) :
    eval ![t*y,y] (T (T f)) = y^2 * hess f ![t*y,y] 0 0 ∧
    eval ![t*y,y] (R (T f)) - eval ![t*y,y] (T f) =
      y^2 * (t * hess f ![t*y,y] 0 0 + hess f ![t*y,y] 0 1) ∧
    eval ![t*y,y] (R (R f)) - eval ![t*y,y] (R f) =
      y^2 * (t^2 * hess f ![t*y,y] 0 0 + 2*t * hess f ![t*y,y] 0 1 +
        hess f ![t*y,y] 1 1) := by
  simp [T,R,hess,Derivation.leibniz,pderiv_X,pderiv_comm 0 1 f]
  constructor
  · ring
  constructor <;> ring

/-- At a stationary point, test the Hessian in the directions (y,0) and (ty,y). -/
theorem criterion {peak : Prop} (hy : y ≠ 0)
    (ht : eval ![t*y,y] (T f) = 0) (hr : eval ![t*y,y] (R f) = 0)
    {a b c : ℝ} (haa : eval ![t*y,y] (T (T f)) = a)
    (hab : eval ![t*y,y] (R (T f)) = b) (hcc : eval ![t*y,y] (R (R f)) = c)
    (hd : a*c-b^2 ≠ 0) (hp : peak → c < 0 ∧ 0 < a*c-b^2) :
    Good f ![t*y,y] peak := by
  have hg : critical f ![t*y,y] := by
    simp [T,hy] at ht
    simp [R,hy,ht] at hr
    intro i
    rcases show i = 0 ∨ i = 1 by omega with hi|hi <;> rw [hi]
    · exact ht
    · exact hr
  obtain ⟨h₁,h₂,h₃⟩ := entries f t y
  rw [haa] at h₁
  rw [hab,ht,sub_zero] at h₂
  rw [hcc,hr,sub_zero] at h₃
  have hdet : a*c-b^2 =
      (1*y^2*hess f ![t*y,y] 0 0)*(1*y^2*hess f ![t*y,y] 1 1) -
      (1*y*y*hess f ![t*y,y] 0 1)^2 := by rw [h₁,h₂,h₃]; ring
  refine good_of_scaled hy hy zero_lt_one hg rfl rfl rfl (hdet ▸ hd) ?_
  intro h
  obtain ⟨hc,hpos⟩ := hp h
  rw [← hdet,one_mul,← h₁]
  refine ⟨?_,hpos⟩
  by_contra! ha
  exact (mul_nonpos_of_nonneg_of_nonpos ha hc.le).not_gt
    (lt_of_le_of_lt (sq_nonneg _) (sub_pos.mp hpos))

private theorem angular_derivative (n : ℕ) (A B : Polynomial ℝ) (t : ℝ) :
    (derivative (angularD n A B)).eval t =
      ((n:ℝ)+1) * (derivative (derivative A)).eval t * B.eval t +
        (derivative A).eval t * (derivative B).eval t -
        n * A.eval t * (derivative (derivative B)).eval t := by
  simp [angularD,Polynomial.derivative_mul]
  ring

private theorem det_formula
    (ht : (derivative A).eval t + y * (derivative B).eval t = 0)
    (hr : (n:ℝ) * A.eval t + ((n:ℝ)+1) * y * B.eval t = 0) :
    (y^n * ((derivative (derivative A)).eval t + y * (derivative (derivative B)).eval t))
      * (y^n * (-(n:ℝ) * A.eval t)) - (y^n * (y * (derivative B).eval t))^2 =
    (y^n)^2 * (y * (derivative (angularD n A B)).eval t) := by
  rw [angular_derivative]
  linear_combination -((y^n)^2 * (derivative (derivative A)).eval t) * hr -
    ((y^n)^2 * y * (derivative B).eval t) * ht

private theorem Layers.second (he : Layers f n A B)
    (ht : (derivative A).eval t + y * (derivative B).eval t = 0)
    (hr : (n:ℝ) * A.eval t + ((n:ℝ)+1) * y * B.eval t = 0) :
    eval ![t*y,y] (R (T f)) = y^n * (y * (derivative B).eval t) ∧
    eval ![t*y,y] (R (R f)) = y^n * (-(n:ℝ) * A.eval t) := by
  rw [he.tangent.radial,he.radial.radial]
  simp only [Polynomial.eval_mul,Polynomial.eval_C]
  constructor
  · linear_combination (y^n * n) * ht
  · linear_combination (y^n * (n+1:ℝ)) * hr

end Angular

open Angular

theorem good_angular_of_sign {f : Poly2} {n : ℕ} {A B : Polynomial ℝ} {t y : ℝ} {peak : Prop}
    (hn : 0 < n)
    (he : ∀ t y : ℝ, eval ![t*y,y] f = y^n * (A.eval t + y * B.eval t))
    (ha : A.eval t ≠ 0) (hb : B.eval t ≠ 0)
    (hd : (angularD n A B).eval t = 0)
    (hd' : (derivative (angularD n A B)).eval t ≠ 0)
    (hy : y = -(n:ℝ) * A.eval t / (((n:ℝ)+1) * B.eval t))
    (hp : peak → 0 < y^n * A.eval t ∧ 0 < y * (derivative (angularD n A B)).eval t) :
    Good f ![t*y,y] peak := by
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  have hn₁ : 0 < (n:ℝ)+1 := by positivity
  have hm := mul_ne_zero hn₁.ne' hb
  have hy' : y ≠ 0 := hy ▸ div_ne_zero (mul_ne_zero (neg_ne_zero.mpr hn'.ne') ha) hm
  have hr : (n:ℝ) * A.eval t + ((n:ℝ)+1) * y * B.eval t = 0 := by
    linear_combination (eq_div_iff hm).mp hy
  have ht : (derivative A).eval t + y * (derivative B).eval t = 0 := by
    apply mul_left_cancel₀ hm
    simp only [angularD,Polynomial.eval_sub,Polynomial.eval_C,Polynomial.eval_mul] at hd
    linear_combination hd + (derivative B).eval t * hr
  change Layers f n A B at he
  obtain ⟨hab,hcc⟩ := he.second ht hr
  refine criterion hy' ?_ ?_ (he.tangent.tangent t y) hab hcc ?_ ?_
  · rw [he.tangent,ht,mul_zero]
  · rw [he.radial]
    simp only [Polynomial.eval_mul,Polynomial.eval_C]
    rw [← mul_assoc y,mul_comm y,hr,mul_zero]
  · rw [det_formula ht hr]
    exact mul_ne_zero (pow_ne_zero _ (pow_ne_zero _ hy')) (mul_ne_zero hy' hd')
  intro h
  obtain ⟨h₁,h₂⟩ := hp h
  rw [det_formula ht hr]
  refine ⟨?_,mul_pos (sq_pos_of_ne_zero (pow_ne_zero _ hy')) h₂⟩
  convert mul_neg_of_neg_of_pos (neg_lt_zero.mpr hn') h₁ using 1
  ring

theorem good_angular {f : Poly2} {n : ℕ} {A B : Polynomial ℝ} {t y : ℝ} {peak : Prop}
    (hn : 0 < n) (hev : Even n)
    (he : ∀ t y : ℝ, eval ![t*y,y] f = y^n * (A.eval t + y * B.eval t))
    (ha : A.eval t ≠ 0) (hb : B.eval t ≠ 0)
    (hd : (angularD n A B).eval t = 0)
    (hd' : (derivative (angularD n A B)).eval t ≠ 0)
    (hy : y = -(n:ℝ) * A.eval t / (((n:ℝ)+1) * B.eval t))
    (hp : peak → 0 < A.eval t ∧ (derivative (angularD n A B)).eval t * B.eval t < 0) :
    Good f ![t*y,y] peak := by
  have hn' : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  have hn₁ : 0 < (n:ℝ)+1 := by positivity
  have hm := mul_ne_zero hn₁.ne' hb
  have hy' : y ≠ 0 := hy ▸ div_ne_zero (mul_ne_zero (neg_ne_zero.mpr hn'.ne') ha) hm
  have hr : (n:ℝ) * A.eval t + ((n:ℝ)+1) * y * B.eval t = 0 := by
    linear_combination (eq_div_iff hm).mp hy
  apply good_angular_of_sign hn he ha hb hd hd' hy
  intro h
  obtain ⟨hp₁,hp₂⟩ := hp h
  refine ⟨mul_pos (hev.pow_pos hy') hp₁,?_⟩
  have hneg : y * B.eval t < 0 := by
    by_contra! hnon
    apply (mul_nonneg hn₁.le hnon).not_gt
    rw [← mul_assoc,show ((n:ℝ)+1) * y * B.eval t = -((n:ℝ) * A.eval t) by
      linear_combination hr]
    exact neg_lt_zero.mpr (mul_pos hn' hp₁)
  apply (mul_pos_iff_of_pos_right (sq_pos_of_ne_zero hb)).mp
  convert mul_pos_of_neg_of_neg hneg hp₂ using 1
  ring

theorem Angular.Layers3.inverse {f : Poly2} {n : ℕ} {A B E : Polynomial ℝ}
    (he : Layers3 f n A B E) (t : ℝ) {z : ℝ} (hz : z ≠ 0) :
    eval ![t*z⁻¹,z⁻¹] f =
      ((z⁻¹)^n * (z⁻¹)^2) * (z^2 * A.eval t + z * B.eval t + E.eval t) := by
  rw [he]
  have h₁ : (z⁻¹)^2 * z^2 = 1 := by rw [← mul_pow,inv_mul_cancel₀ hz,one_pow]
  have h₂ : (z⁻¹)^2 * z = z⁻¹ := by rw [pow_two,mul_assoc,inv_mul_cancel₀ hz,mul_one]
  linear_combination - ((z⁻¹)^n * A.eval t) * h₁ - ((z⁻¹)^n * B.eval t) * h₂

/-- The determinant in the angular and radial directions with the common factor removed. -/
def angularDet3 (n : ℕ) (A B : Polynomial ℝ) (t z : ℝ) : ℝ :=
  (2*z + ((n:ℝ)+1) * A.eval t) * (-z) *
    (z * (derivative (derivative A)).eval t + (derivative (derivative B)).eval t) -
  (z * (derivative A).eval t)^2

theorem good_angular3 {f : Poly2} {n : ℕ} {A B : Polynomial ℝ} {t z : ℝ} {peak : Prop}
    (hn : 0 < n) (ho : Odd n)
    (he : ∀ t y : ℝ, eval ![t*y,y] f = y^n * ((1:ℝ)/n + y * A.eval t + y^2 * B.eval t))
    (hz : z ≠ 0)
    (hr : z^2 + ((n:ℝ)+1) * A.eval t * z + ((n:ℝ)+2) * B.eval t = 0)
    (ht : z * (derivative A).eval t + (derivative B).eval t = 0)
    (hd : angularDet3 n A B t z ≠ 0)
    (hp : peak → 0 < angularDet3 n A B t z ∧ 0 < 2*z + ((n:ℝ)+1) * A.eval t) :
    Good f ![t*z⁻¹,z⁻¹] peak := by
  have hn' : (n:ℝ) ≠ 0 := (Nat.cast_pos.mpr hn).ne'
  have hn₁ : (n:ℝ) * (1/n) = 1 := by rw [one_div,mul_inv_cancel₀ hn']
  have h : Layers3 f n (Polynomial.C (1/(n:ℝ))) A B := by
    intro t y
    simpa using he t y
  let K := (z⁻¹)^n * (z⁻¹)^2
  have hk : K ≠ 0 := mul_ne_zero (pow_ne_zero _ (inv_ne_zero hz)) (pow_ne_zero _ (inv_ne_zero hz))
  have hdet : K * (z * (derivative (derivative A)).eval t + (derivative (derivative B)).eval t)
      * (K * ((2*z + ((n:ℝ)+1) * A.eval t) * (-z))) -
      (K * (-z * (derivative A).eval t))^2 = K^2 * angularDet3 n A B t z := by
    unfold angularDet3
    ring
  refine criterion (inv_ne_zero hz) ?_ ?_
    (a := K * (z * (derivative (derivative A)).eval t + (derivative (derivative B)).eval t))
    (b := K * (-z * (derivative A).eval t))
    (c := K * ((2*z + ((n:ℝ)+1) * A.eval t) * (-z))) ?_ ?_ ?_
    (hdet.trans_ne (mul_ne_zero (pow_ne_zero _ hk) hd)) ?_
  · rw [h.tangent.inverse t hz]
    simp [ht]
  · rw [h.radial.inverse t hz]
    simp only [Polynomial.eval_mul,Polynomial.eval_C,hn₁]
    linear_combination ((z⁻¹)^n * (z⁻¹)^2) * hr
  · rw [h.tangent.tangent.inverse t hz]
    simp [K]
  · rw [h.tangent.radial.inverse t hz]
    simp [K]
    linear_combination ((z⁻¹)^n * (z⁻¹)^2 * ((n:ℝ)+2)) * ht
  · rw [h.radial.radial.inverse t hz]
    simp only [K,Polynomial.eval_mul,Polynomial.eval_C,hn₁]
    linear_combination ((z⁻¹)^n * (z⁻¹)^2 * ((n:ℝ)+2)) * hr
  intro hpeak
  obtain ⟨hd',ha⟩ := hp hpeak
  rw [hdet]
  refine ⟨?_,mul_pos (sq_pos_of_ne_zero hk) hd'⟩
  have heq : K * z = (z⁻¹)^(n+1) := by
    simp [K,pow_succ,mul_assoc,hz]
  have hpz : 0 < K * z := heq ▸ ho.add_one.pow_pos (inv_ne_zero hz)
  convert neg_lt_zero.mpr (mul_pos hpz ha) using 1
  ring

end Arnold1983_5.Plane
