module
public import PlaneTileCount
public import PlaneHeight

/-! # Real local models in every even degree at least four -/

@[expose] public section
namespace Arnold1983_5.Plane

theorem even_seeds {d : ℕ} (hd : 4 ≤ d) (he : d % 2 = 0) :
    ∃ S H c, (∀ a ∈ S, 0 ≤ a.1 ∧ 0 ≤ a.2 ∧ a.1 + a.2 ≤ (d:ℤ)) ∧
      Seeds S H c True (target d) ∧ Seeds S H c False ((d-1)^2) :=
  Tiles.even_seeds_of hd he (Heights.all_exposed hd he)

end Arnold1983_5.Plane
