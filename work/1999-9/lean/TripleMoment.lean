module

public import Model
public import Mathlib.Algebra.BigOperators.Intervals

/-!
# The sharp moment inequality for a planar L-shape

The scaled central box has sides x and y. Its right and top extensions
have widths z and w. V is the area, T twice the integral of total cost,
and R bounds total cost everywhere. All identities can be checked over
the natural numbers after clearing denominators.
-/

@[expose] public section
namespace Arnold1999_9

private theorem area_bound (x y w : ℕ) :
    9*x*y*w ≤ (x*y + w*y + x*w)*(x+y+w) := by
  linarith only [Nat.mul_le_mul_left w (two_mul_le_add_sq x y),
    Nat.mul_le_mul_left x (two_mul_le_add_sq y w),
    Nat.mul_le_mul_left y (two_mul_le_add_sq w x)]

private theorem wide_bound {x y z w V T R : ℕ} (hw : w ≤ z)
    (hv : V = x*y+z*y+x*w)
    (ht : T + x*y*(x+y) = (x+z)*y*(x+z+y) + x*(y+w)*(x+y+w))
    (hr : x+z+y ≤ R) :
    9*T ≤ 10*V*R := by
  have h1 : T ≤ V*R + x*y*w := by
    linarith only [ht, Nat.mul_le_mul_left (x*w) hw, Nat.mul_le_mul_left V hr,
      congrArg (fun t : ℕ => t*(x+z+y)) hv]
  have h2 : 9*x*y*w ≤ V*R := by
    refine (area_bound x y w).trans (Nat.mul_le_mul ?_ ?_)
    · rw [hv]
      exact Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_le_mul_right y hw) _) _
    · omega
  linarith only [h1,h2]

theorem moment_bound {x y z w V T R : ℕ}
    (hv : V = x*y+z*y+x*w)
    (ht : T + x*y*(x+y) = (x+z)*y*(x+z+y) + x*(y+w)*(x+y+w))
    (hr : x+z+y ≤ R) (hu : x+y+w ≤ R) :
    9*T ≤ 10*V*R := by
  rcases le_total w z with h|h
  · exact wide_bound h hv ht hr
  · apply wide_bound (x := y) (y := x) h
    · linarith only [hv]
    · linarith only [ht]
    · omega

end Arnold1999_9
