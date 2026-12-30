module
public import Reduction
public import Mathlib.RingTheory.Trace.Defs
public import Mathlib.Basic.Real.Basic

/-!
# Integer arithmetic for the Hermite matrix

Reduce products by the pure power rules over the integers, read off
their diagonal coefficients and add. After casting to the reals this
matrix is exactly the trace matrix for the real quotient.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Reduction
open MvPolynomial Module
open scoped Classical

variable {k D : ℕ} {K L : Type*} [CommRing K] [CommRing L]
variable (Q : Fin k → MvPolynomial (Fin k) K) (hQ : ∀ i, (Q i).totalDegree < D)

theorem map_relations (φ : K →+* L) (D : ℕ) :
    relations Q D ≤ Ideal.comap (MvPolynomial.map φ)
      (relations (fun i => MvPolynomial.map φ (Q i)) D) := by
  apply Ideal.span_le.mpr
  rintro _ ⟨i, rfl⟩
  rw [SetLike.mem_coe, Ideal.mem_comap, map_sub, map_pow, map_X]
  exact Ideal.subset_span (Set.mem_range_self i)

include hQ

theorem map_degree (φ : K →+* L) (i : Fin k) :
    (MvPolynomial.map φ (Q i)).totalDegree < D := by
  exact lt_of_le_of_lt (Finset.sup_mono (support_map_subset φ (Q i))) (hQ i)

theorem normal_repr (p : MvPolynomial (Fin k) K) :
    normal Q hQ p =
      ∑ a, (basis Q hQ).repr (Ideal.Quotient.mkₐ K (relations Q D) p) a •
        monomial (exponent a) (1 : K) := by
  let π := Ideal.Quotient.mkₐ K (relations Q D)
  let b := basis Q hQ
  let r := ∑ a, b.repr (π p) a • monomial (exponent a) (1 : K)
  have hr : π p = π r := by
    simpa only [r, map_sum, map_smul, b, basis_apply, π] using (b.sum_repr (π p)).symm
  have h := normal_relations Q hQ (Ideal.Quotient.eq.mp hr)
  rw [map_sub, sub_eq_zero] at h
  simpa only [r, map_sum, map_smul, normal_box] using h

theorem sub_normal_mem (p : MvPolynomial (Fin k) K) :
    p - normal Q hQ p ∈ relations Q D := by
  rw [normal_repr Q hQ]
  apply Ideal.Quotient.eq.mp
  rw [← Ideal.Quotient.mkₐ_eq_mk K, map_sum]
  simpa only [basis_apply, map_smul] using
    ((basis Q hQ).sum_repr (Ideal.Quotient.mkₐ K (relations Q D) p)).symm

theorem normal_fixed_map (φ : K →+* L) (p : MvPolynomial (Fin k) K) :
    normal (fun i => MvPolynomial.map φ (Q i)) (map_degree Q hQ φ)
      (MvPolynomial.map φ p) = MvPolynomial.map φ (normal Q hQ p) := by
  have h := Ideal.mem_comap.mp (map_relations Q φ D (sub_normal_mem Q hQ p))
  rw [map_sub] at h
  have hz := normal_relations _ (map_degree Q hQ φ) h
  rw [map_sub, sub_eq_zero] at hz
  rw [hz, normal_repr Q hQ]
  simp only [map_sum, smul_eq_C_mul, map_mul, map_C, map_monomial, map_one]
  simp only [← smul_eq_C_mul, map_smul, normal_box]

theorem normal_coeff (p : MvPolynomial (Fin k) K) (a : Fin k → Fin D) :
    (normal Q hQ p).coeff (exponent a) =
      (basis Q hQ).repr (Ideal.Quotient.mkₐ K (relations Q D) p) a := by
  rw [normal_repr Q hQ, coeff_sum]
  simp [coeff_monomial, exponent_injective.eq_iff]

/-- The trace of multiplication computed by normal forms over the source ring. -/
def sumDiagonal (hQ : ∀ i, (Q i).totalDegree < D) (p : MvPolynomial (Fin k) K) : K :=
  ∑ a : Fin k → Fin D, (normal Q hQ (p * monomial (exponent a) 1)).coeff (exponent a)

theorem sumDiagonal_trace (p : MvPolynomial (Fin k) K) :
    sumDiagonal Q hQ p =
      Algebra.trace K _ (Ideal.Quotient.mkₐ K (relations Q D) p) := by
  rw [Algebra.trace_eq_matrix_trace (basis Q hQ), Matrix.trace, sumDiagonal]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Matrix.diag_apply, Algebra.leftMulMatrix_eq_repr_mul, normal_coeff,
    map_mul, basis_apply]

theorem map_sumDiagonal (φ : K →+* L) (p : MvPolynomial (Fin k) K) :
    φ (sumDiagonal Q hQ p) = sumDiagonal (fun i => MvPolynomial.map φ (Q i))
      (map_degree Q hQ φ) (MvPolynomial.map φ p) := by
  rw [sumDiagonal, sumDiagonal, map_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [← coeff_map, ← normal_fixed_map, map_mul, map_monomial, map_one]

omit hQ in
/-- A matrix constructed from integral polynomial data by quotient reduction. -/
def integerMatrix (Q : Fin k → MvPolynomial (Fin k) ℤ) (hQ : ∀ i, (Q i).totalDegree < D)
    (p : MvPolynomial (Fin k) ℤ) : Matrix (Fin k → Fin D) (Fin k → Fin D) ℤ :=
  Matrix.of fun a b => sumDiagonal Q hQ
    (p * monomial (exponent a) 1 * monomial (exponent b) 1)

omit hQ in
theorem integerMatrix_apply (Q : Fin k → MvPolynomial (Fin k) ℤ)
    (hQ : ∀ i, (Q i).totalDegree < D) (p : MvPolynomial (Fin k) ℤ) (a b : Fin k → Fin D) :
    let Q' := fun i => MvPolynomial.map (algebraMap ℤ ℝ) (Q i)
    let hQ' := map_degree Q hQ (algebraMap ℤ ℝ)
    (integerMatrix Q hQ p a b : ℝ) = Algebra.trace ℝ _
      (Ideal.Quotient.mk (relations Q' D) (MvPolynomial.map (algebraMap ℤ ℝ) p) *
       basis Q' hQ' a * basis Q' hQ' b) := by
  dsimp only [integerMatrix, Matrix.of_apply]
  change (algebraMap ℤ ℝ) _ = _
  rw [map_sumDiagonal, sumDiagonal_trace]
  simp only [map_mul, map_monomial, map_one, basis_apply, Ideal.Quotient.mkₐ_eq_mk]

end Arnold1983_4.Reduction
