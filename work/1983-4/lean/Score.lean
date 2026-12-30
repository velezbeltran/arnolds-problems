module
public import Simplify
public import Bracket
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Algebra.Ring.Parity

/-! # The signed imbalance as a sum of polynomial signs -/

@[expose] public section
noncomputable section
namespace Arnold1983_4
open Finset Wiring
open scoped Classical

def colorCount {n : ℕ} (m b : Fin n → ℝ) (t : ℕ) : ℕ :=
  (regions m b (fun r => r % 2 = t)).ncard

def sgn (x : ℝ) : ℤ := if 0 < x then 1 else if x < 0 then -1 else 0

theorem sgn_pos {x : ℝ} (h : 0 < x) : sgn x = 1 := by simp [sgn,h]
theorem sgn_neg {x : ℝ} (h : x < 0) : sgn x = -1 := by simp [sgn,h,h.not_gt]
@[simp] theorem sgn_zero : sgn 0 = 0 := by simp [sgn]

theorem sgn_unit {x : ℝ} (h : x ≠ 0) : sgn x = 1 ∨ sgn x = -1 :=
  h.lt_or_gt.elim (fun hx => Or.inr (sgn_neg hx)) (fun hx => Or.inl (sgn_pos hx))

theorem sgn_mul (x y : ℝ) : sgn (x*y) = sgn x * sgn y := by
  rcases lt_trichotomy x 0 with hx|rfl|hx <;> rcases lt_trichotomy y 0 with hy|rfl|hy
  · rw [sgn_neg hx,sgn_neg hy,sgn_pos (mul_pos_of_neg_of_neg hx hy)]; decide
  · simp
  · rw [sgn_neg hx,sgn_pos hy,sgn_neg (mul_neg_of_neg_of_pos hx hy)]; decide
  · simp
  · simp
  · simp
  · rw [sgn_pos hx,sgn_neg hy,sgn_neg (mul_neg_of_pos_of_neg hx hy)]; decide
  · simp
  · rw [sgn_pos hx,sgn_pos hy,sgn_pos (mul_pos hx hy)]; decide

theorem sgn_prod {α : Type*} (s : Finset α) (f : α → ℝ) :
    sgn (∏ i ∈ s, f i) = ∏ i ∈ s, sgn (f i) := by
  induction s using Finset.induction_on with
  | empty => simp [sgn]
  | @insert i s hi ih => rw [prod_insert hi,prod_insert hi,sgn_mul,ih]

variable {n : ℕ} {m b : Fin n → ℝ} {i j : Fin n}

def initialSign (n : ℕ) : ℤ := if n % 2 = 0 then 1 else 0

