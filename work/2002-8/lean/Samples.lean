module

public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Range
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Positivity

/-! For a positive composition n = a + b + c the coordinates are (b+c, a+b).
The inverse coordinates are (n-u, u+v-n, n-v). -/

@[expose] public section

namespace Arnold2002_8

open Finset

def pairs (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range n) ×ˢ (range n)).filter (fun p => n < p.1 + p.2)

theorem mem_pairs {n : ℕ} {p : ℕ × ℕ} :
    p ∈ pairs n ↔ p.1 < n ∧ p.2 < n ∧ n < p.1 + p.2 := by
  simp [pairs, and_assoc]

def multipleCount (n d : ℕ) : ℕ :=
  ((pairs n).filter (fun p => d ∣ Nat.gcd p.1 p.2)).card

noncomputable def mass (n h : ℕ) : ℝ :=
  (((pairs n).filter (fun p => Nat.gcd p.1 p.2 = h)).card : ℝ) / (pairs n).card

noncomputable def divisible (n d : ℕ) : ℝ :=
  (multipleCount n d : ℝ) / (pairs n).card

end Arnold2002_8
