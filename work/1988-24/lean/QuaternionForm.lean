module
public import SpectrumBasic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.Dual
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.Tactic.Linarith

/-!
# Quaternionic matrices and invariant real quadratic forms

Use the model of SU(2) by the unit quaternions, acting on each coordinate
by right multiplication. Real polarization and Riesz representation give
a self-adjoint operator. Invariance forces it to commute with every right
quaternionic multiplication. This recovers the unique Hermitian matrix.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix Quaternion
open scoped RealInnerProductSpace

abbrev QSpace (ι : Type*) := PiLp 2 (fun _ : ι => ℍ)

variable {ι : Type*}

def rightMul (x : QSpace ι) (q : ℍ) : QSpace ι := WithLp.toLp 2 (fun i => x i * q)

variable [Fintype ι]

def unitQuaternionInvariant (Q : QuadraticForm ℝ (QSpace ι)) : Prop :=
  ∀ (q : ℍ), ‖q‖ = 1 → ∀ x, Q (rightMul x q) = Q x

def quatOperator (A : Matrix ι ι ℍ) : Module.End ℝ (QSpace ι) where
  toFun x := WithLp.toLp 2 (A *ᵥ x.ofLp)
  map_add' x y := by
    apply PiLp.ext
    intro i
    exact congrFun (Matrix.mulVec_add A x.ofLp y.ofLp) i
  map_smul' s x := by
    apply PiLp.ext
    intro i
    exact congrFun (Matrix.mulVec_smul A s x.ofLp) i

def quatForm (A : Matrix ι ι ℍ) : QuadraticForm ℝ (QSpace ι) :=
  LinearMap.BilinMap.toQuadraticMap ((innerₗ (QSpace ι)).comp (quatOperator A))

theorem quatForm_apply (A : Matrix ι ι ℍ) (x : QSpace ι) :
    quatForm A x = ⟪quatOperator A x, x⟫ := rfl

private theorem inner_rightMul (x y : QSpace ι) (q : ℍ) (hq : ‖q‖ = 1) :
    ⟪rightMul x q, rightMul y q⟫ = ⟪x,y⟫ := by
  rw [PiLp.inner_apply, PiLp.inner_apply]
  apply Finset.sum_congr rfl
  intro i _
  change ⟪x i * q, y i * q⟫ = ⟪x i, y i⟫
  rw [Quaternion.inner_def, Quaternion.inner_def, star_mul,
    mul_assoc, ← mul_assoc q, SpectralField.norm_star, hq, one_pow, map_one, one_mul]

private theorem quat_adjoint (A : Matrix ι ι ℍ) (x y : QSpace ι) :
    ⟪quatOperator A x, y⟫ = ⟪x, quatOperator Aᴴ y⟫ := by
  have h (a u v : ℍ) : ⟪a*u, v⟫ = ⟪u, star a * v⟫ := by
    rw [Quaternion.inner_def, Quaternion.inner_def, star_mul, star_star,
      mul_assoc, ← mul_assoc u, Quaternion.re_mul a, Quaternion.re_mul _ a]
    ring
  rw [PiLp.inner_apply, PiLp.inner_apply]
  change (∑ i, ⟪(A *ᵥ x.ofLp) i, y i⟫) = ∑ i, ⟪x i, (Aᴴ *ᵥ y.ofLp) i⟫
  simp only [Matrix.mulVec, dotProduct, sum_inner, inner_sum, h, Matrix.conjTranspose_apply]
  exact Finset.sum_comm

private theorem quat_commutes (A : Matrix ι ι ℍ) (x : QSpace ι) (q : ℍ) :
    quatOperator A (rightMul x q) = rightMul (quatOperator A x) q := by
  apply PiLp.ext
  intro i
  change (∑ j, A i j * (x j * q)) = (∑ j, A i j * x j) * q
  rw [Finset.sum_mul]
  simp only [mul_assoc]

theorem quatForm_invariant (A : Matrix ι ι ℍ) : unitQuaternionInvariant (quatForm A) := by
  intro q hq x
  rw [quatForm_apply, quatForm_apply, quat_commutes, inner_rightMul _ x q hq]

private def rieszOp (Q : QuadraticForm ℝ (QSpace ι)) : Module.End ℝ (QSpace ι) :=
  (InnerProductSpace.toDual ℝ (QSpace ι)).symm.toLinearEquiv.toLinearMap.comp
    (LinearMap.toContinuousLinearMap.toLinearMap.comp (QuadraticMap.associatedHom ℝ Q))

private theorem rieszOp_apply (Q : QuadraticForm ℝ (QSpace ι)) (x y : QSpace ι) :
    ⟪rieszOp Q x, y⟫ = QuadraticMap.associatedHom ℝ Q x y := by
  exact InnerProductSpace.toDual_symm_apply

private theorem rieszOp_symm (Q : QuadraticForm ℝ (QSpace ι)) (x y : QSpace ι) :
    ⟪rieszOp Q x, y⟫ = ⟪x, rieszOp Q y⟫ := by
  rw [real_inner_comm _ x, rieszOp_apply, rieszOp_apply]
  exact QuadraticMap.associated_isSymm ℝ Q x y

private theorem unit_commutes {Q : QuadraticForm ℝ (QSpace ι)}
    (hQ : unitQuaternionInvariant Q) (x : QSpace ι) (q : ℍ) (hq : ‖q‖ = 1) :
    rieszOp Q (rightMul x q) = rightMul (rieszOp Q x) q := by
  apply ext_inner_right ℝ
  intro z
  let y := rightMul z (star q)
  have hy : rightMul y q = z := by
    apply PiLp.ext
    intro i
    change z i * star q * q = z i
    rw [mul_assoc, SpectralField.star_norm, hq, one_pow, map_one, mul_one]
  have ha : rightMul x q + rightMul y q = rightMul (x + y) q := by
    apply PiLp.ext
    intro i
    exact (add_mul (x i) (y i) q).symm
  rw [← hy, inner_rightMul _ y q hq, rieszOp_apply, rieszOp_apply,
    QuadraticMap.associated_apply, QuadraticMap.associated_apply, ha, hQ q hq, hQ q hq, hQ q hq]

