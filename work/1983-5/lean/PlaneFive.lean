module
public import PlaneFivePoly
public import PlaneFiveData
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# An integral quintic realizing eight maxima

All numerical inequalities, including the separation of the boxes, are
integer computations checked by Lean's kernel in PlaneFiveData.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial Encoding

namespace Five

private def edge (d : ℕ) : Terms → ℤ
  | [] => 0
  | a::f => (if d = a.i ∧ a.j = 0 then a.z else 0) + edge d f

private theorem edge_coeff (f : Terms) (d : ℕ) :
    (realPoly f).coeff (Finsupp.single 0 d) = (edge d f : ℝ) := by
  induction f with
  | nil => simp [edge,realPoly]
  | cons a f ih =>
    rw [edge,realPoly,AddMonoidAlgebra.coeff_add,add_apply,ih,Int.cast_add]
    rw [C_mul_X_pow_eq_monomial,X_pow_eq_monomial,monomial_mul_monomial,mul_one,coeff_monomial]
    have h : Finsupp.single (0 : Fin 2) d = Finsupp.single 0 a.i + Finsupp.single 1 a.j ↔
        d = a.i ∧ a.j = 0 := by
      constructor
      · intro he
        constructor
        · simpa using DFunLike.congr_fun he 0
        · simpa using (DFunLike.congr_fun he 1).symm
      · rintro ⟨rfl,hj⟩
        simp [hj]
    simp [h,apply_ite]

theorem degree : (realPoly poly).totalDegree = 5 := by
  refine le_antisymm (realPoly_deg _ (by decide +kernel)) ?_
  have h : Finsupp.single (0 : Fin 2) 5 ∈ (realPoly poly).support := by
    rw [mem_support_iff,edge_coeff,show edge 5 poly = -11840423 by decide +kernel]
    norm_num
  simpa using le_totalDegree h

private theorem separation (i j : Fin 16) (u v w t : ℝ) (hv : |v| ≤ 1) (ht : |t| ≤ 1)
    (hi : 0 < (boxes i).s) (hj : 0 < (boxes j).s)
    (he : (boxes i).point u v = (boxes j).point w t) : i = j := by
  by_contra hne
  let a := boxes i
  let b := boxes j
  have hs : (a.s:ℝ) + b.s < |(a.y:ℝ) - b.y| := by exact_mod_cast disjoint_boxes i j hne
  have hv' := mul_le_mul_of_nonneg_left hv (show 0 ≤ (a.s:ℝ) by exact_mod_cast hi.le)
  have ht' := mul_le_mul_of_nonneg_left ht (show 0 ≤ (b.s:ℝ) by exact_mod_cast hj.le)
  have he' : (a.y:ℝ) + a.s*v = (b.y:ℝ) + b.s*t := congrFun he 1
  apply hs.not_ge
  rw [show (a.y:ℝ) - b.y = (b.s:ℝ)*t - a.s*v by linarith only [he'],add_comm]
  apply (abs_sub _ _).trans
  rw [abs_mul,abs_mul,abs_of_pos (show 0 < (b.s:ℝ) by exact_mod_cast hj),
    abs_of_pos (show 0 < (a.s:ℝ) by exact_mod_cast hi)]
  simpa only [mul_one] using add_le_add ht' hv'

theorem points :
    ∃ x : Fin 16 → Fin 2 → ℝ, Function.Injective x ∧
    ∀ i, critical (realPoly poly) (x i) ∧ nonsingular (realPoly poly) (x i) ∧
      (i.val < 8 → (-hessAt (realPoly poly) (x i)).PosDef) := by
  choose u v huv using fun i => (boxes i).found poly _ (confirmed i)
  have hs (i : Fin 16) : 0 < (boxes i).s := by
    have h := confirmed i
    simp only [Box.check,Box.tests,decide_eq_true_eq] at h
    exact h.2.1
  refine ⟨fun i => (boxes i).point (u i) (v i), ?_, ?_⟩
  · exact fun i j he => separation i j _ _ _ _ (huv i).2.1 (huv j).2.1 (hs i) (hs j) he
  · intro i
    exact ⟨(huv i).2.2.1,(huv i).2.2.2.1, fun h => (huv i).2.2.2.2 (decide_eq_true h)⟩

end Five

theorem five_witness : witnessTarget 2 5 8 true := by
  obtain ⟨x,hx,h⟩ := Five.points
  refine ⟨Five.realPoly Five.poly,Five.degree,?_,?_⟩
  · let e : Fin 8 → Fin 16 := Fin.castLE (by decide)
    refine ⟨x ∘ e,hx.comp (Fin.castLE_injective _),fun i => ⟨(h (e i)).1,?_⟩⟩
    exact (h (e i)).2.2 i.isLt
  · exact fun _ => ⟨x,hx,fun i => ⟨(h i).1,(h i).2.1⟩⟩

end Arnold1983_5.Plane
