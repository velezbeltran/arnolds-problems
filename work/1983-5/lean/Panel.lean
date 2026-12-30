module
public import RealTerms
public import Score
public import Mathlib.Data.Fintype.Sigma
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Algebra.MvPolynomial.Rename

/-!
# Finite tests of signs of integer polynomials

A panel is a finite family of polynomial tests with a function of the
three-valued results. A finite branch can be selected by earlier tests.
The construction lists the possible continuations before seeing an input.
-/
@[expose] public section
noncomputable section
open scoped Classical
namespace Arnold1983_5
open MvPolynomial Arnold1983_4

abbrev Trit := Fin 3

def valSign (t : Trit) : ℤ := (t.val : ℤ) - 1

def trit {K : Type} [Zero K] [LinearOrder K] (x : K) : Trit :=
  if 0 < x then 2 else if x < 0 then 0 else 1

theorem trit_sign (x : ℝ) : valSign (trit x) = sgn x := by
  unfold valSign trit sgn
  split_ifs <;> rfl

theorem valSign_range (t : Trit) :
    valSign t = -1 ∨ valSign t = 0 ∨ valSign t = 1 := by
  unfold valSign
  omega

theorem valSign_injective : Function.Injective valSign := by
  intro a b h
  apply Fin.ext
  unfold valSign at h
  omega

structure Panel (α A : Type) where
  idx : Type
  [fin : Fintype idx]
  test : idx → MvPolynomial α ℤ
  read : (idx → Trit) → A

attribute [instance] Panel.fin

namespace Panel
variable {α β A B : Type}

def eval (f : Panel α A) (x : α → ℝ) : A :=
  f.read fun i => trit (aeval x (f.test i))

def const (a : A) : Panel α A where
  idx := Empty
  test := Empty.elim
  read := fun _ => a

def sign (p : MvPolynomial α ℤ) : Panel α ℤ where
  idx := Unit
  test := fun _ => p
  read := fun s => valSign (s ())

def map (g : A → B) (f : Panel α A) : Panel α B where
  idx := f.idx
  test := f.test
  read := fun s => g (f.read s)

def pair (f : Panel α A) (g : Panel α B) : Panel α (A × B) where
  idx := f.idx ⊕ g.idx
  test := Sum.elim f.test g.test
  read := fun s => (f.read (fun i => s (.inl i)),g.read (fun i => s (.inr i)))

def seq {ι : Type} [Fintype ι] (f : ι → Panel α A) : Panel α (ι → A) where
  idx := (i : ι) × (f i).idx
  test := fun i => (f i.1).test i.2
  read := fun s i => (f i).read (fun j => s ⟨i,j⟩)

def bind (f : Panel α A) (g : A → Panel α B) : Panel α B where
  idx := f.idx ⊕ ((t : f.idx → Trit) × (g (f.read t)).idx)
  test := Sum.elim f.test (fun t => (g (f.read t.1)).test t.2)
  read := fun s =>
    let t := fun i => s (.inl i)
    (g (f.read t)).read (fun j => s (.inr ⟨t,j⟩))

def reindex (k : α → β) (f : Panel α A) : Panel β A where
  idx := f.idx
  test := fun i => rename k (f.test i)
  read := f.read

variable (x : α → ℝ)

@[simp] theorem eval_const (a : A) : (const a).eval x = a := rfl
@[simp] theorem eval_sign (p : MvPolynomial α ℤ) :
    (sign p).eval x = sgn (aeval x p) := trit_sign _
@[simp] theorem eval_map (g : A → B) (f : Panel α A) :
    (map g f).eval x = g (f.eval x) := rfl
@[simp] theorem eval_pair (f : Panel α A) (g : Panel α B) :
    (pair f g).eval x = (f.eval x,g.eval x) := rfl
@[simp] theorem eval_seq {ι : Type} [Fintype ι] (f : ι → Panel α A) :
    (seq f).eval x = fun i => (f i).eval x := rfl
@[simp] theorem eval_bind (f : Panel α A) (g : A → Panel α B) :
    (bind f g).eval x = (g (f.eval x)).eval x := rfl
@[simp] theorem eval_reindex (k : β → α) (f : Panel β A) :
    (reindex k f).eval x = f.eval (x ∘ k) := by
  simp [eval,reindex,aeval_rename]

end Panel
end Arnold1983_5
