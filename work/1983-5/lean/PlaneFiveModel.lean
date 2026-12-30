module
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Integer affine bounds on a unit square

The model represents a constant and two linear terms together with a
uniform bound on the absolute error. Propagating these linear terms
allows cancellation between the rows of a preconditioned gradient.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Five

structure Model where
  a : ℤ
  b : ℤ
  c : ℤ
  e : ℤ

namespace Model

def delta (p : Model) : ℤ := |p.b| + |p.c| + p.e

def bound (p : Model) : ℤ := |p.a| + p.delta

def const (k : ℤ) : Model := ⟨k,0,0,0⟩

def add (p q : Model) : Model :=
  ⟨p.a + q.a, p.b + q.b, p.c + q.c, p.e + q.e⟩

def sub (p q : Model) : Model :=
  ⟨p.a - q.a, p.b - q.b, p.c - q.c, p.e + q.e⟩

def mul (p q : Model) : Model :=
  ⟨p.a * q.a, p.a * q.b + p.b * q.a, p.a * q.c + p.c * q.a,
    |p.a| * q.e + |q.a| * p.e + p.delta * q.delta⟩

def pow (p : Model) : ℕ → Model
  | 0 => const 1
  | n+1 => mul (pow p n) p

end Model

structure Term where
  z : ℤ
  i : ℕ
  j : ℕ

abbrev Terms := List Term

def dx (f : Terms) : Terms := f.map fun a => ⟨a.z * a.i, a.i - 1, a.j⟩
def dy (f : Terms) : Terms := f.map fun a => ⟨a.z * a.j, a.i, a.j - 1⟩

def compute (x y : Model) : Terms → Model
  | [] => Model.const 0
  | a::f => Model.add (((Model.const a.z).mul (x.pow a.i)).mul (y.pow a.j)) (compute x y f)

structure Box where
  x : ℤ
  y : ℤ
  r : ℤ
  s : ℤ

namespace Box

def atBox (p : Box) (f : Terms) : Model := compute ⟨p.x,p.r,0,0⟩ ⟨p.y,0,p.s,0⟩ f

def errorX (g h : Model) (b c d r : ℤ) : Model :=
  (((Model.const c).mul g).sub ((Model.const b).mul h)).sub ⟨0,d*r,0,0⟩

def errorY (g h : Model) (a b d s : ℤ) : Model :=
  (((Model.const a).mul h).sub ((Model.const b).mul g)).sub ⟨0,0,d*s,0⟩

def det (A B C : Model) : Model := (A.mul C).sub (B.mul B)

def tests (p : Box) (g h A B C : Model) (peak : Bool) : Bool :=
  let d := det A B C
  decide (0 < p.r ∧ 0 < p.s ∧
    4 * (errorX g h B.a C.a d.a p.r).bound < |d.a| * p.r ∧
    4 * (errorY g h A.a B.a d.a p.s).bound < |d.a| * p.s ∧
    d.delta < |d.a| ∧
    (peak = true → A.a + A.delta < 0 ∧ 0 < d.a))

def check (p : Box) (f : Terms) (peak : Bool) : Bool :=
  p.tests (p.atBox (dx f)) (p.atBox (dy f)) (p.atBox (dx (dx f))) (p.atBox (dy (dx f)))
    (p.atBox (dy (dy f))) peak

end Box
