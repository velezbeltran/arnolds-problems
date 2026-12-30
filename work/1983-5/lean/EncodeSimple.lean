module
public import Encode
public import EncodeExample

/-!
# Encoding the all-real condition with simple critical points

In this variant the gradient must have exactly (d-1)^n distinct real zeros.
At each one the Hessian has trivial kernel. The test is universal in both
the point and the putative kernel vector.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Filter Topology
variable {n d k : ℕ}

/-- The Jacobian of the gradient has trivial kernel. -/
def nonsingular (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) : Prop :=
  ∀ v : Fin n → ℝ, (∀ i, ∑ j, eval x (pderiv j (pderiv i f)) * v j = 0) → v = 0

/-- All critical points are simple and the real count is full. -/
def allSimple (d : ℕ) (f : MvPolynomial (Fin n) ℝ) : Prop :=
  allReal d f ∧ ∀ x, critical f x → nonsingular f x

/-- At least k strict maxima, with the full simple real count. -/
def feasibleSimple (n d k : ℕ) : Prop :=
  ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧ allSimple d f ∧
    ∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧
      ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → eval y f < eval (x i) f

theorem feasibleSimple_feasible (h : feasibleSimple n d k) : feasible n d k true := by
  obtain ⟨f, hf, hs, hx⟩ := h
  exact ⟨f, hf, fun _ => hs.1, hx⟩

namespace Encoding

variable {α : Type}

def hessian (a : Exponent n d → Expr α) (x : Fin n → Expr α) (i j : Fin n) : Expr α :=
  ∑ m, let b := m.val - Finsupp.single i 1
       a m * (m.val i : Expr α) * (b j : Expr α) * power x (b - Finsupp.single j 1)

theorem hessian_eval (r : α → ℝ) (a : Exponent n d → Expr α) (x : Fin n → Expr α)
    (i j : Fin n) :
    aeval r (hessian a x i j) =
      eval (read r x) (pderiv j (pderiv i (polynomial (read r a)))) := by
  simp only [hessian, power, Finsupp.prod, polynomial, eval_monomial, read, map_sum,
    pderiv_monomial, map_mul, map_prod, map_pow, map_natCast]

/-- If the Hessian at x kills v then v is zero. -/
def kernelTest (a : Exponent n d → Expr α) (x v : Fin n → Expr α) : Sentence α :=
  implies (.all fun i => .zero (∑ j, hessian a x i j * v j))
    (.all fun j => .zero (v j))

theorem kernelTest_iff (a : Exponent n d → Expr α) (x v : Fin n → Expr α) (r : α → ℝ) :
    (kernelTest a x v).eval r ↔
      ((∀ i, ∑ j, eval (read r x) (pderiv j (pderiv i (polynomial (read r a)))) *
        read r v j = 0) → read r v = 0) := by
  simp only [kernelTest, implies_iff, Sentence.eval, map_sum, map_mul,
    hessian_eval, funext_iff, Pi.zero_apply, read]

def simpleAt (a : Exponent n d → Expr α) (x : Fin n → Expr α) : Sentence α :=
  each (β := Fin n) (kernelTest (lift a) (lift x) vars)

theorem simpleAt_iff (a : Exponent n d → Expr α) (x : Fin n → Expr α) (r : α → ℝ) :
    (simpleAt a x).eval r ↔ nonsingular (polynomial (read r a)) (read r x) := by
  simp only [simpleAt, each_iff, kernelTest_iff, read_vars, read_lift, nonsingular]

def simpleCritical (a : Exponent n d → Expr α) : Sentence α :=
  .and (realCritical a)
    (each (β := Fin n) (implies (stationary (lift a) vars) (simpleAt (lift a) vars)))

theorem simpleCritical_iff (a : Exponent n d → Expr α) (r : α → ℝ) :
    (simpleCritical a).eval r ↔ allSimple d (polynomial (read r a)) := by
  simp only [simpleCritical, Sentence.eval, realCritical_iff, each_iff, implies_iff,
    stationary_iff, simpleAt_iff, read_lift, read_vars, allSimple]

end Encoding

open Encoding

def encodeSimple (n d k : ℕ) : Sentence Empty :=
  .ex (β := Exponent n d)
    (.and (exactDeg vars) (.and (simpleCritical vars) (maxima k vars)))

theorem encodeSimple_iff (n d k : ℕ) :
    (encodeSimple n d k).eval Empty.elim ↔ feasibleSimple n d k := by
  simp only [encodeSimple, Sentence.eval, exactDeg_iff, simpleCritical_iff, maxima_iff, read_vars]
  constructor
  · rintro ⟨a, hd, hs, hm⟩
    exact ⟨polynomial a, hd, hs, hm⟩
  · rintro ⟨f, hd, hs, hm⟩
    obtain ⟨a,rfl⟩ := exists_array f hd.le
    exact ⟨a, hd, hs, hm⟩

theorem Grid.simple_grid (n e : ℕ) : allSimple (e+1) (Grid.examplePoly n e) :=
  ⟨Grid.full_grid n e, fun _ h => Grid.injective_hessian h⟩

theorem feasibleSimple_zero (hn : 0 < n) (hd : 0 < d) : feasibleSimple n d 0 := by
  obtain ⟨e,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
  exact ⟨Grid.examplePoly n e, Grid.exact_degree hn e, Grid.simple_grid n e,
    Fin.elim0, fun i => Fin.elim0 i, fun i => Fin.elim0 i⟩

end Arnold1983_5
