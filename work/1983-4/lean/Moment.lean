module
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Finset.Range
public import Mathlib.Data.Finset.Card
public import Mathlib.Tactic.Ring

/-!
# Extracting a finite maximum from one integer moment

If the scores lie in [0,U] and the number of samples is less than 2^b,
their moment of order U*b lies between consecutive powers. This works
for multisets of scores, since the indices of equal scores may differ.
-/

@[expose] public section
namespace Arnold1983_4

/-- The first two terms in the expansion of a power of a successor. -/
theorem two_terms (m u : ℕ) :
    m ^ (u + 1) + (u + 1) * m ^ u ≤ (m + 1) ^ (u + 1) := by
  induction u with
  | zero => simp
  | succ u ih =>
    calc
      _ ≤ m ^ (u + 1 + 1) + (u + 1 + 1) * m ^ (u + 1) + (u + 1) * m ^ u :=
        Nat.le_add_right _ _
      _ = (m ^ (u + 1) + (u + 1) * m ^ u) * (m + 1) := by ring
      _ ≤ (m + 1) ^ (u + 1) * (m + 1) := Nat.mul_le_mul_right _ ih
      _ = _ := (pow_succ _ _).symm

theorem double_pow_le {M U : ℕ} (hMU : M ≤ U) (hU : 0 < U) :
    2 * M ^ U ≤ (M + 1) ^ U := by
  cases U with
  | zero => omega
  | succ u =>
    calc
      _ = M ^ (u + 1) + M * M ^ u := by ring
      _ ≤ M ^ (u + 1) + (u + 1) * M ^ u :=
        Nat.add_le_add_left (Nat.mul_le_mul_right _ hMU) _
      _ ≤ _ := two_terms M u

variable {α : Type*} {s : Finset α} {score : α → ℕ} {M U b : ℕ}

/-- The only information needed about the sampling rule is an attained
maximum, bounds on all scores, and a strict bound on the sample size. -/
theorem moment_bounds (hatt : ∃ x ∈ s, score x = M) (hmax : ∀ x ∈ s, score x ≤ M)
    (hMU : M ≤ U) (hU : 0 < U) (hcard : s.card < 2 ^ b) :
    M ^ (U * b) ≤ ∑ x ∈ s, score x ^ (U * b) ∧
    (∑ x ∈ s, score x ^ (U * b)) < (M + 1) ^ (U * b) := by
  obtain ⟨x, hx, heq⟩ := hatt
  constructor
  · rw [← heq]
    exact Finset.single_le_sum (f := fun i => score i ^ (U * b))
      (fun i _ => Nat.zero_le _) hx
  have bound : (∑ i ∈ s, score i ^ (U * b)) ≤ s.card * M ^ (U * b) := by
    simpa using Finset.sum_le_card_nsmul s (fun i => score i ^ (U * b)) (M ^ (U * b))
      fun i hi => Nat.pow_le_pow_left (hmax i hi) _
  apply lt_of_le_of_lt bound
  by_cases hM : M = 0
  · have hs : 0 < s.card := Finset.card_pos.mpr ⟨x, hx⟩
    have hb : 0 < b := by
      by_contra! hn
      rw [show b = 0 by omega, pow_zero] at hcard
      omega
    rw [hM, Nat.zero_pow (Nat.mul_pos hU hb), mul_zero]
    exact Nat.pow_pos (Nat.succ_pos _)
  calc
    s.card * M ^ (U * b) < 2 ^ b * M ^ (U * b) :=
      Nat.mul_lt_mul_of_pos_right hcard (Nat.pow_pos (by omega))
    _ = (2 * M ^ U) ^ b := by rw [mul_pow, pow_mul]
    _ ≤ (M + 1) ^ (U * b) := by
      rw [pow_mul]
      exact Nat.pow_le_pow_left (double_pow_le hMU hU) b

/-- Count the integers 1 through U whose q-th powers do not exceed P. -/
def momentCount (U q P : ℕ) : ℕ :=
  ((Finset.range U).filter fun i => (i + 1) ^ q ≤ P).card

theorem moment_threshold {q P j : ℕ} (lo : M ^ q ≤ P) (hi : P < (M + 1) ^ q) :
    j ^ q ≤ P ↔ j ≤ M := by
  constructor
  · intro h
    by_contra! h'
    exact (not_le_of_gt hi) ((Nat.pow_le_pow_left h' q).trans h)
  · intro h
    exact (Nat.pow_le_pow_left h q).trans lo

theorem momentCount_eq {q P : ℕ} (hMU : M ≤ U) (lo : M ^ q ≤ P)
    (hi : P < (M + 1) ^ q) : momentCount U q P = M := by
  have h : ((Finset.range U).filter fun i => (i + 1) ^ q ≤ P) = Finset.range M := by
    ext i
    rw [Finset.mem_filter, Finset.mem_range, Finset.mem_range, moment_threshold lo hi]
    omega
  rw [momentCount, h, Finset.card_range]

theorem momentCount_eq_max (hatt : ∃ x ∈ s, score x = M) (hmax : ∀ x ∈ s, score x ≤ M)
    (hMU : M ≤ U) (hU : 0 < U) (hcard : s.card < 2 ^ b) :
    momentCount U (U * b) (∑ x ∈ s, score x ^ (U * b)) = M := by
  obtain ⟨lo, hi⟩ := moment_bounds hatt hmax hMU hU hcard
  exact momentCount_eq hMU lo hi

end Arnold1983_4
