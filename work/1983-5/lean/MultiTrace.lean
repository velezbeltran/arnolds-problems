module
public import ReductionTrace
public import MomentRoots
public import HermiteMatrix

/-!
# Polynomial matrices for positive weights on a stationary system

Reduce monomials over the parameter ring before specializing coefficients.
At every real specialization the resulting weighted trace matrix gives the
sum of signs over distinct real solutions. The two weights w and w²
together detect a positive value, also at a multiple root.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Arnold1983_4 Arnold1983_4.Reduction Arnold1983_4.RealZeros
open scoped Classical QuotientGroup

variable {m D : ℕ} {R : Type*} [CommRing R]

/-- The trace matrix for a pure-power system with coefficients in any
commutative ring. Its entries use only reduction and sums of coefficients. -/
def multiMatrix (Q : Fin m → MvPolynomial (Fin m) R)
    (hQ : ∀ i, (Q i).totalDegree < D) (w : MvPolynomial (Fin m) R) :
    Matrix (Fin m → Fin D) (Fin m → Fin D) R :=
  Matrix.of fun a b => sumDiagonal Q hQ
    (w * monomial (exponent a) 1 * monomial (exponent b) 1)

variable (Q : Fin m → MvPolynomial (Fin m) R) (hQ : ∀ i, (Q i).totalDegree < D)
    (w : MvPolynomial (Fin m) R) (f : R →+* ℝ)

private theorem map_multiMatrix :
    (multiMatrix Q hQ w).map f =
      Hermite.traceMatrix (basis (fun i => MvPolynomial.map f (Q i)) (map_degree Q hQ f))
        (Ideal.Quotient.mk (relations (fun i => MvPolynomial.map f (Q i)) D)
          (MvPolynomial.map f w)) := by
  ext a b
  rw [Matrix.map_apply, multiMatrix, Matrix.of_apply, map_sumDiagonal, sumDiagonal_trace]
  simp only [Hermite.traceMatrix, Matrix.of_apply, map_mul, map_monomial, map_one,
    basis_apply, Ideal.Quotient.mkₐ_eq_mk]

/-- Distinct real solutions of Xᵢᴰ = Qᵢ after applying f to the coefficients. -/
def multiZeros (Q : Fin m → MvPolynomial (Fin m) R)
    (hQ : ∀ i, (Q i).totalDegree < D) (f : R →+* ℝ) : Finset (Fin m → ℝ) :=
  let Q' := fun i => MvPolynomial.map f (Q i)
  letI : FiniteDimensional ℝ (MvPolynomial (Fin m) ℝ ⧸ relations Q' D) :=
    Reduction.finite Q' (map_degree Q hQ f)
  points (relations Q' D)

private theorem specialize (x : Fin m → ℝ) :
    aeval x (MvPolynomial.map f w) = eval₂ f x w := by
  rw [aeval_eq_eval]
  exact eval_map _ _ _

theorem mem_multiZeros {x : Fin m → ℝ} :
    x ∈ multiZeros Q hQ f ↔ ∀ i, x i ^ D = eval₂ f x (Q i) := by
  let Q' := fun i => MvPolynomial.map f (Q i)
  let : FiniteDimensional ℝ (MvPolynomial (Fin m) ℝ ⧸ relations Q' D) :=
    Reduction.finite Q' (map_degree Q hQ f)
  dsimp only [multiZeros]
  rw [mem_points_span (relations (fun i => MvPolynomial.map f (Q i)) D)
    (fun i => X i ^ D - MvPolynomial.map f (Q i)) rfl]
  refine forall_congr' fun i => ?_
  rw [map_sub, map_pow, aeval_X, sub_eq_zero, specialize]

theorem multiMatrix_eq :
    Hermite.variations ((multiMatrix Q hQ w).map f) =
      ∑ x ∈ multiZeros Q hQ f, sgn (eval₂ f x w) := by
  let Q' := fun i => MvPolynomial.map f (Q i)
  let : FiniteDimensional ℝ (MvPolynomial (Fin m) ℝ ⧸ relations Q' D) :=
    Reduction.finite Q' (map_degree Q hQ f)
  rw [map_multiMatrix, Hermite.variations_sum, multiZeros, sum_points]
  refine Finset.sum_congr rfl fun χ _ => ?_
  rw [← specialize, coordinates_eval]

private theorem sign_pair (x : ℝ) :
    sgn x + sgn (x^2) = if 0 < x then 2 else 0 := by
  rcases lt_trichotomy x 0 with h|rfl|h
  · rw [sgn_neg h, sgn_pos (sq_pos_of_ne_zero h.ne), ite_eq_right h.not_gt]
    decide
  · simp
  · rw [sgn_pos h, sgn_pos (sq_pos_of_ne_zero h.ne'), ite_eq_left h]
    decide

/-- Positive weight somewhere is equivalent to positivity of the sum of
two signatures. Neither contribution counts multiplicities. -/
theorem multiMatrix_positive :
    0 < Hermite.variations ((multiMatrix Q hQ w).map f) +
        Hermite.variations ((multiMatrix Q hQ (w^2)).map f) ↔
    ∃ x : Fin m → ℝ, (∀ i, x i ^ D = eval₂ f x (Q i)) ∧ 0 < eval₂ f x w := by
  rw [multiMatrix_eq, multiMatrix_eq, ← Finset.sum_add_distrib]
  simp only [eval₂_pow, sign_pair]
  rw [Finset.sum_pos_iff_of_nonneg]
  · refine exists_congr fun x => ?_
    rw [mem_multiZeros]
    apply and_congr_right'
    split
    next h => exact iff_of_true (by decide) h
    next h => exact iff_of_false (lt_irrefl _) h
  · intro x _
    split <;> decide

end Arnold1983_5
