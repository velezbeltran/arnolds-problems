module
public import PlaneAngular
public import PlanePatchBase
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Two critical points from a quadratic angular factor

Write the first coordinate of the base as 2g. In the upper face the
homogeneous terms of degrees n and n+1 have initial powers j+g+1 and
2j+1 in the angular variable. Their stationary equation, after removing
a monomial, is a quadratic. The chosen last coefficient gives the two
positive roots k/(k+n±1) and derivatives ±2.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Pair
open Polynomial
variable {n j g : ℕ} {a b t : ℝ}

def k (n j g : ℕ) : ℝ := ((j:ℝ)-g)*n-j-g-1

def coeff (n m : ℝ) : ℝ := ((m+n)^2-1)/(m*(m+2*n))

def beta (n j g : ℕ) : ℝ := coeff n (k n j g)

private def A (j : ℕ) : Polynomial ℝ := X^(j+1)

private def B (a b : ℝ) (j : ℕ) : Polynomial ℝ :=
  C a * X^(2*j+1) * (1 - C 2 * X + C b * X^2)

private def Q (n m b : ℝ) : Polynomial ℝ :=
  C (-m) + C (2*(m+n)) * X - C (b*(m+2*n)) * X^2

private lemma angular (n j g : ℕ) (a b : ℝ) :
    angularD n (A (j+g)) (B a b j) = C a * X^(3*j+g+1) * Q n (k n j g) b := by
  apply Polynomial.funext
  intro x
  unfold angularD A B Q k
  simp only [derivative_sub,derivative_add,derivative_mul,derivative_X_pow,
    derivative_C,derivative_one,derivative_X,eval_mul,eval_add,eval_sub,eval_pow,
    eval_zero,eval_one,eval_C,eval_X,Nat.cast_add,Nat.cast_mul,Nat.cast_one,
    Nat.cast_ofNat,Nat.add_sub_cancel]
  norm_num
  ring

