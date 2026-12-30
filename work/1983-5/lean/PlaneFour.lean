module
public import WitnessHessian
public import Curvature
public import BoundSharp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# An integral plane quartic with five strict local maxima

The nine critical points of this quartic have integral coordinates.
The first five listed are maxima and the rest are saddles. All are
nonsingular, so this is also an example for the full all-real count.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial Matrix Encoding

/-- An example even in the second coordinate. -/
def quartic : MvPolynomial (Fin 2) ℝ :=
  C (-3) * X 0 ^ 4 - C 8 * X 0 ^ 3 + C 966 * X 0 ^ 2 + C 10584 * X 0 +
    C 420 * (X 0 ^ 2 * X 1 ^ 2) - C 48020 * X 1 ^ 2 - C 17150 * X 1 ^ 4

private theorem degree_upper : quartic.totalDegree ≤ 4 := by
  unfold quartic
  repeat' first
    | refine (totalDegree_sub _ _).trans (max_le ?_ ?_)
    | refine (totalDegree_add _ _).trans (max_le ?_ ?_)
  all_goals refine (totalDegree_mul _ _).trans ?_
  all_goals simp [totalDegree_X_pow]
  exact (totalDegree_mul _ _).trans (by simp [totalDegree_X_pow])

private theorem partial_num (i : Fin 2) (m : ℕ) [m.AtLeastTwo] :
    pderiv i (ofNat(m) : MvPolynomial (Fin 2) ℝ) = 0 :=
  Derivation.map_natCast _ m

private theorem dx :
    pderiv 0 quartic = -(12 * X 0 ^ 3) - 24 * X 0 ^ 2 + 1932 * X 0 + 10584 +
      840 * X 0 * X 1 ^ 2 := by
  simp only [quartic, map_neg, map_ofNat,Derivation.leibniz, map_add, map_sub]
  norm_num [partial_num,Derivation.leibniz, pderiv_pow,pderiv_X,Pi.single_apply]
  ring

private theorem dy :
    pderiv 1 quartic = 840 * X 0 ^ 2 * X 1 - 96040 * X 1 - 68600 * X 1 ^ 3 := by
  simp only [quartic, map_neg, map_ofNat,Derivation.leibniz, map_add, map_sub]
  norm_num [partial_num,Derivation.leibniz, pderiv_pow,pderiv_X,Pi.single_apply]
  ring

namespace Four

variable (p : Fin 2 → ℝ)

def a : ℝ := 36 * p 0 ^ 2 + 48 * p 0 - 1932 - 840 * p 1 ^ 2
def b : ℝ := -(1680 * p 0 * p 1)
def c : ℝ := 96040 + 205800 * p 1 ^ 2 - 840 * p 0 ^ 2

theorem grad (hx : -(12 * p 0 ^ 3) - 24 * p 0 ^ 2 + 1932 * p 0 + 10584 +
                      840 * p 0 * p 1 ^ 2 = 0)
    (hy : 840 * p 0 ^ 2 * p 1 - 96040 * p 1 - 68600 * p 1 ^ 3 = 0) :
    critical quartic p := by
  intro i
  fin_cases i
  · simpa [dx] using hx
  · simpa [dy] using hy

private theorem hxx : (-hessAt quartic p) 0 0 = a p := by
  rw [Matrix.neg_apply,hessAt,Matrix.of_apply,dx]
  norm_num [a,partial_num,Derivation.leibniz,pderiv_pow,pderiv_X,Pi.single_apply]
  ring

private theorem hxy : (-hessAt quartic p) 0 1 = b p := by
  rw [Matrix.neg_apply,hessAt,Matrix.of_apply,dx]
  norm_num [b,partial_num,Derivation.leibniz,pderiv_pow,pderiv_X,Pi.single_apply]
  ring

private theorem hyy : (-hessAt quartic p) 1 1 = c p := by
  rw [Matrix.neg_apply,hessAt,Matrix.of_apply,dy]
  norm_num [c,partial_num,Derivation.leibniz,pderiv_pow,pderiv_X,Pi.single_apply]
  ring

