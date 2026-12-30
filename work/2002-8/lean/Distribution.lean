module

public import Samples
public import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Algebra.BigOperators.Field

/-! The gcd distribution, including zero-mass and normalization checks. -/

@[expose] public section

namespace Arnold2002_8

open Finset

theorem gcd_range {n : ℕ} {p : ℕ × ℕ} (hp : p ∈ pairs n) :
    0 < p.1.gcd p.2 ∧ p.1.gcd p.2 < n := by
  obtain ⟨h, h', h''⟩ := mem_pairs.mp hp
  have pos : 0 < p.1 := by omega
  exact ⟨Nat.gcd_pos_of_pos_left _ pos, lt_of_le_of_lt (Nat.gcd_le_left _ pos) h⟩

theorem mass_nonneg (n h : ℕ) : 0 ≤ mass n h := by
  unfold mass
  positivity

theorem mass_le_divisible (n h : ℕ) : mass n h ≤ divisible n h := by
  unfold mass divisible multipleCount
  refine div_le_div_of_nonneg_right (Nat.cast_le.mpr (card_le_card ?_)) (by positivity)
  intro p hp
  obtain ⟨hmem, he⟩ := mem_filter.mp hp
  exact mem_filter.mpr ⟨hmem, he.symm ▸ dvd_refl _⟩

theorem mass_zero_of_outside (n h : ℕ) (hh : h = 0 ∨ n ≤ h) : mass n h = 0 := by
  have empty : ((pairs n).filter (fun p => p.1.gcd p.2 = h)) = ∅ := by
    apply filter_eq_empty_iff.mpr
    intro p hp
    have := gcd_range hp
    omega
  simp [mass, empty]

theorem mass_zero (n : ℕ) : mass n 0 = 0 := mass_zero_of_outside n 0 (.inl rfl)

/-- Sum the masses over any event on the gcd, even one depending on n. -/
theorem sum_mass_filter (n : ℕ) (P : ℕ → Prop) [DecidablePred P] :
    (∑' h : ℕ, if P h then mass n h else 0) =
      (((pairs n).filter fun p => P (p.1.gcd p.2)).card : ℝ) / (pairs n).card := by
  let t := (range n).filter P
  have ht : ∀ h ∉ t, (if P h then mass n h else 0) = 0 := by
    intro h hh
    split
    · rename_i hp
      exact mass_zero_of_outside n h (.inr (le_of_not_gt fun lt =>
        hh (mem_filter.mpr ⟨mem_range.mpr lt, hp⟩)))
    · rfl
  rw [tsum_eq_sum ht, sum_congr (s₂ := t) (g := mass n) rfl
    (fun h hh => ite_eq_left (mem_filter.mp hh).2)]
  unfold mass
  rw [← sum_div, ← Nat.cast_sum,
    sum_card_fiberwise_eq_card_filter (pairs n) t (fun p => p.1.gcd p.2)]
  have e : ((pairs n).filter fun p => p.1.gcd p.2 ∈ t) =
      (pairs n).filter fun p => P (p.1.gcd p.2) := by
    apply filter_congr
    intro p hp
    simp [t, (gcd_range hp).2]
  rw [e]

theorem sum_mass (n : ℕ) (hn : 4 ≤ n) : ∑' h : ℕ, mass n h = 1 := by
  have pos : 0 < (pairs n).card := card_pos.mpr ⟨(n-1, n-1),
    mem_pairs.mpr (by dsimp; omega)⟩
  simpa [div_self (Nat.cast_pos (α := ℝ) |>.mpr pos).ne'] using
    (sum_mass_filter n (fun _ => True))

end Arnold2002_8