private theorem all_commute {Q : QuadraticForm ℝ (QSpace ι)}
    (hQ : unitQuaternionInvariant Q) (x : QSpace ι) (q : ℍ) :
    rieszOp Q (rightMul x q) = rightMul (rieszOp Q x) q := by
  by_cases h : q = 0
  · subst q
    have zr (y : QSpace ι) : rightMul y 0 = 0 := PiLp.ext fun i => mul_zero (y i)
    rw [zr, zr, map_zero]
  let u := ‖q‖⁻¹ • q
  have hu : ‖u‖ = 1 := by
    unfold u
    rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr h)]
  have he (y : QSpace ι) : rightMul y q = ‖q‖ • rightMul y u := by
    apply PiLp.ext
    intro i
    change y i * q = ‖q‖ • (y i * (‖q‖⁻¹ • q))
    rw [mul_smul_comm, smul_inv_smul₀ (norm_ne_zero_iff.mpr h)]
  rw [he, he, map_smul, unit_commutes hQ x u hu]

variable [DecidableEq ι]

private def fromColumns (T : Module.End ℝ (QSpace ι)) : Matrix ι ι ℍ :=
  Matrix.of (fun i j => T (PiLp.single 2 j 1) i)

private theorem fromColumns_op (A : Matrix ι ι ℍ) :
    fromColumns (quatOperator A) = A := by
  apply Matrix.ext
  intro i j
  change (A *ᵥ Pi.single j 1) i = A i j
  rw [Matrix.mulVec_single_one]
  rfl

private theorem op_injective : Function.Injective (quatOperator (ι := ι)) := by
  intro A B h
  rw [← fromColumns_op A, h, fromColumns_op]

private theorem op_fromColumns {Q : QuadraticForm ℝ (QSpace ι)}
    (hQ : unitQuaternionInvariant Q) :
    quatOperator (fromColumns (rieszOp Q)) = rieszOp Q := by
  have sum_coord (z : ι → QSpace ι) (i : ι) : (∑ j, z j) i = ∑ j, z j i := by
    let P : QSpace ι →ₗ[ℝ] ℍ :=
      (LinearMap.proj i).comp (WithLp.linearEquiv 2 ℝ (ι → ℍ)).toLinearMap
    exact map_sum P z _
  apply LinearMap.ext
  intro x
  have decomp : (∑ j, rightMul (PiLp.single 2 j 1) (x j)) = x := by
    apply PiLp.ext
    intro i
    rw [sum_coord]
    change (∑ j, (PiLp.single 2 j (1 : ℍ) : QSpace ι) i * x j) = x i
    simp [PiLp.single_apply]
  apply PiLp.ext
  intro i
  conv_rhs => rw [← decomp, map_sum, sum_coord]
  simp_rw [all_commute hQ]
  rfl

private theorem hermitian_fromColumns {Q : QuadraticForm ℝ (QSpace ι)}
    (hQ : unitQuaternionInvariant Q) : (fromColumns (rieszOp Q)).IsHermitian := by
  let A := fromColumns (rieszOp Q)
  change Aᴴ = A
  apply op_injective
  apply LinearMap.ext
  intro y
  apply ext_inner_left ℝ
  intro x
  have he : quatOperator A = rieszOp Q := op_fromColumns hQ
  rw [← quat_adjoint, he, rieszOp_symm]

omit [DecidableEq ι] in
private theorem recover_operator {A : Matrix ι ι ℍ} (hA : A.IsHermitian) :
    rieszOp (quatForm A) = quatOperator A := by
  let B : LinearMap.BilinMap ℝ (QSpace ι) ℝ := (innerₗ (QSpace ι)).comp (quatOperator A)
  have symm : ∀ x y, B x y = B y x := by
    intro x y
    change ⟪quatOperator A x,y⟫ = ⟪quatOperator A y,x⟫
    rw [quat_adjoint, hA.eq, real_inner_comm]
  apply LinearMap.ext
  intro x
  apply ext_inner_right ℝ
  intro y
  rw [rieszOp_apply]
  change QuadraticMap.associatedHom ℝ B.toQuadraticMap x y = B x y
  rw [QuadraticMap.associated_left_inverse ℝ symm]

/-- A real quadratic form is invariant under simultaneous right multiplication
by unit quaternions precisely when it is induced by a unique quaternionic
Hermitian matrix. -/
theorem quaternion_form_iff (Q : QuadraticForm ℝ (QSpace ι)) :
    unitQuaternionInvariant Q ↔ ∃! A : Matrix ι ι ℍ, A.IsHermitian ∧ quatForm A = Q := by
  constructor
  · intro hQ
    refine ⟨fromColumns (rieszOp Q), ⟨hermitian_fromColumns hQ, ?_⟩, ?_⟩
    · apply QuadraticMap.ext
      intro x
      rw [quatForm_apply, op_fromColumns hQ, rieszOp_apply, QuadraticMap.associated_eq_self_apply]
    · rintro A ⟨hA,ha⟩
      rw [← ha, recover_operator hA, fromColumns_op]
  · rintro ⟨A,⟨_,rfl⟩,_⟩
    exact quatForm_invariant A

end Arnold1988_24
