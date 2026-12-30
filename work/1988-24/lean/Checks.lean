module

import Answer

/-! Axiom guards, spectral test cases and direct consequences of the counts. -/

open Arnold1988_24 Matrix Quaternion
open scoped Matrix.Norms.Elementwise

/-- info: 'Arnold1988_24.arnold_answer' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1988_24.arnold_answer

/-- info: 'Arnold1988_24.discriminant_counts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1988_24.discriminant_counts

/-- info: 'Arnold1988_24.odd_even_obstruction' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1988_24.odd_even_obstruction

/-- info: 'Arnold1988_24.independent_coordinates' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1988_24.independent_coordinates

/-- info: 'Arnold1988_24.quaternion_form_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1988_24.quaternion_form_iff

-- Multiplicities count quaternionic lines. The first matrix has
-- three distinct eigenvalues and the second has a double zero.
example : eigenDisc (fullArrow (1 : ℍ) 1 1 (0 : Fin 0 → ℝ)) = 36 := by
  rw [eigenDisc_eq (fullArrow_hermitian ..) (fullArrow_spectral ..),
    disc_arrowValues (by positivity)]
  norm_num [disc]

example : eigenDisc (fullArrow (0 : ℍ) 0 1 (0 : Fin 0 → ℝ)) = 0 := by
  rw [eigenDisc_eq (fullArrow_hermitian ..) (fullArrow_spectral ..),
    disc_arrowValues (by positivity)]
  norm_num

example : ¬PolynomialSOS (target ℝ 3) 2 :=
  fun h => (by decide : (3 : ℕ) ≠ 2) ((arnold_answer 3 (by decide)).1.mp (.inl h))

example : ¬AnalyticSOS (target ℂ 4) 3 :=
  fun h => (by decide : (4 : ℕ) ≠ 2) ((arnold_answer 4 (by decide)).2.1.mp (.inr (.inr h)))

example {σ : Type} [Fintype σ] (b : Module.Basis σ ℝ (hermitianSpace ℍ 3)) :
    ¬ ∃ s : Fin 8 → MvPowerSeries σ ℝ,
      ∑ i, s i ^ 2 = (discPolynomial b : MvPowerSeries σ ℝ) := by
  intro h
  have := discriminant_counts.2.2.lower 3 (by decide) 8
    (.inl ((independent_coordinates b 8).mp h))
  omega

example : FormalSOS (target ℍ 2) 1 5 :=
  (discriminant_counts.2.2.formal 2 5).mpr discriminant_counts.2.2.two
