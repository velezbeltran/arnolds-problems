module

public import Jets
public import JetCoordinates

/-!
# Surjectivity of the weighted jet map

In coordinates dual to the two specified directions, a quadratic, cubic
and quartic term can successively prescribe the six entries. Multiplying
by a smooth function nonzero at the evaluation point makes this system
triangular. All derivatives here are the partials of the actual product.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff

attribute [local fun_prop] smooth_pd

private theorem diff_add {x y : Plane → ℝ} (hx : ContDiff ℝ ∞ x) (hy : ContDiff ℝ ∞ y)
    (u : Plane) :
    pd u (fun q => x q + y q) = fun q => pd u x q + pd u y q :=
  funext (pd_add hx hy u)

private theorem diff_mul {x y : Plane → ℝ} (hx : ContDiff ℝ ∞ x) (hy : ContDiff ℝ ∞ y)
    (u : Plane) :
    pd u (fun q => x q * y q) = fun q => x q * pd u y q + y q * pd u x q :=
  funext (pd_mul hx hy u)

private theorem diff_const (a : ℝ) (u : Plane) : pd u (fun _ => a) = fun _ => 0 :=
  funext (pd_const a u)

private theorem diff_pow {x : Plane → ℝ} (hx : ContDiff ℝ ∞ x)
    (n : ℕ) (u : Plane) :
    pd u (fun q => x q ^ n) = fun q => n * x q ^ (n - 1) * pd u x q :=
  funext (pd_pow hx n u)

private theorem jet_weighted {x ρ : Plane → ℝ} (hx : ContDiff ℝ ∞ x)
    (hρ : ContDiff ℝ ∞ ρ) (p u w : Plane)
    (h0 : x p = 0) (hu : pd u x p = 0) (hw : pd w x p = 0) :
    jet (fun z => ρ z * x z) p u w =
      (ρ p * pd u (pd u x) p, ρ p * pd u (pd w x) p, ρ p * pd w (pd w x) p,
       ρ p * pd u (pd u (pd u x)) p + 3 * pd u ρ p * pd u (pd u x) p,
       ρ p * pd w (pd u (pd u x)) p + pd w ρ p * pd u (pd u x) p +
         2 * pd u ρ p * pd w (pd u x) p,
       ρ p * pd u (pd u (pd u (pd u x))) p + 4 * pd u ρ p * pd u (pd u (pd u x)) p +
         6 * pd u (pd u ρ) p * pd u (pd u x) p) := by
  unfold jet
  simp (disch := fun_prop) only [diff_mul, diff_add, h0, hu, hw, zero_mul, mul_zero,
    zero_add, add_zero, Prod.mk.injEq, true_and]
  split_ands <;> ring

private theorem evaluate {p u w : Plane} {x y ρ : Plane → ℝ}
    (h : DualFrame p u w x y) (hρ : ContDiff ℝ ∞ ρ) (a b c d e f : ℝ) :
    jet (fun z => ρ z * Qjet x y a b c d e f z) p u w =
      (ρ p * (2*a), ρ p * b, ρ p * (2*c),
       ρ p * (6*d) + 3 * pd u ρ p * (2*a),
       ρ p * (2*e) + pd w ρ p * (2*a) + 2 * pd u ρ p * b,
       ρ p * (24*f) + 4 * pd u ρ p * (6*d) + 6 * pd u (pd u ρ) p * (2*a)) := by
  have sx := h.sx
  have sy := h.sy
  have smooth : ContDiff ℝ ∞ (Qjet x y a b c d e f) := by unfold Qjet; fun_prop
  rw [jet_weighted smooth hρ p u w]
  all_goals
    unfold Qjet
    simp (disch := fun_prop) only [diff_mul, diff_add, diff_const, diff_pow,
      h.xp, h.yp, h.xu, h.xw, h.yu, h.yw, zero_mul, mul_zero, mul_one,
      zero_add, add_zero, Prod.mk.injEq]
    norm_num
  split_ands <;> first | left; ring | ring

/-- The multiplier may be any smooth function nonzero at p. -/
theorem jet_surjective {ρ : Plane → ℝ} (hρ : ContDiff ℝ ∞ ρ) (p u w : Plane)
    (hp : ρ p ≠ 0) (hi : u.1*w.2 - u.2*w.1 ≠ 0) :
    Function.Surjective (fun t : Coeff => jet (fun z => ρ z * P t z) p u w) := by
  obtain ⟨x,y,h⟩ := exists_dual_frame p u w hi
  rintro ⟨U,V,W,L,M,N⟩
  let a := U / (2 * ρ p)
  let b := V / ρ p
  let c := W / (2 * ρ p)
  let d := (L - 3 * pd u ρ p * (2*a)) / (6 * ρ p)
  let e := (M - pd w ρ p * (2*a) - 2 * pd u ρ p * b) / (2 * ρ p)
  let f := (N - 4 * pd u ρ p * (6*d) - 6 * pd u (pd u ρ) p * (2*a)) / (24 * ρ p)
  obtain ⟨t, ht⟩ := h.representable a b c d e f
  refine ⟨t, ?_⟩
  dsimp only
  rw [ht, evaluate h hρ]
  simp only [Prod.mk.injEq]
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · unfold a
    field_simp
  · unfold b
    field_simp
  · unfold c
    field_simp
  · unfold d
    field_simp
    ring
  · unfold e
    field_simp
    ring
  · unfold f
    field_simp
    ring

end Arnold1997_6
