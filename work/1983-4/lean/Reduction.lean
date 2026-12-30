module

public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.Data.Finsupp.Weight

/-!
# Finite quotient by equations with relatively prime pure leading powers

Given equations `X i ^ D = Q i` of strictly smaller right-hand degree,
the classes of monomials with each exponent below `D` are a basis.
The spanning argument uses total degree. The independence argument uses a
linear normal form and the diamond obtained by replacing two different powers.
-/

@[expose] public section
noncomputable section
open MvPolynomial Module
open scoped Classical
namespace Arnold1983_4.Reduction

variable {k D : ℕ} {K : Type*} [CommRing K]

/-- Ideal of pure power equations. -/
def relations (Q : Fin k → MvPolynomial (Fin k) K) (D : ℕ) :
    Ideal (MvPolynomial (Fin k) K) :=
  Ideal.span (Set.range fun i => X i ^ D - Q i)

/-- Exponent vector in the box of side length D. -/
def exponent (a : Fin k → Fin D) : Fin k →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm (fun i => (a i).val)

theorem exponent_apply (a : Fin k → Fin D) (i : Fin k) : exponent a i = (a i).val := by
  exact congrFun (Finsupp.equivFunOnFinite.apply_symm_apply (fun i => (a i).val)) i

theorem exponent_injective : Function.Injective (exponent (k := k) (D := D)) := by
  intro a b h
  funext i
  apply Fin.ext
  rw [← exponent_apply, ← exponent_apply, h]

theorem exponent_of_lt {s : Fin k →₀ ℕ} (hs : ∀ i, s i < D) :
    exponent (fun i => ⟨s i, hs i⟩) = s := by
  ext i
  exact exponent_apply _ i

variable (Q : Fin k → MvPolynomial (Fin k) K)

theorem mk_power (D : ℕ) (i : Fin k) :
    Ideal.Quotient.mkₐ K (relations Q D) (X i ^ D) =
      Ideal.Quotient.mkₐ K (relations Q D) (Q i) :=
  Ideal.Quotient.eq.mpr (Ideal.subset_span (Set.mem_range_self i))

/-- Image of a monomial in the quotient. -/
def residue (Q : Fin k → MvPolynomial (Fin k) K) (D : ℕ) (a : Fin k → Fin D) :
    MvPolynomial (Fin k) K ⧸ relations Q D :=
  Ideal.Quotient.mkₐ K (relations Q D) (monomial (exponent a) 1)

theorem expand (p : MvPolynomial (Fin k) K) :
    p = ∑ t ∈ p.support, p.coeff t • monomial t (1 : K) := by
  simpa only [smul_monomial, smul_eq_mul, mul_one] using p.as_sum

variable (hQ : ∀ i, (Q i).totalDegree < D)
include hQ

theorem lower (s : Fin k →₀ ℕ) (i : Fin k) {t : Fin k →₀ ℕ}
    (ht : t ∈ (monomial s 1 * Q i).support) :
    t.degree < s.degree + D := by
  have h := (le_totalDegree ht).trans (totalDegree_mul _ _)
  exact h.trans_lt (Nat.add_lt_add_of_le_of_lt (totalDegree_monomial_le s 1) (hQ i))

theorem lower_sub {s : Fin k →₀ ℕ} {i : Fin k} (hi : D ≤ s i) {t : Fin k →₀ ℕ}
    (ht : t ∈ (monomial (s - Finsupp.single i D) 1 * Q i).support) :
    t.degree < s.degree := by
  have h := lower Q hQ _ i ht
  have hd := congrArg Finsupp.degree (tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr hi))
  rw [map_add, Finsupp.degree_single] at hd
  rwa [hd] at h

omit hQ in
theorem span_monomial (hQ : ∀ i, (Q i).totalDegree < D) (s : Fin k →₀ ℕ) :
    Ideal.Quotient.mkₐ K (relations Q D) (monomial s 1) ∈
      Submodule.span K (Set.range (residue Q D)) := by
  by_cases h : ∃ i, D ≤ s i
  · obtain ⟨i, hi⟩ := h
    let t := s - Finsupp.single i D
    have he : t + Finsupp.single i D = s :=
      tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr hi)
    rw [← he, monomial_add_single, map_mul, mk_power, ← map_mul,
      expand (monomial t 1 * Q i), map_sum]
    refine Submodule.sum_mem _ fun u hu => ?_
    rw [map_smul]
    exact Submodule.smul_mem _ _ (span_monomial hQ u)
  · have hs : ∀ i, s i < D := fun i => lt_of_not_ge fun hi => h ⟨i, hi⟩
    exact Submodule.subset_span ⟨fun i => ⟨s i, hs i⟩, by rw [residue, exponent_of_lt]⟩
