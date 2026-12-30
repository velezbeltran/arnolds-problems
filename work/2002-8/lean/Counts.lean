module

public import Samples
import Mathlib.Order.Interval.Finset.Nat

/-!
# Counting pairs whose gcd is divisible by a specified integer

For positive block lengths of total size `n`, the coordinates are `x = b+c`
and `y = a+b`. The order matters and `x+y = n` would give an empty middle
block, so this diagonal is excluded. The strict inequality produces the
two cases of `multipleCount_eq`.
-/

@[expose] public section

namespace Arnold2002_8

open Finset

/-- Write the total as `N+1`. Divide both coordinates by `d`, then reflect
the second one about half of `r = (N+1)/d`. This gives an ordinary strictly
ordered pair in the interval from `r-q` to `q = N/d`, inclusive. -/
private theorem count_triangle (N : ℕ) {d : ℕ} (hd : 0 < d) :
    multipleCount (N+1) d = (N/d + 1 - ((N+1)/d - N/d)).choose 2 := by
  let q := N / d
  let r := (N+1) / d
  let s := Icc (r-q) q
  have hqr : q ≤ r := Nat.div_le_div_right (Nat.le_succ N)
  let A := (pairs (N+1)).filter (fun p => d ∣ Nat.gcd p.1 p.2)
  let B := (s ×ˢ s).filter (fun p => p.1 < p.2)
  have memA (x y : ℕ) : (x, y) ∈ A ↔
      x ≤ N ∧ y ≤ N ∧ N+1 < x+y ∧ d ∣ x ∧ d ∣ y := by
    simp [A, pairs, Nat.dvd_gcd_iff, Nat.lt_succ_iff, and_assoc]
  have memB (i j : ℕ) : (i, j) ∈ B ↔
      r-q ≤ i ∧ i ≤ q ∧ r-q ≤ j ∧ j ≤ q ∧ i < j := by
    simp [B, s, and_assoc]
  have scale (u v : ℕ) : (u*d, v*d) ∈ A ↔ u ≤ q ∧ v ≤ q ∧ r < u+v := by
    rw [memA, ← Nat.add_mul]
    simp [q, r, Nat.le_div_iff_mul_le hd, Nat.div_lt_iff_lt_mul hd]
  have bounds {x y : ℕ} (h : (x, y) ∈ A) :
      x/d ≤ q ∧ y/d ≤ q ∧ r < x/d + y/d := by
    obtain ⟨_, _, _, hx, hy⟩ := (memA x y).mp h
    rw [← scale, Nat.div_mul_cancel hx, Nat.div_mul_cancel hy]
    exact h
  have bij : A.card = B.card := by
    refine card_nbij' (fun p => (r - p.2/d, p.1/d))
      (fun p => (p.2*d, (r-p.1)*d)) ?_ ?_ ?_ ?_
    · rintro ⟨x, y⟩ h
      obtain ⟨_, _, _⟩ := bounds h
      apply (memB _ _).mpr
      dsimp
      omega
    · rintro ⟨i, j⟩ h
      obtain ⟨_, _, _, _, _⟩ := (memB i j).mp h
      apply (scale _ _).mpr
      dsimp
      omega
    · rintro ⟨x, y⟩ h
      obtain ⟨_, hyq, _⟩ := bounds h
      obtain ⟨_, _, _, hx, hy⟩ := (memA x y).mp h
      dsimp
      rw [Nat.sub_sub_self (hyq.trans hqr), Nat.div_mul_cancel hx, Nat.div_mul_cancel hy]
    · rintro ⟨i, j⟩ h
      obtain ⟨_, hi, _, _, _⟩ := (memB i j).mp h
      dsimp
      rw [Nat.mul_div_cancel _ hd, Nat.mul_div_cancel _ hd, Nat.sub_sub_self (hi.trans hqr)]
  change A.card = _
  rw [bij, show B.card = s.card.choose 2 from card_product_filter_lt]
  simp only [s, q, r, Nat.card_Icc]

/-- Exact number of ordered pairs satisfying the extra divisibility test.
If `d` divides the total, an entire diagonal must be removed. -/
theorem multipleCount_eq {n d : ℕ} (hn : 0 < n) (hd : 0 < d) :
    2 * multipleCount n d =
      if d ∣ n then ((n-1)/d) * (((n-1)/d) - 1) else ((n-1)/d) * (((n-1)/d) + 1) := by
  obtain _ | N := n
  · omega
  rw [count_triangle N hd, Nat.two_mul_choose_two]
  split
  · rename_i h
    simp [Nat.succ_div_of_dvd h]
  · rename_i h
    simp [Nat.succ_div_of_not_dvd h, Nat.mul_comm]

/-- The number of ordered positive compositions of `n` into three parts. -/
theorem pairs_card (n : ℕ) : 2 * (pairs n).card = (n-1)*(n-2) := by
  obtain _ | N := n
  · simp [pairs]
  simpa [multipleCount, Nat.sub_sub] using multipleCount_eq (Nat.succ_pos N) Nat.one_pos

end Arnold2002_8
