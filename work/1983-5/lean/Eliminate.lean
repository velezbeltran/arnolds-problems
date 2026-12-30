module
public import Project

/-! # Quantifier elimination and evaluation over the integers

The compiler produces a family of polynomials over ℤ with a Boolean
rule on the vector of their signs. For a closed sentence the resulting
polynomials have no variables, so evaluation only involves integers.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5
open scoped Classical

namespace Sentence
open Panel

def compile : {α : Type} → Sentence α → Panel α Bool
  | _, .pos p => (Panel.sign p).map fun z => decide (0 < z)
  | _, .zero p => (Panel.sign p).map fun z => decide (z = 0)
  | _, .neg f => (compile f).map (!·)
  | _, .and f g => (pair (compile f) (compile g)).map fun t => t.1 && t.2
  | _, @Sentence.all _ _ _ f => (seq fun i => compile (f i)).map fun t =>
      decide (∀ i, t i = true)
  | _, @Sentence.ex _ _ _ f => existsTuple (compile f)

theorem compile_eq {α : Type} (φ : Sentence α) (x : α → ℝ) :
    φ.compile.eval x = true ↔ φ.eval x := by
  induction φ with
  | pos p => simp [compile,sgn_positive]
  | zero p => simp [compile,sgn_vanish]
  | neg f ih => simp [compile,← ih]
  | and f g hf hg => simp [compile,hf,hg]
  | all f ih => simp [compile,ih]
  | ex f ih => simp [compile,eval_existsTuple,ih]

end Sentence

namespace Panel

def result (f : Panel Empty Bool) : Bool :=
  f.read (fun i => trit (MvPolynomial.eval (Empty.elim : Empty → ℤ) (f.test i)))

private theorem empty_eval (p : MvPolynomial Empty ℤ) :
    MvPolynomial.aeval (Empty.elim : Empty → ℝ) p =
      (MvPolynomial.eval (Empty.elim : Empty → ℤ) p : ℝ) := by
  induction p using MvPolynomial.induction_on with
  | C c => simp
  | add p q hp hq => simp [hp,hq]
  | mul_X _ i _ => exact i.elim

theorem result_eq (f : Panel Empty Bool) : f.result = f.eval Empty.elim := by
  unfold result eval
  congr 1
  funext i
  rw [empty_eval]
  simp [trit]

end Panel

namespace Sentence

def check (φ : Sentence Empty) : Bool := φ.compile.result

theorem check_iff (φ : Sentence Empty) : φ.check = true ↔ φ.eval Empty.elim := by
  rw [check,Panel.result_eq,compile_eq]

end Sentence
end Arnold1983_5
