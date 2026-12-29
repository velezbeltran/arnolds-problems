module

public import Reduction
public import SpectrumExistence
public import TwoLower
public import SeriesAnalytic
public import SeriesCoordinates
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-! # Polynomial, formal and analytic representations of the discriminant -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix Quaternion
open scoped Matrix.Norms.Elementwise

abbrev SqMat (F : Type) (n : ℕ) := Matrix (Fin n) (Fin n) F

variable (F : Type) [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F]
    [SpectralField F] [FiniteDimensional ℝ F] (n : ℕ)

/-- The discriminant on the Hermitian locus. -/
def target (A : SqMat F n) (d : ℝ) : Prop := A.IsHermitian ∧ d = eigenDisc A

theorem target_eq : target F n = (HasDisc (F := F) (ι := Fin n)) :=
  funext fun A => funext fun d => propext (eigenDisc_iff A d).symm

theorem target_scale (A : SqMat F n) (d : ℝ) (h : target F n A d) (s : ℝ) :
    target F n (s • A) (s^(2*n.choose 2)*d) := by
  rw [target_eq] at h ⊢
  simpa using HasDisc.smul A d h s

theorem same_lengths (m : ℕ) :
    (FormalSOS (target F n) (n.choose 2) m ↔ PolynomialSOS (target F n) m) ∧
    (AnalyticSOS (target F n) m ↔ PolynomialSOS (target F n) m) := by
  have f := formal_iff_polynomial (m := m) (target_scale F n)
  exact ⟨f, (analytic_iff_formal (target_scale F n)).trans f⟩

/-- Allow a representation in any one of the three senses. -/
def Attainable (m : ℕ) : Prop :=
  PolynomialSOS (target F n) m ∨ FormalSOS (target F n) (n.choose 2) m ∨
  AnalyticSOS (target F n) m

theorem attainable_iff (m : ℕ) : Attainable F n m ↔ PolynomialSOS (target F n) m := by
  rw [Attainable, (same_lengths F n m).1, (same_lengths F n m).2]
  simp

variable {F n} {m : ℕ}

theorem large_lower (hn : 3 ≤ n) (h : Attainable F n m) :
    2 * Module.finrank ℝ F + 1 ≤ m := by
  rw [attainable_iff, target_eq] at h
  exact polynomial_lower (by simpa using hn) h

theorem small_lower (h : Attainable F 2 m) : Module.finrank ℝ F + 1 ≤ m := by
  rw [attainable_iff, ← (same_lengths F 2 m).1, target_eq] at h
  exact two_lower h

/-- Test a literal equality of multivariate formal power series in any
finite collection of real linear coordinates on the matrix. -/
theorem coordinate_lower (hn : 3 ≤ n) {σ : Type} [Finite σ]
    (L : σ → SqMat F n →L[ℝ] ℝ) (P : MvPolynomial σ ℝ)
    (s : Fin m → MvPowerSeries σ ℝ)
    (hp : ∀ A : SqMat F n, A.IsHermitian →
      MvPolynomial.eval (fun i => L i A) P = eigenDisc A)
    (hs : ∑ i, (s i)^2 = (P : MvPowerSeries σ ℝ)) :
    2 * Module.finrank ℝ F + 1 ≤ m := by
  refine large_lower (F := F) hn (Or.inr (Or.inl ?_))
  refine formalSOS_of_mvPowerSeries L P s ?_ hs (target_scale F n)
  rintro A d ⟨ha,rfl⟩
  exact hp A ha

end Arnold1988_24
