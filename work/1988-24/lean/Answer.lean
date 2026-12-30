module

public import Gram
public import QuaternionForm

/-!
# Arnold's problem 1988-24, page 67

Two, three and five real squares suffice precisely in size two,
among sizes at least two. The lower bounds in size at least three
are three, five and nine. The same conclusions hold for formal
and convergent power series at the zero matrix.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Quaternion
open scoped Matrix.Norms.Elementwise

/-- At size two the first count is sharp. The second is a lower bound
for every larger size. In either size range all three versions agree. -/
structure SquareCounts (F : Type) [NormedDivisionRing F] [NormedAlgebra ℝ F]
    [StarRing F] [SpectralField F] [FiniteDimensional ℝ F] (r s : ℕ) : Prop where
  two : PolynomialSOS (target F 2) r
  minimum : ∀ m, Attainable F 2 m → r ≤ m
  lower : ∀ n, 3 ≤ n → ∀ m, Attainable F n m → s ≤ m
  formal : ∀ n m, FormalSOS (target F n) (n.choose 2) m ↔ PolynomialSOS (target F n) m
  analytic : ∀ n m, AnalyticSOS (target F n) m ↔ PolynomialSOS (target F n) m
  coordinates : ∀ n m {σ : Type} [Fintype σ] (b : Module.Basis σ ℝ (hermitianSpace F n)),
    (∃ s : Fin m → MvPowerSeries σ ℝ, ∑ i, s i ^ 2 = (discPolynomial b : MvPowerSeries σ ℝ)) ↔
      PolynomialSOS (target F n) m

theorem counts {F : Type} [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F]
    [SpectralField F] [FiniteDimensional ℝ F] {d : ℕ} (hd : Module.finrank ℝ F = d)
    (hu : PolynomialSOS (HasDisc (F := F) (ι := Fin 2)) (d + 1)) :
    SquareCounts F (d + 1) (2*d + 1) := by
  subst d
  refine ⟨?_,fun _ h => small_lower h,fun _ hn _ h => large_lower hn h,
    fun n m => (same_lengths F n m).1, fun n m => (same_lengths F n m).2,
    fun _ m _ _ b => independent_coordinates b m⟩
  rw [target_eq]
  exact hu

theorem discriminant_counts : SquareCounts ℝ 2 3 ∧ SquareCounts ℂ 3 5 ∧ SquareCounts ℍ 5 9 :=
  ⟨counts (Module.finrank_self ℝ) two_real_upper,
    counts Complex.finrank_real_complex two_complex_upper,
    counts Quaternion.finrank_eq_four two_quaternion_upper⟩

theorem SquareCounts.proposed {F : Type} [NormedDivisionRing F] [NormedAlgebra ℝ F]
    [StarRing F] [SpectralField F] [FiniteDimensional ℝ F] {r s : ℕ}
    (h : SquareCounts F r s) (hrs : r < s) {n : ℕ} (hn : 2 ≤ n) :
    Attainable F n r ↔ n = 2 := by
  constructor
  · intro ha
    by_contra hne
    exact hrs.not_ge (h.lower n (by omega) r ha)
  · rintro rfl
    exact Or.inl h.two

/-- The codimension counts in Arnold's question and its quaternionic
analogue. Each equivalence is separate, for all sizes n ≥ 2. -/
theorem arnold_answer (n : ℕ) (hn : 2 ≤ n) :
    (Attainable ℝ n 2 ↔ n = 2) ∧
    (Attainable ℂ n 3 ↔ n = 2) ∧
    (Attainable ℍ n 5 ↔ n = 2) := by
  obtain ⟨r,c,q⟩ := discriminant_counts
  exact ⟨r.proposed (by decide) hn, c.proposed (by decide) hn, q.proposed (by decide) hn⟩

end Arnold1988_24
