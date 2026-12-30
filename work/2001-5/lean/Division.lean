module
public import Products
public import Chord
public import Fourier
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Exact division by the chord through two zeros

Inside the real trigonometric polynomials of degree at most k+1, chord
multiples of degree at most k account for all but two dimensions.
Two independent evaluations supply exactly these two conditions.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Complex
variable {k : ℕ} {c u v : Circle} {s : ℝ}

theorem dense_away (hne : u ≠ v) : Dense {z : Circle | z ≠ u ∧ z ≠ v} := by
  let : Nontrivial Circle := ⟨u,v,hne⟩
  have h (a : Circle) : Dense ({a}ᶜ : Set Circle) := by
    apply dense_compl_singleton_iff_not_open.mpr
    intro ho
    exact (isClopen_iff.mp ⟨isClosed_singleton,ho⟩).elim
      (Set.singleton_nonempty a).ne_empty (Set.singleton_ne_univ a)
  exact (h u).inter_of_isOpen_right (h v) isOpen_compl_singleton

theorem synth_injective (k : ℕ) : Function.Injective (synth k) := aux_injective

theorem synth_continuous (p : Aux k) : Continuous (synth k p) := by
  simp only [show synth k p = fun z => p.1 + wave p.2 z from rfl, wave, mode]
  fun_prop

theorem restrict_injective (hne : u ≠ v) :
    Function.Injective (fun p : Aux k => fun z : {z : Circle // z ≠ u ∧ z ≠ v} =>
      synth k p z.val) := by
  intro p q h
  apply synth_injective
  have he : Set.EqOn (synth k p) (synth k q) {z | z ≠ u ∧ z ≠ v} :=
    fun z hz => congrFun h ⟨z,hz⟩
  exact funext fun z => he.closure (synth_continuous p) (synth_continuous q)
    ((dense_away hne) z)

private theorem separates (hne : u ≠ v) : ∃ a : ℂ, mode a 1 u ≠ mode a 1 v := by
  by_contra! h
  apply hne
  apply Subtype.ext
  apply Complex.ext
  · simpa [mode] using h 1
  · simpa [mode] using h I

private def expand (k : ℕ) (c : Circle) (s : ℝ) (a : ℂ) :
    (Aux k × ℝ × ℝ) →ₗ[ℝ] (Circle → ℝ) where
  toFun p z := chord c s z * synth k p.1 z + p.2.1 + p.2.2 * mode a 1 z
  map_add' p q := by ext; simp; ring
  map_smul' r p := by ext; simp; ring

private theorem expand_zero {a : ℂ} {p : Aux k × ℝ × ℝ}
    (h : ChordData c s u v) (ha : mode a 1 u ≠ mode a 1 v)
    (hu : expand k c s a p u = 0) (hv : expand k c s a p v = 0) :
    p.2.1 = 0 ∧ p.2.2 = 0 := by
  simp only [expand,LinearMap.coe_mk,AddHom.coe_mk,
    (h.zeros u).mpr (.inl rfl), (h.zeros v).mpr (.inr rfl), zero_mul,zero_add] at hu hv
  have hz : p.2.2 = 0 := (mul_eq_zero.mp
    (show p.2.2 * (mode a 1 u - mode a 1 v) = 0 by linarith)).resolve_right (sub_ne_zero.mpr ha)
  exact ⟨by simpa [hz] using hu,hz⟩

private theorem expand_injective {a : ℂ} (k : ℕ)
    (h : ChordData c s u v) (ha : mode a 1 u ≠ mode a 1 v) :
    Function.Injective (expand k c s a) := by
  rw [← LinearMap.ker_eq_bot,LinearMap.ker_eq_bot']
  intro p hp
  obtain ⟨h1,h2⟩ := expand_zero h ha (congrFun hp u) (congrFun hp v)
  refine Prod.ext ?_ (Prod.ext h1 h2)
  apply restrict_injective h.ne
  funext z
  have he : chord c s z.val ≠ 0 := fun he =>
    ((h.zeros _).mp he).elim z.property.1 z.property.2
  have hz := congrFun hp z.val
  simp only [expand,LinearMap.coe_mk,AddHom.coe_mk,h1,h2,zero_mul,add_zero,Pi.zero_apply] at hz
  simpa using (mul_eq_zero.mp hz).resolve_left he

theorem aux_dim (k : ℕ) : Module.finrank ℝ (Aux k) = 1 + k*2 := by
  simp [Aux,Coeff,Module.finrank_prod,Module.finrank_pi_fintype,Complex.finrank_real_complex]

private theorem expand_range {a : ℂ} (k : ℕ)
    (h : ChordData c s u v) (ha : mode a 1 u ≠ mode a 1 v) :
    LinearMap.range (expand k c s a) = band (k+1) := by
  unfold band
  apply Submodule.eq_of_le_of_finrank_eq
  · rintro _ ⟨p,rfl⟩
    exact (band _).add_mem
      ((band _).add_mem (chord_synth_mem c s p.1) (const_mem p.2.1 _))
      ((band _).smul_mem p.2.2 (mode_mem a (by omega : 1 ≤ k+1)))
  · rw [LinearMap.finrank_range_of_inj (expand_injective k h ha),
      LinearMap.finrank_range_of_inj (synth_injective _),Module.finrank_prod,aux_dim,aux_dim]
    simp [Module.finrank_prod]
    omega

theorem divide_D {b : Coeff (k+1)} (h : ChordData c s u v)
    (hu : D b u = 0) (hv : D b v = 0) :
    ∃ p : Aux k, ∀ z, D b z = chord c s z * weight c p z := by
  let t := mode (-2*I*(c:ℂ)) (k+1)
  have ht : D b - chord c s * t ∈ band (k+1) := by
    change wave b + mode I (k+2) - _ ∈ _
    rw [add_sub_assoc,← neg_sub]
    exact (band _).add_mem (wave_mem _) ((band _).neg_mem (chord_top _ _ _))
  obtain ⟨a,ha⟩ := separates h.ne
  rw [← expand_range k h ha] at ht
  obtain ⟨p,hp⟩ := ht
  obtain ⟨h1,h2⟩ := expand_zero (p := p) h ha
    (by rw [hp]; simp [hu,(h.zeros u).mpr (.inl rfl)])
    (by rw [hp]; simp [hv,(h.zeros v).mpr (.inr rfl)])
  refine ⟨p.1,fun z => ?_⟩
  have he := congrFun hp z
  simp only [expand,LinearMap.coe_mk,AddHom.coe_mk,h1,h2,zero_mul,add_zero,Pi.sub_apply,
    Pi.mul_apply] at he
  change D b z = chord c s z * (synth k p.1 z + t z)
  linarith only [he]

theorem weight_unique {b : Coeff (k+1)} (h : ChordData c s u v) {p q : Aux k}
    (hp : ∀ z, D b z = chord c s z * weight c p z)
    (hq : ∀ z, D b z = chord c s z * weight c q z) : p = q := by
  apply restrict_injective h.ne
  funext z
  have he : chord c s z.val ≠ 0 := fun he =>
    ((h.zeros _).mp he).elim z.property.1 z.property.2
  exact add_right_cancel (mul_left_cancel₀ he ((hp _).symm.trans (hq _)))

end Arnold2001_5
