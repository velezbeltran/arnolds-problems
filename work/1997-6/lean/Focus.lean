module

public import Model
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# The characteristic field at the special point

Use the slope chart with coordinates ((x,y),m). The lifted surface is Q=0.
The characteristic field lies in the kernel of both dQ and dy-m dx.
At the special point its value is zero, so the restriction of its ambient
derivative to the tangent plane gives its intrinsic linearization.
-/

@[expose] public section

noncomputable section
namespace Arnold1997_6

open scoped ContDiff

abbrev SlopeSpace := Plane × ℝ

/-- The quadratic form on the vector (1,m), for Hessian entries a,b,c. -/
def slopeQ (a b c : Plane → ℝ) (z : SlopeSpace) :=
  a z.1 + 2 * z.2 * b z.1 + z.2^2 * c z.1

def slopeField (a b c : Plane → ℝ) (z : SlopeSpace) : SlopeSpace :=
  let d := fderiv ℝ (slopeQ a b c) z
  ((d (0,1), z.2 * d (0,1)), -d (X,0) - z.2 * d (Y,0))

/-- The projection of V is tangent to the direction chosen by the slope. -/
theorem slope_contact (a b c : Plane → ℝ) (z : SlopeSpace) :
    (slopeField a b c z).1.2 - z.2 * (slopeField a b c z).1.1 = 0 :=
  sub_self _

/-- V is tangent to the level sets of Q. -/
theorem slope_tangent (a b c : Plane → ℝ) (z : SlopeSpace) :
    fderiv ℝ (slopeQ a b c) z (slopeField a b c z) = 0 := by
  let d := fderiv ℝ (slopeQ a b c) z
  have hv : slopeField a b c z = d (0,1) • ((X,0) : SlopeSpace) +
      (z.2 * d (0,1)) • ((Y,0) : SlopeSpace) +
      (-d (X,0) - z.2 * d (Y,0)) • ((0,1) : SlopeSpace) := by
    simp [slopeField, d, X, Y, Prod.smul_mk, Prod.mk_add_mk]
  change d (slopeField a b c z) = 0
  rw [hv, map_add, map_add, map_smul, map_smul, map_smul]
  simp only [smul_eq_mul]
  ring

