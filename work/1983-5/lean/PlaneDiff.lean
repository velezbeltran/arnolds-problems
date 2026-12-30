module
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring

/-!
# Polynomial divided differences in two coordinates

Go from (x,y) to (u,v) through (u,y). Each one-coordinate
difference factors as the coordinate increment times a polynomial.
We record the restriction to the diagonal in the same induction.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

namespace Divided

def before (j i : Fin 2) : Fin 2 ⊕ Fin 2 :=
  if i < j then .inr i else .inl i

def after (j i : Fin 2) : Fin 2 ⊕ Fin 2 :=
  if i ≤ j then .inr i else .inl i

theorem diff_exists (P : MvPolynomial (Fin 2) ℝ) (j : Fin 2) :
    ∃ D : MvPolynomial (Fin 2 ⊕ Fin 2) ℝ,
      D * (X (.inl j) - X (.inr j)) = rename (before j) P - rename (after j) P ∧
      ∀ p : Fin 2 → ℝ, eval (Sum.elim p p) D = eval p (pderiv j P) := by
  induction P using MvPolynomial.induction_on with
  | C c => exact ⟨0,by simp,by simp⟩
  | add f g hf hg =>
    obtain ⟨A,hA,eA⟩ := hf
    obtain ⟨B,hB,eB⟩ := hg
    refine ⟨A+B,?_,?_⟩
    · rw [add_mul,hA,hB,map_add,map_add]
      ring
    · intro p
      rw [map_add,eA,eB,map_add,map_add]
  | mul_X f i hf =>
    obtain ⟨A,hA,eA⟩ := hf
    have he (p : Fin 2 → ℝ) : Sum.elim p p ∘ after j = p := by
      funext k
      simp only [Function.comp_apply,after]
      split <;> rfl
    have hb (p : Fin 2 → ℝ) : Sum.elim p p (before j i) = p i := by
      unfold before
      split <;> rfl
    by_cases hi : i = j
    · subst i
      refine ⟨A * X (.inl j) + rename (after j) f,?_,?_⟩
      · rw [add_mul,mul_right_comm A,hA,map_mul,map_mul,rename_X,rename_X]
        simp only [before,after,lt_self_iff_false,ite_false,le_refl,ite_true]
        ring
      · intro p
        simp only [map_add,map_mul,eA,eval_X,Sum.elim_inl,eval_rename,he,pderiv_mul,
          pderiv_X_self,mul_one]
    · have hu : after j i = before j i := by
        simp only [before,after,le_iff_lt_or_eq,hi,or_false]
      refine ⟨A * X (before j i),?_,?_⟩
      · rw [mul_right_comm A,hA,map_mul,map_mul,rename_X,rename_X,hu,sub_mul]
      · intro p
        simp only [pderiv_mul,pderiv_X_of_ne hi,mul_zero,add_zero,map_mul,eA,eval_X,hb]

end Divided
open Divided

/-- Coordinate divided differences as polynomials in the two points. -/
def diff (P : MvPolynomial (Fin 2) ℝ) (j : Fin 2) :
    MvPolynomial (Fin 2 ⊕ Fin 2) ℝ :=
  (diff_exists P j).choose

theorem diff_diag (P : MvPolynomial (Fin 2) ℝ) (j : Fin 2) (p : Fin 2 → ℝ) :
    eval (Sum.elim p p) (diff P j) = eval p (pderiv j P) :=
  (diff_exists P j).choose_spec.2 p

theorem diff_deg (P : MvPolynomial (Fin 2) ℝ) (j : Fin 2) {m : ℕ}
    (h : P.totalDegree ≤ m+1) : (diff P j).totalDegree ≤ m := by
  by_cases hz : diff P j = 0
  · simp [hz]
  let V : MvPolynomial (Fin 2 ⊕ Fin 2) ℝ := X (.inl j) - X (.inr j)
  have hv : V ≠ 0 := sub_ne_zero.mpr (X_injective.ne (by simp))
  have hp : 0 < V.totalDegree := by
    apply Nat.pos_of_ne_zero
    intro hV
    have hd := congrArg (pderiv (Sum.inl j)) (totalDegree_eq_zero_iff_eq_C.mp hV)
    simp [V] at hd
  have hm : diff P j * V = rename (before j) P - rename (after j) P :=
    (diff_exists P j).choose_spec.1
  have hh : (diff P j * V).totalDegree ≤ m+1 := by
    rw [hm]
    exact (totalDegree_sub _ _).trans (max_le
      ((totalDegree_rename_le _ _).trans h) ((totalDegree_rename_le _ _).trans h))
  rw [totalDegree_mul_of_isDomain hz hv] at hh
  omega

theorem diff_id (P : MvPolynomial (Fin 2) ℝ) (p q : Fin 2 → ℝ) :
    eval (Sum.elim p q) (diff P 0) * (p 0 - q 0) +
    eval (Sum.elim p q) (diff P 1) * (p 1 - q 1) = eval p P - eval q P := by
  have aux (j : Fin 2) :
      eval (Sum.elim p q) (diff P j) * (p j - q j) =
      eval (Sum.elim p q ∘ before j) P - eval (Sum.elim p q ∘ after j) P := by
    have h := congrArg (eval (Sum.elim p q)) (diff_exists P j).choose_spec.1
    simpa only [diff,map_mul,map_sub,eval_X,Sum.elim_inl,Sum.elim_inr,eval_rename] using h
  have first : Sum.elim p q ∘ before 0 = p := by
    funext i
    simp [before]
  have last : Sum.elim p q ∘ after 1 = q := by
    funext i
    simp [after,show i ≤ 1 by omega]
  have mid : after 0 = before 1 := by
    funext i
    simp [after,before,show i ≤ 0 ↔ i < 1 by omega]
  rw [aux,aux,first,last,mid]
  ring

end Arnold1983_5.Plane