termination_by s.degree
decreasing_by exact lower_sub Q hQ hi hu

theorem span : ⊤ ≤ Submodule.span K (Set.range (residue Q D)) := by
  intro z _
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mkₐ_surjective K (relations Q D) z
  rw [expand p, map_sum]
  refine Submodule.sum_mem _ fun u _ => ?_
  rw [map_smul]
  exact Submodule.smul_mem _ _ (span_monomial Q hQ u)

/-- Reduce a monomial by one chosen high power, then recurse on each
term of smaller total degree. -/
def normalMonomial (hQ : ∀ i, (Q i).totalDegree < D) (s : Fin k →₀ ℕ) :
    MvPolynomial (Fin k) K :=
  if h : ∃ i, D ≤ s i then
    let i := h.choose
    let p := monomial (s - Finsupp.single i D) 1 * Q i
    ∑ t ∈ p.support.attach, p.coeff t.val • normalMonomial hQ t.val
  else monomial s 1
termination_by s.degree
decreasing_by exact lower_sub Q hQ h.choose_spec t.property

/-- Extend monomial reduction by linearity. -/
def normal (hQ : ∀ i, (Q i).totalDegree < D) :
    MvPolynomial (Fin k) K →ₗ[K] MvPolynomial (Fin k) K :=
  (basisMonomials (Fin k) K).constr K (normalMonomial Q hQ)

theorem normal_monomial (s : Fin k →₀ ℕ) :
    normal Q hQ (monomial s 1) = normalMonomial Q hQ s := by
  exact (basisMonomials (Fin k) K).constr_basis K (normalMonomial Q hQ) s

theorem normal_box (a : Fin k → Fin D) :
    normal Q hQ (monomial (exponent a) 1) = monomial (exponent a) 1 := by
  have h : ¬∃ i, D ≤ exponent a i := by
    rintro ⟨i, hi⟩
    rw [exponent_apply] at hi
    exact (a i).isLt.not_ge hi
  rw [normal_monomial, normalMonomial, dite_eq_right h]

theorem normal_choice {s : Fin k →₀ ℕ} (h : ∃ i, D ≤ s i) :
    normal Q hQ (monomial s 1) =
      normal Q hQ (monomial (s - Finsupp.single h.choose D) 1 * Q h.choose) := by
  rw [normal_monomial, normalMonomial, dite_eq_left h]
  let p := monomial (s - Finsupp.single h.choose D) 1 * Q h.choose
  change (∑ t ∈ p.support.attach, p.coeff t.val • normalMonomial Q hQ t.val) = normal Q hQ p
  rw [Finset.sum_attach p.support (fun t => p.coeff t • normalMonomial Q hQ t)]
  conv_rhs => rw [expand p, map_sum]
  exact Finset.sum_congr rfl fun t _ => by rw [map_smul, normal_monomial]

theorem normal_product (p : MvPolynomial (Fin k) K) (i : Fin k)
    (h : ∀ t ∈ p.support, normal Q hQ (monomial t 1 * X i ^ D) =
      normal Q hQ (monomial t 1 * Q i)) :
    normal Q hQ (p * X i ^ D) = normal Q hQ (p * Q i) := by
  rw [expand p, Finset.sum_mul, Finset.sum_mul, map_sum, map_sum]
  exact Finset.sum_congr rfl fun t ht => by
    rw [smul_mul_assoc, smul_mul_assoc, map_smul, map_smul, h t ht]

