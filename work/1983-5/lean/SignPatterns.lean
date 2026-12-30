module
public import Score
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin

/-!
# Detecting a sign pattern from sums of signs

Each specified sign has an indicator on {-1,0,1} given by a quadratic
polynomial divided by two. Expanding the product of their numerators
gives an integer expression in the sign sums of products of powers.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Polynomial Arnold1983_4
open scoped Classical

/-- The coefficients of 2(1 - X²) for target zero and X² + s X
for either nonzero target s. -/
def signCoeff (s : ℤ) (j : Fin 3) : ℤ :=
  if s = 0 then (if j = 0 then 2 else if j = 1 then 0 else -2)
  else (if j = 0 then 0 else if j = 1 then s else 1)

variable {ι : Type} [Fintype ι]

/-- The number of matching samples, scaled by two per sign. -/
def signCount (σ : ι → ℤ) (q : (ι → Fin 3) → ℤ) : ℤ :=
  ∑ e : ι → Fin 3, (∏ i, signCoeff (σ i) (e i)) * q e

private theorem indicator (s u : ℤ) (hs : s = -1 ∨ s = 0 ∨ s = 1)
    (hu : u = -1 ∨ u = 0 ∨ u = 1) :
    (∑ j : Fin 3, signCoeff s j * u ^ j.val) = if u = s then 2 else 0 := by
  rw [Fin.sum_univ_three]
  rcases hs with rfl | rfl | rfl <;> rcases hu with rfl | rfl | rfl <;> decide

private theorem sgn_pow (x : ℝ) (n : ℕ) : sgn (x^n) = sgn x ^ n := by
  induction n with
  | zero => simp [sgn_pos zero_lt_one]
  | succ n ih => rw [pow_succ, sgn_mul, ih, pow_succ]

private theorem signs (x : ℝ) : sgn x = -1 ∨ sgn x = 0 ∨ sgn x = 1 := by
  rcases lt_trichotomy x 0 with h|rfl|h
  · exact Or.inl (sgn_neg h)
  · exact Or.inr (Or.inl sgn_zero)
  · exact Or.inr (Or.inr (sgn_pos h))

theorem signCount_eq (v : ι → ℝ[X]) (p : ℝ[X]) (σ : ι → ℤ)
    (hσ : ∀ i, σ i = -1 ∨ σ i = 0 ∨ σ i = 1) :
    signCount σ (fun e => ∑ x ∈ p.roots.toFinset,
      sgn ((∏ i, (v i) ^ (e i).val : ℝ[X]).eval x)) =
    ∑ x ∈ p.roots.toFinset,
      if ∀ i, sgn ((v i).eval x) = σ i then (2 : ℤ)^Fintype.card ι else 0 := by
  unfold signCount
  simp only [Finset.mul_sum, eval_prod, eval_pow, sgn_prod, sgn_pow, ← Finset.prod_mul_distrib]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x _
  rw [← Fintype.prod_sum (fun i (j : Fin 3) =>
    signCoeff (σ i) j * sgn ((v i).eval x) ^ j.val)]
  have h (i : ι) := indicator (σ i) (sgn ((v i).eval x)) (hσ i) (signs _)
  simp only [h, Fintype.prod_ite_zero, Finset.prod_const, Finset.card_univ]

theorem signCount_pos_iff (v : ι → ℝ[X]) (p : ℝ[X]) (σ : ι → ℤ)
    (hσ : ∀ i, σ i = -1 ∨ σ i = 0 ∨ σ i = 1) :
    0 < signCount σ (fun e => ∑ x ∈ p.roots.toFinset,
      sgn ((∏ i, (v i) ^ (e i).val : ℝ[X]).eval x)) ↔
    ∃ x ∈ p.roots.toFinset, ∀ i, sgn ((v i).eval x) = σ i := by
  rw [signCount_eq v p σ hσ, Finset.sum_pos_iff_of_nonneg]
  · have hp : 0 < (2 : ℤ)^Fintype.card ι := pow_pos (by decide) _
    refine exists_congr fun x => and_congr_right fun _ => ?_
    split
    next h => exact iff_of_true hp h
    next h => exact iff_of_false (lt_irrefl _) h
  · intro x _
    split
    · exact pow_nonneg (by decide) _
    · exact le_rfl

end Arnold1983_5
