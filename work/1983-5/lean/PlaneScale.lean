module
public import PlaneGood
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Critical points under positive diagonal changes of scale

The proof uses the chain rule twice. A separate entrywise Hessian
criterion also covers logarithmic coordinates in every open quadrant.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial Matrix Arnold1983_4.Stationary

variable {p q : Poly2} {x : Pt} {peak : Prop}

theorem posDef_two {M : Matrix (Fin 2) (Fin 2) ℝ} (hm : M.IsHermitian)
    (ha : 0 < M 0 0) (hd : 0 < M.det) : M.PosDef := by
  have hs : M 1 0 = M 0 1 := by simpa using hm.apply 0 1
  rw [Matrix.det_fin_two,hs] at hd
  refine posDef_iff_dotProduct_mulVec.mpr ⟨hm,?_⟩
  intro z hz
  simp only [dotProduct,Matrix.mulVec,Fin.sum_univ_two,Pi.star_apply,star_trivial,hs]
  apply (mul_pos_iff_of_pos_left ha).mp
  rw [show M 0 0 * (z 0 * (M 0 0 * z 0 + M 0 1 * z 1) + z 1 * (M 0 1 * z 0 + M 1 1 * z 1)) =
    (M 0 0 * z 0 + M 0 1 * z 1)^2 + (M 0 0 * M 1 1 - M 0 1 * M 0 1) * z 1 ^ 2 by ring]
  by_cases hy : z 1 = 0
  · have hn : z 0 ≠ 0 := by
      intro h
      apply hz
      funext i
      rcases show i = 0 ∨ i = 1 by omega with hi|hi <;> rw [hi]
      · exact h
      · exact hy
    simpa [hy] using sq_pos_of_ne_zero (mul_ne_zero ha.ne' hn)
  · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos hd (sq_pos_of_ne_zero hy))

theorem hess_det_two (p : Poly2) (x : Pt) :
    (-hess p x).det = hess p x 0 0 * hess p x 1 1 - (hess p x 0 1)^2 := by
  have hs : hess p x 1 0 = hess p x 0 1 := by simpa using (hess_hermitian p x).apply 0 1
  simp only [Matrix.det_fin_two,Matrix.neg_apply,hs,neg_mul_neg,pow_two]

