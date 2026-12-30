module
import Answer

/-! Check axiom dependencies, concrete tuples and the probability statement. -/

open Arnold1999_9 Filter Topology

/-- info: 'Arnold1999_9.arnold_refutation' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.arnold_refutation

/-- info: 'Arnold1999_9.jordan_refutation' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.jordan_refutation

/-- info: 'Arnold1999_9.no_concentration' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.no_concentration

/-- info: 'Arnold1999_9.deterministic_gap' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.deterministic_gap

/-- info: 'Arnold1999_9.uniform_gap' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.uniform_gap

/-- info: 'Arnold1999_9.finite_gap' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.finite_gap

/-- info: 'Arnold1999_9.fraction_upper' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.fraction_upper

/-- info: 'Arnold1999_9.pair_fraction' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.pair_fraction

/-- info: 'Arnold1999_9.triple_extrema' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.triple_extrema

/-- info: 'Arnold1999_9.comparable_triples' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.comparable_triples

/-- info: 'Arnold1999_9.triple_probability' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.triple_probability

/-- info: 'Arnold1999_9.triple_finite' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.triple_finite

/-- info: 'Arnold1999_9.Triple.family_limit' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.Triple.family_limit

/-- info: 'Arnold1999_9.Triple.family_estimate' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.Triple.family_estimate

/-- info: 'Arnold1999_9.Triple.upper_fraction' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.Triple.upper_fraction

/-- info: 'Arnold1999_9.Triple.count_formula' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.Triple.count_formula

/-- info: 'Arnold1999_9.Triple.K_formula' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.Triple.K_formula

/-- info: 'Arnold1999_9.tupleConductor_iff_isLeast' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.tupleConductor_iff_isLeast

/-- info: 'Arnold1999_9.conductor_eq_zero_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.conductor_eq_zero_iff

/-- info: 'Arnold1999_9.valid_conductor' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.valid_conductor

/-- info: 'Arnold1999_9.sample_nonempty' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.sample_nonempty

/-- info: 'Arnold1999_9.sample_growth' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.sample_growth

/-- info: 'Arnold1999_9.mem_sample' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.mem_sample

/-- info: 'Arnold1999_9.grid_density' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.grid_density

/-- info: 'Arnold1999_9.fiber_identity' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.fiber_identity

/-- info: 'Arnold1999_9.Cell.hole' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.Cell.hole

/-- info: 'Arnold1999_9.conductor_data' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1999_9.conductor_data

-- The finite lower endpoint estimate needs its error term.
example : conductor ![5,8,9] = 13 :=
  (Triple.family_conductor (m := 1) (by decide)).conductor_eq

example : fraction ![5,8,9] = 5/13 := by
  change fraction (Triple.family 1) = _
  rw [Triple.family_fraction (by decide)]
  have h := Triple.count_formula (m := 1) (by decide)
  have he : represented (Triple.q 1) (Triple.a 1) (Triple.K 1) = 5 := by omega
  rw [he]
  norm_num [Triple.K]

-- Repetitions preserve the two-generator equality.
example : fraction ![10,11,10] = 1/2 := Triple.upper_fraction (m := 10) (by decide)

-- A generator one anywhere in a valid tuple forces exclusion.
example : ¬Admissible ![101,1,213] := by
  rintro ⟨hv,hk⟩
  exact hk.ne' ((conductor_eq_zero_iff hv).mpr ⟨1,rfl⟩)

-- Both the probability bound and its negation of the prediction work
-- beyond the special case of three generators.
example {D : Set (Fin 4 → ℝ)} (h : Region D) :
    ¬ (∀ ε : ℝ, 0 < ε → Tendsto (fun R => probability (sample D R)
      (fun b => |fraction b - 1/4| ≤ ε)) atTop (𝓝 1)) := by
  simpa using no_concentration (n := 4) (by decide) h
