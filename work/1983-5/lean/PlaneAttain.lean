module
public import PlaneFour
public import PlaneFive
public import PlaneUpper

/-! # The exact planar answer through degree five -/
@[expose] public section
namespace Arnold1983_5.Plane

theorem sharp_through_five (mode : Mode) {d : ℕ} (hd : 0 < d) (h : d ≤ 5) :
    answer mode 2 d = target d := by
  rcases show d ≤ 3 ∨ d = 4 ∨ d = 5 by omega with h3|rfl|rfl
  · exact sharp_low mode hd h3
  · exact sharp_of_witness mode (by decide) four_witness
  · exact sharp_of_witness mode (by decide) five_witness

theorem greatest_through_five (mode : Mode) {d : ℕ} (hd : 0 < d) (h : d ≤ 5) :
    IsGreatest (counts mode 2 d) (target d) := by
  rw [← sharp_through_five mode hd h]
  exact arnold_1983_5 mode (by decide) hd

end Arnold1983_5.Plane
