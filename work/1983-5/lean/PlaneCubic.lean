module
public import PlaneAngular
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Topology.Order.IntermediateValue

/-!
# The initial cubic angular model

Use the shifted coordinate u = −t−1 and reciprocal radius z = 1/y.
The radial equation factors into two linear factors and a quadratic.
The linear factors supply maxima. The quadratic has one zero on each
side of 1, yielding two further regular critical points.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial
open Polynomial (derivative)

namespace Cubic

def a (d t : ℝ) : ℝ := ((22*d-24)/(d-1) + 120*(-t-1))/(11*d-24)

def b (d t : ℝ) : ℝ := (11 + 120*(-t-1) + 375*(-t-1)^2 - 50*(-t-1)^3)/(11*d-24)

private def A (d : ℝ) : Polynomial ℝ :=
  (Polynomial.C ((22*d-24)/(d-1)) + Polynomial.C 120 * (-Polynomial.X - 1)) *
    Polynomial.C (11*d-24)⁻¹

private def B (d : ℝ) : Polynomial ℝ :=
  let U := -Polynomial.X - 1
  (Polynomial.C 11 + Polynomial.C 120 * U + Polynomial.C 375 * U^2 - Polynomial.C 50 * U^3) *
    Polynomial.C (11*d-24)⁻¹

private theorem A0 (d t : ℝ) : (A d).eval t = a d t := by simp [A,a,div_eq_mul_inv]

private theorem B0 (d t : ℝ) : (B d).eval t = b d t := by simp [B,b,div_eq_mul_inv]

private theorem A1 (d t : ℝ) : (derivative (A d)).eval t = -120 / (11*d-24) := by
  simp [A,Polynomial.derivative_mul,div_eq_mul_inv]

private theorem A2 (d t : ℝ) : (derivative (derivative (A d))).eval t = 0 := by
  simp [A,Polynomial.derivative_mul]

private theorem B1 (d u : ℝ) : (derivative (B d)).eval (-u-1) =
    -(120 + 750*u - 150*u^2)/(11*d-24) := by
  simp [B,Polynomial.derivative_mul,Polynomial.derivative_pow]
  ring

private theorem B2 (d u : ℝ) : (derivative (derivative (B d))).eval (-u-1) =
    (750 - 300*u)/(11*d-24) := by
  simp [B,Polynomial.derivative_mul,Polynomial.derivative_pow]
  ring

private def z (u : ℝ) := (-4 - 25*u + 5*u^2)/4
private def Q (d u : ℝ) := (275*d-600)*u^2 + (3000-875*d)*u + 480
private def Q' (d u : ℝ) := 2*(275*d-600)*u + (3000-875*d)
private def slope (d u : ℝ) := (2*u-1)*Q d u + u*(u-1)*Q' d u

private theorem radial {d : ℝ} (hd : 5 ≤ d) (u : ℝ) :
    z u ^ 2 + (d-1) * (A d).eval (-u-1) * z u + d * (B d).eval (-u-1) =
      u*(u-1)*Q d u / (16*(11*d-24)) := by
  rw [A0,B0]
  have h₁ : 0 < d-1 := by linarith
  have h₂ : 0 < d*11-24 := by linarith
  unfold a b z Q
  field_simp
  ring

private theorem tangent (d u : ℝ) :
    z u * (derivative (A d)).eval (-u-1) + (derivative (B d)).eval (-u-1) = 0 := by
  rw [A1,B1]
  unfold z
  ring

private theorem hessian {n : ℕ} {d : ℝ} (hd : 5 ≤ d) (hn : (n:ℝ)+1 = d-1) (u : ℝ) :
    angularDet3 n (A d) (B d) (-u-1) (z u) =
      120*z u*slope d u / (16*(11*d-24)^2) := by
  rw [angularDet3,A0,A1,A2,B2,hn]
  have h₁ : 0 < d-1 := by linarith
  have h₂ : 0 < d*11-24 := by linarith
  unfold a z slope Q Q'
  field_simp
  ring

private theorem zneg {u : ℝ} (h₀ : 0 ≤ u) (h₁ : u ≤ 4) : z u < 0 := by
  unfold z
  nlinarith

private theorem curvature {d : ℝ} (hd : 5 ≤ d) {u : ℝ} (hu : u = 0 ∨ u = 1) :
    0 < 2*z u + (d-1) * (A d).eval (-u-1) := by
  rw [A0]
  have h₁ : 0 < d-1 := by linarith
  have h₂ : 0 < d*11-24 := by linarith
  rcases hu with rfl|rfl <;> unfold z a <;> field_simp <;> linarith

private theorem qneg {d : ℝ} (hd : 5 ≤ d) : Q d 1 < 0 := by
  unfold Q
  linarith

private theorem simple {d u : ℝ} (hd : 5 ≤ d) (hu : Q d u = 0) :
    slope d u ≠ 0 := by
  have h₀ : u ≠ 0 := by
    intro h
    rw [h] at hu
    norm_num [Q] at hu
  have h₁ : u ≠ 1 := by
    intro h
    rw [h] at hu
    exact (qneg hd).ne hu
  have h₂ : Q' d u ≠ 0 := by
    intro h
    have hc : Q d 1 = Q d u + (1-u)*Q' d u + (275*d-600)*(1-u)^2 := by
      unfold Q Q'
      ring
    rw [hu,h,mul_zero,zero_add,zero_add] at hc
    exact (qneg hd).not_ge (hc.symm ▸ mul_nonneg (by linarith) (sq_nonneg _))
  rw [slope,hu,mul_zero,zero_add]
  exact mul_ne_zero (mul_ne_zero h₀ (sub_ne_zero.mpr h₁)) h₂