private lemma k_pos (hj : g < j) (hd : 2*j+2 ≤ n) : 0 < k n j g := by
  have hd' : 2*(j:ℝ)+2 ≤ n := by exact_mod_cast hd
  have hj' : (g:ℝ)+1 ≤ j := by exact_mod_cast (show g+1 ≤ j by omega)
  unfold k
  nlinarith [mul_nonneg (sub_nonneg.mpr hj') (Nat.cast_nonneg (α := ℝ) n)]

private lemma coeff_gt {n m : ℝ} (hn : 1 < n) (hm : 0 < m) : 1 < coeff n m := by
  unfold coeff
  rw [lt_div_iff₀ (by positivity)]
  nlinarith

theorem beta_gt (hn : 3 ≤ n) (hj : g < j) (hd : 2*j+2 ≤ n) : 1 < beta n j g :=
  coeff_gt (n := n) (by exact_mod_cast (show 1 < n by omega)) (k_pos hj hd)

private lemma pos_B (ha : 0 < a) (hb : 1 < b) (ht : 0 < t) (j : ℕ) :
    0 < (B a b j).eval t := by
  simp only [B,eval_mul,eval_pow,eval_add,eval_sub,eval_one,eval_C,eval_X]
  apply mul_pos (by positivity)
  nlinarith [sq_nonneg (1 - t),mul_pos (sub_pos.mpr hb) (sq_pos_of_pos ht)]

private lemma roots {n m e : ℝ} (hn : 1 < n) (hm : 0 < m)
    (he : e = 1 ∨ e = -1) :
    0 < m/(m+n+e) ∧
    (Q n m (coeff n m)).eval (m/(m+n+e)) = 0 ∧
    (derivative (Q n m (coeff n m))).eval (m/(m+n+e)) = 2*e := by
  have hs : 0 < m+n+e := by rcases he with rfl|rfl <;> linarith
  refine ⟨by positivity,?_⟩
  simp only [Q,coeff,derivative_sub,derivative_add,derivative_mul,derivative_X_pow,
    derivative_C,derivative_X,eval_mul,eval_add,eval_sub,eval_pow,
    eval_zero,eval_one,eval_C,eval_X,Nat.cast_ofNat]
  norm_num
  constructor
  all_goals field_simp
  all_goals rcases he with rfl|rfl <;> ring

private def root (n j g : ℕ) (e : ℝ) := k n j g / (k n j g + n + e)

private lemma good_at {f : Poly2} {e : ℝ} {peak : Prop}
    (hn : 3 ≤ n) (hev : Even n) (hj : g < j) (hd : 2*j+2 ≤ n) (ha : 0 < a)
    (hf : ∀ t y : ℝ, MvPolynomial.eval ![t*y,y] f =
      y^n * ((A (j+g)).eval t + y * (B a (beta n j g) j).eval t))
    (he : e = 1 ∨ e = -1) (hp : peak → e = -1) :
    ∃ x : Pt, x 0 ≠ 0 ∧ x 1 ≠ 0 ∧ Good f x peak ∧ x 0 = root n j g e * x 1 := by
  let t := root n j g e
  have hn' : (1:ℝ) < n := by exact_mod_cast (show 1 < n by omega)
  have hr : 0 < t ∧ (Q n (k n j g) (beta n j g)).eval t = 0 ∧
      (derivative (Q n (k n j g) (beta n j g))).eval t = 2*e :=
    roots hn' (k_pos hj hd) he
  obtain ⟨ht,hq,hq'⟩ := hr
  have hA : 0 < (A (j+g)).eval t := by simpa [A] using pow_pos ht (j+g+1)
  have hB := pos_B ha (beta_gt hn hj hd) ht j
  have hD : (angularD n (A (j+g)) (B a (beta n j g) j)).eval t = 0 := by
    rw [angular,eval_mul,hq,mul_zero]
  have hD' : (derivative (angularD n (A (j+g)) (B a (beta n j g) j))).eval t =
      a * t^(3*j+g+1) * (2*e) := by
    rw [angular,derivative_mul,eval_add,eval_mul,hq,mul_zero,zero_add,
      eval_mul,hq',eval_mul,eval_C,eval_pow,eval_X]
  have hne : (derivative (angularD n (A (j+g)) (B a (beta n j g) j))).eval t ≠ 0 := by
    rw [hD']
    have he' : e ≠ 0 := by rcases he with rfl|rfl <;> norm_num
    exact mul_ne_zero (by positivity) (mul_ne_zero (by norm_num) he')
  let y := -(n:ℝ) * (A (j+g)).eval t / (((n:ℝ)+1) * (B a (beta n j g) j).eval t)
  have hy : y ≠ 0 := div_ne_zero
    (mul_ne_zero (neg_ne_zero.mpr (by positivity)) hA.ne') (by positivity)
  refine ⟨![t*y,y],mul_ne_zero ht.ne' hy,hy,?_,rfl⟩
  apply good_angular (by omega) hev hf hA.ne' hB.ne' hD hne rfl
  intro h
  refine ⟨hA,?_⟩
  rw [hD',hp h]
  exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by positivity) (by norm_num)) hB

theorem two_points {f : Poly2}
    (hn : 3 ≤ n) (hev : Even n) (hj : g < j) (hd : 2*j+2 ≤ n) (ha : 0 < a)
    (hf : ∀ t y : ℝ, MvPolynomial.eval ![t*y,y] f =
      y^n * (t^(j+g+1) + y * (a*t^(2*j+1) * (1 - 2*t + beta n j g * t^2)))) :
    ∃ x y : Pt, x ≠ y ∧ (x 0 ≠ 0 ∧ x 1 ≠ 0 ∧ Good f x True) ∧
      (y 0 ≠ 0 ∧ y 1 ≠ 0 ∧ Good f y False) := by
  have h : ∀ t y : ℝ, MvPolynomial.eval ![t*y,y] f =
      y^n * ((A (j+g)).eval t + y * (B a (beta n j g) j).eval t) := by
    intro t y
    simpa only [A,B,eval_mul,eval_pow,eval_add,eval_sub,eval_one,eval_C,eval_X] using hf t y
  obtain ⟨x,hx,hy,hg,he⟩ := good_at (peak := True) hn hev hj hd ha h (Or.inr rfl) (fun _ => rfl)
  obtain ⟨y,hx',hy',hg',he'⟩ := good_at (peak := False) hn hev hj hd ha h (Or.inl rfl) False.elim
  refine ⟨x,y,?_,⟨hx,hy,hg⟩,⟨hx',hy',hg'⟩⟩
  rintro rfl
  have hr : root n j g (-1) = root n j g 1 :=
    mul_right_cancel₀ hy (he.symm.trans he')
  have hn' : (1:ℝ) < n := by exact_mod_cast (show 1 < n by omega)
  have hk := k_pos hj hd
  unfold root at hr
  have hne : k n j g + (n:ℝ) + -1 ≠ 0 := by linarith
  field_simp at hr
  linarith

end Arnold1983_5.Plane.Pair
