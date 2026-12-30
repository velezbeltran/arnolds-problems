module
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Polynomial.Eval.SMul
public import Mathlib.Algebra.CharZero.Infinite

/-!
# Lifting the chart identity to homogeneous evaluations

A linear extension allows us to lift a polynomial Gram decomposition
without imposing degree bounds on its individual rows. This works at
points on the omitted axis as well as in the affine chart.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Polynomial

def chartLin : ℝ[X] →ₗ[ℝ] (ℝ → ℝ) :=
  LinearMap.pi fun t => leval t

private theorem chart_ker : LinearMap.ker chartLin = ⊥ :=
  LinearMap.ker_eq_bot.mpr fun _ _ h => Polynomial.funext fun t => congrFun h t

/-- Homogenize the terms through degree m and evaluate at x.
Only the action on polynomial functions is prescribed. -/
def liftEval (m : ℕ) (x : Fin 2 → ℝ) : (ℝ → ℝ) →ₗ[ℝ] ℝ :=
  (∑ i ∈ Finset.range (m+1), (x 0 ^ i * x 1 ^ (m-i)) • lcoeff ℝ i).comp chartLin.leftInverse

theorem liftEval_pow (m : ℕ) (x : Fin 2 → ℝ) (a b : ℕ) (h : m = a+b) :
    liftEval m x (fun t => t^a) = x 0 ^ a * x 1 ^ b := by
  have ht : (fun t : ℝ => t^a) = chartLin (X^a) := by
    funext t
    change t^a = eval t (X^a)
    simp
  rw [ht,liftEval,LinearMap.comp_apply,LinearMap.leftInverse_apply_of_inj chart_ker,
    LinearMap.sum_apply]
  simp [coeff_X_pow,h,show a < a+b+1 by omega]

/-- Apply the lift in each variable of the kernel. -/
def twice (F : ℝ → ℝ → ℝ) (m : ℕ) (x y : Fin 2 → ℝ) : ℝ :=
  liftEval m x (fun t => liftEval m y (F t))

variable {ι : Type*} {l r : ℕ}

theorem twice_sub (F G : ℝ → ℝ → ℝ) (m : ℕ) (x y : Fin 2 → ℝ) :
    twice (fun t s => F t s - G t s) m x y = twice F m x y - twice G m x y := by
  unfold twice
  simp only [← Pi.sub_def,map_sub]

theorem twice_sum (S : Finset ι) (F : ι → ℝ → ℝ → ℝ) (m : ℕ) (x y : Fin 2 → ℝ) :
    twice (fun t s => ∑ i ∈ S, F i t s) m x y = ∑ i ∈ S, twice (F i) m x y := by
  have lift_sum (z : Fin 2 → ℝ) (g : ι → ℝ → ℝ) :
      liftEval m z (fun t => ∑ i ∈ S, g i t) = ∑ i ∈ S, liftEval m z (g i) := by
    rw [← map_sum]
    simp only [show (fun t => ∑ i ∈ S, g i t) = ∑ i ∈ S, g i from
      funext fun t => (Finset.sum_apply t S g).symm]
  unfold twice
  rw [← lift_sum x (fun i t => liftEval m y (F i t))]
  exact congrArg (liftEval m x) (funext fun t => lift_sum y (fun i => F i t))

theorem twice_mul (u v : ℝ → ℝ) (m : ℕ) (x y : Fin 2 → ℝ) :
    twice (fun t s => u t * v s) m x y = liftEval m x u * liftEval m y v := by
  have hr (t : ℝ) : liftEval m y (fun s => u t * v s) = u t * liftEval m y v :=
    map_smul (liftEval m y) (u t) v
  unfold twice
  simp_rw [hr]
  rw [show (fun t => u t * liftEval m y v) = liftEval m y v • u from
    funext fun t => mul_comm _ _,map_smul,smul_eq_mul,mul_comm]

theorem twice_gram {F : ℝ → ℝ → ℝ} {a : Fin l → ℝ → ℝ} {b : Fin r → ℝ → ℝ}
    (hf : ∀ t s, F t s = (∑ i, a i t * a i s) - ∑ i, b i t * b i s)
    (m : ℕ) (x y : Fin 2 → ℝ) :
    twice F m x y =
      (∑ i, liftEval m x (a i) * liftEval m y (a i)) -
      ∑ i, liftEval m x (b i) * liftEval m y (b i) := by
  rw [show F = _ from funext fun t => funext fun s => hf t s,
    twice_sub (fun t s => ∑ i, a i t * a i s) (fun t s => ∑ i, b i t * b i s),
    twice_sum Finset.univ (fun i t s => a i t * a i s),
    twice_sum Finset.univ (fun i t s => b i t * b i s)]
  simp_rw [twice_mul]

theorem twice_monomials (S : Finset ι) (c : ι → ℝ) (u v : ι → ℕ)
    (m : ℕ) (x y : Fin 2 → ℝ) :
    twice (fun t s => ∑ i ∈ S, c i * t ^ u i * s ^ v i) m x y =
      ∑ i ∈ S, c i * liftEval m x (fun t => t ^ u i) * liftEval m y (fun s => s ^ v i) := by
  rw [twice_sum S (fun i t s => c i * t ^ u i * s ^ v i)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [twice_mul (fun t => c i * t ^ u i) (fun s => s ^ v i)]
  exact congrArg (· * liftEval m y (fun s => s ^ v i))
    (map_smul (liftEval m x) (c i) (fun t => t ^ u i))

end Arnold1983_5.Plane
