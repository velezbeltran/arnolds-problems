module
public import EncodeProblem
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.BigOperators
public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Data.Fintype.BigOperators

/-!
# Nonemptiness, including the all-real variant

Take the sum of a univariate primitive in each coordinate. Its gradient
has a Cartesian grid of distinct real zeros, and its leading coefficient
on every axis is nonzero.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial
namespace Grid

variable {n e : ℕ}

def factor (e : ℕ) : Polynomial ℝ :=
  ∏ j : Fin e, (Polynomial.X - Polynomial.C (j.val : ℝ))

theorem monic (e : ℕ) : (factor e).Monic :=
  Polynomial.monic_prod_X_sub_C (fun j : Fin e => (j.val : ℝ)) Finset.univ

theorem degree (e : ℕ) : (factor e).natDegree = e := by
  rw [factor, Polynomial.natDegree_prod_of_monic]
  · simp only [Polynomial.natDegree_X_sub_C]
    simp
  · exact fun _ _ => Polynomial.monic_X_sub_C _

theorem root_iff (e : ℕ) (x : ℝ) :
    Polynomial.eval x (factor e) = 0 ↔ ∃ j : Fin e, x = (j.val : ℝ) := by
  simp [factor, Polynomial.eval_prod, Finset.prod_eq_zero_iff, sub_eq_zero]

def examplePoly (n e : ℕ) : MvPolynomial (Fin n) ℝ :=
  ∑ i, ∑ j ∈ Finset.range (e+1),
    monomial (Finsupp.single i (j+1)) ((factor e).coeff j / ((j+1 : ℕ) : ℝ))

theorem degree_le (n e : ℕ) : (examplePoly n e).totalDegree ≤ e+1 := by
  apply totalDegree_finsetSum_le
  intro i _
  apply totalDegree_finsetSum_le
  intro j hj
  apply (totalDegree_monomial_le _ _).trans
  change (Finsupp.single i (j+1)).degree ≤ e+1
  rw [Finsupp.degree_single]
  exact Finset.mem_range.mp hj

theorem top_coeff (e : ℕ) (i : Fin n) :
    (examplePoly n e).coeff (Finsupp.single i (e+1)) = 1 / ((e+1 : ℕ) : ℝ) := by
  rw [examplePoly, coeff_sum, Finset.sum_eq_single_of_mem i (Finset.mem_univ _)]
  · rw [coeff_sum, Finset.sum_eq_single_of_mem e (Finset.mem_range.mpr (Nat.lt_succ_self _))]
    · have he := (monic e).coeff_natDegree
      rw [degree] at he
      simp [coeff_monomial, he]
    · intro j _ hj
      rw [coeff_monomial]
      exact ite_eq_right (by rw [Finsupp.single_eq_single_iff]; omega)
  · intro l _ hl
    rw [coeff_sum]
    apply Finset.sum_eq_zero
    intro j _
    rw [coeff_monomial]
    exact ite_eq_right (by rw [Finsupp.single_eq_single_iff]; omega)

theorem exact_degree (hn : 0 < n) (e : ℕ) : (examplePoly n e).totalDegree = e+1 := by
  refine le_antisymm (degree_le _ _) ?_
  let i : Fin n := ⟨0, hn⟩
  have hm : Finsupp.single i (e+1) ∈ (examplePoly n e).support := by
    rw [mem_support_iff, top_coeff]
    exact one_div_ne_zero (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero _))
  have hd := le_totalDegree hm
  change (Finsupp.single i (e+1)).degree ≤ _ at hd
  rwa [Finsupp.degree_single] at hd

theorem first_derivative (e : ℕ) (i : Fin n) :
    pderiv i (examplePoly n e) =
      ∑ j ∈ Finset.range (e+1), monomial (Finsupp.single i j) ((factor e).coeff j) := by
  rw [examplePoly, map_sum, Finset.sum_eq_single_of_mem i (Finset.mem_univ _)]
  · rw [map_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [pderiv_monomial_single, Nat.add_sub_cancel, div_mul_cancel₀ _
      (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero _))]
  · intro l _ hl
    rw [map_sum]
    apply Finset.sum_eq_zero
    intro j _
    rw [pderiv_monomial, Finsupp.single_eq_of_ne hl.symm, Nat.cast_zero, mul_zero, map_zero]

