module
public import Astroid
public import OpenChamber

/-!
# The two chambers for a fixed second harmonic

The astroid chart sends the disk and the exterior onto connected families
of simple spectra. One direct count in each determines the two chambers.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Complex

def north : Circle := ⟨I, mem_sphere_zero_iff_norm.mpr norm_I⟩

@[simp] theorem coe_north : (north : ℂ) = I := rfl

theorem unit_circle_eq (z : Circle) : (z:ℂ).re^2 + (z:ℂ).im^2 = 1 := by
  rw [sq,sq,← normSq_apply,z.normSq_coe]

theorem real_axis (z : Circle) : (z:ℂ).im = 0 ↔ z = 1 ∨ z = -1 := by
  constructor
  · intro h
    have he := unit_circle_eq z
    rw [h,zero_pow (by decide),add_zero] at he
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (he.trans (one_pow 2).symm) with hp | hp
    · exact .inl (Circle.ext (Complex.ext (by simpa using hp) (by simpa using h)))
    · exact .inr (Circle.ext (Complex.ext (by simpa using hp) (by simpa using h)))
  · rintro (rfl | rfl) <;> simp

theorem imag_axis (z : Circle) : (z:ℂ).re = 0 ↔ z = north ∨ z = -north := by
  constructor
  · intro h
    have he := unit_circle_eq z
    rw [h,zero_pow (by decide),zero_add] at he
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (he.trans (one_pow 2).symm) with hp | hp
    · exact .inl (Circle.ext (Complex.ext (by simpa using h) (by simpa using hp)))
    · exact .inr (Circle.ext (Complex.ext (by simpa using h) (by simpa using hp)))
  · rintro (rfl | rfl) <;> simp

theorem axis_count : {z : Circle | (z:ℂ).re = 0 ∨ (z:ℂ).im = 0}.ncard = 4 := by
  have hr : (1:Circle) ≠ -1 := (Circle.neg_ne_self _).symm
  have hi : north ≠ -north := (Circle.neg_ne_self _).symm
  have h1 : (1:Circle) ≠ north ∧ (1:Circle) ≠ -north := by
    rw [← not_or, ← imag_axis]
    simp
  have h2 : (-1:Circle) ≠ north ∧ (-1:Circle) ≠ -north := by
    rw [← not_or, ← imag_axis]
    simp
  apply Set.ncard_eq_four.mpr
  refine ⟨1,-1,north,-north,hr,h1.1,h1.2,h2.1,h2.2,hi,?_⟩
  ext z
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, imag_axis,real_axis]
  tauto

private theorem inner_example : astroidChart 0 ∈ chamber 1 4 := by
  refine ⟨?_,astroid_simple (by simp)⟩
  rw [← axis_count]
  apply congrArg Set.ncard
  ext z
  simp [D_two]

private theorem outer_example : astroidChart 2 ∈ chamber 1 2 := by
  refine ⟨?_,astroid_simple (by norm_num)⟩
  apply Set.ncard_eq_two.mpr
  refine ⟨1,-1,(Circle.neg_ne_self _).symm,?_⟩
  ext z
  rw [Set.mem_ofPred_eq, D_two, Set.mem_insert_iff, Set.mem_singleton_iff, ← real_axis]
  have hlt : (z:ℂ).re < 8 := by nlinarith [unit_circle_eq z, sq_nonneg (z:ℂ).im]
  rw [astroidChart_re,astroidChart_im, show ((2:ℂ).im) = 0 by norm_num,
    show ((2:ℂ).re) = 2 by norm_num]
  rw [show 2*(0:ℝ)^3*(z:ℂ).re - -2*2^3*(z:ℂ).im - 2*(z:ℂ).re*(z:ℂ).im =
    (16-2*(z:ℂ).re)*(z:ℂ).im by ring, mul_eq_zero]
  exact or_iff_right (by linarith)

private theorem preconnected_model {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {S : Set (Coeff 1)} (h : S ≃ₜ X) : IsPreconnected S := by
  have he : Set.range (fun x => (h.symm x).val) = S := by
    ext a
    constructor
    · rintro ⟨x,rfl⟩
      exact (h.symm x).property
    · intro ha
      exact ⟨h ⟨a,ha⟩,by simp⟩
  exact he ▸ isPreconnected_range (continuous_subtypeVal.comp h.symm.continuous)

theorem isPreconnected_inside : IsPreconnected {a : Coeff 1 | gauge a < 1} :=
  preconnected_model astroidInterior

theorem isPreconnected_outside : IsPreconnected {a : Coeff 1 | 1 < gauge a} :=
  preconnected_model astroidExterior

theorem inside_four : {a : Coeff 1 | gauge a < 1} ⊆ chamber 1 4 :=
  subset_chamber_of_preconnected isPreconnected_inside
    (fun _ hb => astroid_simple (ne_of_lt hb)) (by simp) inner_example

theorem outside_two : {a : Coeff 1 | 1 < gauge a} ⊆ chamber 1 2 :=
  subset_chamber_of_preconnected isPreconnected_outside
    (fun _ hb => astroid_simple (ne_of_gt hb)) (by norm_num) outer_example

theorem degree_two (a : Coeff 1) (r : ℕ) :
    a ∈ chamber 1 r ↔ (gauge a < 1 ∧ r = 4) ∨ (1 < gauge a ∧ r = 2) := by
  constructor
  · intro ha
    rcases lt_trichotomy (gauge a) 1 with h | h | h
    · exact .inl ⟨h,ha.1.symm.trans (inside_four (a:=a) h).1⟩
    · obtain ⟨z,hz,he⟩ := (astroid_iff a).mpr h
      exact (ha.2 z hz he).elim
    · exact .inr ⟨h,ha.1.symm.trans (outside_two (a:=a) h).1⟩
  · rintro (⟨h,rfl⟩ | ⟨h,rfl⟩)
    · exact inside_four h
    · exact outside_two h

theorem four_eq_inside : chamber 1 4 = {a : Coeff 1 | gauge a < 1} := by
  ext a
  simp [degree_two]

theorem two_eq_outside : chamber 1 2 = {a : Coeff 1 | 1 < gauge a} := by
  ext a
  simp [degree_two]

theorem degree_two_frontier :
    frontier (chamber 1 4) = {a : Coeff 1 | ∃ z, D a z = 0 ∧ slope (D a) z = 0} ∧
    frontier (chamber 1 2) = frontier (chamber 1 4) := by
  simp only [four_eq_inside, two_eq_outside, frontier_inside, frontier_outside, astroid_iff, and_self]

def four_plane : chamber 1 4 ≃ₜ ℂ :=
  (Homeomorph.setCongr four_eq_inside).trans astroidInterior

def two_cylinder : chamber 1 2 ≃ₜ Circle × ℝ :=
  (Homeomorph.setCongr two_eq_outside).trans astroidExterior

def four_closed_disk : closure (chamber 1 4) ≃ₜ Metric.closedBall (0:ℂ) 1 :=
  (Homeomorph.setCongr (show closure (chamber 1 4) = {a : Coeff 1 | gauge a ≤ 1}
    by rw [four_eq_inside,closure_inside])).trans astroidClosed

def four_boundary_circle : frontier (chamber 1 4) ≃ₜ Circle :=
  (Homeomorph.setCongr (show frontier (chamber 1 4) = {a : Coeff 1 | gauge a = 1}
    by rw [four_eq_inside,frontier_inside])).trans astroidBoundary

end Arnold2001_5
