module
public import PlaneOddThreeCount
public import PlaneHeightOddThree

/-! # Real stationary points below the angular cells in degrees 4r+3 -/
@[expose] public section
namespace Arnold1983_5.Plane.OddFan3

theorem seeds {d : ℕ} (hd : 7 ≤ d) (he : d % 4 = 3) {a b : ℝ}
    (ha : 0 < a) (hb : 0 < b) :
    ∃ H, Seeds (S d) H (color d a b) True ((d-1)*(d-3)/2-3) ∧
      Seeds (S d) H (color d a b) False ((d-1)*(d-3)-5) :=
  seeds_of hd he ha hb (all_exposed hd he)

end Arnold1983_5.Plane.OddFan3