theorem gradient (e : ℕ) (x : Fin n → ℝ) (i : Fin n) :
    eval x (pderiv i (examplePoly n e)) = Polynomial.eval (x i) (factor e) := by
  rw [first_derivative, map_sum, Polynomial.eval_eq_sum_range, degree]
  apply Finset.sum_congr rfl
  intro j _
  rw [eval_monomial, Finsupp.prod_single_index (by simp)]

theorem hessian_diag (e : ℕ) (x : Fin n → ℝ) (i : Fin n) :
    eval x (pderiv i (pderiv i (examplePoly n e))) =
      Polynomial.eval (x i) (Polynomial.derivative (factor e)) := by
  rw [first_derivative, map_sum, map_sum, Polynomial.derivative_eval,
    Polynomial.sum_eq_of_subset _ (fun _ => by simp)
      (Polynomial.supp_subset_range (show (factor e).natDegree < e+1 by rw [degree]; omega))]
  apply Finset.sum_congr rfl
  intro j _
  rw [pderiv_monomial_single, eval_monomial, Finsupp.prod_single_index (by simp)]

theorem hessian_off_diag (e : ℕ) (x : Fin n → ℝ) {i j : Fin n} (hji : j ≠ i) :
    eval x (pderiv j (pderiv i (examplePoly n e))) = 0 := by
  rw [first_derivative, map_sum, map_sum]
  apply Finset.sum_eq_zero
  intro l _
  rw [pderiv_monomial, Finsupp.single_eq_of_ne hji, Nat.cast_zero, mul_zero, map_zero, map_zero]

theorem simple_root (j : Fin e) :
    Polynomial.eval (j.val : ℝ) (Polynomial.derivative (factor e)) ≠ 0 := by
  rw [factor, ← Finset.mul_prod_erase _ _ (Finset.mem_univ j), Polynomial.derivative_mul,
    Polynomial.derivative_X_sub_C, one_mul, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, sub_self, zero_mul, add_zero,
    Polynomial.eval_prod, Finset.prod_ne_zero_iff]
  intro l hl
  rw [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, sub_ne_zero]
  exact fun h => Finset.ne_of_mem_erase hl (Fin.ext (Nat.cast_injective (R := ℝ) h.symm))

theorem critical_iff (e : ℕ) (x : Fin n → ℝ) :
    critical (examplePoly n e) x ↔ ∀ i, ∃ j : Fin e, x i = (j.val : ℝ) := by
  simp only [critical, gradient, root_iff]

theorem full_grid (n e : ℕ) : allReal (e+1) (examplePoly n e) := by
  let b : Fin (e^n) ≃ (Fin n → Fin e) := Fintype.equivOfCardEq (by simp)
  rw [allReal, Nat.add_sub_cancel]
  refine ⟨fun j i => ((b j i).val : ℝ), ?_, ?_⟩
  · intro j l h
    apply b.injective
    funext i
    exact Fin.ext (Nat.cast_injective (R := ℝ) (congrFun h i))
  · intro y
    rw [critical_iff]
    constructor
    · intro h
      choose g hg using h
      exact ⟨b.symm g, by simpa only [b.apply_symm_apply] using funext hg⟩
    · rintro ⟨j, rfl⟩ i
      exact ⟨b j i, rfl⟩

/-- At a critical point the Hessian is diagonal with nonzero entries. -/
theorem injective_hessian {x : Fin n → ℝ} (h : critical (examplePoly n e) x) :
    ∀ v : Fin n → ℝ, (∀ i, ∑ j, eval x (pderiv j (pderiv i (examplePoly n e))) * v j = 0) →
      v = 0 := by
  intro v hv
  funext i
  have hi := hv i
  rw [Finset.sum_eq_single_of_mem i (Finset.mem_univ _), hessian_diag] at hi
  · obtain ⟨l, hl⟩ := (critical_iff e x).mp h i
    rw [hl] at hi
    exact (mul_eq_zero.mp hi).resolve_left (simple_root l)
  · intro j _ hji
    rw [hessian_off_diag e x hji, zero_mul]

end Grid

/-- For every positive degree and dimension the set of feasible counts contains zero.
In particular the all-real restriction never leaves the class empty. -/
theorem feasible_zero {n d : ℕ} (hn : 0 < n) (hd : 0 < d) (full : Bool) :
    feasible n d 0 full := by
  obtain ⟨e, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
  exact ⟨Grid.examplePoly n e, Grid.exact_degree hn e, fun _ => Grid.full_grid n e,
    Fin.elim0, fun i => Fin.elim0 i, fun i => Fin.elim0 i⟩

end Arnold1983_5
