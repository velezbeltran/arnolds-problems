module
import Answer

/-! Axiom guards and tests at interior, exterior and degenerate points. -/

open Arnold2001_5

/-- info: 'Arnold2001_5.two_topology' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.two_topology

/-- info: 'Arnold2001_5.two_closure_edge' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.two_closure_edge

/-- info: 'Arnold2001_5.two_region' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.two_region

/-- info: 'Arnold2001_5.two_closure' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.two_closure

/-- info: 'Arnold2001_5.two_boundary' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.two_boundary

/-- info: 'Arnold2001_5.domain_counts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.domain_counts

/-- info: 'Arnold2001_5.domain_open' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.domain_open

/-- info: 'Arnold2001_5.off_discriminant' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.off_discriminant

/-- info: 'Arnold2001_5.domain_frontier_subset' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.domain_frontier_subset

/-- info: 'Arnold2001_5.infinite_loops' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.infinite_loops

/-- info: 'Arnold2001_5.not_simply_connected' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.not_simply_connected

/-- info: 'Arnold2001_5.not_contractible' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.not_contractible

/-- info: 'Arnold2001_5.marked_discriminant' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.marked_discriminant

/-- info: 'Arnold2001_5.discriminant_projection' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.discriminant_projection

/-- info: 'Arnold2001_5.discriminant_range' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.discriminant_range

/-- info: 'Arnold2001_5.discriminant_pathConnected' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.discriminant_pathConnected

/-- info: 'Arnold2001_5.discriminant_closed' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.discriminant_closed

/-- info: 'Arnold2001_5.family_astroid_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_astroid_iff

/-- info: 'Arnold2001_5.family_frontiers' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_frontiers

/-- info: 'Arnold2001_5.family_degree_two' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_degree_two

/-- info: 'Arnold2001_5.family_astroid_counts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_astroid_counts

/-- info: 'Arnold2001_5.family_four_plane' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_four_plane

/-- info: 'Arnold2001_5.family_two_cylinder' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_two_cylinder

/-- info: 'Arnold2001_5.family_closed_disk' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_closed_disk

/-- info: 'Arnold2001_5.family_boundary_circle' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.family_boundary_circle

/-- info: 'Arnold2001_5.astroid_cusp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.astroid_cusp

/-- info: 'Arnold2001_5.astroid_velocity_zero' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.astroid_velocity_zero

/-- info: 'Arnold2001_5.triple_count' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.triple_count

/-- info: 'Arnold2001_5.no_fourfold' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.no_fourfold

/-- info: 'Arnold2001_5.astroid_derivatives' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.astroid_derivatives

/-- info: 'Arnold2001_5.deriv_family' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.deriv_family

/-- info: 'Arnold2001_5.deriv_deriv_family' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.deriv_deriv_family

/-- info: 'Arnold2001_5.critical_set' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.critical_set

/-- info: 'Arnold2001_5.mem_domain_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.mem_domain_iff

/-- info: 'Arnold2001_5.D_zero_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.D_zero_bound

/-- info: 'Arnold2001_5.morse_even' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.morse_even

/-- info: 'Arnold2001_5.draw_range' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.draw_range

/-- info: 'Arnold2001_5.embedding_draw' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.embedding_draw

/-- info: 'Arnold2001_5.param_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.param_iff

/-- info: 'Arnold2001_5.factor_unique' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.factor_unique

/-- info: 'Arnold2001_5.continuous_rootProduct' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.continuous_rootProduct

/-- info: 'Arnold2001_5.spin_joined' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.spin_joined

/-- info: 'Arnold2001_5.cyclic_loop' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.cyclic_loop

/-- info: 'Arnold2001_5.all_frontiers_meet' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.all_frontiers_meet

/-- info: 'Arnold2001_5.common_frontier' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.common_frontier

/-- info: 'Arnold2001_5.common_collision' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.common_collision

/-- info: 'Arnold2001_5.collision_derivative' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.collision_derivative

/-- info: 'Arnold2001_5.collision_limit_order' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.collision_limit_order

/-- info: 'Arnold2001_5.antipode_simple' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.antipode_simple

/-- info: 'Arnold2001_5.comb_chamber' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold2001_5.comb_chamber

-- All three frontiers meet in the four-dimensional coefficient space.
example : collision 2 ∈ frontier (domain 2 2) ∩ frontier (domain 2 4) ∩ frontier (domain 2 6) :=
  ⟨⟨(common_collision 2 (by decide)).2.2 1 (by decide) (by decide),
    (common_collision 2 (by decide)).2.2 2 (by decide) (by decide)⟩,
    (common_collision 2 (by decide)).2.2 3 (by decide) (by decide)⟩

-- The unperturbed cosine is Morse even though its maxima have equal values.
example : (0 : Input 1) ∈ domain 1 4 := by
  rw [mem_domain_iff]
  have he : normalize 1 (0 : Input 1) = 0 := by
    ext i; simp [Arnold2001_5.normalize_apply]
  rw [he]
  exact zero_mem_maximal 1

-- On a cusp there are two distinct critical points but one is degenerate.
example : (![(-4:ℝ)], ![(0:ℝ)]) ∈ discriminant 1 := by
  apply (family_astroid_iff _).mpr
  exact ⟨1, by norm_num⟩

example : {w : Circle | ∃ t : ℝ, Circle.exp t = w ∧
    deriv (family (![-4], ![0])) t = 0}.ncard = 2 := by
  rw [family_astroid_counts _ 1 (by norm_num) (by norm_num)]
  simp

-- The six-point region in degree five has an essential loop.
example : ∃ p : ↥(domain 4 6), Infinite (Path.Homotopic.Quotient p p) :=
  infinite_loops (m := 3) (by decide) (by decide)

-- The first intermediate count also works when twice its frequency is the top.
example : ¬ContractibleSpace ↥(domain 3 4) :=
  not_contractible (m := 2) (by decide) (by decide)

example : Nonempty (domain 2 2 ≃ₜ Circle × (Fin 3 → ℝ)) :=
  (two_topology 2 (by decide)).1

example : ¬(domain 7 15).Nonempty := by rw [domain_counts]; omega
