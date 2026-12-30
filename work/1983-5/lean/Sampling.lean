module
public import Score
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Topology.Algebra.Order.Polynomial
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Topology.Algebra.Polynomial

/-!
# Sampling univariate sign conditions

For a nonzero polynomial `F` of degree at most `D`, the polynomial `sample D F`
vanishes at the roots of `F` and at the stationary points of
`F(x)^2 / (1 + x^2)^(D+1)`. Taking the product of the nonzero input polynomials
for `F` therefore gives a single nonzero polynomial whose roots realize every
sign vector attained on the entire real line.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Sampling
open Polynomial Filter Topology Arnold1983_4
open scoped Classical

variable {R S : Type*} [CommRing R] [CommRing S]

def sample (D : ℕ) (F : R[X]) : R[X] :=
  F * ((1 + X^2) * derivative F - C ((D : R) + 1) * X * F)

theorem map_sample (f : R →+* S) (D : ℕ) (F : R[X]) :
    (sample D F).map f = sample D (F.map f) := by
  simp [sample, derivative_map]

private theorem coeff_d (F : ℝ[X]) (n : ℕ) :
    (X * derivative F).coeff n = F.coeff n * n := by
  cases n with
  | zero => simp
  | succ n => simp [coeff_derivative]

private theorem coeff_main (D : ℕ) (F : ℝ[X]) :
    ((1 + X^2) * derivative F - C ((D : ℝ) + 1) * X * F).coeff (F.natDegree+1) =
      F.leadingCoeff * ((F.natDegree : ℝ) - (D+1)) := by
  have h : (derivative F).coeff (F.natDegree+1) = 0 :=
    coeff_eq_zero_of_natDegree_lt ((natDegree_derivative_le F).trans_lt (by omega))
  rw [add_mul, one_mul, sq, mul_assoc, mul_assoc, coeff_sub, coeff_add, coeff_C_mul,
    coeff_X_mul, coeff_X_mul, coeff_d, coeff_natDegree, h]
  ring

theorem sample_ne_zero (D : ℕ) {F : ℝ[X]} (hf : F ≠ 0) (hd : F.natDegree ≤ D) :
    sample D F ≠ 0 := by
  apply mul_ne_zero hf
  intro he
  have h : (F.natDegree : ℝ) < D+1 := by exact_mod_cast Nat.lt_succ_of_le hd
  have hc := coeff_main D F
  rw [he, coeff_zero] at hc
  exact mul_ne_zero (leadingCoeff_ne_zero.mpr hf) (sub_ne_zero.mpr h.ne) hc.symm

variable {ι : Type*} [Fintype ι]

def prodNZ (p : ι → ℝ[X]) : ℝ[X] := ∏ i, if p i = 0 then 1 else p i

theorem prodNZ_ne_zero (p : ι → ℝ[X]) : prodNZ p ≠ 0 := by
  refine Finset.prod_ne_zero_iff.mpr fun i _ => ?_
  split <;> simp_all

private theorem prodNZ_eval {p : ι → ℝ[X]} {x : ℝ} (h : (prodNZ p).eval x ≠ 0)
    {i : ι} (hi : p i ≠ 0) : (p i).eval x ≠ 0 := by
  rw [prodNZ, eval_prod] at h
  simpa [hi] using Finset.prod_ne_zero_iff.mp h i (Finset.mem_univ i)

theorem natDegree_prodNZ_le (p : ι → ℝ[X]) :
    (prodNZ p).natDegree ≤ ∑ i, (p i).natDegree := by
  unfold prodNZ
  exact (natDegree_prod_le _ _).trans (Finset.sum_le_sum fun i _ ↦ by split <;> simp_all)

private def weight (D : ℕ) (F : ℝ[X]) (x : ℝ) : ℝ :=
  F.eval x ^ 2 / (1 + x^2)^(D+1)

