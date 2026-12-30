module
public import SpectrumScale
public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

import Mathlib.Analysis.InnerProductSpace.OfNorm
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel

/-!
# Diagonalization over the three scalar algebras

Work on rows so that the module over a possibly noncommutative division
ring is a left module. Right multiplication by a Hermitian matrix is
self-adjoint on the underlying real inner product space. Its real
eigenbasis spans over the larger scalar algebra as well. Extracting a
basis over that algebra gives exactly one eigenvalue per scalar line.
The inverse of the row basis matrix gives the requested column basis.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

open Matrix
open scoped RealInnerProductSpace

variable {ι F : Type*} [Fintype ι] [DecidableEq ι]
  [NormedDivisionRing F] [NormedAlgebra ℝ F]

private theorem of_row_basis (A : Matrix ι ι F) (b : Module.Basis ι F (ι → F))
    (l : ι → ℝ) (he : ∀ i, b i ᵥ* A = l i • b i) : Spectral A l := by
  let U : Matrix ι ι F := Matrix.of b
  have hu : IsUnit U := by
    rw [isUnit_iff_exists_inv', ← Matrix.vecMul_surjective_iff_exists_left_inverse]
    change Function.Surjective U.vecMulLinear
    rw [← LinearMap.range_eq_top, range_vecMulLinear]
    exact b.span_eq
  have h : U * A = diagonal (fun i => algebraMap ℝ F (l i)) * U := by
    ext i j
    rw [Matrix.diagonal_mul]
    change (b i ᵥ* A) j = algebraMap ℝ F (l i) * b i j
    rw [he, Pi.smul_apply, Algebra.smul_def]
  let V : Matrix ι ι F := ↑hu.unit⁻¹
  have hv : U * V = 1 := by simp [V]
  refine ⟨V, hu.unit⁻¹.isUnit, hu.mul_left_cancel ?_⟩
  rw [← Matrix.mul_assoc, h, Matrix.mul_assoc, hv, Matrix.mul_one, ← Matrix.mul_assoc,
    hv, Matrix.one_mul]

private theorem of_real_eigenbasis {n : ℕ} (A : Matrix ι ι F)
    (b : Module.Basis (Fin n) ℝ (ι → F)) (l : Fin n → ℝ)
    (he : ∀ i, b i ᵥ* A = l i • b i) : ∃ m, Spectral A m := by
  have hs : Submodule.span F (Set.range b) = ⊤ := by
    rw [← Submodule.restrictScalars_eq_top_iff ℝ F]
    apply top_unique
    exact b.span_eq.ge.trans (Submodule.span_le_restrictScalars ℝ F _)
  obtain ⟨κ,f,_,hf,hi⟩ := exists_linearIndependent' F b
  let c : Module.Basis κ F (ι → F) := Module.Basis.mk hi (hf.trans hs).ge
  let e := c.indexEquiv (Pi.basisFun F ι)
  refine ⟨fun i => l (f (e.symm i)), of_row_basis A (c.reindex e) _ ?_⟩
  intro i
  rw [Module.Basis.reindex_apply]
  simpa only [c, Module.Basis.mk_apply, Function.comp_apply] using he (f (e.symm i))

variable [StarRing F] [SpectralField F]

private theorem para (x y : F) :
    ‖x+y‖ * ‖x+y‖ + ‖x-y‖ * ‖x-y‖ = 2 * (‖x‖ * ‖x‖ + ‖y‖ * ‖y‖) := by
  apply (algebraMap ℝ F).injective
  simp only [← sq, map_add, map_mul, map_ofNat, ← SpectralField.norm_star, star_add, star_sub]
  noncomm_ring

omit [DecidableEq ι] in
private theorem real_eigenbasis [FiniteDimensional ℝ F] {A : Matrix ι ι F}
    (hA : A.IsHermitian) :
    ∃ (n : ℕ) (b : Module.Basis (Fin n) ℝ (ι → F)) (l : Fin n → ℝ), ∀ i, b i ᵥ* A = l i • b i := by
  let _ : InnerProductSpace ℝ F := InnerProductSpace.ofNorm ℝ para
  have pol (x y : F) : algebraMap ℝ F (2 * ⟪x,y⟫) = x * star y + y * star x := by
    have h := congrArg (algebraMap ℝ F) (norm_add_sq_real x y)
    simp only [map_add, ← SpectralField.norm_star, star_add, add_mul, mul_add] at h
    apply add_left_cancel (a := x * star x)
    apply add_right_cancel (b := y * star y)
    rw [← h]
    abel
  have adj (x y a : F) : ⟪x*a, y⟫ = ⟪x,y*star a⟫ := by
    apply mul_left_cancel₀ (show (2 : ℝ) ≠ 0 by norm_num)
    apply (algebraMap ℝ F).injective
    rw [pol, pol, star_mul, star_mul, star_star, mul_assoc, mul_assoc]
  let e := WithLp.linearEquiv 2 ℝ (ι → F)
  let T := e.symm.conj (A.vecMulLinear.restrictScalars ℝ)
  have ht : T.IsSymmetric := by
    intro x y
    rw [PiLp.inner_apply, PiLp.inner_apply]
    change (∑ j, ⟪(x.ofLp ᵥ* A) j, y.ofLp j⟫) = ∑ i, ⟪x.ofLp i, (y.ofLp ᵥ* A) i⟫
    simp only [Matrix.vecMul, dotProduct, sum_inner, inner_sum, adj, hA.apply]
    exact Finset.sum_comm
  let n := Module.finrank ℝ (ι → F)
  have hn : Module.finrank ℝ (WithLp 2 (ι → F)) = n := e.finrank_eq
  refine ⟨n, (ht.eigenvectorBasis hn).toBasis.map e, ht.eigenvalues hn, ?_⟩
  intro i
  have h := congrArg e (ht.apply_eigenvectorBasis hn i)
  simpa only [T, LinearEquiv.conj_apply_apply, LinearEquiv.apply_symm_apply,
    LinearMap.restrictScalars_apply, Matrix.vecMulLinear_apply, map_smul, LinearEquiv.symm_symm,
    RCLike.ofReal_real_eq_id, id_eq,
    Module.Basis.map_apply, OrthonormalBasis.coe_toBasis] using h

theorem spectral_exists [FiniteDimensional ℝ F] {A : Matrix ι ι F} (hA : A.IsHermitian) :
    ∃ l, Spectral A l := by
  obtain ⟨_,b,l,he⟩ := real_eigenbasis hA
  exact of_real_eigenbasis A b l he

variable [FiniteDimensional ℝ F]

/-- The eigenvalue discriminant on Hermitian matrices. The value outside
this domain is set to zero, and never enters a sum-of-squares test. -/
def eigenDisc (A : Matrix ι ι F) : ℝ := by
  classical
  exact if hA : A.IsHermitian then disc (spectral_exists hA).choose else 0

theorem eigenDisc_eq {A : Matrix ι ι F} {l : ι → ℝ} (hA : A.IsHermitian) (hl : Spectral A l) :
    eigenDisc A = disc l := by
  unfold eigenDisc
  rw [dite_eq_left hA]
  exact (spectral_exists hA).choose_spec.disc_eq hl

theorem eigenDisc_iff (A : Matrix ι ι F) (d : ℝ) :
    (A.IsHermitian ∧ ∃ l, Spectral A l ∧ d = disc l) ↔ A.IsHermitian ∧ d = eigenDisc A := by
  constructor
  · rintro ⟨hA,l,hl,rfl⟩
    exact ⟨hA,(eigenDisc_eq hA hl).symm⟩
  · rintro ⟨hA,rfl⟩
    obtain ⟨l,hl⟩ := spectral_exists hA
    exact ⟨hA,l,hl,eigenDisc_eq hA hl⟩

theorem eigenDisc_smul {A : Matrix ι ι F} (hA : A.IsHermitian) (s : ℝ) :
    eigenDisc (s • A) = s^(2*(Fintype.card ι).choose 2) * eigenDisc A := by
  obtain ⟨l,hl⟩ := spectral_exists hA
  rw [eigenDisc_eq (hermitian_smul hA s) (hl.smul s), eigenDisc_eq hA hl, disc_smul]

theorem eigenDisc_zero_iff {A : Matrix ι ι F} {l : ι → ℝ}
    (hA : A.IsHermitian) (hl : Spectral A l) : eigenDisc A = 0 ↔ ¬Function.Injective l := by
  rw [eigenDisc_eq hA hl]
  refine ⟨fun h hi => ?_, disc_zero⟩
  apply (Finset.prod_ne_zero_iff.mpr ?_ : disc l ≠ 0) h
  intro i _
  apply Finset.prod_ne_zero_iff.mpr
  intro j _
  by_cases e : i = j
  · simp [e]
  · simp [e, sub_ne_zero.mpr (hi.ne e)]

end Arnold1988_24
