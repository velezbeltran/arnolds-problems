module
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Polynomial.BigOperators
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# The highest homogeneous part along a line

For a polynomial in two variables, restrict to points (ut,u). Its
coefficient of u^d is a polynomial h in t. The degree-(d−1) coefficients
of the two partial derivatives along the same line are h' and d h − t h'.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

def ray (f : MvPolynomial (Fin 2) ℝ) (t : ℝ) : Polynomial ℝ :=
  eval₂Hom Polynomial.C ![Polynomial.X * Polynomial.C t, Polynomial.X] f

theorem ray_eval (f : MvPolynomial (Fin 2) ℝ) (t u : ℝ) :
    (ray f t).eval u = eval ![u*t, u] f := by
  unfold ray
  rw [f.as_sum]
  simp only [map_sum, eval₂Hom_monomial, eval_monomial, Finsupp.prod,
    Polynomial.eval_finsetSum, Polynomial.eval_prod, Polynomial.eval_mul,
    Polynomial.eval_pow, Polynomial.eval_C]
  apply Finset.sum_congr rfl
  intro s _
  congr 1
  apply Finset.prod_congr rfl
  intro i _
  fin_cases i <;> simp
  rw [mul_comm]

theorem ray_deg (f : MvPolynomial (Fin 2) ℝ) (t : ℝ) :
    (ray f t).natDegree ≤ f.totalDegree := by
  let L : Fin 2 → Polynomial ℝ := ![Polynomial.X * Polynomial.C t, Polynomial.X]
  have hl (i : Fin 2) : (L i).natDegree ≤ 1 := by
    fin_cases i
    · exact Polynomial.natDegree_mul_le.trans (by simp)
    · exact Polynomial.natDegree_X.le
  change (eval₂Hom Polynomial.C L f).natDegree ≤ _
  conv_lhs => rw [f.as_sum, map_sum]
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro s hs
  rw [eval₂Hom_monomial, Finsupp.prod]
  refine Polynomial.natDegree_mul_le.trans ?_
  rw [Polynomial.natDegree_C, zero_add]
  refine (Polynomial.natDegree_prod_le _ _).trans
    ((Finset.sum_le_sum ?_).trans (le_totalDegree hs))
  intro i _
  rw [Polynomial.natDegree_pow]
  exact (Nat.mul_le_mul_left _ (hl i)).trans_eq (Nat.mul_one _)

theorem ray_monomial (s : Fin 2 →₀ ℕ) (c t : ℝ) :
    ray (monomial s c) t =
      Polynomial.C (c * t ^ (s 0)) * Polynomial.X ^ (s 0 + s 1) := by
  unfold ray
  rw [eval₂Hom_monomial, Finsupp.prod_fintype _ _ (by simp), Fin.prod_univ_two]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, map_mul, map_pow, mul_pow, pow_add]
  ring

theorem ray_top (f : MvPolynomial (Fin 2) ℝ) (m : ℕ) :
    ∃ h : Polynomial ℝ, h.natDegree ≤ m+2 ∧ ∀ t : ℝ,
      (ray (pderiv 0 f) t).coeff (m+1) = (Polynomial.derivative h).eval t ∧
      (ray (pderiv 1 f) t).coeff (m+1) =
        ((m+2 : ℕ) : ℝ) * h.eval t - t * (Polynomial.derivative h).eval t := by
  induction f using MvPolynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨g, hg, eg⟩ := hp
    obtain ⟨h, hh, eh⟩ := hq
    refine ⟨g+h, (Polynomial.natDegree_add_le ..).trans (max_le hg hh), fun t => ?_⟩
    have hr (r s : MvPolynomial (Fin 2) ℝ) : ray (r + s) t = ray r t + ray s t :=
      map_add _ _ _
    simp only [map_add, hr, Polynomial.coeff_add, Polynomial.eval_add,
      (eg t).1, (eg t).2, (eh t).1, (eh t).2]
    exact ⟨trivial,by ring⟩
  | monomial s c =>
    have hn : (0 : Fin 2) ≠ 1 := by decide
    by_cases hd : s 0 + s 1 = m+2
    · refine ⟨Polynomial.C c * Polynomial.X ^ s 0,
        (Polynomial.natDegree_C_mul_X_pow_le _ _).trans (by omega), fun t => ?_⟩
      simp only [pderiv_monomial, ray_monomial, Polynomial.coeff_C_mul_X_pow,
        Polynomial.derivative_C_mul_X_pow, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.eval_X, Polynomial.eval_pow, Finsupp.tsub_apply, Finsupp.single_apply,
        ↓reduceIte, hn, Ne.symm hn, tsub_zero]
      have hcast : (↑(s 0) + ↑(s 1) : ℝ) = ↑(m+2 : ℕ) := by rw [← Nat.cast_add, hd]
      constructor
      · by_cases h : s 0 = 0
        · simp [h]
        · rw [ite_eq_left (by omega)]
      · rw [← hcast]
        by_cases h : s 0 = 0
        · rw [ite_eq_left (by omega)]
          simp [h, mul_comm c]
        · have hpow : t^(s 0-1) * t = t^(s 0) := by
            rw [← pow_succ, Nat.sub_add_cancel (by omega)]
          rw [show t * (c * ↑(s 0) * t ^ (s 0 - 1)) =
              c * ↑(s 0) * t ^ s 0 by rw [mul_comm, mul_assoc, hpow]]
          by_cases h' : s 1 = 0
          · simp [h']
            ring
          · rw [ite_eq_left (by omega)]
            ring
    · refine ⟨0, by simp, fun t => ?_⟩
      simp only [pderiv_monomial, ray_monomial, Polynomial.coeff_C_mul_X_pow,
        map_zero, Polynomial.eval_zero, Finsupp.tsub_apply, Finsupp.single_apply,
        ↓reduceIte, hn, Ne.symm hn, tsub_zero, mul_zero]
      constructor
      · by_cases h : s 0 = 0
        · simp [h]
        · rw [ite_eq_right (by omega)]
      · by_cases h : s 1 = 0
        · simp [h]
        · rw [ite_eq_right (by omega)]

end Arnold1983_5.Plane