private theorem smooth_part (w : Plane) {a : Plane → ℝ} (ha : ContDiff ℝ ∞ a) :
    ContDiff ℝ ∞ (pd w a) :=
  (ha.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

private theorem d_base {a : Plane → ℝ} (ha : ContDiff ℝ ∞ a) (z : SlopeSpace) :
    HasFDerivAt (fun t : SlopeSpace => a t.1)
      ((fderiv ℝ a z.1).comp (ContinuousLinearMap.fst ℝ Plane ℝ)) z :=
  ((ha.differentiable (by simp) _).hasFDerivAt).comp z hasFDerivAt_fst

theorem d_slopeQ {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a) (hb : ContDiff ℝ ∞ b)
    (hc : ContDiff ℝ ∞ c) (z w : SlopeSpace) :
    fderiv ℝ (slopeQ a b c) z w =
      slopeQ (pd w.1 a) (pd w.1 b) (pd w.1 c) z +
        (2 * b z.1 + 2 * z.2 * c z.1) * w.2 := by
  have hm : HasFDerivAt Prod.snd (ContinuousLinearMap.snd ℝ Plane ℝ) z := hasFDerivAt_snd
  have hs := ((d_base ha z).fun_add
    (((hasFDerivAt_const (𝕜 := ℝ) (2 : ℝ) z).fun_mul hm).fun_mul (d_base hb z))).fun_add
      ((hm.fun_mul hm).fun_mul (d_base hc z))
  unfold slopeQ
  simp only [sq]
  rw [hs.fderiv]
  simp [pd]
  ring

theorem smooth_slopeQ {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a)
    (hb : ContDiff ℝ ∞ b) (hc : ContDiff ℝ ∞ c) :
    ContDiff ℝ ∞ (slopeQ a b c) := by
  unfold slopeQ
  fun_prop

theorem smooth_slopeField {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a)
    (hb : ContDiff ℝ ∞ b) (hc : ContDiff ℝ ∞ c) :
    ContDiff ℝ ∞ (slopeField a b c) := by
  have h (u : SlopeSpace) : ContDiff ℝ ∞ (fun z => fderiv ℝ (slopeQ a b c) z u) :=
    ((smooth_slopeQ ha hb hc).fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const
  exact ((h (0,1)).prodMk (contDiff_snd.mul (h (0,1)))).prodMk
    ((h (X,0)).neg.sub (contDiff_snd.mul (h (Y,0))))

private theorem slopeField_eq {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a)
    (hb : ContDiff ℝ ∞ b) (hc : ContDiff ℝ ∞ c) :
    slopeField a b c = fun z =>
      ((2 * b z.1 + 2 * z.2 * c z.1, z.2 * (2 * b z.1 + 2 * z.2 * c z.1)),
       -slopeQ (pd X a) (pd X b) (pd X c) z - z.2 * slopeQ (pd Y a) (pd Y b) (pd Y c) z) := by
  funext z
  simp [slopeField, d_slopeQ ha hb hc, slopeQ, pd]

theorem d_slopeField_zero {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a)
    (hb : ContDiff ℝ ∞ b) (hc : ContDiff ℝ ∞ c)
    (hb0 : b 0 = 0)
    (w : SlopeSpace) :
    fderiv ℝ (slopeField a b c) 0 w =
      ((2 * pd w.1 b 0 + 2 * c 0 * w.2, 0),
       -pd w.1 (pd X a) 0 - (2 * pd X b 0 + pd Y a 0) * w.2) := by
  have hm : HasFDerivAt Prod.snd (ContinuousLinearMap.snd ℝ Plane ℝ) 0 := hasFDerivAt_snd
  have h2 := hasFDerivAt_const (𝕜 := ℝ) (2 : ℝ) (0 : SlopeSpace)
  have hs := (h2.fun_mul (d_base hb 0)).fun_add ((h2.fun_mul hm).fun_mul (d_base hc 0))
  have hd (u : Plane) := ((smooth_slopeQ (smooth_part u ha) (smooth_part u hb)
    (smooth_part u hc)).differentiable (by simp) 0).hasFDerivAt
  have hv := (hs.prodMk (hm.fun_mul hs)).prodMk
    ((hd X).fun_neg.fun_sub (hm.fun_mul (hd Y)))
  rw [slopeField_eq ha hb hc, hv.fderiv]
  simp [hb0, d_slopeQ (smooth_part X ha) (smooth_part X hb) (smooth_part X hc),
    slopeQ]
  unfold pd
  constructor <;> ring

theorem d_slopeQ_zero {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a)
    (hb : ContDiff ℝ ∞ b) (hc : ContDiff ℝ ∞ c)
    (hb0 : b 0 = 0) (hax : pd X a 0 = 0) (hay : pd Y a 0 = 1)
    (w : SlopeSpace) : fderiv ℝ (slopeQ a b c) 0 w = w.1.2 := by
  rw [d_slopeQ ha hb hc]
  simp [slopeQ, hb0]
  have hw : w.1 = w.1.1 • X + w.1.2 • Y := by simp [X,Y,Prod.smul_mk,Prod.mk_add_mk]
  unfold pd at hax hay ⊢
  conv_lhs => rw [hw, map_add, map_smul, map_smul]
  simp [hax, hay]

/-- The derivative acts on the tangent plane y'=0. Its matrix in the
coordinates (x,m) has rows (2,2) and (-4,-3). -/
theorem slope_linearization {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a)
    (hb : ContDiff ℝ ∞ b) (hc : ContDiff ℝ ∞ c) (hb0 : b 0 = 0) (hc0 : c 0 = 1)
    (hay : pd Y a 0 = 1) (hbx : pd X b 0 = 1) (haxx : pd X (pd X a) 0 = 4)
    (x m : ℝ) :
    fderiv ℝ (slopeField a b c) 0 ((x,0),m) = ((2*x + 2*m,0), -4*x - 3*m) := by
  rw [d_slopeField_zero ha hb hc hb0, hc0, hay, hbx]
  have hw : (x, (0:ℝ)) = x • X := by simp [X, Prod.smul_mk]
  have part (g : Plane → ℝ) : pd (x,0) g 0 = x * pd X g 0 := by rw [hw]; exact map_smul _ _ _
  simp [part, hbx, haxx]
  ring

/-- Trace of the restriction to the coordinates (x,m) when y'=0. -/
def focusTrace (a b c : Plane → ℝ) : ℝ :=
  let L := fderiv ℝ (slopeField a b c) 0
  (L (X,0)).1.1 + (L (0,1)).2

/-- Determinant of the same two-dimensional linearization. -/
def focusDet (a b c : Plane → ℝ) : ℝ :=
  let L := fderiv ℝ (slopeField a b c) 0
  (L (X,0)).1.1 * (L (0,1)).2 - (L (0,1)).1.1 * (L (X,0)).2

/-- A nondegenerate focus in coordinates with horizontal kernel. The
tangent plane of Q=0 is y'=0. The field vanishes there at the origin,
and its derivative preserves that plane. Nonzero trace and negative
characteristic discriminant give nonreal eigenvalues off the imaginary
axis. Positive determinant gives the elliptic sign. -/
def IsFocusAtOrigin (a b c : Plane → ℝ) : Prop :=
  ContDiff ℝ ∞ (slopeQ a b c) ∧ ContDiff ℝ ∞ (slopeField a b c) ∧
  slopeQ a b c 0 = 0 ∧ fderiv ℝ (slopeQ a b c) 0 (Y,0) ≠ 0 ∧
  (∀ w, fderiv ℝ (slopeQ a b c) 0 w = 0 ↔ w.1.2 = 0) ∧
  slopeField a b c 0 = 0 ∧
  (∀ x m, (fderiv ℝ (slopeField a b c) 0 ((x,0),m)).1.2 = 0) ∧
  focusTrace a b c ≠ 0 ∧ 0 < focusDet a b c ∧
  focusTrace a b c ^ 2 - 4 * focusDet a b c < 0

theorem focus_invariants {a b c : Plane → ℝ} (ha : ContDiff ℝ ∞ a)
    (hb : ContDiff ℝ ∞ b) (hc : ContDiff ℝ ∞ c) (hb0 : b 0 = 0) (hc0 : c 0 = 1)
    (hay : pd Y a 0 = 1) (hbx : pd X b 0 = 1) (haxx : pd X (pd X a) 0 = 4) :
    focusTrace a b c = -1 ∧ focusDet a b c = 2 ∧
      focusTrace a b c ^ 2 - 4 * focusDet a b c = -7 := by
  have h := slope_linearization ha hb hc hb0 hc0 hay hbx haxx
  have hm : fderiv ℝ (slopeField a b c) 0 (0,1) = ((2*0 + 2*1,0), -4*0 - 3*1) :=
    h 0 1
  norm_num [focusTrace, focusDet, hm, X, h]

theorem focus_of_jet (a b c : Plane → ℝ) (ha : ContDiff ℝ ∞ a) (hb : ContDiff ℝ ∞ b)
    (hc : ContDiff ℝ ∞ c) (ha0 : a 0 = 0) (hb0 : b 0 = 0) (hc0 : c 0 = 1)
    (hax : pd X a 0 = 0) (hay : pd Y a 0 = 1) (hbx : pd X b 0 = 1)
    (haxx : pd X (pd X a) 0 = 4) : IsFocusAtOrigin a b c := by
  have hQ := d_slopeQ_zero ha hb hc hb0 hax hay
  have hL := slope_linearization ha hb hc hb0 hc0 hay hbx haxx
  obtain ⟨ht,hd,_⟩ := focus_invariants ha hb hc hb0 hc0 hay hbx haxx
  refine ⟨smooth_slopeQ ha hb hc, smooth_slopeField ha hb hc, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [slopeQ, ha0]
  · simp [hQ, Y]
  · intro w
    rw [hQ]
  · rw [slopeField_eq ha hb hc]
    simp [slopeQ, hb0, hax]
  · intro x m
    rw [hL]
  · norm_num [ht, hd]

end Arnold1997_6
