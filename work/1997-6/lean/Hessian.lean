module

public import Coefficient
public import Positive
public import Profile
public import Geometry
public import Regularity
public import Contact
import Mathlib.Tactic.LinearCombination

/-!
# A positive defining factor for the Hessian determinant

Write t=e/(e+R). Each Hessian entry is a rank-one correction of the
starting matrix plus R times a smooth function of (p,t). Keeping t as
an independent compact parameter avoids all nonuniform derivative limits.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open Filter Topology
open scoped ContDiff

def entryError (i j : Plane) (ni nj : Plane → ℝ) (z : Plane × ℝ) : ℝ :=
  -k1 z.2 * (F z.1 * pd i (pd j R) z.1 + pd i F z.1 * nj z.1 + pd j F z.1 * ni z.1)
  - R z.1 * k0 z.2 * pd i (pd j F) z.1

def baseXX (z : Plane × ℝ) := v z.1 + z.1.1^2 - F z.1 * k2 z.2 * nx z.1 * nx z.1
def baseXY (z : Plane × ℝ) := z.1.1 - F z.1 * k2 z.2 * nx z.1 * ny z.1
def baseYY (z : Plane × ℝ) := 1 - F z.1 * k2 z.2 * ny z.1 * ny z.1

def exx := entryError X X nx nx
def exy := entryError X Y nx ny
def eyy := entryError Y Y ny ny

def remDet (z : Plane × ℝ) :=
  G z.1 + baseXX z * eyy z + baseYY z * exx z - 2 * baseXY z * exy z
    + R z.1 * (exx z * eyy z - exy z ^ 2)

def factor (e : ℝ) (p : Plane) :=
  remDet (p,scale e p) + W p * gap (scale e p) / (e + R p)

theorem smooth_nx : ContDiff ℝ ∞ nx := by unfold nx v; fun_prop
theorem smooth_ny : ContDiff ℝ ∞ ny := by unfold ny v; fun_prop

theorem smooth_entry (i j : Plane) {ni nj : Plane → ℝ}
    (hi : ContDiff ℝ ∞ ni) (hj : ContDiff ℝ ∞ nj) :
    ContDiff ℝ ∞ (entryError i j ni nj) := by
  have := smooth_pd i (smooth_pd j smooth_R)
  have := smooth_pd i (smooth_pd j smooth_F)
  have := smooth_pd i smooth_F
  have := smooth_pd j smooth_F
  have := smooth_F
  have := smooth_R
  have := smooth_k0
  have := smooth_k1
  unfold entryError
  fun_prop

theorem smooth_remDet : ContDiff ℝ ∞ remDet := by
  have he1 : ContDiff ℝ ∞ exx := smooth_entry X X smooth_nx smooth_nx
  have he2 : ContDiff ℝ ∞ exy := smooth_entry X Y smooth_nx smooth_ny
  have he3 : ContDiff ℝ ∞ eyy := smooth_entry Y Y smooth_ny smooth_ny
  have := smooth_F
  have := smooth_R
  have := smooth_G
  have := smooth_nx
  have := smooth_ny
  have := smooth_k2
  unfold remDet baseXX baseXY baseYY v
  fun_prop

theorem factor_diff {e : ℝ} {p : Plane} (hp : e + R p ≠ 0) :
    DifferentiableAt ℝ (factor e) p := by
  have hr := smooth_R.differentiable (by simp)
  have ht : DifferentiableAt ℝ (scale e) p := by unfold scale; fun_prop
  have hb := smooth_remDet.differentiable (by simp)
  have hw := smooth_W.differentiable (by simp)
  have hg := smooth_gap.differentiable (by simp)
  unfold factor
  fun_prop

theorem remDet_origin (t : ℝ) : remDet (0,t) = 1/2 := by
  simp [remDet,exx,exy,eyy,entryError,zero_oval,F_zero,G_zero,pd_X_F_zero,pd_Y_F_zero]

theorem remDet_zero (p : Plane) : remDet (p,0) = G p := by
  simp [remDet,exx,exy,eyy,entryError]

theorem factor_positive :
    ∀ᶠ e in 𝓝[>] (0 : ℝ), ∀ p ∈ closedRegion, 0 < factor e p := by
  refine eventually_positive compact_closedRegion smooth_remDet.continuous
    smooth_W.continuous smooth_gap.continuous W_nonneg gap_pos gap_zero ?_ ?_ ?_
  · intro t _
    rw [remDet_origin]
    norm_num
  · intro p hp hne
    rw [W_oval p hp]
    exact v_pos hp.ge hne
  · intro p h
    rw [remDet_zero, ← decomposition, sub_add_cancel]
    exact v_pos h.le (by intro he; rw [he, zero_oval] at h; exact lt_irrefl _ h)

theorem entries {e : ℝ} (he : 0 < e) (p : Plane) (hp : e + R p ≠ 0) :
    let z := (p, scale e p)
    xx (graph F e) p = baseXX z + R p * exx z ∧
    xy (graph F e) p = baseXY z + R p * exy z ∧
    yy (graph F e) p = baseYY z + R p * eyy z := by
  simp only [xx, xy, yy, hess_XX smooth_F he, hess_XY smooth_F he, hess_YY smooth_F he,
    K_scale he p hp, K1_scale he p hp, K2_scale he p hp, baseXX, baseXY, baseYY,
    exx, exy, eyy, entryError]
  constructor
  · ring
  constructor <;> ring

theorem base_det (p : Plane) (t : ℝ) :
    baseXX (p,t) * baseYY (p,t) - baseXY (p,t)^2 =
      v p - W p * k2 t := by
  simp only [baseXX, baseXY, baseYY, W, A]
  ring

theorem det_eq {e : ℝ} (he : 0 < e) (p : Plane) (hp : e + R p ≠ 0) :
    D (graph F e) p = R p * factor e p := by
  obtain ⟨hxx,hxy,hyy⟩ := entries he p hp
  have ha : v p - W p * k2 (scale e p) =
      R p * G p + R p * (W p * gap (scale e p) / (e + R p)) := by
    calc
      _ = v p - W p + W p * (1 - k2 (scale e p)) := by ring
      _ = _ := by
        rw [decomposition, gap_identity, one_sub_scale e p hp]
        ring
  rw [D, hxx, hxy, hyy, factor]
  simp only [remDet]
  linear_combination base_det p (scale e p) + ha

end Arnold1997_6