private theorem slope_neg {d u : ℝ} (hd : 5 ≤ d) (hu : u = 0 ∨ u = 1) :
    slope d u < 0 := by
  rcases hu with rfl|rfl
  · norm_num [slope,Q]
  · norm_num [slope]
    exact qneg hd

private theorem roots {d : ℝ} (hd : 5 ≤ d) :
    ∃ u : Fin 4 → ℝ, Function.Injective u ∧
      ∀ i, 0 ≤ u i ∧ u i ≤ 4 ∧ (u i = 0 ∨ u i = 1 ∨ Q d (u i) = 0) ∧
        (i.val < 2 → u i = 0 ∨ u i = 1) := by
  have hc : Continuous (Q d) := by unfold Q; fun_prop
  have h₀ : 0 < Q d 0 := by norm_num [Q]
  have h₄ : 0 < Q d 4 := by unfold Q; linarith
  obtain ⟨u,⟨hu,hU⟩,hqu⟩ := intermediate_value_Ioo' (show (0:ℝ) ≤ 1 by norm_num)
    hc.continuousOn (show 0 ∈ Set.Ioo (Q d 1) (Q d 0) from ⟨qneg hd,h₀⟩)
  obtain ⟨v,⟨hv,hV⟩,hqv⟩ := intermediate_value_Ioo (show (1:ℝ) ≤ 4 by norm_num)
    hc.continuousOn (show 0 ∈ Set.Ioo (Q d 1) (Q d 4) from ⟨qneg hd,h₄⟩)
  refine ⟨![0,1,u,v],?_,?_⟩
  · intro i j h
    fin_cases i <;> fin_cases j <;> simp at h ⊢ <;> linarith
  · intro i
    fin_cases i <;> norm_num [hqu,hqv] <;> constructor <;> linarith

end Cubic

open Cubic

/-- Four distinct regular critical points, with the first two strict maxima. -/
theorem seed_witness {d : ℕ} {f : Poly2} (hd : 5 ≤ d) (ho : Odd d)
    (he : ∀ t y : ℝ, eval ![t*y,y] f =
      y^(d-2) * (1/((d:ℝ)-2) + y * Cubic.a d t + y^2 * Cubic.b d t)) :
    ∃ x : Fin 4 → Pt, Function.Injective x ∧
      ∀ i, x i 0 ≠ 0 ∧ x i 1 ≠ 0 ∧ Good f (x i) (i.val < 2) := by
  have hd' : (5:ℝ) ≤ d := by exact_mod_cast hd
  have hk : 0 < 11*(d:ℝ)-24 := by linarith
  have hn : ((d-2:ℕ):ℝ) = (d:ℝ)-2 := by rw [Nat.cast_sub (by omega)]; norm_num
  have hn₁ : ((d-2:ℕ):ℝ)+1 = (d:ℝ)-1 := by rw [hn]; ring
  have hn₂ : ((d-2:ℕ):ℝ)+2 = (d:ℝ) := by rw [hn]; ring
  have ho' : Odd (d-2) := by rw [Nat.odd_iff] at ho ⊢; omega
  have he' (t y : ℝ) : eval ![t*y,y] f =
      y^(d-2) * ((1:ℝ)/(d-2:ℕ) + y * (A d).eval t + y^2 * (B d).eval t) := by
    rw [he,hn,A0,B0]
  obtain ⟨u,hi,hu⟩ := roots hd'
  have hz (i : Fin 4) : z (u i) < 0 := zneg (hu i).1 (hu i).2.1
  have hy (i : Fin 4) : (z (u i))⁻¹ ≠ 0 := inv_ne_zero (hz i).ne
  refine ⟨fun i => ![(-u i-1)*(z (u i))⁻¹,(z (u i))⁻¹],?_,?_⟩
  · intro i j hij
    apply hi
    have hx : (-u i-1)*(z (u i))⁻¹ = (-u j-1)*(z (u j))⁻¹ := congrFun hij 0
    have h : (z (u i))⁻¹ = (z (u j))⁻¹ := congrFun hij 1
    rw [h] at hx
    linarith only [mul_right_cancel₀ (hy j) hx]
  · intro i
    obtain ⟨h₀,_,hr,hp⟩ := hu i
    have hq : u i * (u i - 1) * Q d (u i) = 0 := by
      rcases hr with h|h|h <;> simp [h]
    have hs : slope d (u i) ≠ 0 := by
      rcases hr with h|h|h
      · exact (slope_neg hd' (Or.inl h)).ne
      · exact (slope_neg hd' (Or.inr h)).ne
      · exact simple hd' h
    refine ⟨mul_ne_zero (by linarith) (hy i),hy i,
      good_angular3 (by omega) ho' he' (hz i).ne ?_ (tangent _ _) ?_ ?_⟩
    · rw [hn₁,hn₂,radial hd',hq,zero_div]
    · rw [hessian hd' hn₁]
      exact div_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (hz i).ne) hs) (by positivity)
    intro h
    rw [hessian hd' hn₁,hn₁]
    exact ⟨div_pos (mul_pos_of_neg_of_neg
      (mul_neg_of_pos_of_neg (by norm_num) (hz i)) (slope_neg hd' (hp h))) (by positivity),
      curvature hd' (hp h)⟩

end Arnold1983_5.Plane
