module
public import Mathlib.Analysis.Quaternion
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! Real eigenvalues with multiplicities on the right scalar space.
The eigenbasis is an invertible matrix, also over the quaternions.
The discriminant is the ordered product of absolute differences,
with ones on the diagonal. Each unordered pair contributes one square. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix Quaternion

class SpectralField (F : Type*) [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F] :
    Prop where
  star_real (r : ℝ) : star (algebraMap ℝ F r) = algebraMap ℝ F r
  star_norm (x : F) : star x * x = algebraMap ℝ F (‖x‖^2)
  norm_star (x : F) : x * star x = algebraMap ℝ F (‖x‖^2)
  self_real (x : F) : star x = x → ∃ y : ℝ, algebraMap ℝ F y = x

instance : SpectralField ℝ where
  star_real _ := rfl
  star_norm x := by simp [sq]
  norm_star x := by simp [sq]
  self_real x _ := ⟨x, rfl⟩

instance : SpectralField ℂ where
  star_real x := Complex.conj_ofReal x
  star_norm x := by
    rw [mul_comm, ← Complex.normSq_eq_norm_sq]
    exact Complex.mul_conj x
  norm_star x := by
    rw [← Complex.normSq_eq_norm_sq]
    exact Complex.mul_conj x
  self_real x h := ⟨x.re, Complex.conj_eq_iff_re.mp h⟩

instance : SpectralField ℍ where
  star_real x := by
    apply Quaternion.star_eq_self.mpr
    rfl
  star_norm x := by
    rw [sq, ← Quaternion.normSq_eq_norm_mul_self]
    exact Quaternion.star_mul_self x
  norm_star x := by
    rw [sq, ← Quaternion.normSq_eq_norm_mul_self]
    exact Quaternion.self_mul_star x
  self_real x h := ⟨x.re, (Quaternion.star_eq_self.mp h).symm⟩

variable {ι F : Type*} [Fintype ι] [DecidableEq ι] [NormedDivisionRing F] [NormedAlgebra ℝ F]

def disc (l : ι → ℝ) : ℝ :=
  ∏ i, ∏ j, if i = j then 1 else |l i - l j|

def Spectral (A : Matrix ι ι F) (l : ι → ℝ) : Prop :=
  ∃ U : Matrix ι ι F, IsUnit U ∧ A * U = U * diagonal (fun i => algebraMap ℝ F (l i))

theorem Spectral.smul {A : Matrix ι ι F} {l : ι → ℝ} (h : Spectral A l) (s : ℝ) :
    Spectral (s • A) (s • l) := by
  obtain ⟨U,hU,h⟩ := h
  refine ⟨U,hU,?_⟩
  have hs : (fun i => algebraMap ℝ F ((s • l) i)) = s • (fun i => algebraMap ℝ F (l i)) := by
    ext i
    simp [Algebra.smul_def]
  rw [hs, diagonal_smul, Matrix.smul_mul, Matrix.mul_smul, h]

variable [StarRing F] [SpectralField F] {k : ℕ}

omit [Fintype ι] [DecidableEq ι] in
theorem hermitian_smul {A : Matrix ι ι F} (h : A.IsHermitian) (s : ℝ) :
    (s • A).IsHermitian := by
  ext i j
  change star (s • A j i) = s • A i j
  rw [Algebra.smul_def, star_mul, SpectralField.star_real, Algebra.smul_def,
    Algebra.commutes, h.apply]

def arrowThree (u : F) (r t : ℝ) : Matrix (Fin 3) (Fin 3) F :=
  !![0, 0, u; 0, 0, algebraMap ℝ F r; star u, algebraMap ℝ F r, algebraMap ℝ F t]

def arrow (u : F) (r t : ℝ) (b : Fin k → ℝ) :
    Matrix (Fin 3 ⊕ Fin k) (Fin 3 ⊕ Fin k) F :=
  fromBlocks (arrowThree u r t) 0 0 (diagonal fun i => algebraMap ℝ F (b i))

def arrowRoots (q t : ℝ) : Fin 3 → ℝ :=
  ![0, (t + Real.sqrt (t^2 + 4*q))/2, (t - Real.sqrt (t^2 + 4*q))/2]

def arrowValues (q t : ℝ) (b : Fin k → ℝ) : Fin 3 ⊕ Fin k → ℝ :=
  Sum.elim (arrowRoots q t) b

theorem arrow_hermitian (u : F) (r t : ℝ) (b : Fin k → ℝ) :
    (arrow u r t b).IsHermitian := by
  refine Matrix.IsHermitian.fromBlocks ?_ (by simp) ?_
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [arrowThree, SpectralField.star_real]
  · exact isHermitian_diagonal_iff.mpr (fun i => SpectralField.star_real (b i))

end Arnold1988_24
