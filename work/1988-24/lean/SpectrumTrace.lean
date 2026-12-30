module
public import SpectrumBasic
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.Algebra.Module.FiniteDimension


/-! Normalized real traces recover the power sums of the scalar spectrum.
Division by the scalar dimension removes the repeated real multiplicity.
Cyclicity here is a property of the underlying real linear maps. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix

variable (n : ℕ) (F : Type*) [NormedDivisionRing F] [NormedAlgebra ℝ F]

def rowAction : Matrix (Fin n) (Fin n) F →ₗ[ℝ] Module.End ℝ (Fin n → F) where
  toFun A := A.vecMulLinear.restrictScalars ℝ
  map_add' A B := by
    apply LinearMap.ext
    intro x
    exact Matrix.vecMul_add A B x
  map_smul' s A := by
    apply LinearMap.ext
    intro x
    exact Matrix.vecMul_smul x s A

variable [FiniteDimensional ℝ F]

/-- Trace of right multiplication on row vectors as a real linear map,
normalized by the real dimension of the scalar algebra. -/
def Tr : Matrix (Fin n) (Fin n) F →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap
    ((Module.finrank ℝ F : ℝ)⁻¹ • (LinearMap.trace ℝ _).comp (rowAction n F))

variable {n F}

theorem Tr_apply (A : Matrix (Fin n) (Fin n) F) :
    Tr n F A = LinearMap.trace ℝ _ (A.vecMulLinear.restrictScalars ℝ) /
      (Module.finrank ℝ F : ℝ) := by
  rw [div_eq_inv_mul]
  rfl

omit [FiniteDimensional ℝ F] in
private theorem rowAction_mul (A B : Matrix (Fin n) (Fin n) F) :
    rowAction n F (A * B) = rowAction n F B * rowAction n F A := by
  apply LinearMap.ext
  intro x
  exact (Matrix.vecMul_vecMul x A B).symm

theorem tr_mul_comm (A B : Matrix (Fin n) (Fin n) F) :
    Tr n F (A * B) = Tr n F (B * A) := by
  change (Module.finrank ℝ F : ℝ)⁻¹ * LinearMap.trace ℝ _ (rowAction n F (A * B)) =
    (Module.finrank ℝ F : ℝ)⁻¹ * LinearMap.trace ℝ _ (rowAction n F (B * A))
  rw [rowAction_mul, rowAction_mul, LinearMap.trace_mul_comm]

theorem tr_diagonal (n : ℕ) (F : Type*) [NormedDivisionRing F] [NormedAlgebra ℝ F]
    [FiniteDimensional ℝ F] (l : Fin n → ℝ) :
    Tr n F (diagonal fun i => algebraMap ℝ F (l i)) = ∑ i, l i := by
  let P (i : Fin n) : (Fin n → F) →ₗ[ℝ] F := LinearMap.proj i
  let S (i : Fin n) : F →ₗ[ℝ] (Fin n → F) := LinearMap.single ℝ (fun _ => F) i
  have hp (i) : P i ∘ₗ S i = 1 := by
    apply LinearMap.ext
    intro x
    simp [P,S]
  have h : (diagonal fun i => algebraMap ℝ F (l i)).vecMulLinear.restrictScalars ℝ =
      ∑ i, l i • (S i ∘ₗ P i) := by
    apply LinearMap.ext
    intro x
    funext j
    simp [LinearMap.sum_apply, Matrix.vecMul_diagonal, P,S, Pi.single_apply,
      Algebra.smul_def, Algebra.commutes (l j) (x j)]
  rw [Tr_apply, h, map_sum]
  have ht (i) : LinearMap.trace ℝ _ (l i • (S i ∘ₗ P i)) =
      l i * (Module.finrank ℝ F : ℝ) := by
    rw [map_smul, LinearMap.trace_comp_comm', hp, LinearMap.trace_one, smul_eq_mul]
  have hp' : (Module.finrank ℝ F : ℝ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (Module.finrank_pos (R := ℝ) (M := F)).ne'
  simp only [ht, ← Finset.sum_mul]
  exact mul_div_cancel_right₀ _ hp'

theorem tr_powers {A : Matrix (Fin n) (Fin n) F} {l : Fin n → ℝ}
    (h : Spectral A l) (k : ℕ) : Tr n F (A^k) = ∑ i, (l i)^k := by
  obtain ⟨U,hU,he⟩ := h
  let D := diagonal fun i => algebraMap ℝ F (l i)
  have hc : SemiconjBy U D A := he.symm
  have hk : U * D^k = A^k * U := hc.pow_right k
  let V : Matrix (Fin n) (Fin n) F := ↑hU.unit⁻¹
  have h1 : U * V = 1 := by simp [V]
  have h2 : V * U = 1 := by simp [V]
  have ht : Tr n F (A^k) = Tr n F (D^k) := by
    calc
      _ = Tr n F ((A^k*U)*V) := by rw [Matrix.mul_assoc, h1, Matrix.mul_one]
      _ = _ := by rw [← hk, Matrix.mul_assoc, tr_mul_comm, Matrix.mul_assoc, h2, Matrix.mul_one]
  rw [ht]
  unfold D
  rw [Matrix.diagonal_pow]
  have hd : (fun i => algebraMap ℝ F (l i))^k = fun i => algebraMap ℝ F (l i ^ k) := by
    funext i; simp
  rw [hd, tr_diagonal]

end Arnold1988_24
