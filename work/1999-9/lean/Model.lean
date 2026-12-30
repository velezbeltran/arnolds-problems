module
public import Mathlib.Algebra.GCDMonoid.Finset
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # Numerical semigroups and their finite sets of residue representatives -/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open scoped Classical

abbrev Vec (d : ℕ) := Fin d → ℕ
variable {d : ℕ}

def cost (a x : Vec d) := ∑ i, a i * x i

def Rep (q : ℕ) (a : Vec d) (r : ℕ) : Prop :=
  ∃ (x : Vec d) (k : ℕ), cost a x + q*k = r

def Primitive (q : ℕ) (a : Vec d) : Prop := Nat.gcd q (Finset.univ.gcd a) = 1

def represented (q : ℕ) (a : Vec d) (K : ℕ) :=
  ((Finset.range K).filter (Rep q a)).card

def IsConductor (q : ℕ) (a : Vec d) (K : ℕ) : Prop :=
  (∀ r, K ≤ r → Rep q a r) ∧ (0 < K → ¬Rep q a (K-1))

structure Cell (q : ℕ) (a : Vec d) (D : Finset (Vec d)) : Prop where
  down : ∀ x ∈ D, ∀ y : Vec d, y ≤ x → y ∈ D
  cover : ∀ r < q, ∃ x ∈ D, cost a x % q = r
  unique : ∀ x ∈ D, ∀ y ∈ D, cost a x % q = cost a y % q → x = y
  minimal : ∀ x ∈ D, ∀ y : Vec d, cost a x % q = cost a y % q → cost a x ≤ cost a y
  card : D.card = q

structure MaxCost (a : Vec d) (D : Finset (Vec d)) (W : ℕ) : Prop where
  bound : ∀ x ∈ D, cost a x ≤ W
  attained : ∃ x ∈ D, cost a x = W

theorem cost_add (a x y : Vec d) : cost a (x+y) = cost a x + cost a y := by
  simp [cost, Nat.mul_add, Finset.sum_add_distrib]

theorem cost_mono (a : Vec d) {x y : Vec d} (h : x ≤ y) : cost a x ≤ cost a y :=
  Finset.sum_le_sum fun i _ => Nat.mul_le_mul_left _ (h i)

@[simp] theorem cost_zero (a : Vec d) : cost a 0 = 0 := by simp [cost]

end Arnold1999_9
