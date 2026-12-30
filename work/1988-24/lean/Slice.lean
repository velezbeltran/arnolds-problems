module

public import Series

/-!
# Restriction to a three-by-three block

The lowest coefficients after freezing the remaining eigenvalues give
homogeneous cubics. On each of the required lines a sum of their squares
is quadratic, hence each summand is affine on that line.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

open Polynomial

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V] {m : ℕ}

/-- The order-three terms are enough for every direction from the same
base point y, even if the order-six coefficient vanishes in a direction. -/
theorem slice_leading {p : Fin m → V → ℝ} (hp : ∀ i, IsPoly (p i)) (y : V) :
    ∃ c : Fin m → V → ℝ, (∀ i, IsForm 3 (c i)) ∧
    ∀ (x : V) (D : Polynomial ℝ),
      (∀ q : ℝ, ∑ i, p i (y + q • x) ^ 2 = q^6 * D.eval q) →
      ∑ i, c i x ^ 2 = D.eval 0 := by
  choose P hP hcoeff using (fun i => (hp i).line y)
  refine ⟨fun i x => (P i x).coeff 3, fun i => hcoeff i 3, ?_⟩
  intro x D hx
  have hpol : ∑ i, (P i x) * (P i x) = X ^ 6 * D := by
    apply Polynomial.funext
    intro q
    rw [eval_finsetSum, eval_mul, eval_pow, eval_X, ← hx]
    exact Finset.sum_congr rfl fun i _ => by rw [eval_mul, hP, sq]
  refine (sum_squares_leading (h := 3) (d := D.eval 0)
    (a := fun i j => (P i x).coeff j) ?_).2
  intro n hn
  have heq := congrArg (fun q : Polynomial ℝ => q.coeff n) hpol
  rw [finsetSum_coeff, coeff_X_pow_mul'] at heq
  have hright : (if 6 ≤ n then D.coeff (n-6) else 0) =
      (if n = 2*3 then D.eval 0 else 0) := by
    by_cases h : n = 6
    · subst n
      simp [coeff_zero_eq_eval_zero]
    · simp only [show ¬6 ≤ n by omega, show n ≠ 2*3 by omega, ↓reduceIte]
  rw [← hright, ← heq]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [coeff_mul]
  exact (Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun k l => (P i x).coeff k * (P i x).coeff l) n).symm

private theorem quadratic_squares {P : Fin m → Polynomial ℝ} {A B : ℝ}
    (heq : ∑ i, P i ^ 2 = C A + C B * X^2) :
    ∀ i, (P i).natDegree < 2 := by
  let N := Finset.univ.sup fun i => (P i).natDegree
  have hle (i) : (P i).natDegree ≤ N := Finset.le_sup (f := fun i => (P i).natDegree)
    (Finset.mem_univ i)
  suffices h : N < 2 from fun i => (hle i).trans_lt h
  by_contra! hn
  have hz : ∑ i, (P i).coeff N ^ 2 = 0 := by
    have hi := congrArg (fun q : Polynomial ℝ => q.coeff (2*N)) heq
    rw [finsetSum_coeff, coeff_add, coeff_C, coeff_C_mul_X_pow] at hi
    simp only [show 2*N ≠ 0 by omega, show 2*N ≠ 2 by omega, ↓reduceIte, add_zero] at hi
    rw [← hi]
    exact Finset.sum_congr rfl fun i _ => (coeff_pow_of_natDegree_le (hle i)).symm
  have hn' : N < N := by
    change Finset.univ.sup (fun i => (P i).natDegree) < N
    apply (Finset.sup_lt_iff (show (⊥ : ℕ) < N by change 0 < N; omega)).mpr
    intro i hi
    apply lt_of_le_of_ne (hle i)
    intro he
    have hzero := sq_eq_zero_iff.mp
      ((Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg ((P j).coeff N))).mp hz i hi)
    rw [← he, coeff_natDegree] at hzero
    have hp : P i ≠ 0 := by
      intro h
      rw [h, natDegree_zero] at he
      omega
    exact (leadingCoeff_ne_zero.mpr hp) hzero
  exact (lt_irrefl N) hn'

/-- Even without a degree hypothesis on c, its individual restrictions are
affine if the sum of squares has the specified quadratic restriction. -/
theorem slice_linear {c : Fin m → V → ℝ} (hc : ∀ i, IsPoly (c i))
    (x z : V) {A B : ℝ} (h : ∀ t : ℝ, ∑ i, c i (x + t • z) ^ 2 = A + t^2 * B) :
    ∀ i t, c i (x + t • z) = c i x + t * (c i (x + z) - c i x) := by
  choose P hP _ using (fun i => (hc i).line x)
  have hpol : ∑ i, (P i z) ^ 2 = C A + C B * X^2 := by
    apply Polynomial.funext
    intro t
    rw [eval_finsetSum, eval_add, eval_mul, eval_pow, eval_C, eval_C, eval_X,
      mul_comm B, ← h]
    exact Finset.sum_congr rfl fun i _ => by rw [eval_pow, hP]
  intro i t
  have hdeg := quadratic_squares (P := fun i => P i z) hpol i
  have e (r : ℝ) : c i (x + r • z) = (P i z).coeff 0 + (P i z).coeff 1 * r := by
    rw [← hP, eval_eq_sum_range' hdeg]
    simp [Finset.sum_range_succ]
  have e₀ : c i x = (P i z).coeff 0 := by simpa using e 0
  have e₁ : c i (x + z) = (P i z).coeff 0 + (P i z).coeff 1 := by simpa using e 1
  rw [e t, e₁, e₀]
  ring

end Arnold1988_24
