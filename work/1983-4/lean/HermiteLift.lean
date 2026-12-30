module
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.RingTheory.Artinian.Module
public import Mathlib.RingTheory.Idempotents
public import Mathlib.RingTheory.Trace.Defs
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.Tactic.Positivity

@[expose] public section
noncomputable section
open Module LinearMap
open scoped Classical QuotientGroup
namespace Arnold1983_4.Hermite
variable {A : Type*} [CommRing A] [Algebra ℝ A] [FiniteDimensional ℝ A]

/-!
# Separating the real and complex contributions to a trace form

All finite-dimensional commutative real algebras are allowed, including
nonreduced ones. The proof only lifts idempotents at the real places.
A single element acting as a square root of minus one at all other places
will pair the two signs of the remaining form.
-/

/-- The maximal ideal at a real algebra homomorphism. -/
def place (χ : A →ₐ[ℝ] ℝ) : MaximalSpectrum A :=
  ⟨RingHom.ker χ.toRingHom, RingHom.ker_isMaximal_of_surjective _ fun r =>
    ⟨algebraMap ℝ A r, χ.commutes r⟩⟩

omit [FiniteDimensional ℝ A] in
theorem mem_place (χ : A →ₐ[ℝ] ℝ) (x : A) : x ∈ (place χ).asIdeal ↔ χ x = 0 :=
  RingHom.mem_ker

omit [FiniteDimensional ℝ A] in
theorem place_injective : Function.Injective (place (A := A)) := by
  intro χ ψ he
  ext x
  have hx : x - algebraMap ℝ A (χ x) ∈ (place χ).asIdeal := by
    rw [mem_place, map_sub, χ.commutes]
    exact sub_self _
  rw [he, mem_place, map_sub, ψ.commutes, sub_eq_zero] at hx
  exact hx.symm

/-- Simultaneous residue map. -/
def res (A : Type*) [CommRing A] : A →+* ((m : MaximalSpectrum A) → A ⧸ m.asIdeal) :=
  RingHom.pi fun m => Ideal.Quotient.mk m.asIdeal

theorem res_surjective : Function.Surjective (res A) := by
  let := IsArtinianRing.of_finite ℝ A
  intro y
  obtain ⟨z, hz⟩ := (IsArtinianRing.quotNilradicalEquivPi A).surjective y
  obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective z
  exact ⟨x, hz⟩

theorem res_zero_nilpotent (x : A) (hx : res A x = 0) : IsNilpotent x := by
  let := IsArtinianRing.of_finite ℝ A
  rw [← mem_nilradical, IsArtinianRing.nilradical_eq_iInf, Ideal.mem_iInf]
  intro m
  exact Ideal.Quotient.eq_zero_iff_mem.mp (congrFun hx m)

omit [FiniteDimensional ℝ A] in
theorem res_at_place (χ : A →ₐ[ℝ] ℝ) (x : A) :
    res A x (place χ) = 0 ↔ χ x = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.trans (mem_place χ x)

theorem exists_indicator (χ : A →ₐ[ℝ] ℝ) :
    ∃ e : A, IsIdempotentElem e ∧
      ∀ m : MaximalSpectrum A, res A e m = if m = place χ then 1 else 0 := by
  let b (m : MaximalSpectrum A) : A ⧸ m.asIdeal := if m = place χ then 1 else 0
  have hb : IsIdempotentElem b := by
    funext m
    simp only [Pi.mul_apply, b]
    split <;> simp
  obtain ⟨e, he, h⟩ := exists_isIdempotentElem_eq_of_ker_isNilpotent (res A)
    (fun x hx => res_zero_nilpotent x (RingHom.mem_ker.mp hx))
    b (res_surjective b) hb
  exact ⟨e, he, congrFun h⟩

theorem exists_residue_twist (m : MaximalSpectrum A) :
    ∃ r : A ⧸ m.asIdeal, (m ∈ Set.range place → r = 0) ∧
      (m ∉ Set.range place → r ^ 2 = -1) := by
  by_cases hm : m ∈ Set.range (place (A := A))
  · exact ⟨0, fun _ => rfl, fun h => (h hm).elim⟩
  let := Ideal.Quotient.field m.asIdeal
  rcases IsAlgClosed.nonempty_algEquiv_or_of_finrank_eq_two
      (A ⧸ m.asIdeal) Complex.finrank_real_complex with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exfalso
    apply hm
    refine ⟨e.toAlgHom.comp (Ideal.Quotient.mkₐ ℝ m.asIdeal), MaximalSpectrum.ext ?_⟩
    ext x
    rw [mem_place, AlgHom.comp_apply, Ideal.Quotient.mkₐ_eq_mk]
    exact (show e _ = 0 ↔ _ from EmbeddingLike.map_eq_zero_iff).trans
      Ideal.Quotient.eq_zero_iff_mem
  · refine ⟨e.symm Complex.I, fun h => (hm h).elim, fun _ => ?_⟩
    rw [← map_pow, Complex.I_sq, map_neg, map_one]


/-- Nilpotent multiplication operators have zero real trace. -/
theorem trace_of_res_zero (x : A) (hx : res A x = 0) : Algebra.trace ℝ A x = 0 := by
  rw [Algebra.trace_apply]
  exact (isNilpotent_trace_of_isNilpotent ((res_zero_nilpotent x hx).map
    (Algebra.lmul ℝ A))).eq_zero

theorem trace_pos_of_idempotent (e : A) (he : IsIdempotentElem e) (hne : e ≠ 0) :
    0 < Algebra.trace ℝ A e := by
  rw [Algebra.trace_apply]
  have hp := he.map (Algebra.lmul ℝ A)
  apply lt_of_le_of_ne
  · rw [(LinearMap.IsIdempotentElem.isProj_range _ hp).trace]
    positivity
  · intro h
    have hz := LinearMap.IsIdempotentElem.eq_zero_of_trace_eq_zero hp h.symm
    apply hne
    have hz' : e * 1 = (0 : A) := LinearMap.congr_fun hz 1
    simpa using hz'

