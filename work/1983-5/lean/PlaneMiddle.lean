module
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring

/-! # The central coefficient of a planar difference determinant -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

variable {m : ℕ} {t s : ℝ} {A B W : MvPolynomial (Fin 2) ℝ}
    {P Q : Polynomial ℝ}

private theorem outer_zero (hw : W.totalDegree ≤ m) (e : Fin 2 →₀ ℕ)
    (he : m < e 0 + e 1) : W.coeff e = 0 := by
  by_contra h
  have hle := (le_totalDegree (mem_support_iff.mpr h)).trans hw
  rw [Finsupp.sum_fintype _ _ (by simp), Fin.sum_univ_two] at hle
  exact he.not_ge hle

private theorem coeff_first (P : Polynomial ℝ) (hw : W.totalDegree ≤ m) :
    (Polynomial.aeval (X 0) P * W).coeff (Finsupp.single 0 (m+1) + Finsupp.single 1 m)
      = P.coeff (m+1) * W.coeff (Finsupp.single 1 m) := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add (Polynomial.aeval (X 0 : MvPolynomial (Fin 2) ℝ)),add_mul,
      AddMonoidAlgebra.coeff_add,add_apply,hp,hq,Polynomial.coeff_add,add_mul]
  | monomial n a =>
    rw [← Polynomial.C_mul_X_pow_eq_monomial,Polynomial.coeff_C_mul_X_pow,
      map_mul,Polynomial.aeval_C,map_pow,Polynomial.aeval_X,
      MvPolynomial.algebraMap_eq,C_mul_X_pow_eq_monomial,coeff_monomial_mul']
    rcases lt_trichotomy n (m+1) with hn|rfl|hn
    · rw [ite_eq_left (Finsupp.single_le_iff.mpr (by simp; omega)), ite_eq_right hn.ne',
        outer_zero hw _ (by simp; omega),mul_zero,zero_mul]
    · simp
    · rw [ite_eq_right (by simp [Finsupp.single_le_iff]; omega),ite_eq_right hn.ne,zero_mul]

private theorem coeff_second (Q : Polynomial ℝ) (hw : W.totalDegree ≤ m) :
    (Polynomial.aeval (X 1) Q * W).coeff (Finsupp.single 0 (m+1) + Finsupp.single 1 m)
      = 0 := by
  induction Q using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add (Polynomial.aeval (X 1 : MvPolynomial (Fin 2) ℝ)),add_mul,
      AddMonoidAlgebra.coeff_add,add_apply,hp,hq,add_zero]
  | monomial n a =>
    rw [← Polynomial.C_mul_X_pow_eq_monomial,map_mul,Polynomial.aeval_C,map_pow,
      Polynomial.aeval_X,MvPolynomial.algebraMap_eq,C_mul_X_pow_eq_monomial,coeff_monomial_mul']
    split
    · rw [outer_zero hw _ (by simp; omega),mul_zero]
    · rfl

theorem aeval_single_coeff (P : Polynomial ℝ) (i : Fin 2) (e : Fin 2 →₀ ℕ) :
    (Polynomial.aeval (X i : MvPolynomial (Fin 2) ℝ) P).coeff e =
      if e = Finsupp.single i (e i) then P.coeff (e i) else 0 := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add (Polynomial.aeval (X i : MvPolynomial (Fin 2) ℝ)),AddMonoidAlgebra.coeff_add,
      add_apply,hp,hq,Polynomial.coeff_add]
    split <;> simp
  | monomial n a =>
    rw [← Polynomial.C_mul_X_pow_eq_monomial,Polynomial.coeff_C_mul_X_pow,
      map_mul,Polynomial.aeval_C,map_pow,Polynomial.aeval_X,
      MvPolynomial.algebraMap_eq,C_mul_X_pow_eq_monomial,coeff_monomial]
    by_cases he : e i = n
    · simp [← he]
    · have h : e ≠ Finsupp.single i n := fun h => he (by rw [h]; simp)
      simp [he,h]

