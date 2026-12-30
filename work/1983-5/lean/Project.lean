module
public import Signs
public import SplitVar
public import Mathlib.Data.Fin.Tuple.Basic

/-! # Eliminating real variables from a finite sign test -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Panel
open scoped Classical

variable {α : Type}

def project (f : Panel (Option α) Bool) : Panel α Bool :=
  (table fun i => splitVar (f.test i)).map fun good =>
    decide (∃ s, good s = true ∧ f.read s = true)

theorem eval_project (f : Panel (Option α) Bool) (x : α → ℝ) :
    (project f).eval x = true ↔
      ∃ y : ℝ, f.eval (fun i : Option α => i.elim y x) = true := by
  have h (u : MvPolynomial (Option α) ℤ) (t : ℝ) :
      ((splitVar u).map (atPoint x)).eval t =
        MvPolynomial.aeval (fun i : Option α => i.elim t x) u := splitVar_eval u x t
  simp only [project,eval_map,decide_eq_true_eq,eval_table,h]
  constructor
  · rintro ⟨s,⟨y,hy⟩,hs⟩
    refine ⟨y,?_⟩
    unfold eval
    convert hs using 2
    funext i
    exact valSign_injective ((trit_sign _).trans (hy i))
  · rintro ⟨y,hy⟩
    exact ⟨fun i => trit (MvPolynomial.aeval (fun i : Option α => i.elim y x) (f.test i)),
      ⟨y,fun _ => (trit_sign _).symm⟩,hy⟩

/-- Split off the first coordinate. -/
def peel {n : ℕ} : α ⊕ Fin (n+1) → Option (α ⊕ Fin n) :=
  Sum.elim (fun a => some (.inl a)) (Fin.cases none fun i => some (.inr i))

private theorem peel_eval {n : ℕ} (x : α → ℝ) (z : ℝ) (v : Fin n → ℝ) :
    (fun i : Option (α ⊕ Fin n) => i.elim z (Sum.elim x v)) ∘ peel =
    Sum.elim x (Fin.cons z v) := by
  funext u
  rcases u with a|j
  · rfl
  · cases j using Fin.cases <;> simp [peel]

def block : (n : ℕ) → Panel (α ⊕ Fin n) Bool → Panel α Bool
  | 0, f => reindex (Sum.elim id Fin.elim0) f
  | n+1, f => block n (project (reindex peel f))

theorem eval_block (n : ℕ) (f : Panel (α ⊕ Fin n) Bool) (x : α → ℝ) :
    (block n f).eval x = true ↔ ∃ y, f.eval (Sum.elim x y) = true := by
  induction n with
  | zero =>
    rw [block,eval_reindex]
    have he (y : Fin 0 → ℝ) :
        x ∘ Sum.elim (id : α → α) Fin.elim0 = Sum.elim x y := by
      funext i
      rcases i with u|u
      · rfl
      · exact Fin.elim0 u
    constructor
    · intro h
      exact ⟨Fin.elim0,(he _ ▸ h)⟩
    · rintro ⟨y,hy⟩
      rwa [he y]
  | succ n ih =>
    rw [block,ih]
    simp only [eval_project,eval_reindex,peel_eval]
    constructor
    · rintro ⟨v,z,h⟩
      exact ⟨_,h⟩
    · rintro ⟨y,hy⟩
      refine ⟨Fin.tail y,y 0,?_⟩
      simpa using hy

variable {β : Type} [Fintype β]

def existsTuple (f : Panel (α ⊕ β) Bool) : Panel α Bool :=
  block (Fintype.card β) (reindex (Sum.map id (Fintype.equivFin β)) f)

theorem eval_existsTuple (f : Panel (α ⊕ β) Bool) (x : α → ℝ) :
    (existsTuple f).eval x = true ↔ ∃ y, f.eval (Sum.elim x y) = true := by
  rw [existsTuple,eval_block]
  simp only [eval_reindex]
  let e := Fintype.equivFin β
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨w ∘ e,?_⟩
    have h : Sum.elim x (w ∘ e) = Sum.elim x w ∘ Sum.map id e := by
      funext i
      cases i <;> rfl
    rwa [h]
  · rintro ⟨y,hy⟩
    refine ⟨y ∘ e.symm,?_⟩
    have h : Sum.elim x (y ∘ e.symm) ∘ Sum.map id e = Sum.elim x y := by
      funext i
      cases i <;> simp
    change f.eval (Sum.elim x (y ∘ e.symm) ∘ Sum.map id e) = true
    rwa [h]

end Arnold1983_5.Panel
