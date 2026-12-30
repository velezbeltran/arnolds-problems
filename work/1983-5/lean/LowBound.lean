module
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Algebra.Polynomial.Roots

/-!
# At most one strict local maximum in degrees at most three

Restrict to the line through two putative maxima. The minimum on the
closed segment lies in its interior, so the univariate derivative has
three distinct roots. In degree at most three this forces a constant
restriction, contradicting strictness at either endpoint.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Filter Topology MvPolynomial
variable {n d k : ℕ}

private theorem restrict_line (a v : Fin n → ℝ) (f : MvPolynomial (Fin n) ℝ) :
    ∃ p : Polynomial ℝ, p.natDegree ≤ f.totalDegree ∧
      ∀ t : ℝ, p.eval t = eval (a + t • v) f := by
  let L (i : Fin n) := Polynomial.C (a i) + Polynomial.X * Polynomial.C (v i)
  have hl (i : Fin n) : (L i).natDegree ≤ 1 := by
    refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ ?_)
    · simp
    · exact Polynomial.natDegree_mul_le.trans (by simp)
  refine ⟨eval₂Hom Polynomial.C L f, ?_, ?_⟩
  · conv_lhs => rw [f.as_sum, map_sum]
    apply Polynomial.natDegree_sum_le_of_forall_le
    intro s hs
    rw [eval₂Hom_monomial, Finsupp.prod]
    refine Polynomial.natDegree_mul_le.trans ?_
    rw [Polynomial.natDegree_C, zero_add]
    refine (Polynomial.natDegree_prod_le _ _).trans
      ((Finset.sum_le_sum ?_).trans (le_totalDegree hs))
    intro i _
    rw [Polynomial.natDegree_pow]
    exact (Nat.mul_le_mul_left _ (hl i)).trans_eq (Nat.mul_one _)
  · intro t
    rw [f.as_sum]
    simp only [map_sum, eval₂Hom_monomial, eval_monomial, Finsupp.prod, L,
      Polynomial.eval_finsetSum, Polynomial.eval_prod, Polynomial.eval_mul,
      Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_C, Polynomial.eval_X,
      Pi.add_apply, Pi.smul_apply, smul_eq_mul]

private theorem exclude_endpoints (p : Polynomial ℝ) (hd : p.natDegree ≤ 3)
    (h₀ : ∀ᶠ t in 𝓝 (0 : ℝ), t ≠ 0 → p.eval t < p.eval 0)
    (h₁ : ∀ᶠ t in 𝓝 (1 : ℝ), t ≠ 1 → p.eval t < p.eval 1) : False := by
  have deriv {t : ℝ} (h : ∀ᶠ u in 𝓝 t, u ≠ t → p.eval u < p.eval t) :
      p.derivative.eval t = 0 := by
    have hm : IsLocalMax (fun u => p.eval u) t := by
      filter_upwards [h] with u hu
      exact if he : u = t then le_of_eq (congrArg (fun z => p.eval z) he) else (hu he).le
    exact hm.hasDerivAt_eq_zero (p.hasDerivAt t)
  have h01 : (0 : ℝ) < 1 := zero_lt_one
  obtain ⟨x, hx, hmin⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_isMinOn
    ⟨0, le_rfl, h01.le⟩ p.differentiable.continuous.continuousOn
  have lt0 : p.eval x < p.eval 0 := by
    obtain ⟨u, hu, hu'⟩ := ((eventually_mem_set.mpr (Ioo_mem_nhdsGT h01)).and
      (h₀.filter_mono nhdsWithin_le_nhds)).exists
    exact (hmin (Set.Ioo_subset_Icc_self hu)).trans_lt (hu' hu.1.ne')
  have lt1 : p.eval x < p.eval 1 := by
    obtain ⟨u, hu, hu'⟩ := ((eventually_mem_set.mpr (Ioo_mem_nhdsLT h01)).and
      (h₁.filter_mono nhdsWithin_le_nhds)).exists
    exact (hmin (Set.Ioo_subset_Icc_self hu)).trans_lt (hu' hu.2.ne)
  have ha : 0 < x := hx.1.lt_of_ne (by rintro rfl; exact lt_irrefl _ lt0)
  have hb : x < 1 := hx.2.lt_of_ne (by rintro rfl; exact lt_irrefl _ lt1)
  have hx' := (hmin.isLocalMin (Icc_mem_nhds ha hb)).hasDerivAt_eq_zero (p.hasDerivAt x)
  have hz : p.derivative = 0 := by
    apply p.derivative.eq_zero_of_natDegree_lt_card_of_eval_eq_zero' {0, x, 1}
    · intro t ht
      simp only [Finset.mem_insert, Finset.mem_singleton] at ht
      rcases ht with rfl | rfl | rfl
      · exact deriv h₀
      · exact hx'
      · exact deriv h₁
    · simp [ha.ne, hb.ne]
      have := Polynomial.natDegree_derivative_le p
      omega
  rw [Polynomial.eq_C_of_derivative_eq_zero hz, Polynomial.eval_C, Polynomial.eval_C] at lt0
  exact lt_irrefl _ lt0

/-- The line segment between distinct strict local maxima would require
a nonconstant restriction of degree at least four. -/
theorem low_bound {f : MvPolynomial (Fin n) ℝ} (hd : f.totalDegree ≤ d) (hd3 : d ≤ 3)
    {x : Fin k → Fin n → ℝ} (hinj : Function.Injective x)
    (hmax : ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → eval y f < eval (x i) f) :
    k ≤ 1 := by
  rw [← Fintype.card_fin k, Fintype.card_le_one_iff]
  intro i j
  by_contra hne
  let v := x j - x i
  let L (t : ℝ) := x i + t • v
  have hc : Continuous L := continuous_const.add (continuous_id.smul continuous_const)
  have hv : v ≠ 0 := sub_ne_zero.mpr (hinj.ne (Ne.symm hne))
  have hi : Function.Injective L := fun _ _ h =>
    smul_left_injective ℝ hv (add_left_cancel h)
  obtain ⟨p, hp, he⟩ := restrict_line (x i) v f
  have h {t : ℝ} {r : Fin k} (ht : L t = x r) :
      ∀ᶠ u in 𝓝 t, u ≠ t → p.eval u < p.eval t := by
    have hr := hmax r
    rw [← ht] at hr
    filter_upwards [hc.continuousAt.eventually hr] with u hu hne'
    rw [he, he]
    exact hu (hi.ne hne')
  exact exclude_endpoints p (hp.trans (hd.trans hd3)) (h (r := i) (by simp [L]))
    (h (r := j) (by simp [L, v]))

end Arnold1983_5