private theorem edge_coeff
    (h : A * (X 0 * C t - X 1 * C s) + B * (X 0 - X 1) =
      Polynomial.aeval (X 0) P - Polynomial.aeval (X 1) Q) :
    (A * C s + B).coeff (Finsupp.single 1 m) = Q.coeff (m+1) := by
  have he : X 0 * (A * C t + B) - X 1 * (A * C s + B) =
      Polynomial.aeval (X 0) P - Polynomial.aeval (X 1) Q := by rw [← h]; ring
  have hd := congrArg (fun W : MvPolynomial (Fin 2) ℝ =>
    W.coeff (Finsupp.single 1 (m+1))) he
  simp only [AddMonoidAlgebra.coeff_sub,sub_apply] at hd
  rw [coeff_X_mul',ite_eq_right (by simp),Finsupp.single_add,
    mul_comm (X 1),coeff_mul_X,
    ← Finsupp.single_add,aeval_single_coeff,aeval_single_coeff] at hd
  rw [ite_eq_right (by simp),ite_eq_left (by simp),Finsupp.single_eq_same] at hd
  exact sub_right_inj.mp hd

private theorem edge_degree (s : ℝ) (hA : A.totalDegree ≤ m) (hB : B.totalDegree ≤ m) :
    (A * C s + B).totalDegree ≤ m := by
  apply (totalDegree_add _ _).trans
  exact max_le ((totalDegree_mul _ _).trans (by simpa using hA)) hB

/-- For a pair of polynomial differences, the bidegree-(m,m) coefficient
of the divided-difference determinant gives the univariate Bézoutian
of the two leading forms, in the chart of directions (t,1) and (s,1). -/
theorem plane_middle {U V : MvPolynomial (Fin 2) ℝ} {R S : Polynomial ℝ}
    (hA : A.totalDegree ≤ m) (hB : B.totalDegree ≤ m)
    (hU : U.totalDegree ≤ m) (hV : V.totalDegree ≤ m)
    (hP : A * (X 0 * C t - X 1 * C s) + B * (X 0 - X 1) =
      Polynomial.aeval (X 0) P - Polynomial.aeval (X 1) Q)
    (hR : U * (X 0 * C t - X 1 * C s) + V * (X 0 - X 1) =
      Polynomial.aeval (X 0) R - Polynomial.aeval (X 1) S) :
    (t-s) * (A*V - B*U).coeff (Finsupp.single 0 m + Finsupp.single 1 m) =
      P.coeff (m+1) * S.coeff (m+1) - R.coeff (m+1) * Q.coeff (m+1) := by
  have he : X 0 * (C (t-s) * (A*V - B*U)) =
      (Polynomial.aeval (X 0) P - Polynomial.aeval (X 1) Q) * (U * C s + V) -
      (Polynomial.aeval (X 0) R - Polynomial.aeval (X 1) S) * (A * C s + B) := by
    rw [← hP,← hR,map_sub]
    ring
  have hc := congrArg (fun W : MvPolynomial (Fin 2) ℝ =>
    W.coeff (Finsupp.single 0 (m+1) + Finsupp.single 1 m)) he
  have hx : Finsupp.single (0 : Fin 2) (m+1) =
      Finsupp.single 0 1 + Finsupp.single 0 m := by rw [add_comm m, Finsupp.single_add]
  rw [hx,add_assoc,coeff_X_mul,coeff_C_mul,← add_assoc,← hx] at hc
  conv_rhs at hc =>
    rw [sub_mul,sub_mul,
      AddMonoidAlgebra.coeff_sub,sub_apply,AddMonoidAlgebra.coeff_sub,sub_apply,
      AddMonoidAlgebra.coeff_sub,sub_apply,coeff_first _ (edge_degree s hU hV),
      coeff_second _ (edge_degree s hU hV),coeff_first _ (edge_degree s hA hB),
      coeff_second _ (edge_degree s hA hB),edge_coeff hR,edge_coeff hP,sub_zero,sub_zero]
  exact hc

end Arnold1983_5.Plane