/-- Real projections, their positive trace weights, and the multiplier giving
opposite signs on complex contributions. -/
structure RealData (A : Type*) [CommRing A] [Algebra ℝ A] [FiniteDimensional ℝ A] where
  e : (A →ₐ[ℝ] ℝ) → A
  h : A
  τ : (A →ₐ[ℝ] ℝ) → ℝ
  pos : ∀ χ, 0 < τ χ
  indicator : ∀ ψ χ : A →ₐ[ℝ] ℝ, ψ (e χ) = if ψ = χ then 1 else 0
  twist : ∀ χ : A →ₐ[ℝ] ℝ, χ h = 0
  tr_e : ∀ χ y, Algebra.trace ℝ A (e χ * y) = τ χ * χ y
  tr_h : ∀ y, Algebra.trace ℝ A (h ^ 2 * y) + Algebra.trace ℝ A y =
    ∑ χ, τ χ * χ y

omit [FiniteDimensional ℝ A] in
theorem indicator_value (e : (A →ₐ[ℝ] ℝ) → A)
    (he : ∀ χ m, res A (e χ) m = if m = place χ then 1 else 0)
    (ψ χ : A →ₐ[ℝ] ℝ) : ψ (e χ) = if ψ = χ then 1 else 0 := by
  split
  next h =>
    subst ψ
    rw [← sub_eq_zero, ← map_one χ, ← map_sub, ← res_at_place, map_sub, map_one,
      Pi.sub_apply, Pi.one_apply, he, ite_eq_left rfl, sub_self]
  next h =>
    rw [← res_at_place, he, ite_eq_right (place_injective.ne h)]

theorem indicator_trace (e : (A →ₐ[ℝ] ℝ) → A)
    (he : ∀ χ m, res A (e χ) m = if m = place χ then 1 else 0)
    (χ : A →ₐ[ℝ] ℝ) (y : A) :
    Algebra.trace ℝ A (e χ * y) = Algebra.trace ℝ A (e χ) * χ y := by
  rw [mul_comm (Algebra.trace _ _ _), ← smul_eq_mul (χ y), ← map_smul, ← sub_eq_zero, ← map_sub]
  apply trace_of_res_zero
  funext m
  by_cases hm : m = place χ
  · subst m
    rw [Pi.zero_apply, res_at_place, map_sub, map_mul, map_smul, smul_eq_mul, mul_comm, sub_self]
  · rw [Algebra.smul_def, map_sub, map_mul, map_mul, Pi.sub_apply, Pi.mul_apply,
      Pi.mul_apply, he, ite_eq_right hm, zero_mul, mul_zero, sub_self, Pi.zero_apply]


theorem exists_twist (e : (A →ₐ[ℝ] ℝ) → A)
    (he : ∀ χ m, res A (e χ) m = if m = place χ then 1 else 0) :
    ∃ h : A, (∀ χ : A →ₐ[ℝ] ℝ, χ h = 0) ∧ res A (h ^ 2 + 1 - ∑ χ, e χ) = 0 := by
  choose r hr using (exists_residue_twist (A := A))
  obtain ⟨h, hh⟩ := res_surjective r
  refine ⟨h, fun χ => (res_at_place χ h).mp ?_, ?_⟩
  · rw [hh]
    exact (hr _).1 ⟨χ, rfl⟩
  · funext m
    rw [map_sub, map_add, map_one, map_pow, hh, Pi.sub_apply, Pi.add_apply, Pi.pow_apply,
      Pi.one_apply, map_sum, Finset.sum_apply, Pi.zero_apply]
    by_cases hm : m ∈ Set.range (place (A := A))
    · rw [(hr m).1 hm, zero_pow (by decide : 2 ≠ 0), zero_add]
      obtain ⟨ψ, rfl⟩ := hm
      rw [Finset.sum_eq_single ψ]
      · rw [he, ite_eq_left rfl, sub_self]
      · exact fun χ _ hχ => (he χ _).trans (ite_eq_right (place_injective.ne hχ.symm))
      · simp
    · rw [(hr m).2 hm, neg_add_cancel, Finset.sum_eq_zero, sub_self]
      exact fun χ _ => (he χ m).trans (ite_eq_right fun hχ => hm ⟨χ, hχ.symm⟩)

theorem exists_data (A : Type*) [CommRing A] [Algebra ℝ A] [FiniteDimensional ℝ A] :
    Nonempty (RealData A) := by
  choose e hid he using (exists_indicator (A := A))
  obtain ⟨h, hχ, hres⟩ := exists_twist e he
  refine ⟨⟨e, h, fun χ => Algebra.trace ℝ A (e χ), ?_, indicator_value e he, hχ,
    indicator_trace e he, ?_⟩⟩
  · intro χ
    apply trace_pos_of_idempotent _ (hid χ)
    intro hzero
    have hval := indicator_value e he χ χ
    rw [hzero, map_zero, ite_eq_left rfl] at hval
    exact zero_ne_one hval
  · intro y
    have hz := trace_of_res_zero ((h ^ 2 + 1 - ∑ χ, e χ) * y)
      (by rw [map_mul, hres, zero_mul])
    rw [sub_mul, add_mul, one_mul, map_sub, map_add, sub_eq_zero, Finset.sum_mul, map_sum] at hz
    exact hz.trans (Finset.sum_congr rfl fun χ _ => indicator_trace e he χ y)

end Arnold1983_4.Hermite
