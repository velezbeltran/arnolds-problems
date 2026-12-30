module
public import Canonical
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# A uniform positive density of primitive tuples in translated grids

For each common divisor m ≥ 2 the proportion is at most (1/m + 1/t)²
using only two coordinates of a grid of side t. The centered telescoping
majorant 1/m² ≤ 2/(2m−1) − 2/(2m+1) leaves room for endpoint errors.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset
open scoped Classical
variable {n : ℕ}

def grid (b : Vec n) (t : ℕ) : Finset (Vec n) :=
  Fintype.piFinset fun i => Ico (b i) (b i+t)

theorem mem_grid {b x : Vec n} {t : ℕ} :
    x ∈ grid b t ↔ ∀ i, b i ≤ x i ∧ x i < b i+t := by
  simp only [grid, Fintype.mem_piFinset, mem_Ico]

theorem card_grid (b : Vec n) (t : ℕ) : (grid b t).card = t^n := by
  simp [grid, Fintype.card_piFinset, Nat.card_Ico]

namespace Density

private def multiples (b t m : ℕ) := (Ico b (b+t)).filter fun x => m ∣ x

private theorem card_multiples (b t m : ℕ) :
    (multiples b t m).card ≤ min t (t/m + 1) := by
  refine le_min ?_ ?_
  · simpa only [multiples, Nat.card_Ico, Nat.add_sub_cancel_left] using
      card_filter_le (Ico b (b+t)) (fun x => m ∣ x)
  rw [← card_range (t/m + 1)]
  apply card_le_card_of_injOn (fun x => (x-b)/m)
  · intro x hx
    obtain ⟨_, h⟩ := mem_Ico.mp (mem_filter.mp hx).1
    exact mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right (by omega)))
  · intro x hx y hy h
    change (x-b)/m = (y-b)/m at h
    obtain ⟨hx,hxm⟩ := mem_filter.mp hx
    obtain ⟨hy,hym⟩ := mem_filter.mp hy
    have hxb := (mem_Ico.mp hx).1
    have hyb := (mem_Ico.mp hy).1
    have he : (x-b)%m = (y-b)%m := by
      apply Nat.ModEq.add_right_cancel' b
      rw [Nat.sub_add_cancel hxb,Nat.sub_add_cancel hyb]
      exact (Nat.modEq_zero_iff_dvd.mpr hxm).trans (Nat.modEq_zero_iff_dvd.mpr hym).symm
    have h1 := Nat.div_add_mod (x-b) m
    rw [h,he,Nat.div_add_mod] at h1
    omega

private def divisible (b : Vec n) (t m : ℕ) : Finset (Vec n) :=
  Fintype.piFinset fun i => multiples (b i) t m

private theorem card_divisible (hn : 2 ≤ n) (b : Vec n) (t m : ℕ) :
    (divisible b t m).card ≤ (t/m + 1)^2 * t^(n-2) := by
  unfold divisible
  rw [Fintype.card_piFinset]
  calc
    _ ≤ ∏ _ : Fin n, min t (t/m + 1) :=
      Finset.prod_le_prod fun i _ => card_multiples (b i) t m
    _ = (min t (t/m + 1))^2 * (min t (t/m + 1))^(n-2) := by
      rw [prod_const,card_univ,Fintype.card_fin,← pow_add,Nat.add_sub_of_le hn]
    _ ≤ _ := Nat.mul_le_mul (Nat.pow_le_pow_left (min_le_right _ _) _)
        (Nat.pow_le_pow_left (min_le_left _ _) _)

private theorem invalid_bound (hn : 2 ≤ n) (b : Vec n) (t M : ℕ)
    (hb : ∀ i, 2 ≤ b i) (hM : ∀ i, b i + t ≤ M) :
    ((grid b t).filter fun x => ¬Valid x).card ≤
      ∑ i ∈ range M, (t/(i+2) + 1)^2 * t^(n-2) := by
  let U := fun i => divisible b t (i+2)
  have hsub : ((grid b t).filter fun x => ¬Valid x) ⊆ (range M).biUnion U := by
    intro x hx
    obtain ⟨hx,hv⟩ := mem_filter.mp hx
    rw [mem_grid] at hx
    have hp (i : Fin n) := lt_of_lt_of_le (show 0 < b i by have := hb i; omega) (hx i).1
    let m := univ.gcd x
    have hd (i : Fin n) : m ∣ x i := gcd_dvd (mem_univ i)
    let j : Fin n := ⟨0,by omega⟩
    have hm : 2 ≤ m := by
      have h0 : m ≠ 0 := by
        intro h
        have hj := hd j
        rw [h] at hj
        exact (hp j).ne' (Nat.eq_zero_of_zero_dvd hj)
      have h1 : m ≠ 1 := fun h => hv ⟨hp,h⟩
      omega
    have hmM : m < M :=
      (Nat.le_of_dvd (hp j) (hd j)).trans_lt ((hx j).2.trans_le (hM j))
    refine mem_biUnion.mpr ⟨m-2,mem_range.mpr (by omega),?_⟩
    unfold U divisible
    rw [Nat.sub_add_cancel hm]
    exact Fintype.mem_piFinset.mpr fun i => mem_filter.mpr ⟨mem_Ico.mpr (hx i),hd i⟩
  exact (card_le_card hsub).trans (card_biUnion_le.trans (sum_le_sum fun i _ =>
    card_divisible hn b t (i+2)))

