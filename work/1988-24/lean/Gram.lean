module

public import Results
public import SpectrumTrace
public import Vandermonde
public import SeriesGram
public import SeriesBuild
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.LinearAlgebra.Projection

/-!
# The polynomial in independent real coordinates

Choose any real basis on the space of Hermitian matrices. A determinant
of normalized traces of powers yields the discriminant in that basis.
Equality of formal power series in these variables is equivalent to
polynomial representability on the Hermitian locus.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix
open scoped Matrix.Norms.Elementwise

variable (F : Type) [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F]
    [SpectralField F] [FiniteDimensional ℝ F] (n : ℕ)

def hermitianSpace : Submodule ℝ (SqMat F n) where
  carrier := {A | A.IsHermitian}
  add_mem' := fun ha hb => Matrix.IsHermitian.add ha hb
  zero_mem' := Matrix.isHermitian_zero
  smul_mem' := fun r _ ha => hermitian_smul ha r

variable {F n}

def gram (A : SqMat F n) := Matrix.det
    (Matrix.of fun i j : Fin n => Tr n F (A^(i.val+j.val)))

theorem gram_eq {A : SqMat F n} (ha : A.IsHermitian) : gram A = eigenDisc A := by
  obtain ⟨l,hl⟩ := spectral_exists ha
  rw [eigenDisc_eq ha hl,← gram_disc]
  unfold gram
  simp_rw [tr_powers hl]

variable {σ : Type} [Fintype σ] (b : Module.Basis σ ℝ (hermitianSpace F n))

theorem polynomial_exists : ∃ P : MvPolynomial σ ℝ,
    ∀ A : hermitianSpace F n, MvPolynomial.eval (fun i => b.repr A i) P = gram A.val :=
  ((gram_poly (Tr n F)).comp_linearMap (hermitianSpace F n).subtypeL).basis_coordinates b

def discPolynomial := (polynomial_exists b).choose

theorem eval_discPolynomial (A : hermitianSpace F n) :
    MvPolynomial.eval (fun i => b.repr A i) (discPolynomial b) = eigenDisc A.val :=
  ((polynomial_exists b).choose_spec A).trans (gram_eq A.property)

theorem independent_coordinates (m : ℕ) :
    (∃ s : Fin m → MvPowerSeries σ ℝ, ∑ i, s i ^ 2 =
      (discPolynomial b : MvPowerSeries σ ℝ)) ↔ PolynomialSOS (target F n) m := by
  constructor
  · rintro ⟨s,hs⟩
    let U := hermitianSpace F n
    obtain ⟨W,hW⟩ := U.exists_isCompl
    let p := (U.projectionOnto W hW).toContinuousLinearMap
    let L : σ → SqMat F n →L[ℝ] ℝ := fun i => (b.coord i).toContinuousLinearMap.comp p
    refine (formalSOS_of_mvPowerSeries L (discPolynomial b) s ?_ hs (target_scale F n)).toPolynomial
    rintro A d ⟨ha,rfl⟩
    have hp : p A = (⟨A,ha⟩ : U) := Submodule.projectionOnto_apply_of_mem_left hW ha
    change MvPolynomial.eval (fun i => b.repr (p A) i) _ = _
    rw [hp]
    exact eval_discPolynomial b ⟨A,ha⟩
  · rintro ⟨f,hf,he⟩
    choose P hP using fun i =>
      ((hf i).comp_linearMap (hermitianSpace F n).subtypeL).basis_coordinates b
    have eq : (∑ i, P i ^ 2) = discPolynomial b := by
      apply MvPolynomial.funext
      intro x
      obtain ⟨A,rfl⟩ := b.equivFun.surjective x
      rw [Module.Basis.equivFun_apply, map_sum]
      simp_rw [map_pow,hP]
      exact (he A.val _ ⟨A.property,rfl⟩).trans (eval_discPolynomial b A).symm
    let ι : MvPolynomial σ ℝ →+* MvPowerSeries σ ℝ :=
      MvPolynomial.coeToMvPowerSeries.ringHom
    refine ⟨fun i => ι (P i),?_⟩
    rw [← eq]
    exact (by simp only [map_sum,map_pow] :
      ∑ i, ι (P i) ^ 2 = ι (∑ i, P i ^ 2))

end Arnold1988_24