private theorem parity_sum {α : Type*} (s : Finset α) (f : α → ℕ) :
    (∑ i ∈ s, (-1 : ℤ)^(f i)) = ((s.filter fun i => f i % 2 = 0).card : ℤ) -
      (s.filter fun i => f i % 2 = 1).card := by
  rw [← sum_boole,← sum_boole,← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  simp only [neg_one_pow_eq_ite,Nat.even_iff]
  by_cases h : f i % 2 = 0
  · simp [h]
  · simp [show f i % 2 = 1 by omega]

private theorem initial_sum (n : ℕ) :
    (∑ i ∈ range (n+1), (-1 : ℤ)^i) = initialSign n := by
  induction n with
  | zero => simp [initialSign]
  | succ n ih =>
    rw [sum_range_succ,ih]
    simp only [neg_one_pow_eq_ite,Nat.even_iff]
    unfold initialSign
    split_ifs <;> omega

theorem color_sweep (m b : Fin n → ℝ) (hd : Distinct m b) (ht : NoThree m b)
    (t : ℕ) :
    colorCount m b t = ((Finset.range (n+1)).filter fun r => r % 2 = t).card +
      (Finset.univ.filter fun p : Fin n × Fin n =>
        m p.1 < m p.2 ∧ rank m b p.1 p.2 % 2 = t).card := by
  rw [colorCount, count_regions]
  exact sweep_count m b hd ht (fun r => r % 2 = t)

theorem excess_counts (m b : Fin n → ℝ) :
    excess m b = (colorCount m b 0 : ℤ) - colorCount m b 1 := by
  rw [colorCount,colorCount,count_regions,count_regions,excess,← sum_filter]
  have h := parity_sum (univ.filter (Realized m b)) Finset.card
  simp only [filter_filter] at h
  exact h

theorem excess_sweep (hd : Distinct m b) (ht : NoThree m b) :
    excess m b = initialSign n +
    ∑ p ∈ univ.filter (fun p : Fin n × Fin n => m p.1 < m p.2),
      (-1 : ℤ)^rank m b p.1 p.2 := by
  rw [excess_counts,color_sweep m b hd ht,color_sweep m b hd ht,← initial_sum,
    parity_sum,parity_sum,filter_filter,filter_filter]
  push_cast
  ring

def term (m b : Fin n → ℝ) (i j : Fin n) : ℝ :=
  -((m j - m i)^(n-2)) *
    ∏ k ∈ univ.filter (fun k => k ≠ i ∧ k ≠ j), Generic.bracket m b i j k

theorem term_swap (m b : Fin n → ℝ) (i j : Fin n) : term m b i j = term m b j i := by
  by_cases h : i = j
  · rw [h]
  have card : (univ.filter (fun k => k ≠ i ∧ k ≠ j)).card = n - 2 := by
    have e : univ.filter (fun k => k ≠ i ∧ k ≠ j) = ({i,j} : Finset _ )ᶜ := by
      ext k
      simp
    rw [e,card_compl,Fintype.card_fin,card_pair h]
  have sw (k : Fin n) : Generic.bracket m b j i k = -Generic.bracket m b i j k := by
    unfold Generic.bracket
    ring
  unfold term
  conv_rhs =>
    rw [show univ.filter (fun k => k ≠ j ∧ k ≠ i) = univ.filter (fun k => k ≠ i ∧ k ≠ j) by
      ext k; simp [and_comm]]
    simp only [sw]
    rw [prod_neg,card,← neg_sub (m j),neg_eq_neg_one_mul (m j - m i),mul_pow]
  have hsq : ((-1:ℝ)^(n-2))^2 = 1 := by rw [← pow_mul,Nat.mul_comm,pow_mul]; simp
  linear_combination ((m j-m i)^(n-2) *
    ∏ k ∈ univ.filter (fun k => k ≠ i ∧ k ≠ j), Generic.bracket m b i j k) * hsq

theorem term_sign (ht : NoThree m b) (hm : m i < m j) :
    sgn (term m b i j) = (-1 : ℤ)^rank m b i j := by
  let x := crossX m b i j
  let A := univ.filter (fun k => k ≠ i ∧ k ≠ j)
  let P := fun k => height m b k x < height m b i x
  have hd := sub_pos.mpr hm
  have hbr (k : Fin n) : Generic.bracket m b i j k =
      (height m b k x - height m b i x) * (m j - m i) := by
    unfold Generic.bracket height x crossX
    field_simp
    ring
  have hs (k : Fin n) (hk : k ∈ A) :
      sgn (Generic.bracket m b i j k) = if P k then -1 else 1 := by
    have hne : height m b k x ≠ height m b i x :=
      fun e => (not_or.mpr (mem_filter.mp hk).2) (ht i j k hm e)
    rw [hbr,sgn_mul,sgn_pos hd,mul_one]
    by_cases h : P k
    · simp only [h,ite_true,sgn_neg (sub_neg.mpr (show height m b k x < height m b i x from h))]
    · simp only [h,ite_false,sgn_pos (sub_pos.mpr (lt_of_le_of_ne (le_of_not_gt h) hne.symm))]
  have he : A.filter P = univ.filter P := by
    ext k
    simp only [A,mem_filter,mem_univ,true_and]
    refine ⟨And.right,fun hk => ⟨?_,hk⟩⟩
    change height m b k x < height m b i x at hk
    exact ⟨fun e => hk.ne (congrArg (fun t => height m b t x) e),
      fun e => hk.ne ((congrArg (fun t => height m b t x) e).trans (cross_eq hm).symm)⟩
  rw [term,sgn_mul,sgn_neg (neg_neg_of_pos (pow_pos hd _)),sgn_prod,
    prod_congr (s₁ := A) rfl hs,← prod_filter,he,prod_const,rank,pow_succ,mul_comm]

/-- Both parity classes are counted as actual components. Sort the pairs
by labels instead of slopes so the summands depend on fixed polynomials. -/
theorem signed_score (hd : Distinct m b) (ht : NoThree m b) :
    excess m b = initialSign n +
    ∑ p ∈ univ.filter (fun p : Fin n × Fin n => p.1 < p.2 ∧ m p.1 ≠ m p.2),
      sgn (term m b p.1 p.2) := by
  rw [excess_sweep hd ht]
  congr 1
  let f := fun p : Fin n × Fin n => if p.1 < p.2 then p else p.swap
  let g := fun p : Fin n × Fin n => if m p.1 < m p.2 then p else p.swap
  refine sum_bij' (fun p _ => f p) (fun p _ => g p) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨i,j⟩ hp
    have h : m i < m j := (mem_filter.mp hp).2
    have he : i ≠ j := fun e => h.ne (congrArg m e)
    rcases he.lt_or_gt with lt|gt
    · simpa [f,lt] using h.ne
    · simpa [f,gt.not_gt,gt] using h.ne.symm
  · rintro ⟨i,j⟩ hp
    have h : m i ≠ m j := (mem_filter.mp hp).2.2
    rcases h.lt_or_gt with lt|gt
    · simp [g,lt]
    · simp [g,gt.not_gt,gt]
  · rintro ⟨i,j⟩ hp
    have h : m i < m j := (mem_filter.mp hp).2
    by_cases e : i < j <;> simp [g,f,h,h.not_gt,e]
  · rintro ⟨i,j⟩ hp
    have h : i < j := (mem_filter.mp hp).2.1
    by_cases e : m i < m j <;> simp [g,f,h,h.not_gt,e]
  · rintro ⟨i,j⟩ hp
    have h : m i < m j := (mem_filter.mp hp).2
    change (-1:ℤ)^rank m b i j = _
    rw [← term_sign ht h]
    by_cases e : i < j
    · simp [f,e]
    · simp only [f,e,ite_false,Prod.swap_prod_mk]
      rw [term_swap m b i j]

end Arnold1983_4
