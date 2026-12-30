module

public import Jets
public import JetCoordinates
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# Dependence of the six adapted derivatives on the parameters

Differentiating in the plane with the other variables fixed amounts to
applying the joint derivative to (0,w). This gives smooth dependence,
even when the chosen direction varies with the frame.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6

open scoped ContDiff

section Smooth
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem joint_pd {g : E → Plane → ℝ} {w : E → Plane}
    (hg : ContDiff ℝ ∞ (fun z : E × Plane => g z.1 z.2)) (hw : ContDiff ℝ ∞ w) :
    ContDiff ℝ ∞ (fun z : E × Plane => pd (w z.1) (g z.1) z.2) := by
  let G : E × Plane → ℝ := fun z => g z.1 z.2
  have hD : ContDiff ℝ ∞ (fderiv ℝ G) := hg.fderiv_right (by simp)
  have h := hD.clm_apply (contDiff_const (c := (0:E)) |>.prodMk (hw.comp contDiff_fst))
  convert h using 1
  funext z
  let insertPoint (p : Plane) := (z.1,p)
  have hi := (hasFDerivAt_const (𝕜 := ℝ) z.1 z.2).prodMk (hasFDerivAt_id (𝕜 := ℝ) z.2)
  have he := ((hg.differentiable (by simp) z).hasFDerivAt).comp z.2 hi
  change fderiv ℝ (G ∘ insertPoint) z.2 (w z.1) = _
  exact congrArg (fun L : Plane →L[ℝ] ℝ => L (w z.1)) he.fderiv

theorem smooth_jet_family {g : E → Plane → ℝ} {p u w : E → Plane}
    (hg : ContDiff ℝ ∞ (fun z : E × Plane => g z.1 z.2))
    (hp : ContDiff ℝ ∞ p) (hu : ContDiff ℝ ∞ u) (hw : ContDiff ℝ ∞ w) :
    ContDiff ℝ ∞ (fun z => jet (g z) (p z) (u z) (w z)) := by
  have ins : ContDiff ℝ ∞ (fun z => (z,p z)) := contDiff_id.prodMk hp
  have a := joint_pd (g := fun z => pd (u z) (g z)) (joint_pd hg hu) hu
  have b := joint_pd (g := fun z => pd (w z) (g z)) (joint_pd hg hw) hu
  have c := joint_pd (g := fun z => pd (w z) (g z)) (joint_pd hg hw) hw
  have k := joint_pd (g := fun z => pd (u z) (pd (u z) (g z))) a hu
  have t := joint_pd (g := fun z => pd (u z) (pd (u z) (g z))) a hw
  have d := joint_pd (g := fun z => pd (u z) (pd (u z) (pd (u z) (g z)))) k hu
  exact (a.comp ins).prodMk <| (b.comp ins).prodMk <| (c.comp ins).prodMk <|
    (k.comp ins).prodMk <| (t.comp ins).prodMk (d.comp ins)
end Smooth

private theorem pd_affine {f g : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (r : ℝ) (w : Plane) :
    pd w (fun p => f p + r * g p) = fun p => pd w f p + r * pd w g p := by
  funext p
  rw [pd_add hf (contDiff_const.mul hg), pd_mul contDiff_const hg, pd_const]
  ring

theorem jet_affine {f g : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (p u w : Plane) (r : ℝ) :
    jet (fun z => f z + r * g z) p u w = jet f p u w + r • jet g p u w := by
  simp (disch := repeat' first | assumption | apply smooth_pd)
    only [jet, pd_affine, Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk]

variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem affine_direction {g : E → V} {z w : E} {y : V} (hg : DifferentiableAt ℝ g z)
    (h : ∀ r : ℝ, g (z + r • w) = g z + r • y) : fderiv ℝ g z w = y := by
  have path : HasDerivAt (fun r : ℝ => z + r • w) w 0 := by
    simpa only [one_smul] using ((hasDerivAt_id' (0:ℝ)).smul_const w).const_add z
  have hg' : DifferentiableAt ℝ g (z + (0:ℝ) • w) := by simpa
  have hc := hg'.hasFDerivAt.comp_hasDerivAt (0:ℝ) path
  have ht : HasDerivAt (fun r : ℝ => g z + r • y) y 0 := by
    simpa only [one_smul] using ((hasDerivAt_id' (0:ℝ)).smul_const y).const_add (g z)
  simp only [Function.comp_def,h,zero_smul,add_zero] at hc
  exact hc.unique ht

/-- A smooth perturbation supported where the multiplier is nonzero. -/
def perturb (f ρ : Plane → ℝ) (t : Coeff) (p : Plane) := f p + ρ p * P t p

private theorem smooth_fixed_aux (P₀ : Coeff → Plane → ℝ)
    (h : ContDiff ℝ ∞ (fun z : Coeff × Plane => P₀ z.1 z.2)) (t : Coeff) :
    ContDiff ℝ ∞ (P₀ t) :=
  h.comp ((contDiff_const (c := t)).prodMk contDiff_id)

theorem smooth_perturb {f ρ : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hr : ContDiff ℝ ∞ ρ)
    (t : Coeff) : ContDiff ℝ ∞ (perturb f ρ t) :=
  hf.add (hr.mul (smooth_fixed_aux P smooth_P _))

theorem move_jet {f ρ : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hr : ContDiff ℝ ∞ ρ)
    (p u w : Plane) (t s : Coeff) (r : ℝ) :
    jet (perturb f ρ (t + r • s)) p u w = jet (perturb f ρ t) p u w +
      r • jet (fun x => ρ x * P s x) p u w := by
  have h : perturb f ρ (t + r • s) = fun x => perturb f ρ t x + r * (ρ x * P s x) := by
    funext x
    simp only [perturb,P_add,P_smul]
    ring
  rw [h]
  exact jet_affine (smooth_perturb hf hr t)
    (hr.mul (smooth_fixed_aux P smooth_P _)) _ _ _ _

private theorem smooth_varying_aux (P₀ : Coeff → Plane → ℝ)
    (h : ContDiff ℝ ∞ (fun z : Coeff × Plane => P₀ z.1 z.2)) :
    ContDiff ℝ ∞ (fun z : (Coeff × E) × Plane => P₀ z.1.1 z.2) :=
  h.comp (f := fun z : (Coeff × E) × Plane => (z.1.1,z.2)) (by fun_prop)

theorem smooth_moving_jet {f ρ : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hr : ContDiff ℝ ∞ ρ)
    {p u w : E → Plane} (hp : ContDiff ℝ ∞ p) (hu : ContDiff ℝ ∞ u)
    (hw : ContDiff ℝ ∞ w) :
    ContDiff ℝ ∞ (fun z : Coeff × E => jet (perturb f ρ z.1) (p z.2) (u z.2) (w z.2)) := by
  refine smooth_jet_family (g := fun z : Coeff × E => perturb f ρ z.1)
    ?_ (hp.comp contDiff_snd) (hu.comp contDiff_snd) (hw.comp contDiff_snd)
  exact (hf.comp contDiff_snd).add ((hr.comp contDiff_snd).mul
    (smooth_varying_aux P smooth_P))

end Arnold1997_6