/-- Every choice of a high power has the same effect on normal form.
For distinct i,j, first replacing either power leaves the other available.
The second replacement is justified by induction on terms of smaller degree. -/
theorem normal_power (s : Fin k →₀ ℕ) (i : Fin k) :
    normal Q hQ (monomial s 1 * X i ^ D) = normal Q hQ (monomial s 1 * Q i) := by
  have h : ∃ j, D ≤ (s + Finsupp.single i D) j := ⟨i, by simp⟩
  rw [← monomial_add_single, normal_choice Q hQ h]
  let j := h.choose
  change normal Q hQ (monomial (s + Finsupp.single i D - Finsupp.single j D) 1 * Q j) = _
  by_cases e : j = i
  · rw [e, add_tsub_cancel_right]
  have hj : D ≤ s j := by
    have hh : D ≤ (s + Finsupp.single i D) j := h.choose_spec
    rwa [add_apply, Finsupp.single_eq_of_ne e, add_zero] at hh
  let u := s - Finsupp.single j D
  have he : u + Finsupp.single j D = s :=
    tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr hj)
  have hs : s + Finsupp.single i D - Finsupp.single j D = u + Finsupp.single i D := by
    rw [← he, add_right_comm, add_tsub_cancel_right]
  have h₁ := normal_product Q hQ (monomial u 1 * Q j) i (fun t _ => normal_power t i)
  have h₂ := normal_product Q hQ (monomial u 1 * Q i) j (fun t _ => normal_power t j)
  rw [hs, monomial_add_single, mul_right_comm, h₁, mul_right_comm, ← h₂,
      mul_right_comm, ← monomial_add_single, he]
termination_by s.degree
decreasing_by
  all_goals
    have hd := congrArg Finsupp.degree he
    rw [map_add, Finsupp.degree_single] at hd
    rw [← hd]
    exact lower Q hQ u _ (by assumption)

theorem normal_relations {p : MvPolynomial (Fin k) K} (hp : p ∈ relations Q D) :
    normal Q hQ p = 0 := by
  suffices aux : ∀ r, normal Q hQ (r * p) = 0 by simpa using aux 1
  induction hp using Submodule.span_induction with
  | mem f hf =>
    obtain ⟨i, rfl⟩ := hf
    intro r
    rw [mul_sub, map_sub, sub_eq_zero]
    exact normal_product Q hQ r i fun t _ => normal_power Q hQ t i
  | zero => simp
  | add _ _ _ _ h₁ h₂ =>
    intro r
    rw [mul_add, map_add, h₁, h₂, zero_add]
  | smul r _ _ h =>
    intro s
    rw [smul_eq_mul, ← mul_assoc, h]

theorem independent : LinearIndependent K (residue Q D) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  let p := ∑ a, g a • monomial (exponent a) (1 : K)
  have hp : p ∈ relations Q D := by
    apply Ideal.Quotient.eq_zero_iff_mem.mp
    change Ideal.Quotient.mkₐ K (relations Q D) p = 0
    simpa only [p, map_sum, map_smul, residue] using hg
  have h := normal_relations Q hQ hp
  simp only [p, map_sum, map_smul, normal_box] at h
  have li := (basisMonomials (Fin k) K).linearIndependent.comp exponent
    (exponent_injective (D := D))
  exact Fintype.linearIndependent_iff.mp li g h

/-- The classes of monomials with exponents in the box form a basis. -/
def basis (hQ : ∀ i, (Q i).totalDegree < D) :
    Basis (Fin k → Fin D) K (MvPolynomial (Fin k) K ⧸ relations Q D) :=
  Basis.mk (independent Q hQ) (span Q hQ)

theorem basis_apply (a : Fin k → Fin D) :
    basis Q hQ a = Ideal.Quotient.mkₐ K (relations Q D) (monomial (exponent a) 1) :=
  Basis.mk_apply _ _ a

theorem finite : Module.Finite K (MvPolynomial (Fin k) K ⧸ relations Q D) :=
  Module.Finite.of_basis (basis Q hQ)

variable [StrongRankCondition K]

theorem finrank_eq : Module.finrank K (MvPolynomial (Fin k) K ⧸ relations Q D) = D ^ k := by
  rw [Module.finrank_eq_card_basis (basis Q hQ), Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]

theorem finrank_le : Module.finrank K (MvPolynomial (Fin k) K ⧸ relations Q D) ≤ D ^ k :=
  (finrank_eq Q hQ).le

end Arnold1983_4.Reduction
