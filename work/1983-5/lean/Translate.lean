module
public import Mathlib.LinearAlgebra.Complex.Module
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Algebra.MvPolynomial.Eval

/-!
# Translation after extending coefficients from the reals to the complex numbers

Translating a putative additional zero to the origin preserves the degree
bound. The new zero stays fixed under pure-power perturbations of positive
degree, while the simple zeros can move.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial
variable {n : ℕ}

/-- Substitute X + a into a polynomial with real coefficients. -/
def shift (a : Fin n → ℂ) (p : MvPolynomial (Fin n) ℝ) : MvPolynomial (Fin n) ℂ :=
  eval₂Hom (C.comp (algebraMap ℝ ℂ)) (fun i => X i + C (a i)) p

theorem shift_eval (a : Fin n → ℂ) (p : MvPolynomial (Fin n) ℝ) (x : Fin n → ℂ) :
    eval x (shift a p) = aeval (x+a) p := by
  rw [shift, p.as_sum]
  simp only [map_sum, eval₂Hom_monomial, aeval_monomial, Finsupp.prod, RingHom.comp_apply,
    map_mul, map_prod, map_pow, map_add, eval_X, eval_C, Pi.add_apply]

theorem shift_degree (a : Fin n → ℂ) (p : MvPolynomial (Fin n) ℝ) :
    (shift a p).totalDegree ≤ p.totalDegree := by
  conv_lhs => rw [shift, p.as_sum, map_sum]
  apply (totalDegree_finsetSum _ _).trans
  apply Finset.sup_le
  intro s hs
  rw [eval₂Hom_monomial, RingHom.comp_apply, Finsupp.prod]
  refine (totalDegree_mul _ _).trans ?_
  rw [totalDegree_C, zero_add]
  refine (totalDegree_finsetProd _ _).trans ((Finset.sum_le_sum ?_).trans (le_totalDegree hs))
  intro i _
  apply (totalDegree_pow _ _).trans
  have h : (X i + C (a i)).totalDegree ≤ 1 := by
    apply (totalDegree_add _ _).trans
    simp
  exact (Nat.mul_le_mul_left _ h).trans_eq (Nat.mul_one _)

end Arnold1983_5
