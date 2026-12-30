module
public import Mathlib.FieldTheory.Fixed
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Basic.Real.Basic

/-!
# Real points of a finite-dimensional polynomial algebra

The characters of the quotient are in bijection with the distinct real
zeros of the defining equations. Linear independence of characters
bounds their number by the real vector-space dimension of the quotient.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.RealZeros
open MvPolynomial
open scoped Classical QuotientGroup

variable {σ : Type*} (I : Ideal (MvPolynomial σ ℝ))

def coordinates (χ : (MvPolynomial σ ℝ ⧸ I) →ₐ[ℝ] ℝ) (i : σ) : ℝ :=
  χ (Ideal.Quotient.mk I (X i))

theorem coordinates_injective : Function.Injective (coordinates I) := by
  intro χ ψ he
  exact Ideal.Quotient.algHom_ext ℝ (MvPolynomial.algHom_ext fun i => congrFun he i)

theorem coordinates_eval (χ : (MvPolynomial σ ℝ ⧸ I) →ₐ[ℝ] ℝ) (f : MvPolynomial σ ℝ) :
    aeval (coordinates I χ) f = χ (Ideal.Quotient.mk I f) := by
  have h : aeval (coordinates I χ) = χ.comp (Ideal.Quotient.mkₐ ℝ I) :=
    MvPolynomial.algHom_ext fun i => aeval_X _ _
  rw [h]
  rfl

variable [FiniteDimensional ℝ (MvPolynomial σ ℝ ⧸ I)]

def points : Finset (σ → ℝ) :=
  Finset.univ.image (coordinates I)

theorem mem_points {x : σ → ℝ} :
    x ∈ points I ↔ ∀ f ∈ I, aeval x f = 0 := by
  constructor
  · intro hx
    obtain ⟨χ, _, rfl⟩ := Finset.mem_image.mp hx
    intro f hf
    rw [coordinates_eval, Ideal.Quotient.eq_zero_iff_mem.mpr hf, map_zero]
  · intro hx
    refine Finset.mem_image.mpr ⟨Ideal.Quotient.liftₐ I (aeval x) hx, Finset.mem_univ _, ?_⟩
    exact funext fun i => aeval_X x i

theorem points_card_le : (points I).card ≤ Module.finrank ℝ (MvPolynomial σ ℝ ⧸ I) := by
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_univ, ← Module.finrank_linearMap_self ℝ ℝ]
  exact (linearIndependent_toLinearMap _ _ _).fintype_card_le_finrank

theorem sum_points (f : (σ → ℝ) → ℤ) :
    (∑ x ∈ points I, f x) = ∑ χ, f (coordinates I χ) :=
  Finset.sum_image (coordinates_injective I).injOn

theorem mem_points_span {ι : Type*} (F : ι → MvPolynomial σ ℝ) (hI : I = Ideal.span (Set.range F))
    {x : σ → ℝ} : x ∈ points I ↔ ∀ i, aeval x (F i) = 0 := by
  rw [mem_points]
  constructor
  · intro hx i
    exact hx _ (hI.symm ▸ Ideal.subset_span (Set.mem_range_self i))
  · intro hx
    have h : I ≤ RingHom.ker (aeval x : MvPolynomial σ ℝ →ₐ[ℝ] ℝ).toRingHom := by
      rw [hI, Ideal.span_le]
      rintro _ ⟨i, rfl⟩
      exact RingHom.mem_ker.mpr (hx i)
    exact fun _ hf => RingHom.mem_ker.mp (h hf)

end Arnold1983_4.RealZeros
