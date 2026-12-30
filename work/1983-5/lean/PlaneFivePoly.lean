module
public import PlaneFiveCheck
public import PlaneBox
public import WitnessHessian
public import Curvature
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-! # From integer tests to critical points of a real polynomial -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Five
open MvPolynomial Encoding


def realPoly : Terms → MvPolynomial (Fin 2) ℝ
  | [] => 0
  | a::f => C (a.z:ℝ) * X 0 ^ a.i * X 1 ^ a.j + realPoly f

theorem realPoly_dx (f : Terms) : pderiv 0 (realPoly f) = realPoly (dx f) := by
  induction f with
  | nil => simp [realPoly,dx]
  | cons a f ih =>
    rw [realPoly,map_add,ih]
    simp [dx,realPoly,Derivation.leibniz,pderiv_X]
    ring

theorem realPoly_dy (f : Terms) : pderiv 1 (realPoly f) = realPoly (dy f) := by
  induction f with
  | nil => simp [realPoly,dy]
  | cons a f ih =>
    rw [realPoly,map_add,ih]
    simp [dy,realPoly,Derivation.leibniz,pderiv_X]
    ring

theorem realPoly_deg (f : Terms) {d : ℕ}
    (hd : f.all (fun a => decide (a.i + a.j ≤ d)) = true) : (realPoly f).totalDegree ≤ d := by
  induction f with
  | nil => simp [realPoly]
  | cons a f ih =>
    simp only [List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at hd
    rw [realPoly]
    refine (totalDegree_add _ _).trans (max_le ?_ (ih hd.2))
    refine (totalDegree_mul _ _).trans (le_trans (Nat.add_le_add_right (totalDegree_mul _ _) _) ?_)
    simpa only [totalDegree_C,totalDegree_X_pow,zero_add] using hd.1

theorem compute_valid (f : Terms) {u v x y : ℝ} {p q : Model}
    (hu : |u| ≤ 1) (hv : |v| ≤ 1) (hx : Valid u v p x) (hy : Valid u v q y) :
    Valid u v (compute p q f) (eval ![x,y] (realPoly f)) := by
  induction f with
  | nil => simp [compute,realPoly,Valid,Model.const]
  | cons a f ih =>
    simp only [compute,realPoly,map_add,map_mul,map_pow,eval_C,eval_X,
      Matrix.cons_val_zero,Matrix.cons_val_one]
    exact ((((const_valid u v a.z).mul (hx.pow hu hv _) hu hv).mul (hy.pow hu hv _) hu hv).add ih)

namespace Box

def point (z : Box) (u v : ℝ) : Fin 2 → ℝ := ![z.x+z.r*u,z.y+z.s*v]

theorem at_valid (z : Box) (f : Terms) {u v : ℝ} (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
    Valid u v (z.atBox f) (eval (z.point u v) (realPoly f)) :=
  compute_valid f hu hv (by simp [Valid]) (by simp [Valid])

private theorem classify (f : MvPolynomial (Fin 2) ℝ) (p : Fin 2 → ℝ)
    (peak : Bool)
    (ha : let a := eval p (pderiv 0 (pderiv 0 f))
          let b := eval p (pderiv 1 (pderiv 0 f))
          let c := eval p (pderiv 1 (pderiv 1 f))
          a*c - b*b ≠ 0 ∧ (peak = true → a < 0 ∧ 0 < a*c - b*b)) :
    nonsingular f p ∧ (peak = true → (-hessAt f p).PosDef) := by
  let a := eval p (pderiv 0 (pderiv 0 f))
  let b := eval p (pderiv 1 (pderiv 0 f))
  let c := eval p (pderiv 1 (pderiv 1 f))
  have h00 : (-hessAt f p) 0 0 = -a := rfl
  have h01 : (-hessAt f p) 0 1 = -b := rfl
  have h11 : (-hessAt f p) 1 1 = -c := rfl
  have h10 : (-hessAt f p) 1 0 = -b := by
    rw [Matrix.neg_apply,hessAt,Matrix.of_apply,pderiv_comm]
  constructor
  · rw [← regular_iff,Matrix.det_fin_two,h00,h01,h10,h11,neg_mul_neg,neg_mul_neg]
    exact ha.1
  · intro hp
    have hn : 0 < -a := neg_pos.mpr (ha.2 hp).1
    refine Matrix.posDef_iff_dotProduct_mulVec.mpr ⟨(hess_hermitian f p).neg,?_⟩
    intro x hx
    simp only [dotProduct,Matrix.mulVec,Fin.sum_univ_two,Pi.star_apply,star_trivial,
      h00,h01,h10,h11]
    apply (mul_pos_iff_of_pos_left hn).mp
    rw [show -a * (x 0 * (-a * x 0 + -b * x 1) + x 1 * (-b * x 0 + -c * x 1)) =
      (-a * x 0 + -b * x 1)^2 + (a*c - b*b) * x 1 ^ 2 by ring]
    by_cases hy : x 1 = 0
    · have hne : x 0 ≠ 0 := by
        intro h
        apply hx
        funext i
        fin_cases i
        · exact h
        · exact hy
      simpa [hy] using sq_pos_of_ne_zero (mul_ne_zero hn.ne' hne)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (ha.2 hp).2 (sq_pos_of_ne_zero hy))

theorem found (z : Box) (f : Terms) (peak : Bool) (h : z.check f peak = true) :
    ∃ u v : ℝ, |u| ≤ 1 ∧ |v| ≤ 1 ∧ critical (realPoly f) (z.point u v) ∧
      nonsingular (realPoly f) (z.point u v) ∧
      (peak = true → (-hessAt (realPoly f) (z.point u v)).PosDef) := by
  let a : ℝ := (z.atBox (dx (dx f))).a
  let b : ℝ := (z.atBox (dy (dx f))).a
  let c : ℝ := (z.atBox (dy (dy f))).a
  let d := a*c-b*b
  have he (u v : ℝ) (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
      let p := z.point u v
      let g := eval p (pderiv 0 (realPoly f))
      let j := eval p (pderiv 1 (realPoly f))
      0 < (z.r : ℝ) ∧ 0 < (z.s : ℝ) ∧ d ≠ 0 ∧
      4 * |c*g-b*j-d*z.r*u| < |d| * z.r ∧
      4 * |a*j-b*g-d*z.s*v| < |d| * z.s ∧
      nonsingular (realPoly f) p ∧
      (peak = true → (-hessAt (realPoly f) p).PosDef) := by
    have ok := z.tests_sound h hu hv (z.at_valid (dx f) hu hv) (z.at_valid (dy f) hu hv)
      (z.at_valid (dx (dx f)) hu hv) (z.at_valid (dy (dx f)) hu hv)
      (z.at_valid (dy (dy f)) hu hv)
    dsimp only
    obtain ⟨hr,hs,hd,h₁,h₂,ht⟩ := ok
    rw [realPoly_dx,realPoly_dy]
    refine ⟨hr,hs,hd,h₁,h₂,classify _ _ _ ?_⟩
    simp only [realPoly_dx,realPoly_dy]
    exact ht
  obtain ⟨hr,hs,hd,_⟩ := he 0 0 (by simp) (by simp)
  obtain ⟨u,v,hu,hv,hc⟩ := box_witness (realPoly f) z.x z.y z.r z.s a b c hr hs hd
    (fun u v hu hv => by
      obtain ⟨_,_,_,h₁,h₂,h₃,_⟩ := he u v hu hv
      exact ⟨h₁,h₂,h₃⟩)
  exact ⟨u,v,hu,hv,hc,(he u v hu hv).2.2.2.2.2⟩

end Box
end Arnold1983_5.Plane.Five
