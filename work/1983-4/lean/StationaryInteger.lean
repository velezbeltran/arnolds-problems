module
public import HermiteMatrix
import Mathlib.Basic.Sign.Basic

/-!
# Integral signature calculation

The cast to real matrices preserves the characteristic polynomial up to
coefficient mapping and hence preserves every coefficient sign. Both
variation counts can therefore be computed over the integers.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Hermite
open Polynomial

theorem signVariations_intCast (p : ℤ[X]) :
    (p.map (algebraMap ℤ ℝ)).signVariations = p.signVariations := by
  have hc : Function.Injective (algebraMap ℤ ℝ) := Int.cast_injective
  have h : (p.map (algebraMap ℤ ℝ)).coeffList =
      p.coeffList.map (algebraMap ℤ ℝ) := by
    by_cases hp : p = 0
    · simp [hp]
    rw [coeffList_of_ne_zero ((Polynomial.map_ne_zero_iff hc).mpr hp),
      coeffList_of_ne_zero hp, natDegree_map_eq_of_injective hc, List.map_map]
    exact congrArg (fun f => List.map f (List.range (p.natDegree + 1)).reverse)
      (funext (coeff_map (algebraMap ℤ ℝ)))
  rw [signVariations, h]
  exact List.signVariations_map (fun z => sign_intCast (α := ℝ) z) _

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Difference of the coefficient sign changes in det(tI−M) and det(tI+M). -/
def integerVariations (M : Matrix ι ι ℤ) : ℤ :=
  (M.charpoly.signVariations : ℤ) - (-M).charpoly.signVariations

theorem variations_map (M : Matrix ι ι ℤ) :
    variations (M.map (algebraMap ℤ ℝ)) = integerVariations M := by
  rw [variations, integerVariations,
    ← Matrix.map_neg (algebraMap ℤ ℝ) (map_neg _),
    Matrix.charpoly_map, Matrix.charpoly_map,
    signVariations_intCast, signVariations_intCast]

end Arnold1983_4.Hermite
