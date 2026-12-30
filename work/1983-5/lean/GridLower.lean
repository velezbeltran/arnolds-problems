module
public import Maxima
public import Curvature
import Mathlib.Order.Interval.Finset.Fin

/-!
# A grid of strict maxima

Negate the separable grid polynomial. In each coordinate take every other
root of the derivative, starting at the largest. The number of larger
roots is even, so the second derivative of the negated primitive is
negative at each chosen root. All critical points remain simple.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial
variable {n d e : ℕ}
namespace Grid

/-- Read the roots in descending order, skipping every second one. -/
private def peak (j : Fin ((e+1)/2)) : Fin e := ⟨e-1-2*j.val, by omega⟩

private theorem peak_injective (e : ℕ) : Function.Injective (peak (e := e)) := by
  intro i j h
  have he := congrArg Fin.val h
  simp only [peak] at he
  apply Fin.ext
  omega

private theorem derivative_pos (s : Fin ((e+1)/2)) :
    0 < Polynomial.eval ((peak s).val : ℝ) (Polynomial.derivative (factor e)) := by
  let j := peak s
  have partition : Finset.univ.erase j = Finset.Iio j ∪ Finset.Ioi j := by
    ext l
    simp
  have disj : Disjoint (Finset.Iio j) (Finset.Ioi j) :=
    Finset.disjoint_left.mpr fun _ h₁ h₂ =>
      (Finset.mem_Iio.mp h₁).not_ge (Finset.mem_Ioi.mp h₂).le
  have parity : Even (Finset.Ioi j).card := by
    rw [Fin.card_Ioi]
    refine ⟨s.val, ?_⟩
    simp only [j, peak]
    omega
  have upper : (∏ l ∈ Finset.Ioi j, ((j.val : ℝ) - l.val)) =
      ∏ l ∈ Finset.Ioi j, ((l.val : ℝ) - j.val) := by
    calc
      _ = ∏ l ∈ Finset.Ioi j, (-1 : ℝ) * (l.val - (j.val : ℝ)) :=
        Finset.prod_congr rfl fun l _ => by rw [neg_one_mul, neg_sub]
      _ = _ := by rw [Finset.prod_mul_distrib, Finset.prod_const, parity.neg_one_pow, one_mul]
  change 0 < Polynomial.eval (j.val : ℝ) _
  rw [factor, ← Finset.mul_prod_erase _ _ (Finset.mem_univ j), Polynomial.derivative_mul,
    Polynomial.derivative_X_sub_C, one_mul, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, sub_self, zero_mul, add_zero,
    Polynomial.eval_prod, partition, Finset.prod_union disj]
  simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
  rw [upper]
  exact mul_pos
    (Finset.prod_pos fun _ hl =>
      sub_pos.mpr (Nat.cast_lt.mpr (Fin.lt_def.mp (Finset.mem_Iio.mp hl))))
    (Finset.prod_pos fun _ hl =>
      sub_pos.mpr (Nat.cast_lt.mpr (Fin.lt_def.mp (Finset.mem_Ioi.mp hl))))

private theorem peak_maximum (s : Fin n → Fin ((e+1)/2)) :
    (fun i => ((peak (s i)).val : ℝ)) ∈ maxima (-examplePoly n e) := by
  let x := fun i => ((peak (s i)).val : ℝ)
  have hc : critical (examplePoly n e) x :=
    (critical_iff _ _).mpr fun i => ⟨peak (s i), rfl⟩
  have hh : -hess (-examplePoly n e) x =
      Matrix.diagonal (fun i => Polynomial.eval (x i) (Polynomial.derivative (factor e))) := by
    ext i j
    simp only [hess, Matrix.neg_apply, Matrix.of_apply, map_neg, neg_neg]
    by_cases hji : j = i
    · subst j
      rw [hessian_diag, Matrix.diagonal_apply_eq]
    · rw [hessian_off_diag _ _ hji, Matrix.diagonal_apply_ne _ (Ne.symm hji)]
  apply strict_of_pos (x := x) (by simpa [critical] using hc)
  rw [hh, Matrix.posDef_diagonal_iff]
  exact fun i => derivative_pos (s i)

end Grid

open Grid in
/-- In every positive dimension a full grid of simple real critical points
can realize at least ⌊d/2⌋^n strict local maxima. -/
theorem grid_lower (hn : 0 < n) (hd : 2 ≤ d) :
    ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧ allSimple d f ∧
      ∃ x : Fin ((d/2)^n) → Fin n → ℝ, Function.Injective x ∧ ∀ i, x i ∈ maxima f := by
  obtain ⟨e, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show d ≠ 0 by omega)
  let b : Fin (((e+1)/2)^n) ≃ (Fin n → Fin ((e+1)/2)) := Fintype.equivOfCardEq (by simp)
  refine ⟨-examplePoly n e, by rw [totalDegree_neg, exact_degree hn], ?_,
    fun j i => ((peak (b j i)).val : ℝ), ?_, fun j => peak_maximum (b j)⟩
  · simpa [allSimple, allReal, critical, nonsingular, Finset.sum_neg_distrib]
      using simple_grid n e
  · intro j l h
    apply b.injective
    funext i
    exact peak_injective _ (Fin.ext (Nat.cast_injective (R := ℝ) (congrFun h i)))

end Arnold1983_5