private def f (i : ℕ) : ℝ := 2 / (2*i+3)

private theorem centered (i : ℕ) : 1 / ((i : ℝ)+2)^2 ≤ f i - f (i+1) := by
  unfold f
  push_cast
  field_simp
  linarith

private theorem term (t i : ℕ) :
    ((↑(t/(i+2)) : ℝ) + 1)^2 ≤
      (5/4) * (t : ℝ)^2 * (f i - f (i+1)) + 5 := by
  have h : (↑(t/(i+2)) : ℝ) ≤ (t : ℝ) / (i + 2) := by
    rw [le_div_iff₀ (by positivity)]
    exact_mod_cast Nat.div_mul_le_self t (i+2)
  have h1 : ((↑(t/(i+2)) : ℝ) + 1)^2 ≤ ((t : ℝ) / (i+2) + 1)^2 :=
    pow_le_pow_left₀ (by positivity) (by linarith) _
  refine h1.trans ?_
  have h2 := mul_le_mul_of_nonneg_left (centered i) (show (0 : ℝ) ≤ (5/4)*(t : ℝ)^2 by positivity)
  refine le_trans ?_ (add_le_add_left h2 5)
  rw [add_sq,div_pow]
  have h3 := sq_nonneg ((t : ℝ) / (i+2) - 4)
  rw [sub_sq,div_pow] at h3
  rw [mul_one_div, mul_div_assoc]
  linarith only [h3]

private theorem sum_terms (t M : ℕ) :
    (∑ i ∈ range M, ((↑(t/(i+2)) : ℝ) + 1)^2) ≤
      (5/6) * (t : ℝ)^2 + 5*M := by
  have h := sum_le_sum (s := range M) fun i _ => term t i
  rw [sum_add_distrib, ← mul_sum, sum_range_sub', sum_const, card_range, nsmul_eq_mul] at h
  refine h.trans ?_
  have hf : 0 ≤ f M := by unfold f; positivity
  have hz : f 0 = 2/3 := by simp [f]
  rw [hz]
  nlinarith only [mul_nonneg (sq_nonneg (t : ℝ)) hf]

private theorem invalid_real (hn : 2 ≤ n) (B t : ℕ) (b : Vec n)
    (ht : 60*(B+1) ≤ t) (hb : ∀ i, 2 ≤ b i) (hB : ∀ i, b i ≤ B*t) :
    (((grid b t).filter fun x => ¬Valid x).card : ℝ) ≤ (11/12)*(t : ℝ)^n := by
  let M := (B+1)*t
  have hM (i : Fin n) : b i + t ≤ M := by
    simpa [M,add_mul] using Nat.add_le_add_right (hB i) t
  have htM : 60*(M : ℝ) ≤ (t : ℝ)^2 := by
    have hm : 60*M ≤ t^2 := by
      rw [pow_two]
      unfold M
      rw [← mul_assoc]
      exact Nat.mul_le_mul_right _ ht
    exact_mod_cast hm
  have h := Nat.cast_le (α := ℝ) |>.mpr (invalid_bound hn b t M hb hM)
  push_cast at h
  rw [← sum_mul] at h
  have h2 : (∑ i ∈ range M, ((↑(t/(i+2)) : ℝ) + 1)^2) ≤ (11/12)*(t : ℝ)^2 :=
    (sum_terms t M).trans (by linarith only [htM])
  refine h.trans ?_
  have he : (t : ℝ)^n = (t : ℝ)^2 * (t : ℝ)^(n-2) := by
    rw [← pow_add,Nat.add_sub_of_le hn]
  rw [he,← mul_assoc]
  exact mul_le_mul_of_nonneg_right h2 (by positivity)

end Density

/-- A fixed positive proportion of the grid is primitive, uniformly in the
translation provided the lower corner stays within a fixed multiple of t. -/
theorem grid_density (hn : 3 ≤ n) (B : ℕ) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ T : ℕ, ∀ (t : ℕ) (b : Vec n), T ≤ t →
      (∀ i, 2 ≤ b i) → (∀ i, b i ≤ B*t) →
      δ*(t:ℝ)^n ≤ ((grid b t).filter Valid).card := by
  refine ⟨1/12, by positivity, 60*(B+1), ?_⟩
  intro t b ht hb hB
  have h := Density.invalid_real (by omega) B t b ht hb hB
  have hc := card_filter_add_card_filter_not (s := grid b t) Valid
  rw [card_grid] at hc
  have he := congrArg (Nat.cast (R := ℝ)) hc
  push_cast at he
  linarith only [he,h]

end Arnold1999_9
