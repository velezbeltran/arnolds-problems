module
public import PlaneDiff
public import Results
import Mathlib.Tactic.LinearCombination

/-!
# A determinant separating critical points

The divided differences of the gradient give a two-by-two matrix.
At two distinct critical points this matrix kills their difference.
On the diagonal the matrix is the Hessian.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

def kernel (f : MvPolynomial (Fin 2) ℝ) : MvPolynomial (Fin 2 ⊕ Fin 2) ℝ :=
  diff (pderiv 0 f) 0 * diff (pderiv 1 f) 1 -
  diff (pderiv 0 f) 1 * diff (pderiv 1 f) 0

theorem kernel_deg (f : MvPolynomial (Fin 2) ℝ) {m : ℕ}
    (hd : f.totalDegree ≤ m+2) : (kernel f).totalDegree ≤ m+m := by
  have h (i j : Fin 2) : (diff (pderiv i f) j).totalDegree ≤ m :=
    diff_deg _ _ (Bound.pderiv_degree hd i)
  apply (totalDegree_sub _ _).trans
  exact max_le ((totalDegree_mul _ _).trans (Nat.add_le_add (h 0 0) (h 1 1)))
    ((totalDegree_mul _ _).trans (Nat.add_le_add (h 0 1) (h 1 0)))

variable {f : MvPolynomial (Fin 2) ℝ} {x y : Fin 2 → ℝ}

theorem kernel_pos (h : (-hess f x).PosDef) :
    0 < eval (Sum.elim x x) (kernel f) := by
  simpa only [kernel,map_sub,map_mul,diff_diag,Matrix.det_fin_two,Matrix.neg_apply,
    neg_mul_neg,hess,Matrix.of_apply] using h.det_pos

private theorem det_zero {a b c d u v : ℝ}
    (hp : a*u + b*v = 0) (hq : c*u + d*v = 0)
    (hne : u = 0 → v = 0 → False) : a*d - b*c = 0 := by
  by_contra hn
  apply hne
  · apply (mul_eq_zero.mp (show (a*d - b*c)*u = 0 by linear_combination d*hp - b*hq)).resolve_left hn
  · apply (mul_eq_zero.mp (show (a*d - b*c)*v = 0 by linear_combination a*hq - c*hp)).resolve_left hn

theorem kernel_zero (hx : critical f x) (hy : critical f y) (hne : x ≠ y) :
    eval (Sum.elim x y) (kernel f) = 0 := by
  have h (i : Fin 2) := diff_id (pderiv i f) x y
  simp only [hx _,hy _,sub_self] at h
  simp only [kernel,map_sub,map_mul]
  apply det_zero (h 0) (h 1)
  intro h0 h1
  apply hne
  funext i
  fin_cases i
  · exact sub_eq_zero.mp h0
  · exact sub_eq_zero.mp h1

end Arnold1983_5.Plane
