module
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Sum
public import Mathlib.RingTheory.MvPolynomial.Basic

/-! # Polynomial sign conditions with quantifiers over real tuples -/
@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial

inductive Sentence : Type → Type 1
  | pos {α : Type} (p : MvPolynomial α ℤ) : Sentence α
  | zero {α : Type} (p : MvPolynomial α ℤ) : Sentence α
  | neg {α : Type} (φ : Sentence α) : Sentence α
  | and {α : Type} (φ ψ : Sentence α) : Sentence α
  | all {α ι : Type} [Fintype ι] (f : ι → Sentence α) : Sentence α
  | ex {α β : Type} [Fintype β] (φ : Sentence (α ⊕ β)) : Sentence α

namespace Sentence

@[simp] def eval : {α : Type} → Sentence α → (α → ℝ) → Prop
  | _, .pos p, x => 0 < aeval x p
  | _, .zero p, x => aeval x p = 0
  | _, .neg φ, x => ¬ eval φ x
  | _, .and φ ψ, x => eval φ x ∧ eval ψ x
  | _, @Sentence.all _ ι _ f, x => ∀ i : ι, eval (f i) x
  | _, @Sentence.ex _ β _ φ, x => ∃ y : β → ℝ, eval φ (Sum.elim x y)

end Sentence
end Arnold1983_5
