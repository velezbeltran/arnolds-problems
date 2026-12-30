module

public import SeriesBuild
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional

/-!
# Polynomiality of a matrix of moments and its determinant

Expanding the last factor of each power in a real basis only needs
associative multiplication and real bilinearity. This works for matrix
algebras over noncommutative scalar rings, including the quaternions.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]

theorem IsPoly.prod {ι : Type*} {s : Finset ι} {p : ι → V → ℝ}
    (hp : ∀ i ∈ s, IsPoly (p i)) : IsPoly (fun x => ∏ i ∈ s, p i x) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (IsPoly.const (V := V) 1)
  | @insert i s hi ih =>
    simp only [Finset.prod_insert hi]
    exact (hp i (by simp)).mul (ih (fun j hj => hp j (by simp [hj])))

theorem IsPoly.det {ι : Type*} [Fintype ι] [DecidableEq ι] {P : V → Matrix ι ι ℝ}
    (hp : ∀ i j, IsPoly (fun x => P x i j)) :
    IsPoly (fun x => (P x).det) := by
  simp only [Matrix.det_apply']
  apply IsPoly.sum (p := fun σ : Equiv.Perm ι => fun x =>
    ((Equiv.Perm.sign σ : ℤ) : ℝ) * ∏ i, P x (σ i) i)
  intro σ _
  exact (IsPoly.const _).mul (IsPoly.prod (p := fun i x => P x (σ i) i)
    (fun i _ => hp _ _))

theorem algebra_power_poly {M : Type*} [Ring M] [Algebra ℝ M] [TopologicalSpace M]
    [IsTopologicalAddGroup M] [ContinuousSMul ℝ M] [T2Space M] [FiniteDimensional ℝ M]
    (T : M →L[ℝ] ℝ) (k : ℕ) : IsPoly (fun x : M => T (x^k)) := by
  induction k generalizing T with
  | zero => simpa only [pow_zero] using (IsPoly.const (V := M) (T 1))
  | succ k ih =>
    let b := Module.finBasis ℝ M
    have he : (fun x : M => T (x^(k+1))) =
        fun x => ∑ i, b.repr x i * T (x^k * b i) := by
      funext x
      rw [pow_succ]
      conv_lhs => rhs; rhs; rw [← b.sum_repr x]
      rw [Finset.mul_sum, map_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [Algebra.mul_smul_comm, map_smul, smul_eq_mul]
    rw [he]
    apply IsPoly.sum (p := fun i x => b.repr x i * T (x^k * b i))
    intro i _
    exact (IsPoly.linear (b.coord i).toContinuousLinearMap).mul
      (ih (T.comp (LinearMap.mulRight ℝ (b i)).toContinuousLinearMap))

theorem gram_poly {n : ℕ} {F : Type*} [NormedDivisionRing F] [NormedAlgebra ℝ F]
    [FiniteDimensional ℝ F] (T : Matrix (Fin n) (Fin n) F →L[ℝ] ℝ) :
    IsPoly (fun A : Matrix (Fin n) (Fin n) F =>
      Matrix.det (Matrix.of fun i j : Fin n => T (A^(i.val+j.val)))) := by
  apply IsPoly.det
  intro i j
  exact algebra_power_poly T (i.val+j.val)

end Arnold1988_24
