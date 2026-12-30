module
public import Score
public import Mathlib.Algebra.Polynomial.RuleOfSigns

/-! # Reading sign variations from coefficient signs with a fixed degree bound -/

@[expose] public section
open Polynomial Arnold1983_4
namespace Arnold1983_5

/-- Input signs are indexed by increasing exponent. Read from highest degree to lowest. -/
def variationFromSigns (n : ℕ) (s : Fin (n+1) → ℤ) : ℕ :=
  ((List.range (n+1)).reverse.map (fun i => if h : i < n+1 then s ⟨i,h⟩ else 0)).signVariations

private theorem sign_sgn (x : ℝ) : SignType.sign (sgn x) = SignType.sign x := by
  rcases lt_trichotomy x 0 with h|rfl|h
  · rw [sgn_neg h, sign_neg h, sign_neg (show (-1 : ℤ) < 0 by decide)]
  · simp
  · rw [sgn_pos h, sign_pos h, sign_pos (show (0 : ℤ) < 1 by decide)]

private theorem padded_variations (n : ℕ) (p : ℝ[X]) (hd : p.natDegree ≤ n) :
    ((List.range (n+1)).reverse.map p.coeff).signVariations = p.signVariations := by
  induction n, hd using Nat.le_induction with
  | base =>
    by_cases h : p = 0
    · simp [h]
    · rw [Polynomial.signVariations, coeffList_of_ne_zero h]
  | succ n hn ih =>
    have hz : p.coeff (n+1) = 0 := coeff_eq_zero_of_natDegree_lt (Nat.lt_succ_of_le hn)
    rw [List.range_succ, List.reverse_append]
    simpa only [List.reverse_singleton, List.singleton_append, List.map_cons,
      hz, List.signVariations_zero_cons] using ih

/-- A degree bound suffices, since leading zeros have no effect. -/
theorem variationFromSigns_eq (n : ℕ) (p : ℝ[X]) (hd : p.natDegree ≤ n) :
    variationFromSigns n (fun i => sgn (p.coeff i.val)) = p.signVariations := by
  rw [← padded_variations n p hd, ← List.signVariations_map sign_sgn,
    List.map_map, variationFromSigns]
  congr 1
  apply List.map_congr_left
  intro i hi
  rw [List.mem_reverse, List.mem_range] at hi
  simp [hi]

end Arnold1983_5
