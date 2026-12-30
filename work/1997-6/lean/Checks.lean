module

import Panov

/-! Axiom checks and tests of the domain, characteristic field and both counts. -/

open Arnold1997_6
open scoped ContDiff

/-- info: 'Arnold1997_6.panov_answer' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1997_6.panov_answer

/-- info: 'Arnold1997_6.panov_inequality_false' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1997_6.panov_inequality_false

/-- info: 'Arnold1997_6.dense_examples' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1997_6.dense_examples

/-- info: 'Arnold1997_6.transport_matrix' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Arnold1997_6.transport_matrix

example : (0 : Plane) ∈ frontier region ∧ (0,1) ∈ region ∧ (1,1) ∉ closure region := by
  rw [frontier_region, closure_region]
  norm_num [region, oval, closedRegion, R, v]

-- A vertical direction must also occur among the available frames.
example : SlopeFrame Y X := Or.inr ⟨0,rfl,rfl⟩

-- Check both columns of the derivative after perturbation.
example {e : ℝ} (he : 0 < e) (t : Coeff) :
    let g := exampleGraph e t
    let L := fderiv ℝ (slopeField (xx g) (xy g) (yy g)) 0
    L (X,0) = ((2,0),-4) ∧ L (0,1) = ((2,0),-3) := by
  have hg : ContDiff ℝ ∞ (exampleGraph e t) :=
    smooth_perturb (smooth_graph smooth_F he) smooth_weight t
  have hm := (transport_matrix he hg
    ((unchanged e t).mono (fun q hq => (show 0 < R q from hq).le))).1
  constructor
  · simpa [X] using hm 1 0
  · simpa [show ((0,0) : Plane) = 0 from rfl] using hm 0 1

example : ∃ f U, GenericParabolicData f ∧ OneFocusOval f U ∧
    (elliptic f U).ncard = 1 ∧ (hyperbolic f U).ncard = 0 := by
  obtain ⟨f,U,hg,h,he,hh⟩ := panov_answer
  exact ⟨f,U,hg,h,by simp [he,hh]⟩
