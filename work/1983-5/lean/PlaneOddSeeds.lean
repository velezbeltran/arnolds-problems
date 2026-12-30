module
public import PlaneOddCount
public import PlaneHeightOdd

/-! # Real stationary points of the lower triangle in degrees 4r+1 -/
@[expose] public section
namespace Arnold1983_5.Plane.OddFan

theorem seeds {d : ℕ} (hd : 5 ≤ d) (he : d % 4 = 1) {a b : ℝ}
    (ha : 0 < a) (hb : 0 < b) :
    ∃ H, Seeds (S d) H (color d a b) True ((d-1)*(d-3)/2) ∧
      Seeds (S d) H (color d a b) False ((d-1)*(d-3)) :=
  seeds_of hd he ha hb (all_exposed hd he)

end Arnold1983_5.Plane.OddFan
