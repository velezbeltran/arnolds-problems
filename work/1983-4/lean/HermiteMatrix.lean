module
public import HermiteDescartes
public import HermiteSignature
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section
open Matrix Module
open scoped Classical Matrix
namespace Arnold1983_4.Hermite
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-!
# Computing the trace signature from the two characteristic polynomials

In any basis b the trace pairing has matrix T indexed by pairs of basis
elements. Its signature is the difference of the coefficient variations
of det(tI − T) and det(tI + T).
-/

/-- The matrix signature expression using only coefficients and their signs. -/
def variations (M : Matrix ι ι ℝ) : ℤ :=
  (M.charpoly.signVariations : ℤ) - (-M).charpoly.signVariations

theorem matrixQ_apply (M : Matrix ι ι ℝ) (x : ι → ℝ) :
    M.toQuadraticForm' x = x ⬝ᵥ M *ᵥ x :=
  Matrix.toLinearMap₂'_apply' _ _ _

omit [DecidableEq ι] in
private theorem change_coords (M U : Matrix ι ι ℝ) (x : ι → ℝ) :
    (U *ᵥ x) ⬝ᵥ M *ᵥ (U *ᵥ x) = x ⬝ᵥ (Uᵀ * M * U) *ᵥ x := by
  rw [← mulVec_mulVec, ← mulVec_mulVec, dotProduct_mulVec x, vecMul_transpose]


/-- A real symmetric form is isometric to a sum of squares weighted by its eigenvalues. -/
theorem matrixQ_equiv {M : Matrix ι ι ℝ} (h : M.IsHermitian) :
    M.toQuadraticForm'.Equivalent (QuadraticMap.weightedSumSquares ℝ h.eigenvalues) := by
  let U : Matrix ι ι ℝ := h.eigenvectorUnitary
  have hU : IsUnit U := (Unitary.toUnits h.eigenvectorUnitary).isUnit
  have hdiag : Uᵀ * M * U = diagonal h.eigenvalues := by
    have hd := h.conjStarAlgAut_star_eigenvectorUnitary
    rw [Unitary.conjStarAlgAut_star_apply, Matrix.star_eq_conjTranspose,
      Matrix.conjTranspose_eq_transpose_of_trivial, RCLike.ofReal_real_eq_id, Function.id_comp] at hd
    exact hd
  apply QuadraticMap.Equivalent.symm
  refine ⟨⟨U.toLinearEquiv' hU.invertible, ?_⟩⟩
  intro x
  change M.toQuadraticForm' (U *ᵥ x) = _
  rw [matrixQ_apply, change_coords, hdiag, QuadraticMap.weightedSumSquares_apply]
  exact Finset.sum_congr rfl fun i _ => by rw [mulVec_diagonal, smul_eq_mul, mul_left_comm]


theorem signVariations_charpoly {M : Matrix ι ι ℝ} (h : M.IsHermitian) :
    M.charpoly.signVariations = sigPos M.toQuadraticForm' := by
  rw [variations_eq_count_pos _ h.splits_charpoly, h.roots_charpoly_eq_eigenvalues,
    Multiset.countP_map, RCLike.ofReal_real_eq_id, Function.id_comp,
    QuadraticForm.sigPos_of_equiv_weightedSumSquares (matrixQ_equiv h),
    Set.ncard_eq_toFinset_card', ← Finset.filter_val]
  simp
  rfl

theorem variations_eq {M : Matrix ι ι ℝ} (h : M.IsHermitian) :
    variations M = (sigPos M.toQuadraticForm' : ℤ) - sigNeg M.toQuadraticForm' := by
  have hn : (-M).toQuadraticForm' = -M.toQuadraticForm' := by
    ext x
    simp [matrixQ_apply, neg_mulVec]
  rw [variations, signVariations_charpoly h, signVariations_charpoly h.neg,
    hn, sigPos_neg]

variable {A : Type*} [CommRing A] [Algebra ℝ A]

/-- Matrix of multiplication traces in a chosen basis. -/
def traceMatrix (b : Basis ι ℝ A) (w : A) : Matrix ι ι ℝ :=
  Matrix.of fun i j => Algebra.trace ℝ A (w * b i * b j)

omit [Fintype ι] [DecidableEq ι] in
theorem traceMatrix_hermitian (b : Basis ι ℝ A) (w : A) :
    (traceMatrix b w).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  simp [traceMatrix, mul_right_comm w (b i) (b j)]


theorem traceMatrix_equiv (b : Basis ι ℝ A) (w : A) :
    (traceMatrix b w).toQuadraticForm'.Equivalent (traceQ w) := by
  refine ⟨⟨b.equivFun.symm, ?_⟩⟩
  intro x
  change traceQ w (b.equivFun.symm x) =
    Matrix.toLinearMap₂' ℝ (traceMatrix b w) x x
  rw [Basis.equivFun_symm_apply, traceQ_apply, sq, ← mul_assoc, Finset.mul_sum _ _ w,
    Finset.sum_mul,
    map_sum, Matrix.toLinearMap₂'_apply]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum, map_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [mul_smul_comm (x i), smul_mul_assoc, mul_smul_comm, map_smul, map_smul]
  rfl

/-- The coefficient calculation computes the signature in every basis. -/
theorem variations_traceMatrix (b : Basis ι ℝ A) (w : A) :
    variations (traceMatrix b w) = signature w := by
  have h := traceMatrix_equiv b w
  rw [variations_eq (traceMatrix_hermitian b w), h.sigPos_eq, h.sigNeg_eq, signature]

/-- The arithmetic sign-variation expression counts distinct real characters. -/
theorem variations_sum (b : Basis ι ℝ A) (w : A) [FiniteDimensional ℝ A] :
    variations (traceMatrix b w) = ∑ χ : A →ₐ[ℝ] ℝ, sgn (χ w) :=
  (variations_traceMatrix b w).trans (signature_eq w)

end Arnold1983_4.Hermite
