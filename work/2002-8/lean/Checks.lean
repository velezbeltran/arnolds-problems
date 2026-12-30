module

import Certificate

/-!
# Tests of the labeled permutation, sample space, and axiom dependencies

The book reports n = 11 on p. 626. The n = 12 row separates the probabilities.
All finite counts use kernel reduction.
-/

open Arnold2002_8

/-- info: 'Arnold2002_8.three_block_answer' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2002_8.three_block_answer

/-- info: 'Arnold2002_8.cyclic_is_rotation' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2002_8.cyclic_is_rotation

/-- info: 'Arnold2002_8.fixed_cycles' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2002_8.fixed_cycles

#print axioms Arnold2002_8.cycle_card
#print axioms Arnold2002_8.cycle_count
#print axioms Arnold2002_8.total_variation
#print axioms Arnold2002_8.compositions_card
#print axioms Arnold2002_8.mass_eq_moebius

-- Reverse each of the three intervals, then reverse the whole word.
example (a b c : ℕ) (i : Fin (a+b+c)) :
    (reversal a b c i).val =
      (a+b+c-1) - (if i.val < a then a-1-i.val
       else if i.val < a+b then a+(a+b-1-i.val)
       else (a+b)+(a+b+c-1-i.val)) := by
  rw [reversal_apply]
  split_ifs <;> omega

-- Fixed points must not be lost when deciding cyclicity.
example {a b c : ℕ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (i : Fin (a+b+c)) :
    reversal a b c i = i ↔ a = c ∧ a ≤ i.val ∧ i.val < a+b := by
  rw [Fin.ext_iff, reversal_apply]
  split_ifs <;> omega

-- The smallest admissible total has a singleton orbit and a two-cycle.
example : ¬ UniformCycles (reversal 1 1 1) := by
  rw [uniform_iff (by decide) (by decide) (by decide)]
  decide
example : Nat.card {j // (reversal 1 1 1).SameCycle 1 j} = 1 := by
  rw [cycle_card (by decide) (by decide) (by decide)]
  decide
example : Nat.card {j // (reversal 1 1 1).SameCycle 0 j} = 2 := by
  rw [cycle_card (by decide) (by decide) (by decide)]
  decide

-- Recover the two outer lengths using just the images of the endpoints.
example {a b c : ℕ} (ha : 0 < a) (hc : 0 < c) :
    (a+b+c) - (reversal a b c ⟨0, by omega⟩).val = a ∧
    (reversal a b c ⟨a+b+c-1, by omega⟩).val + 1 = c := by
  rw [reversal_apply, reversal_apply]
  dsimp
  split_ifs <;> omega

-- Equal cycles can be nontransitive.
example : UniformCycles (reversal 2 2 8) ∧ ¬ TransitiveCycles (reversal 2 2 8) := by
  rw [uniform_iff (by decide) (by decide) (by decide),
    transitive_iff (by decide) (by decide) (by decide)]
  decide

set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

-- The reduced arithmetic evaluates the actual probabilities.
example : transitiveProb 11 = (22 : ℝ) / 45 ∧ cyclicProb 11 = (22 : ℝ) / 45 := by
  rw [prime_eq _ (by decide), transitive_eq, mass]
  rw [show (pairs 11).card = 45 by decide +kernel,
      show ((pairs 11).filter (fun p => Nat.gcd p.1 p.2 = 1)).card = 22 by decide +kernel]
  norm_num

example : transitiveProb 12 = (38 : ℝ) / 55 ∧ cyclicProb 12 = (48 : ℝ) / 55 := by
  rw [transitive_eq, mass, cyclic_eq, sum_mass_filter 12 (fun h => h ∣ 12)]
  rw [show (pairs 12).card = 55 by decide +kernel,
      show ((pairs 12).filter (fun p => Nat.gcd p.1 p.2 = 1)).card = 38 by decide +kernel,
      show ((pairs 12).filter (fun p => Nat.gcd p.1 p.2 ∣ 12)).card = 48 by decide +kernel]
  norm_num
