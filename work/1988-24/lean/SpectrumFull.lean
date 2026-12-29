module
public import Spectrum
import Mathlib.Tactic.FinCases

/-! Reduction of the arrow with two arbitrary scalar entries to the
arrow with a real second entry. The intertwiner uses only multiplication
and the identity (star v) v = ‖v‖², also in the quaternionic case. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix

variable {ι F : Type*} [Fintype ι] [DecidableEq ι] [NormedDivisionRing F] [NormedAlgebra ℝ F]
  {k : ℕ}

theorem Spectral.intertwine {A B U : Matrix ι ι F} {l : ι → ℝ} (h : Spectral A l)
    (hu : IsUnit U) (he : B * U = U * A) : Spectral B l := by
  obtain ⟨V,hV,hv⟩ := h
  refine ⟨U * V, hu.mul hV, ?_⟩
  rw [← Matrix.mul_assoc, he, Matrix.mul_assoc, hv, ← Matrix.mul_assoc]

variable [StarRing F] [SpectralField F]

def fullArrow (u v : F) (t : ℝ) (b : Fin k → ℝ) :
    Matrix (Fin 3 ⊕ Fin k) (Fin 3 ⊕ Fin k) F :=
  fromBlocks !![0, 0, u; 0, 0, v; star u, star v, algebraMap ℝ F t] 0 0
    (diagonal fun i => algebraMap ℝ F (b i))

theorem fullArrow_hermitian (u v : F) (t : ℝ) (b : Fin k → ℝ) :
    (fullArrow u v t b).IsHermitian := by
  refine Matrix.IsHermitian.fromBlocks ?_ (by simp) ?_
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [SpectralField.star_real]
  · exact isHermitian_diagonal_iff.mpr (fun i => SpectralField.star_real (b i))

theorem fullArrow_spectral (u v : F) (t : ℝ) (b : Fin k → ℝ) :
    Spectral (fullArrow u v t b) (arrowValues (‖u‖^2+‖v‖^2) t b) := by
  by_cases hv : v = 0
  · subst v
    simpa [fullArrow, arrow, arrowThree] using arrow_spectral u 0 t b
  let d := ![algebraMap ℝ F ‖v‖, v, algebraMap ℝ F ‖v‖]
  have hd : ∀ i, d i ≠ 0 := by
    intro i
    fin_cases i <;> simp [d, hv]
  have hu : IsUnit (diagonal d) := by
    rw [← diagonalRingHom_apply]
    apply IsUnit.map
    exact Pi.isUnit_iff.mpr fun i => isUnit_iff_ne_zero.mpr (hd i)
  let U : Matrix (Fin 3 ⊕ Fin k) (Fin 3 ⊕ Fin k) F := fromBlocks (diagonal d) 0 0 1
  have hU : IsUnit U := by
    obtain ⟨V,hV⟩ := isUnit_iff_exists_inv.mp hu
    refine isUnit_iff_exists_inv.mpr ⟨fromBlocks V 0 0 1, ?_⟩
    simp [U, fromBlocks_multiply, hV, fromBlocks_one]
  apply (arrow_spectral u ‖v‖ t b).intertwine hU
  simp only [fullArrow, U, arrow, fromBlocks_multiply, Matrix.zero_mul, Matrix.mul_zero,
    zero_add, add_zero, Matrix.one_mul, Matrix.mul_one]
  congr 1
  ext i j
  rw [Matrix.mul_diagonal, Matrix.diagonal_mul]
  fin_cases i <;> fin_cases j <;>
    simp [d, arrowThree, Algebra.commutes ‖v‖ u, Algebra.commutes ‖v‖ (star u),
      Algebra.commutes t (algebraMap ℝ F ‖v‖), SpectralField.star_norm v, sq]

end Arnold1988_24
