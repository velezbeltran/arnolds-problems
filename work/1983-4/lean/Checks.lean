module
import Certificate

/-! Verify the allowed axioms for the full result and the main intermediate claims. -/

/-- info: 'Arnold1983_4.arnold_1983_4' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.arnold_1983_4

/-- info: 'Arnold1983_4.upper_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.upper_bound

/-- info: 'Arnold1983_4.attained' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.attained

/-- info: 'Arnold1983_4.painted_finite' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.painted_finite

/-- info: 'Arnold1983_4.checkerboard_unique' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.checkerboard_unique

/-- info: 'Arnold1983_4.remove_concurrences' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.remove_concurrences

/-- info: 'Arnold1983_4.signed_score' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.signed_score

/-- info: 'Arnold1983_4.Stationary.sample_exists' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.Stationary.sample_exists

/-- info: 'Arnold1983_4.Stationary.samples_card_le' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.Stationary.samples_card_le

/-- info: 'Arnold1983_4.Stationary.tables_matrix' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.Stationary.tables_matrix

/-- info: 'Arnold1983_4.Stationary.greatest_from_tables' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.Stationary.greatest_from_tables

/-- info: 'Arnold1983_4.Reduction.integerMatrix_apply' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.Reduction.integerMatrix_apply

/-- info: 'Arnold1983_4.Hermite.variations_traceMatrix' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.Hermite.variations_traceMatrix

/-- info: 'Arnold1983_4.momentAnswer_isGreatest' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.momentAnswer_isGreatest

/-- info: 'Arnold1983_4.powerSum_eq' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.powerSum_eq

/-- info: 'Arnold1983_4.powerSum_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.powerSum_nonneg

/-- info: 'Arnold1983_4.integer_root' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.integer_root

/-- info: 'Arnold1983_4.arnold_integer_root' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1983_4.arnold_integer_root

open Arnold1983_4

example : momentDegree 36 = 29821 := by decide +kernel
example : momentPower 2 = 130 := by decide +kernel
example : momentPower 1 = 16 := by decide +kernel
