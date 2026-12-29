module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Ring

/-!
# Arnold 1997-3 on the closed unit disk

We give ambient smooth extensions of both one-forms to the plane. On the
circle we test nonvanishing in the full cotangent space and tangency on the
kernel of the differential of the squared radius. Two-forms are compared by
their values on every pair of vectors, including at boundary points.
-/

@[expose] public section

noncomputable section

open scoped ContDiff

namespace Arnold1997_3

abbrev Plane := ℝ × ℝ
abbrev Covector := Plane →L[ℝ] ℝ
abbrev OneForm := Plane → Covector

def s (p : Plane) : ℝ := p.1 ^ 2 + p.2 ^ 2
def disk : Set Plane := {p | s p ≤ 1}
def circle : Set Plane := {p | s p = 1}

/-- Exterior derivative on constant vector fields, by antisymmetrizing the
Fréchet derivative of the covector-valued map. -/
def d (a : OneForm) (p u v : Plane) : ℝ :=
  fderiv ℝ a p u v - fderiv ℝ a p v u

def wedge (a b : OneForm) (p u v : Plane) : ℝ :=
  a p u * b p v - a p v * b p u

structure Hypotheses (a b : OneForm) : Prop where
  smooth_a : ContDiff ℝ ∞ a
  smooth_b : ContDiff ℝ ∞ b
  nonzero : ∀ p ∈ circle, a p ≠ 0
  tangent : ∀ p ∈ circle, ∀ v : Plane, fderiv ℝ s p v = 0 → a p v = 0
  equation : ∀ p ∈ disk, d a p = wedge a b p

def dx : Covector := ContinuousLinearMap.fst ℝ ℝ ℝ
def dy : Covector := ContinuousLinearMap.snd ℝ ℝ ℝ

def dsLinear : Plane →L[ℝ] Covector :=
  (2 : ℝ) • (dx.smulRight dx + dy.smulRight dy)

def betaLinear : Plane →L[ℝ] Covector :=
  dx.smulRight dy - dy.smulRight dx

def ds : OneForm := dsLinear
def beta : OneForm := betaLinear

def alpha (p : Plane) : Covector :=
  (s p * (1 - s p)) • beta p + (2 - 3 * s p) • ds p

theorem ds_eval (p u : Plane) :
    ds p u = 2 * (p.1 * u.1 + p.2 * u.2) := rfl

theorem beta_apply (p u : Plane) :
    beta p u = p.1 * u.2 - p.2 * u.1 := rfl

theorem hasFDerivAt_s (p : Plane) : HasFDerivAt s (ds p) p := by
  have hx : HasFDerivAt (fun q : Plane => q.1) dx p := dx.hasFDerivAt
  have hy : HasFDerivAt (fun q : Plane => q.2) dy p := dy.hasFDerivAt
  have h : ds p = (p.1 • dx + p.1 • dx) + (p.2 • dy + p.2 • dy) := by
    apply ContinuousLinearMap.ext
    intro v
    simp [ds_eval, dx, dy]
    ring
  rw [h]
  unfold s
  simpa only [pow_two] using (hx.fun_mul hx).fun_add (hy.fun_mul hy)

theorem ds_apply (p v : Plane) :
    fderiv ℝ s p v = 2 * (p.1 * v.1 + p.2 * v.2) := by
  rw [(hasFDerivAt_s p).fderiv, ds_eval]

theorem smooth_beta : ContDiff ℝ ∞ beta := betaLinear.contDiff

theorem smooth_alpha : ContDiff ℝ ∞ alpha := by
  unfold alpha beta ds s
  fun_prop

/-! ## Exterior derivatives -/

theorem d_beta (p u v : Plane) :
    d beta p u v = 2 * (u.1 * v.2 - u.2 * v.1) := by
  have h : HasFDerivAt beta betaLinear p := betaLinear.hasFDerivAt
  rw [d, h.fderiv]
  change beta u v - beta v u = _
  rw [beta_apply, beta_apply]
  ring

theorem d_beta_ne_zero (p : Plane) : d beta p ≠ 0 := by
  intro h
  have he : d beta p (1, 0) (0, 1) = 2 := by simp [d_beta]
  rw [h] at he
  exact two_ne_zero he.symm

/-- Apply the product rule before antisymmetrizing. -/
theorem fderiv_alpha_apply (p u v : Plane) :
    fderiv ℝ alpha p u v =
      (1 - 2 * s p) * ds p u * beta p v + s p * (1 - s p) * beta u v -
      3 * ds p u * ds p v + (2 - 3 * s p) * ds u v := by
  have hs := hasFDerivAt_s p
  have hb : HasFDerivAt beta betaLinear p := betaLinear.hasFDerivAt
  have hd : HasFDerivAt ds dsLinear p := dsLinear.hasFDerivAt
  have hF := hs.fun_mul (hs.const_sub 1)
  have hG := (hs.const_mul 3).const_sub 2
  have ha := (hF.fun_smul hb).fun_add (hG.fun_smul hd)
  unfold alpha
  rw [ha.fderiv]
  simp [ds, beta]
  ring

theorem d_alpha : d alpha = wedge alpha beta := by
  funext p u v
  rw [d, wedge, fderiv_alpha_apply, fderiv_alpha_apply]
  simp [alpha, ds_eval, beta_apply, s]
  ring

/-! ## Boundary and refutation -/

theorem alpha_on_circle {p : Plane} (hp : p ∈ circle) :
    alpha p = -fderiv ℝ s p := by
  change s p = 1 at hp
  rw [alpha, hp, (hasFDerivAt_s p).fderiv]
  apply ContinuousLinearMap.ext
  intro v
  simp
  ring

theorem alpha_radial {p : Plane} (hp : p ∈ circle) : alpha p p = -2 := by
  simp only [alpha_on_circle hp]
  change -fderiv ℝ s p p = -2
  rw [ds_apply]
  change s p = 1 at hp
  simp only [s, pow_two] at hp
  rw [hp, mul_one]

theorem alpha_nonzero (p : Plane) (hp : p ∈ circle) : alpha p ≠ 0 := by
  intro h
  have he := alpha_radial hp
  rw [h] at he
  exact (neg_ne_zero.mpr two_ne_zero) he.symm

theorem alpha_tangent (p : Plane) (hp : p ∈ circle) (v : Plane)
    (hv : fderiv ℝ s p v = 0) : alpha p v = 0 := by
  simp [alpha_on_circle hp, hv]

theorem disk_counterexample :
    Hypotheses alpha beta ∧ ∀ p ∈ disk, d beta p ≠ 0 :=
  ⟨⟨smooth_alpha, smooth_beta, alpha_nonzero, alpha_tangent,
    fun p _ => congrFun d_alpha p⟩, fun p _ => d_beta_ne_zero p⟩

theorem disk_refutation :
    ¬ (∀ a b : OneForm, Hypotheses a b → ∃ p ∈ disk, d b p = 0) := by
  intro claim
  obtain ⟨p, hp, hzero⟩ := claim alpha beta disk_counterexample.1
  exact disk_counterexample.2 p hp hzero

end Arnold1997_3