theorem good_of_scaled {r s k a b c : ℝ} (hr : r ≠ 0) (hs : s ≠ 0) (hk : 0 < k)
    (hg : critical p x)
    (ha : k * r^2 * hess p x 0 0 = a) (hb : k * r * s * hess p x 0 1 = b)
    (hc : k * s^2 * hess p x 1 1 = c)
    (hn : a*c - b^2 ≠ 0) (hp : peak → a < 0 ∧ 0 < a*c - b^2) :
    Good p x peak := by
  have he : a*c - b^2 = (k*r*s)^2 * (-hess p x).det := by
    rw [hess_det_two,← ha,← hb,← hc]
    ring
  refine ⟨hg,Encoding.regular_iff p x |>.mp ?_,fun h => ?_⟩
  · change (-hess p x).det ≠ 0
    exact fun hz => hn (by rw [he,hz,mul_zero])
  · obtain ⟨haa,hdd⟩ := hp h
    rw [← ha] at haa
    rw [he] at hdd
    apply (maximum_iff.mpr ⟨hg,?_⟩).1
    refine posDef_two (hess_hermitian p x).neg ?_ ?_
    · rw [Matrix.neg_apply,neg_pos]
      by_contra! hnon
      exact haa.not_ge (mul_nonneg (mul_pos hk (sq_pos_of_ne_zero hr)).le hnon)
    · exact (mul_pos_iff_of_pos_left
        (sq_pos_of_ne_zero (mul_ne_zero (mul_ne_zero hk.ne' hr) hs))).mp hdd

theorem good_of_log (hx : x 0 ≠ 0) (hy : x 1 ≠ 0)
    (gx : x 0 * eval x (pderiv 0 p) = 0) (gy : x 1 * eval x (pderiv 1 p) = 0)
    {a b c : ℝ} (ha : x 0 ^ 2 * hess p x 0 0 = a)
    (hb : x 0 * x 1 * hess p x 0 1 = b) (hc : x 1 ^ 2 * hess p x 1 1 = c)
    (hn : a*c-b^2 ≠ 0) (hp : peak → a < 0 ∧ 0 < a*c-b^2) : Good p x peak := by
  refine good_of_scaled hx hy zero_lt_one ?_ (by simpa using ha) (by simpa using hb)
    (by simpa using hc) hn hp
  intro i
  rcases show i = 0 ∨ i = 1 by omega with hi|hi <;> rw [hi]
  · exact (mul_eq_zero.mp gx).resolve_left hx
  · exact (mul_eq_zero.mp gy).resolve_left hy

private def dilation (u : Pt) : Pt →L[ℝ] Pt :=
  ContinuousLinearMap.pi (fun i => u i • (ContinuousLinearMap.proj i : Pt →L[ℝ] ℝ))

private theorem dilation_single (u : Pt) (i : Fin 2) :
    dilation u (Pi.single i 1) = u i • Pi.single i 1 := by
  funext j
  change u j * ((Pi.single i 1 : Pt) j) = u i * ((Pi.single i 1 : Pt) j)
  by_cases hj : j = i
  · rw [hj]
  · simp [hj]

private theorem chain_scale {u : Pt} {k : ℝ} (he : ∀ y : Pt, eval y q = k * eval (dilation u y) p)
    (i : Fin 2) (y : Pt) :
    eval y (pderiv i q) = k * u i * eval (dilation u y) (pderiv i p) := by
  have ht : (fun z : Pt => eval z q) =
      (fun z : Pt => k * ((fun w => eval w p) ∘ dilation u) z) :=
    funext he
  have hd := (((differentiable_eval p (dilation u y)).hasFDerivAt.comp y
    (dilation u).hasFDerivAt).const_mul k)
  rw [eval_pderiv,ht,hd.fderiv]
  change k * fderiv ℝ (fun y => eval y p) (dilation u y) (dilation u (Pi.single i 1)) = _
  rw [dilation_single,map_smul,eval_pderiv,smul_eq_mul,mul_assoc]

theorem good_scale {r s c : ℝ} (hr : 0 < r) (hs : 0 < s) (hc : 0 < c)
    (he : ∀ y : Pt, eval y q = c * eval ![r * y 0,s * y 1] p)
    (hg : Good q x peak) : Good p ![r * x 0,s * x 1] peak := by
  let u : Pt := ![r,s]
  have hu (i : Fin 2) : 0 < u i := by
    rcases show i = 0 ∨ i = 1 by omega with hi|hi <;> rw [hi]
    · exact hr
    · exact hs
  have hy (y : Pt) : dilation u y = ![r * y 0,s * y 1] := by
    funext i
    rcases show i = 0 ∨ i = 1 by omega with hi|hi <;> rw [hi] <;> rfl
  have hei (y : Pt) : eval y q = c * eval (dilation u y) p := (he y).trans (by rw [hy])
  have hderiv (i j : Fin 2) : c * u i * u j * hess p (dilation u x) i j = hess q x i j :=
    (chain_scale (chain_scale hei i) j x).symm
  have hdiag (i : Fin 2) : c * (u i)^2 * hess p (dilation u x) i i = hess q x i i := by
    rw [← hderiv]
    ring
  rw [← hy]
  refine good_of_scaled (hu 0).ne' (hu 1).ne' hc ?_ (hdiag 0) (hderiv 0 1) (hdiag 1) ?_ ?_
  · intro i
    have h := hg.1 i
    rw [chain_scale hei] at h
    exact (mul_eq_zero.mp h).resolve_left (mul_pos hc (hu i)).ne'
  · rw [← hess_det_two]
    exact (Encoding.regular_iff q x).mpr hg.2.1
  · intro h
    have hh := (maximum_iff.mp ⟨hg.2.2 h,hg.2.1⟩).2
    rw [← hess_det_two]
    exact ⟨by simpa using (hh.diag_pos (i := 0)),hh.det_pos⟩

end Arnold1983_5.Plane
