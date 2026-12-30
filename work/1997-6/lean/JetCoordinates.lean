module

public import Calculus

/-!
# A finite-dimensional polynomial family and adapted coordinates

The homogeneous coordinates are (1,x,y). Contracting four copies with
an arbitrary coefficient array contains every product of four affine forms.
Coefficients need not be unique.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff

abbrev Coeff := Fin 3 → Fin 3 → Fin 3 → Fin 3 → ℝ

def coord (p : Plane) (i : Fin 3) : ℝ :=
  if i = 0 then 1 else if i = 1 then p.1 else p.2

def P (t : Coeff) (p : Plane) : ℝ :=
  ∑ i, ∑ j, ∑ k, ∑ l, t i j k l * coord p i * coord p j * coord p k * coord p l

private theorem smooth_coord (i : Fin 3) :
    ContDiff ℝ ∞ (fun p : Plane => coord p i) := by
  unfold coord
  by_cases h : i = 0
  · simp [h]
    exact contDiff_const
  by_cases hi : i = 1
  · simp [hi]
    fun_prop
  simp [h,hi]
  fun_prop

theorem smooth_P : ContDiff ℝ ∞ (fun z : Coeff × Plane => P z.1 z.2) := by
  have h (i : Fin 3) : ContDiff ℝ ∞ (fun z : Coeff × Plane => coord z.2 i) :=
    (smooth_coord i).comp contDiff_snd
  unfold P
  fun_prop

theorem P_add (t s : Coeff) (p : Plane) : P (t+s) p = P t p + P s p := by
  simp only [P, Pi.add_apply, add_mul, Finset.sum_add_distrib]

theorem P_smul (a : ℝ) (t : Coeff) (p : Plane) : P (a • t) p = a * P t p := by
  simp only [P, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]

private def tensor (a b c d : Fin 3 → ℝ) : Coeff :=
  fun i j k l => d i * c j * b k * a l

private def aff (a : Fin 3 → ℝ) (p : Plane) : ℝ := ∑ i, a i * coord p i

private theorem tensor_eq (a b c d : Fin 3 → ℝ) (p : Plane) :
    P (tensor a b c d) p = aff a p * aff b p * aff c p * aff d p := by
  unfold P tensor aff
  simp only [Finset.sum_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
    Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
  ring

private theorem aff_of (a b c : ℝ) :
    ∃ t, aff t = fun p : Plane => a + b*p.1 + c*p.2 := by
  refine ⟨(fun i => if i = 0 then a else if i = 1 then b else c), ?_⟩
  funext p
  simp [aff, Fin.sum_univ_succ, coord]
  ring

/-- Six coefficients in the two adapted coordinates suffice for the jet. -/
def Qjet (x y : Plane → ℝ) (a b c d e f : ℝ) (q : Plane) : ℝ :=
  a * (x q)^2 + b * x q * y q + c * (y q)^2 +
  d * (x q)^3 + e * (x q)^2 * y q + f * (x q)^4

structure DualFrame (p u w : Plane) (x y : Plane → ℝ) : Prop where
  sx : ContDiff ℝ ∞ x
  sy : ContDiff ℝ ∞ y
  xp : x p = 0
  yp : y p = 0
  xu : pd u x = fun _ => 1
  xw : pd w x = fun _ => 0
  yu : pd u y = fun _ => 0
  yw : pd w y = fun _ => 1
  representable : ∀ a b c d e f : ℝ, ∃ t : Coeff, P t = Qjet x y a b c d e f

private theorem dual_affine (p u w : Plane) (hi : u.1*w.2-u.2*w.1 ≠ 0) :
    ∃ t, ContDiff ℝ ∞ (aff t) ∧ aff t p = 0 ∧
      pd u (aff t) = (fun _ => 1) ∧ pd w (aff t) = fun _ => 0 := by
  let r := u.1*w.2 - u.2*w.1
  let b := w.2 / r
  let c := -w.1 / r
  obtain ⟨t, ht⟩ := aff_of (-(b*p.1 + c*p.2)) b c
  refine ⟨t, ?_⟩
  rw [ht]
  refine ⟨by fun_prop, by ring, ?_, ?_⟩
  · funext q
    simp (disch := fun_prop) only [pd_add, pd_mul, pd_const, pd_fst, pd_snd, zero_add,
      mul_zero, add_zero]
    unfold b c r
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div]
    exact (div_eq_iff hi).mpr (by ring)
  · funext q
    simp (disch := fun_prop) only [pd_add, pd_mul, pd_const, pd_fst, pd_snd, zero_add,
      mul_zero, add_zero]
    unfold b c
    ring

theorem exists_dual_frame (p u w : Plane) (hi : u.1*w.2-u.2*w.1 ≠ 0) :
    ∃ x y, DualFrame p u w x y := by
  obtain ⟨x, sx, xp, xu, xw⟩ := dual_affine p u w hi
  obtain ⟨y, sy, yp, yw, yu⟩ := dual_affine p w u (by
    rw [show w.1*u.2-w.2*u.1 = -(u.1*w.2-u.2*w.1) by ring]
    exact neg_ne_zero.mpr hi)
  refine ⟨aff x, aff y, sx, sy, xp, yp, xu, xw, yu, yw, ?_⟩
  intro a b c d e f
  obtain ⟨o, ho⟩ := aff_of 1 0 0
  refine ⟨a • tensor x x o o + b • tensor x y o o + c • tensor y y o o +
    d • tensor x x x o + e • tensor x x y o + f • tensor x x x x, ?_⟩
  funext q
  simp only [P_add, P_smul, tensor_eq, ho, Qjet]
  ring

end Arnold1997_6
