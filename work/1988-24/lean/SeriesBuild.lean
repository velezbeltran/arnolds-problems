module

public import SeriesCoordinates
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Constructing coordinate polynomials

For any chosen real basis, polynomial functions are represented by
multivariate polynomials in the corresponding linear coordinates.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

open MvPolynomial

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]
    {f : V → ℝ}

/-- Use the coordinates of any given finite real basis. -/
theorem IsPoly.basis_coordinates {σ : Type*} [Fintype σ] (hf : IsPoly f)
    (b : Module.Basis σ ℝ V) :
    ∃ P : MvPolynomial σ ℝ, ∀ x, eval (fun i => b.repr x i) P = f x := by
  induction hf with
  | const a => exact ⟨C a, fun _ => eval_C a⟩
  | linear L =>
    refine ⟨∑ i, X i * C (L (b i)), fun x => ?_⟩
    have h := congrArg L (b.sum_repr x)
    simpa only [map_sum, map_mul, eval_X, eval_C, map_smul, smul_eq_mul] using h
  | add _ _ ih ig =>
    obtain ⟨P,hP⟩ := ih
    obtain ⟨Q,hQ⟩ := ig
    exact ⟨P+Q, fun x => by rw [map_add, hP, hQ]⟩
  | mul _ _ ih ig =>
    obtain ⟨P,hP⟩ := ih
    obtain ⟨Q,hQ⟩ := ig
    exact ⟨P*Q, fun x => by rw [map_mul, hP, hQ]⟩

variable [FiniteDimensional ℝ V]

/-- A representation on the standard finite index type of the appropriate
cardinality. The linear forms are the coordinate projections of a basis. -/
theorem IsPoly.fin_coordinates (hf : IsPoly f) :
    ∃ P : MvPolynomial (Fin (Module.finrank ℝ V)) ℝ,
      ∀ x, eval (fun i => (Module.finBasis ℝ V).repr x i) P = f x :=
  hf.basis_coordinates (Module.finBasis ℝ V)

variable [IsTopologicalAddGroup V] [ContinuousSMul ℝ V] [T2Space V]

theorem IsPoly.coordinates (hf : IsPoly f) :
    ∃ (σ : Type) (_ : Fintype σ) (L : σ → V →L[ℝ] ℝ) (P : MvPolynomial σ ℝ),
      ∀ x, eval (fun i => L i x) P = f x := by
  obtain ⟨P,hP⟩ := hf.fin_coordinates
  exact ⟨Fin (Module.finrank ℝ V), inferInstance,
    fun i => ((Module.finBasis ℝ V).coord i).toContinuousLinearMap, P, hP⟩

end Arnold1988_24
