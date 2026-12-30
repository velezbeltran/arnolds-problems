module
public import Maxima
public import Curvature

/-!
# Attainment for quadratics and cubics

The negative quadratic grid and the cubic grid both have Hessian minus
the identity at the origin. The grid construction ensures that the real
critical points are simple and their count is full.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Grid
variable {n d : ℕ}

private theorem zero_critical (n e : ℕ) (he : 0 < e) : critical (examplePoly n e) 0 :=
  (critical_iff e 0).mpr fun _ => ⟨⟨0, he⟩, by simp⟩

private theorem quad_hess (n : ℕ) : -hess (-examplePoly n 1) 0 = 1 := by
  ext i j
  simp only [hess, Matrix.neg_apply, Matrix.of_apply, map_neg, neg_neg]
  by_cases hji : j = i
  · subst j
    rw [hessian_diag]
    simp [factor]
  · rw [hessian_off_diag 1 0 hji, Matrix.one_apply, ite_eq_right (Ne.symm hji)]

private theorem cube_hess (n : ℕ) : -hess (examplePoly n 2) 0 = 1 := by
  ext i j
  simp only [hess, Matrix.neg_apply, Matrix.of_apply]
  by_cases hji : j = i
  · subst j
    rw [hessian_diag]
    simp [factor, Fin.prod_univ_two, Polynomial.derivative_mul]
  · rw [hessian_off_diag 2 0 hji, neg_zero, Matrix.one_apply, ite_eq_right (Ne.symm hji)]

theorem low_example (hn : 0 < n) (hd : d = 2 ∨ d = 3) :
    ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧ allSimple d f ∧ ∃ x, x ∈ maxima f := by
  rcases hd with rfl | rfl
  · refine ⟨-examplePoly n 1, by rw [totalDegree_neg, exact_degree hn], ?_,
      0, strict_of_pos ?_ ?_⟩
    · simpa [allSimple, allReal, critical, nonsingular, Finset.sum_neg_distrib]
        using simple_grid n 1
    · simpa [critical] using zero_critical n 1 (by decide)
    · rw [quad_hess]
      exact Matrix.PosDef.one
  · refine ⟨examplePoly n 2, exact_degree hn _, simple_grid _ _, 0,
      strict_of_pos (zero_critical n 2 (by decide)) ?_⟩
    rw [cube_hess]
    exact Matrix.PosDef.one

end Arnold1983_5