private theorem hyx : (-hessAt quartic p) 1 0 = b p := by
  rw [Matrix.neg_apply,hessAt,Matrix.of_apply,dy]
  norm_num [b,partial_num,Derivation.leibniz,pderiv_pow,pderiv_X,Pi.single_apply]
  ring

theorem reg (hr : a p * c p - b p * b p ≠ 0) : nonsingular quartic p := by
  rw [← regular_iff,Matrix.det_fin_two,hxx,hxy,hyx,hyy]
  exact hr

theorem pos (ha : 0 < a p) (hd : 0 < a p * c p - b p * b p) :
    (-hessAt quartic p).PosDef := by
  refine Matrix.posDef_iff_dotProduct_mulVec.mpr ⟨(hess_hermitian quartic p).neg,?_⟩
  intro x hx
  simp only [dotProduct,Matrix.mulVec,Fin.sum_univ_two,Pi.star_apply,star_trivial,
    hxx,hxy,hyx,hyy]
  apply (mul_pos_iff_of_pos_left ha).mp
  rw [show a p * (x 0 * (a p * x 0 + b p * x 1) + x 1 * (b p * x 0 + c p * x 1)) =
    (a p * x 0 + b p * x 1)^2 + (a p * c p - b p * b p) * x 1 ^ 2 by ring]
  by_cases hy : x 1 = 0
  · have hn : x 0 ≠ 0 := by
      intro h
      apply hx
      funext i
      fin_cases i
      · exact h
      · exact hy
    simpa [hy] using sq_pos_of_ne_zero (mul_ne_zero ha.ne' hn)
  · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos hd (sq_pos_of_ne_zero hy))

end Four

namespace Four

def xCoord : Fin 9 → ℤ := ![-9,-21,-21,21,21,-7,14,-14,-14]
def yCoord : Fin 9 → ℤ := ![0,-2,2,-2,2,0,0,-1,1]

def point (i : Fin 9) : Fin 2 → ℝ := ![(xCoord i : ℝ),(yCoord i : ℝ)]

theorem distinct_points : Function.Injective point := by
  have h : ∀ i j, xCoord i = xCoord j → yCoord i = yCoord j → i = j := by decide
  intro i j hij
  exact h i j (Int.cast_injective (α := ℝ) (congrFun hij 0))
    (Int.cast_injective (α := ℝ) (congrFun hij 1))

theorem stationary (i : Fin 9) : critical quartic (point i) := by
  apply grad
  all_goals fin_cases i <;> norm_num [point,xCoord,yCoord]

theorem regular (i : Fin 9) : nonsingular quartic (point i) := by
  apply reg
  fin_cases i <;> norm_num [a,b,c,point,xCoord,yCoord]

def top (i : Fin 5) := point (Fin.castLE (by decide) i)

theorem neg_hessian (i : Fin 5) : (-hessAt quartic (top i)).PosDef := by
  apply pos
  all_goals fin_cases i <;> norm_num [a,b,c,top,point,xCoord,yCoord,Fin.castLE]

theorem distinct_top : Function.Injective top :=
  distinct_points.comp (Fin.castLE_injective (by decide))

theorem top_critical (i : Fin 5) : critical quartic (top i) :=
  stationary (Fin.castLE (by decide) i)

end Four

open Four

/-- Five distinct strict maxima also rule out any drop of degree below four. -/
theorem quartic_degree : quartic.totalDegree = 4 := by
  refine le_antisymm degree_upper ?_
  by_contra! h
  have hle : quartic.totalDegree ≤ 3 := by omega
  have bound := strict_max_bound_sharp hle distinct_top
    (fun i => strict_of_pos (top_critical i) (neg_hessian i))
  norm_num at bound

theorem four_witness : witnessTarget 2 4 5 true :=
  ⟨quartic,quartic_degree,⟨top,distinct_top,fun i => ⟨top_critical i,neg_hessian i⟩⟩,
    fun _ => ⟨point,distinct_points,fun i => ⟨stationary i,regular i⟩⟩⟩

end Arnold1983_5.Plane
