module

public import Model

/-!
# A smooth profile on the compactified scale

Writing t = e / (e + R) and q = t² + (1 - t), each profile and each
derivative has a smooth coefficient on the entire t-line. Factoring
1 - K'' extracts one copy of R and leaves a strictly positive gap on
the closed interval [0,1], even at its right endpoint.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff

def q (t : ℝ) : ℝ := t^2 + (1 - t)
def k0 (t : ℝ) : ℝ := t^2 / (2 * q t)
def k1 (t : ℝ) : ℝ := t^3 * (t + 1) / (2 * q t ^ 2)
def k2 (t : ℝ) : ℝ :=
  t^3 * (t^3 - 3*t*(1-t)^2 - (1-t)^3) / q t ^ 3
def gap (t : ℝ) : ℝ :=
  (q t ^ 2 + q t * t^2 + t^4 + t^3 * (1-t) * (3*t + (1-t))) / q t ^ 3

theorem q_pos (t : ℝ) : 0 < q t := by
  unfold q
  nlinarith [sq_nonneg (2*t-1)]

private theorem smooth_q : ContDiff ℝ ∞ q := by unfold q; fun_prop

theorem smooth_k0 : ContDiff ℝ ∞ k0 := by
  apply ContDiff.div
  · fun_prop
  · exact contDiff_const.mul smooth_q
  · intro t
    exact mul_ne_zero two_ne_zero (q_pos t).ne'

theorem smooth_k1 : ContDiff ℝ ∞ k1 := by
  apply ContDiff.div
  · fun_prop
  · exact contDiff_const.mul (smooth_q.pow _)
  · intro t
    exact mul_ne_zero two_ne_zero (pow_ne_zero _ (q_pos t).ne')

theorem smooth_k2 : ContDiff ℝ ∞ k2 := by
  apply ContDiff.div
  · fun_prop
  · exact smooth_q.pow _
  · intro t
    exact pow_ne_zero _ (q_pos t).ne'

theorem smooth_gap : ContDiff ℝ ∞ gap := by
  apply ContDiff.div
  · unfold q
    fun_prop
  · exact smooth_q.pow _
  · intro t
    exact pow_ne_zero _ (q_pos t).ne'

@[simp] theorem k0_zero : k0 0 = 0 := by simp [k0]
@[simp] theorem k1_zero : k1 0 = 0 := by simp [k1]
@[simp] theorem k2_zero : k2 0 = 0 := by simp [k2]
@[simp] theorem k2_one : k2 1 = 1 := by simp [k2, q]
@[simp] theorem gap_zero : gap 0 = 1 := by simp [gap, q]

theorem gap_pos (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : 0 < gap t := by
  have hq := q_pos t
  have h0 := ht.1
  have h1 := sub_nonneg.mpr ht.2
  unfold gap
  positivity

theorem gap_identity (t : ℝ) : 1 - k2 t = (1-t) * gap t := by
  have hq := (q_pos t).ne'
  unfold k2 gap
  field_simp
  unfold q
  ring

theorem scale_zero {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0) : scale e p = 1 := by
  rw [scale, hp, add_zero, div_self he.ne']

theorem one_sub_scale (e : ℝ) (p : Plane) (hp : e + R p ≠ 0) :
    1 - scale e p = R p / (e + R p) := by
  unfold scale
  field_simp
  ring

private theorem quad_pos {e : ℝ} (he : 0 < e) (r : ℝ) :
    0 < e^2 + e*r + r^2 := by
  nlinarith [sq_nonneg (e + 2*r), sq_pos_of_pos he]

private theorem q_scale (e : ℝ) (p : Plane) (hp : e + R p ≠ 0) :
    q (scale e p) = (e^2 + e*R p + R p^2) / (e+R p)^2 := by
  unfold q scale
  field_simp
  ring

theorem K_scale {e : ℝ} (he : 0 < e) (p : Plane) (hp : e + R p ≠ 0) :
    K e (R p) = R p^2 * k0 (scale e p) := by
  rw [K, k0, q_scale _ _ hp, scale]
  have h := (quad_pos he (R p)).ne'
  field_simp

theorem K1_scale {e : ℝ} (he : 0 < e) (p : Plane) (hp : e + R p ≠ 0) :
    K1 e (R p) = R p * k1 (scale e p) := by
  rw [K1, k1, q_scale _ _ hp, scale]
  have h := (quad_pos he (R p)).ne'
  field_simp
  ring

theorem K2_scale {e : ℝ} (he : 0 < e) (p : Plane) (hp : e + R p ≠ 0) :
    K2 e (R p) = k2 (scale e p) := by
  rw [K2, k2, q_scale _ _ hp, one_sub_scale _ _ hp, scale]
  have h := (quad_pos he (R p)).ne'
  field_simp

end Arnold1997_6
