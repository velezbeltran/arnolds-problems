module
public import WitnessData
public import Mathlib.Analysis.Matrix.Order
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-!
# Polynomial tests for critical points and negative definite Hessians

Over the reals a symmetric matrix is positive definite exactly when it
is both a Gram matrix and nonsingular. We impose the Gram equations
entry by entry and the determinant conditions separately.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Encoding
open MvPolynomial
open scoped Matrix MatrixOrder

abbrev Square (n : ℕ) (R : Type) := Matrix (Fin n) (Fin n) R

variable {n d : ℕ} {α ι : Type}

theorem gram_iff (A : Square n ℝ) :
    A.PosDef ↔ A.det ≠ 0 ∧ ∃ L : Square n ℝ, A = Lᵀ * L := by
  constructor
  · intro h
    have hp := h.posSemidef
    refine ⟨hp.posDef_iff_det_ne_zero.mp h, ?_⟩
    obtain ⟨L, he⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hp.nonneg
    exact ⟨L, by rw [Matrix.star_eq_conjTranspose,
      Matrix.conjTranspose_eq_transpose_of_trivial] at he; exact he⟩
  · rintro ⟨hd, L, rfl⟩
    have hp := Matrix.posSemidef_conjTranspose_mul_self L
    rw [Matrix.conjTranspose_eq_transpose_of_trivial] at hp
    exact hp.posDef_iff_det_ne_zero.mpr hd

theorem regular_iff (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) :
    (-hessAt f x).det ≠ 0 ↔ nonsingular f x := by
  rw [Matrix.det_neg, mul_ne_zero_iff,
    and_iff_right (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero))]
  rw [Ne, ← Matrix.exists_mulVec_eq_zero_iff]
  constructor
  · intro h v hv
    by_contra hv'
    exact h ⟨v, hv', funext hv⟩
  · rintro h ⟨v, hv, he⟩
    exact hv (h v (fun i => congrFun he i))

def determinant (a : Exponent n d → Expr α) (x : Fin n → Expr α) : Expr α :=
  (-Matrix.of (hessian a x)).det

theorem determinant_eval (a : Exponent n d → Expr α) (x : Fin n → Expr α) (r : α → ℝ) :
    aeval r (determinant a x) = (-hessAt (polynomial (read r a)) (read r x)).det := by
  let E := (aeval (R := ℤ) r).toRingHom
  rw [determinant]
  refine (E.map_det _).trans (congrArg Matrix.det ?_)
  rw [RingHom.mapMatrix_apply]
  apply Matrix.ext
  intro i j
  rw [Matrix.map_apply, Matrix.neg_apply, Matrix.of_apply, map_neg, Matrix.neg_apply,
    hessAt, Matrix.of_apply]
  exact congrArg Neg.neg (hessian_eval r a x i j)

def sos [Fintype ι] (p : ι → Expr α) : Expr α := ∑ i, p i ^ 2

theorem sos_nonneg [Fintype ι] (p : ι → Expr α) (r : α → ℝ) :
    0 ≤ aeval r (sos p) := by
  rw [sos, map_sum]
  exact Finset.sum_nonneg (fun i _ => by rw [map_pow]; exact sq_nonneg _)

theorem sos_zero [Fintype ι] (p : ι → Expr α) (r : α → ℝ) :
    aeval r (sos p) = 0 ↔ ∀ i, aeval r (p i) = 0 := by
  simp only [sos, map_sum, map_pow]
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg _)]
  simp only [sq_eq_zero_iff, Finset.mem_univ, forall_true_left]

theorem gradient_zero (a : Exponent n d → Expr α) (x : Fin n → Expr α) (r : α → ℝ) :
    aeval r (sos (gradient a x)) = 0 ↔ critical (polynomial (read r a)) (read r x) := by
  simp only [sos_zero, gradient_eval, critical]

/-- All entries of the difference between the negative Hessian and a Gram matrix. -/
def gramRows (a : Exponent n d → Expr α) (x : Fin n → Expr α) (L : Square n (Expr α))
    (e : Fin n × Fin n) : Expr α :=
  -hessian a x e.1 e.2 - ∑ i, L i e.1 * L i e.2

def readMatrix (r : α → ℝ) (L : Square n (Expr α)) : Square n ℝ :=
  L.map (aeval (R := ℤ) r)

theorem gram_zero (a : Exponent n d → Expr α) (x : Fin n → Expr α) (L : Square n (Expr α))
    (r : α → ℝ) :
    aeval r (sos (gramRows a x L)) = 0 ↔
      -hessAt (polynomial (read r a)) (read r x) = (readMatrix r L)ᵀ * readMatrix r L := by
  rw [sos_zero, ← Matrix.ext_iff, Prod.forall]
  simp only [gramRows, map_sub, sub_eq_zero, map_neg, hessian_eval, map_sum, map_mul, hessAt,
    Matrix.neg_apply, Matrix.of_apply, Matrix.mul_apply, Matrix.transpose_apply, readMatrix,
    Matrix.map_apply]

end Arnold1983_5.Encoding
