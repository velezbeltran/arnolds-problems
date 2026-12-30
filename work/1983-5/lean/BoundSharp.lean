module
public import Bound
public import Reduction
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.Positivity

/-!
# Degree-preserving perturbations

For a gradient of degree at most D, replacing a high power by
its corresponding gradient component may preserve total degree. On any
fixed space of polynomials of bounded degree this replacement is a
linear endomorphism. Outside its finitely many eigenvalues, every
polynomial in that space reduces on the perturbed critical points to a
linear combination of the D^n box monomials. Interpolating a finite list
of distinct points then bounds the length of the list.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Filter Topology MvPolynomial

namespace Bound
open Arnold1983_4 Reduction Module
open scoped Classical

variable {n D k : ℕ} {K : Type} [Field K] (Q : Fin n → MvPolynomial (Fin n) K)

/-- Choose one available power. A monomial already in the box is sent to zero. -/
def replaceMonomial (D : ℕ) (s : Fin n →₀ ℕ) : MvPolynomial (Fin n) K :=
  if h : ∃ i, D ≤ s i then
    monomial (s - Finsupp.single h.choose D) 1 * Q h.choose
  else 0

def replaceLinear (D : ℕ) : Module.End K (MvPolynomial (Fin n) K) :=
  (basisMonomials (Fin n) K).constr K (replaceMonomial Q D)

theorem replaceLinear_monomial (s : Fin n →₀ ℕ) :
    replaceLinear Q D (monomial s 1) = replaceMonomial Q D s :=
  (basisMonomials (Fin n) K).constr_basis K (replaceMonomial Q D) s

variable (hQ : ∀ i, (Q i).totalDegree ≤ D)
include hQ

theorem replace_degree (s : Fin n →₀ ℕ) :
    (replaceMonomial Q D s).totalDegree ≤ s.degree := by
  unfold replaceMonomial
  split
  next h =>
    have he := congrArg Finsupp.degree
      (tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr h.choose_spec))
    rw [map_add, Finsupp.degree_single] at he
    exact (totalDegree_mul _ _).trans
      ((Nat.add_le_add (totalDegree_monomial_le _ 1) (hQ h.choose)).trans_eq he)
  · simp

theorem replace_mem (m : ℕ) (p : MvPolynomial (Fin n) K)
    (hp : p ∈ restrictTotalDegree (Fin n) K m) :
    replaceLinear Q D p ∈ restrictTotalDegree (Fin n) K m := by
  rw [expand p, map_sum]
  apply Submodule.sum_mem
  intro s hs
  rw [map_smul, replaceLinear_monomial]
  apply Submodule.smul_mem
  rw [mem_restrictTotalDegree]
  exact (replace_degree Q hQ s).trans
    ((le_totalDegree hs).trans ((mem_restrictTotalDegree _ _ _).mp hp))

def boundedOp (D m : ℕ) (hQ : ∀ i, (Q i).totalDegree ≤ D) :
    Module.End K (restrictTotalDegree (Fin n) K m) :=
  (replaceLinear Q D).restrict (replace_mem Q hQ m)

omit hQ

/-- Evaluation on a finite ordered list of points. -/
def values (y : Fin k → Fin n → K) : MvPolynomial (Fin n) K →ₗ[K] (Fin k → K) :=
  LinearMap.pi fun j => (aeval (y j)).toLinearMap

theorem values_apply (y : Fin k → Fin n → K) (p : MvPolynomial (Fin n) K) (j : Fin k) :
    values y p j = aeval (y j) p := rfl

def boxVectors (D : ℕ) (y : Fin k → Fin n → K) (a : Fin n → Fin D) : Fin k → K :=
  values y (monomial (exponent a) 1)

variable {t : K} {y : Fin k → Fin n → K}

