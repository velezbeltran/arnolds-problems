module

public import Rotation
public import Mathlib.Basic.Real.Basic

/-!
# The two three-block questions on p. 144 of Arnold's Problems

An outcome is an ordered triple of positive lengths of sum n. All outcomes
have equal weight. A cyclic permutation has equal orbit sizes, counting
fixed points as orbits of size one. It is transitive if there is just one
orbit. These tests use the actual permutation on the original positions.
-/

@[expose] public section

namespace Arnold2002_8

open Finset

def TransitiveCycles {n : ℕ} (σ : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j, σ.SameCycle i j

def UniformCycles {n : ℕ} (σ : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j, Nat.card {k // σ.SameCycle i k} = Nat.card {k // σ.SameCycle j k}

/-- All adjacent blocks are required to be nonempty. -/
def compositions (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (range n ×ˢ range n ×ˢ range n).filter fun t =>
    0 < t.1 ∧ 0 < t.2.1 ∧ 0 < t.2.2 ∧ t.1 + t.2.1 + t.2.2 = n

open scoped Classical in
noncomputable def proportion (n : ℕ) (P : ∀ {m : ℕ}, Equiv.Perm (Fin m) → Prop) : ℝ :=
  (((compositions n).filter fun t => P (reversal t.1 t.2.1 t.2.2)).card : ℝ) /
    (compositions n).card

noncomputable def transitiveProb (n : ℕ) : ℝ := proportion n (@TransitiveCycles)
noncomputable def cyclicProb (n : ℕ) : ℝ := proportion n (@UniformCycles)

end Arnold2002_8