private theorem stationary (D : ℕ) (F : ℝ[X]) (x : ℝ)
    (hm : IsLocalMax (weight D F) x) : (sample D F).eval x = 0 := by
  have hd := (((hasDerivAt_id' x).fun_pow 2).const_add 1).fun_pow (D+1)
  have h := hm.hasDerivAt_eq_zero (((F.hasDerivAt x).fun_pow 2).fun_div hd (by positivity))
  simp only [Nat.cast_add, Nat.cast_one, Nat.cast_ofNat, Nat.add_sub_cancel, Nat.reduceSub] at h
  have h' := (div_eq_zero_iff.mp h).resolve_right (by positivity)
  apply mul_left_cancel₀ (show 2 * (1+x^2)^D ≠ 0 by positivity)
  rw [mul_zero]
  simp only [sample, eval_mul, eval_add, eval_sub, eval_pow, eval_one, eval_C, eval_X]
  rw [pow_succ (1+x^2) D] at h'
  linear_combination h'

private theorem degree_lt (D : ℕ) {F : ℝ[X]} (hd : F.natDegree ≤ D) :
    (F^2).degree < ((1 + X^2 : ℝ[X])^(D+1)).degree := by
  apply degree_lt_degree
  rw [natDegree_pow, natDegree_pow, add_comm 1, ← map_one (C : ℝ →+* ℝ[X]),
    natDegree_X_pow_add_C]
  omega

private theorem continuous_weight (D : ℕ) (F : ℝ[X]) : Continuous (weight D F) :=
  (F.continuous.pow 2).div ((continuous_const.add (continuous_id'.pow 2)).pow (D+1))
    (fun x => by positivity)

private theorem max_where (D : ℕ) {F : ℝ[X]} (hd : F.natDegree ≤ D)
    {s : Set ℝ} (hs : IsClosed s) (x : ℝ) (hx : x ∈ s) (hf : F.eval x ≠ 0) :
    ∃ y ∈ s, F.eval y ≠ 0 ∧ IsMaxOn (weight D F) s y := by
  have htop : Tendsto (weight D F) atTop (𝓝 0) := by
    unfold weight
    simpa using div_tendsto_atTop_zero_of_degree_lt (degree_lt D hd)
  have hbot : Tendsto (weight D F) atBot (𝓝 0) := by
    unfold weight
    simpa using div_tendsto_atBot_zero_of_degree_lt (degree_lt D hd)
  have hpos : 0 < weight D F x := div_pos (sq_pos_of_ne_zero hf) (by positivity)
  obtain ⟨a, ha⟩ := eventually_atBot.mp (hbot.eventually (gt_mem_nhds hpos))
  obtain ⟨b, hb⟩ := eventually_atTop.mp (htop.eventually (gt_mem_nhds hpos))
  have hx' : x ∈ Set.Icc a b ∩ s :=
    ⟨⟨(lt_of_not_ge fun h => lt_irrefl _ (ha x h)).le,
      (lt_of_not_ge fun h => lt_irrefl _ (hb x h)).le⟩, hx⟩
  obtain ⟨y, hy, hmax⟩ := (isCompact_Icc.inter_right hs).exists_isMaxOn
    ⟨x, hx'⟩ (continuous_weight D F).continuousOn
  have hxy : weight D F x ≤ weight D F y := hmax hx'
  refine ⟨y, hy.2, ?_, ?_⟩
  · intro he
    have hypos := hpos.trans_le hxy
    simp [weight, he] at hypos
  · intro z hz
    by_cases ha' : z ≤ a
    · exact (ha z ha').le.trans hxy
    by_cases hb' : b ≤ z
    · exact (hb z hb').le.trans hxy
    exact hmax ⟨⟨(not_le.mp ha').le, (not_le.mp hb').le⟩, hz⟩

private theorem sign_eq {a b : ℝ} (h : 0 < a*b) : sgn a = sgn b := by
  rcases mul_pos_iff.mp h with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · rw [sgn_pos ha, sgn_pos hb]
  · rw [sgn_neg ha, sgn_neg hb]

/-- It suffices that the vanishing locus of F include the real roots of each
nonzero polynomial. A root of F serves as its own sample. Elsewhere the
weighted maximum stays in the interior of the prescribed sign conditions. -/
theorem sample_exists_of_eval_ne (p : ι → ℝ[X]) (D : ℕ) {F : ℝ[X]}
    (hd : F.natDegree ≤ D)
    (hguard : ∀ z, F.eval z ≠ 0 → ∀ i, p i ≠ 0 → (p i).eval z ≠ 0)
    (x : ℝ) :
    ∃ y : ℝ, (sample D F).eval y = 0 ∧ ∀ i, sgn ((p i).eval y) = sgn ((p i).eval x) := by
  by_cases hx : F.eval x = 0
  · exact ⟨x, by simp [sample, hx], fun _ => rfl⟩
  let s := {z : ℝ | ∀ i, 0 ≤ (p i).eval z * (p i).eval x}
  have hc : IsClosed s := by
    unfold s
    rw [Set.ofPred_forall]
    exact isClosed_iInter fun i =>
      isClosed_le continuous_const ((p i).continuous.mul continuous_const)
  obtain ⟨y, hy, hy', hm⟩ := max_where D hd hc x (fun i => mul_self_nonneg _) hx
  have hpos (i) (hi : p i ≠ 0) : 0 < (p i).eval y * (p i).eval x :=
    lt_of_le_of_ne (hy i) (mul_ne_zero (hguard y hy' i hi) (hguard x hx i hi)).symm
  refine ⟨y, stationary D F y (hm.isLocalMax ?_), ?_⟩
  · change ∀ᶠ z in 𝓝 y, ∀ i, 0 ≤ (p i).eval z * (p i).eval x
    apply eventually_all.mpr
    intro i
    by_cases hi : p i = 0
    · simp [hi]
    exact (continuousAt_const.eventually_lt
      ((p i).continuousAt.mul continuousAt_const) (hpos i hi)).mono (fun _ h => h.le)
  · intro i
    by_cases hi : p i = 0
    · simp [hi]
    exact sign_eq (hpos i hi)

/-- A single finite root search suffices to test every Boolean predicate on signs. -/
theorem sample_exists (p : ι → ℝ[X]) (D : ℕ)
    (hd : (prodNZ p).natDegree ≤ D) (x : ℝ) :
    ∃ y : ℝ, (sample D (prodNZ p)).eval y = 0 ∧
      ∀ i, sgn ((p i).eval y) = sgn ((p i).eval x) :=
  sample_exists_of_eval_ne p D hd (fun _ h _ hi => prodNZ_eval h hi) x

end Arnold1983_5.Sampling