theorem replace_span_monomial (he : ∀ j i, aeval (y j) (Q i) = t * (y j i)^D)
    (s : Fin n →₀ ℕ) :
    values y ((replaceLinear Q D - t • 1) (monomial s 1)) ∈
      Submodule.span K (Set.range (boxVectors D y)) := by
  rw [LinearMap.sub_apply, LinearMap.smul_apply, one_apply_eq_self,
    replaceLinear_monomial, map_sub, map_smul]
  unfold replaceMonomial
  split
  next h =>
    have hx : s - Finsupp.single h.choose D + Finsupp.single h.choose D = s :=
      tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr h.choose_spec)
    have hm : values y (monomial (s - Finsupp.single h.choose D) 1 * Q h.choose) =
        t • values y (monomial s 1) := by
      ext j
      conv_rhs => rw [← hx, monomial_add_single]
      rw [Pi.smul_apply, values_apply, values_apply, map_mul, map_mul, he, map_pow, aeval_X,
        smul_eq_mul, mul_left_comm]
    rw [hm, sub_self]
    exact Submodule.zero_mem _
  next h =>
    have hs : ∀ i, s i < D := fun i => lt_of_not_ge fun hi => h ⟨i,hi⟩
    rw [map_zero, zero_sub]
    apply Submodule.neg_mem
    apply Submodule.smul_mem
    exact Submodule.subset_span ⟨fun i => ⟨s i, hs i⟩, by rw [boxVectors, exponent_of_lt]⟩

theorem replace_span (he : ∀ j i, aeval (y j) (Q i) = t * (y j i)^D)
    (p : MvPolynomial (Fin n) K) :
    values y ((replaceLinear Q D - t • 1) p) ∈
      Submodule.span K (Set.range (boxVectors D y)) := by
  rw [expand p, map_sum, map_sum]
  apply Submodule.sum_mem
  intro s _
  rw [map_smul, map_smul]
  exact Submodule.smul_mem _ _ (replace_span_monomial Q he s)

/-- Separate one point from all the others by multiplying affine factors. -/
theorem interpolate (hinj : Function.Injective y) (i : Fin k) :
    ∃ p : MvPolynomial (Fin n) K, p.totalDegree ≤ k ∧ values y p = Pi.single i 1 := by
  have factors (j : Fin k) : ∃ p : MvPolynomial (Fin n) K, p.totalDegree ≤ 1 ∧
      aeval (y i) p = 1 ∧ (j ≠ i → aeval (y j) p = 0) := by
    by_cases hj : j = i
    · exact ⟨1, by simp, by simp, fun h => False.elim (h hj)⟩
    obtain ⟨s, hs⟩ : ∃ s, y i s ≠ y j s := by
      by_contra! he
      exact hj (hinj (funext he).symm)
    refine ⟨C (y i s - y j s)⁻¹ * (X s - C (y j s)), ?_, ?_, ?_⟩
    · apply (totalDegree_mul _ _).trans
      rw [totalDegree_C, zero_add]
      exact (totalDegree_sub_C_le _ _).trans_eq (totalDegree_X s)
    · simp [inv_mul_cancel₀ (sub_ne_zero.mpr hs)]
    · intro _
      simp
  choose p hp hi hj using factors
  refine ⟨∏ j, p j, (totalDegree_finsetProd _ _).trans ?_, ?_⟩
  · simpa using (Finset.sum_le_sum (s := Finset.univ) (fun j _ => hp j))
  ext j
  rw [values_apply, map_prod, Pi.single_apply]
  split
  next h => exact h.symm ▸ Finset.prod_eq_one (fun j _ => hi j)
  next h => exact Finset.prod_eq_zero (Finset.mem_univ j) (hj j h)

theorem small_values_mem (hQ : ∀ i, (Q i).totalDegree ≤ D)
    (he : ∀ j i, aeval (y j) (Q i) = t * (y j i)^D)
    (ht : ¬(boundedOp Q D k hQ).HasEigenvalue t)
    {p : MvPolynomial (Fin n) K} (hp : p.totalDegree ≤ k) :
    values y p ∈ Submodule.span K (Set.range (boxVectors D y)) := by
  rw [Module.End.hasEigenvalue_iff, Module.End.eigenspace_def, not_ne_iff] at ht
  have hsurj := LinearMap.surjective_of_injective (LinearMap.ker_eq_bot.mp ht)
  obtain ⟨v, hv⟩ := hsurj ⟨p, (mem_restrictTotalDegree _ _ _).mpr hp⟩
  have hv' : (replaceLinear Q D - t • 1) v.val = p := congrArg Subtype.val hv
  rw [← hv']
  exact replace_span Q he v.val

/-- Except at eigenvalues, every list of distinct solutions to the
perturbed equations has length at most D^n. -/
theorem le_box (hQ : ∀ i, (Q i).totalDegree ≤ D)
    (ht : ¬(boundedOp Q D k hQ).HasEigenvalue t)
    (hinj : Function.Injective y) (he : ∀ j i, aeval (y j) (Q i) = t * (y j i)^D) :
    k ≤ D ^ n := by
  have htop : Submodule.span K (Set.range (boxVectors D y)) = ⊤ := by
    apply top_unique
    rw [← (Pi.basisFun K (Fin k)).span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    obtain ⟨p,hp,hval⟩ := interpolate hinj i
    rw [Pi.basisFun_apply, ← hval]
    exact small_values_mem Q hQ he ht hp
  have hcount : finrank K (Submodule.span K (Set.range (boxVectors D y))) ≤
      Fintype.card (Fin n → Fin D) := by
    apply (finrank_span_le_card _).trans
    rw [Set.toFinset_card]
    exact Fintype.card_range_le _
  rwa [htop, finrank_top, finrank_pi, Fintype.card_fun, Fintype.card_fin, Fintype.card_fin,
    Fintype.card_fin] at hcount

private theorem avoid_eigenvalues (Q : Fin n → MvPolynomial (Fin n) ℝ) (D k : ℕ)
    (hQ : ∀ i, (Q i).totalDegree ≤ D) :
    ∀ᶠ t : ℝ in 𝓝[>] 0, ¬(boundedOp Q D k hQ).HasEigenvalue (t * (D+1:ℕ)) := by
  let S := {t : ℝ | (boundedOp Q D k hQ).HasEigenvalue (t * (D+1:ℕ))}
  have hS : S.Finite := by
    exact Set.Finite.preimage (f := fun t : ℝ => t * (D+1:ℕ))
      (mul_left_injective₀ (by positivity)).injOn
      (boundedOp Q D k hQ).finite_hasEigenvalue
  have hmem : (S \ {0})ᶜ ∈ 𝓝 (0 : ℝ) :=
    hS.sdiff.isClosed.isOpen_compl.mem_nhds (by simp)
  have hp : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t := self_mem_nhdsWithin
  filter_upwards [mem_nhdsWithin_of_mem_nhds hmem, hp] with t ht hpos
  exact fun he => ht ⟨he, hpos.ne'⟩

end Bound

/-- A degree-d polynomial in n real variables has at most (d-1)^n
strict local maxima, including any degenerate ones. No hypothesis is
needed on the other critical points or on the highest-degree part. -/
theorem strict_max_bound_sharp {n d k : ℕ} {f : MvPolynomial (Fin n) ℝ}
    (hd : f.totalDegree ≤ d) {x : Fin k → Fin n → ℝ} (hinj : Function.Injective x)
    (hmax : ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → eval y f < eval (x i) f) :
    k ≤ (d-1) ^ n := by
  let D := d - 1
  let Q := fun i => pderiv i f
  have hQ : ∀ i, (Q i).totalDegree ≤ D := Bound.pderiv_degree hd
  have he := Bound.simultaneous (F := fun t y => eval y (Bound.perturb f D t))
    (Bound.continuous_perturb f D) hinj (by simpa [Bound.perturb] using hmax)
  obtain ⟨t, ht, y, hi, hm⟩ :=
    ((Bound.avoid_eigenvalues Q D k hQ).and (he.filter_mono nhdsWithin_le_nhds)).exists
  apply Bound.le_box Q hQ ht hi
  intro j i
  have hz : eval (y j) (pderiv i (Bound.perturb f D t)) = 0 := by
    rw [Arnold1983_4.Stationary.eval_pderiv, (hm j).fderiv_eq_zero]
    rfl
  rw [Bound.pderiv_perturb, map_sub, map_mul, eval_C, map_pow, eval_X, sub_eq_zero] at hz
  rw [aeval_eq_eval]
  exact hz

theorem strict_max_finite {n : ℕ} (f : MvPolynomial (Fin n) ℝ) :
    {x | ∀ᶠ y in 𝓝 x, y ≠ x → eval y f < eval x f}.Finite := by
  by_contra h
  obtain ⟨s, hs, hcard⟩ := Set.Infinite.exists_subset_card_eq h ((f.totalDegree - 1)^n + 1)
  let x : Fin s.card → Fin n → ℝ := fun i => s.equivFin.symm i
  have hi : Function.Injective x := Subtype.val_injective.comp s.equivFin.symm.injective
  have hle := strict_max_bound_sharp (f := f) le_rfl hi (fun i => hs (s.equivFin.symm i).property)
  omega

end Arnold1983_5
