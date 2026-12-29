module

public import Model
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# The actual Hessian of the corrected graph

All partial derivatives here evaluate the Fréchet derivative on coordinate
vectors. The profile identities hold on the entire real line, including at
zero, before they are composed with the defining function of the oval.
-/

@[expose] public section
noncomputable section
open scoped ContDiff
namespace Arnold1997_6

theorem smooth_pd {g : Plane → ℝ} (w : Plane) (hg : ContDiff ℝ ∞ g) :
    ContDiff ℝ ∞ (pd w g) :=
  (hg.fderiv_right (by simp : (∞ : ℕ∞ω) + 1 ≤ ∞)).clm_apply contDiff_const

theorem pd_mul {f g : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (w p : Plane) :
    pd w (fun q => f q * g q) p = f p * pd w g p + g p * pd w f p := by
  unfold pd
  rw [fderiv_fun_mul (hf.differentiable (by simp) p) (hg.differentiable (by simp) p)]
  rfl

theorem pd_add {f g : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (w p : Plane) :
    pd w (fun q => f q + g q) p = pd w f p + pd w g p := by
  unfold pd
  rw [fderiv_fun_add (hf.differentiable (by simp) p) (hg.differentiable (by simp) p)]
  rfl

theorem pd_sub {f g : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (w p : Plane) :
    pd w (fun q => f q - g q) p = pd w f p - pd w g p := by
  unfold pd
  rw [fderiv_fun_sub (hf.differentiable (by simp) p) (hg.differentiable (by simp) p)]
  rfl

theorem pd_pow {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (n : ℕ)
    (w p : Plane) :
    pd w (fun q => f q ^ n) p = n * f p ^ (n - 1) * pd w f p := by
  unfold pd
  rw [fderiv_fun_pow n (hf.differentiable (by simp) p), nsmul_eq_mul]
  rfl

theorem pd_const (c : ℝ) (w p : Plane) : pd w (fun _ => c) p = 0 := by
  unfold pd
  rw [fderiv_fun_const]
  rfl

theorem pd_fst (w p : Plane) : pd w (fun q => q.1) p = w.1 := by
  change fderiv ℝ Prod.fst p w = _
  rw [fderiv_fst]
  rfl

theorem pd_snd (w p : Plane) : pd w (fun q => q.2) p = w.2 := by
  change fderiv ℝ Prod.snd p w = _
  rw [fderiv_snd]
  rfl

theorem pd_R_X : pd X R = nx := by
  funext p
  unfold R nx v
  simp (disch := fun_prop) only [pd_sub, pd_add, pd_const, pd_pow, pd_fst, pd_snd, X]
  norm_num
  ring

theorem pd_R_Y : pd Y R = ny := by
  funext p
  unfold R ny v
  simp (disch := fun_prop) only [pd_sub, pd_add, pd_const, pd_pow, pd_fst, pd_snd, Y]
  norm_num

theorem pd_f0_X : pd X f0 = fun p => p.1*p.2 + 2*p.1^3/3 := by
  funext p
  unfold f0
  simp (disch := fun_prop) only [div_eq_mul_inv, pd_mul, pd_const, pd_pow, pd_add, pd_fst, pd_snd, X]
  norm_num
  ring

theorem pd_f0_Y : pd Y f0 = fun p => p.2 + p.1^2/2 := by
  funext p
  unfold f0
  simp (disch := fun_prop) only [div_eq_mul_inv, pd_mul, pd_const, pd_pow, pd_add, pd_fst, pd_snd, Y]
  norm_num
  ring

private theorem profile_pos {e : ℝ} (he : 0 < e) (r : ℝ) :
    0 < e^2 + e*r + r^2 := by
  nlinarith [sq_nonneg (e + r), sq_pos_of_pos he, sq_nonneg r]

theorem hasDerivAt_K {e : ℝ} (he : 0 < e) (r : ℝ) :
    HasDerivAt (K e) (K1 e r) r := by
  have hr := hasDerivAt_id' r
  have hn := (hr.fun_pow 2).const_mul (e^2)
  have hd := (((hr.const_mul e).const_add (e^2)).fun_add (hr.fun_pow 2)).const_mul 2
  have h := profile_pos he r
  have hd0 : 2 * (e^2 + e*r + r^2) ≠ 0 := by positivity
  unfold K K1
  convert hn.fun_div hd hd0 using 1
  norm_num
  field_simp
  ring

theorem hasDerivAt_K1 {e : ℝ} (he : 0 < e) (r : ℝ) :
    HasDerivAt (K1 e) (K2 e r) r := by
  have hr := hasDerivAt_id' r
  have hn := (hr.const_mul (e^3)).fun_mul (hr.const_add (2*e))
  have hd := ((((hr.const_mul e).const_add (e^2)).fun_add (hr.fun_pow 2)).fun_pow 2).const_mul 2
  have h := profile_pos he r
  have hd0 : 2 * (e^2 + e*r + r^2)^2 ≠ 0 := by positivity
  unfold K1 K2
  convert hn.fun_div hd hd0 using 1
  norm_num
  field_simp
  ring


theorem smooth_R : ContDiff ℝ ∞ R := by unfold R v; fun_prop
theorem smooth_f0 : ContDiff ℝ ∞ f0 := by unfold f0; fun_prop

theorem smooth_K {e : ℝ} (he : 0 < e) : ContDiff ℝ ∞ (K e) := by
  unfold K
  exact ContDiff.fun_div (by fun_prop) (by fun_prop)
    fun r => mul_ne_zero two_ne_zero (profile_pos he r).ne'

theorem smooth_K1 {e : ℝ} (he : 0 < e) : ContDiff ℝ ∞ (K1 e) := by
  unfold K1
  exact ContDiff.fun_div (by fun_prop) (by fun_prop)
    fun r => mul_ne_zero two_ne_zero (pow_ne_zero _ (profile_pos he r).ne')

theorem smooth_graph {F : Plane → ℝ} {e : ℝ} (hF : ContDiff ℝ ∞ F) (he : 0 < e) :
    ContDiff ℝ ∞ (graph F e) :=
  smooth_f0.sub (hF.mul ((smooth_K he).comp smooth_R))

theorem pd_pd_eq {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (u w p : Plane) :
    pd u (pd w f) p = fderiv ℝ (fderiv ℝ f) p u w := by
  have D := (hf.fderiv_right (by simp : (∞ : ℕ∞ω) + 1 ≤ ∞)).differentiable (by simp) p
  unfold pd
  rw [fderiv_clm_apply D (differentiableAt_const w)]
  simp

theorem pd_comm {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (u w : Plane) :
    pd u (pd w f) = pd w (pd u f) := by
  funext p
  rw [pd_pd_eq hf, pd_pd_eq hf]
  exact (hf.contDiffAt (x := p)).isSymmSndFDerivAt (by simp) u w

theorem pd_comp {f : ℝ → ℝ} {g : Plane → ℝ} {d : ℝ}
    (w p : Plane) (hf : HasDerivAt f d (g p)) (hg : ContDiff ℝ ∞ g) :
    pd w (fun q => f (g q)) p = d * pd w g p := by
  have h := (hf.comp_hasFDerivAt p (hg.differentiable (by simp) p).hasFDerivAt).fderiv
  change (fderiv ℝ (f ∘ g) p) w = _
  rw [h]
  rfl

theorem pd_graph {F : Plane → ℝ} {e : ℝ} (hF : ContDiff ℝ ∞ F) (he : 0 < e)
    (w : Plane) :
    pd w (graph F e) = fun p =>
      pd w f0 p - (F p * (K1 e (R p) * pd w R p) + K e (R p) * pd w F p) := by
  funext p
  have hk : ContDiff ℝ ∞ (fun q => K e (R q)) := (smooth_K he).comp smooth_R
  unfold graph
  rw [pd_sub smooth_f0 (hF.mul hk), pd_mul hF hk,
    pd_comp w p (hasDerivAt_K he _) smooth_R]

theorem hess_graph {F : Plane → ℝ} {e : ℝ} (hF : ContDiff ℝ ∞ F) (he : 0 < e)
    (u w p : Plane) :
    pd u (pd w (graph F e)) p = pd u (pd w f0) p -
      F p * K2 e (R p) * pd u R p * pd w R p -
      K1 e (R p) * (F p * pd u (pd w R) p + pd u F p * pd w R p + pd w F p * pd u R p) -
      K e (R p) * pd u (pd w F) p := by
  have hk : ContDiff ℝ ∞ (fun q => K e (R q)) := (smooth_K he).comp smooth_R
  have hk1 : ContDiff ℝ ∞ (fun q => K1 e (R q)) := (smooth_K1 he).comp smooth_R
  have hw := smooth_pd w smooth_R
  have hl := hF.mul (hk1.mul hw)
  have hr := hk.mul (smooth_pd w hF)
  rw [pd_graph hF he, pd_sub (smooth_pd w smooth_f0) (hl.add hr), pd_add hl hr,
    pd_mul hF (hk1.mul hw), pd_mul hk (smooth_pd w hF), pd_mul hk1 hw,
    pd_comp u p (hasDerivAt_K1 he _) smooth_R, pd_comp u p (hasDerivAt_K he _) smooth_R]
  ring

theorem pd_f0_XX : pd X (pd X f0) = fun p => p.2 + 2*p.1^2 := by
  funext p
  rw [pd_f0_X]
  simp (disch := fun_prop) only [div_eq_mul_inv, pd_mul, pd_const, pd_pow, pd_add, pd_fst, pd_snd, X]
  norm_num
  ring

theorem pd_f0_XY : pd X (pd Y f0) = fun p => p.1 := by
  funext p
  rw [pd_f0_Y]
  simp (disch := fun_prop) only [div_eq_mul_inv, pd_mul, pd_const, pd_pow, pd_add, pd_fst, pd_snd, X]
  norm_num
  ring

theorem pd_f0_YX : pd Y (pd X f0) = fun p => p.1 := by
  funext p
  rw [pd_f0_X]
  simp (disch := fun_prop) only [div_eq_mul_inv, pd_mul, pd_const, pd_pow, pd_add, pd_fst, pd_snd, Y]
  norm_num

theorem pd_f0_YY : pd Y (pd Y f0) = fun _ => 1 := by
  funext p
  rw [pd_f0_Y]
  simp (disch := fun_prop) only [div_eq_mul_inv, pd_mul, pd_const, pd_pow, pd_add, pd_fst, pd_snd, Y]
  norm_num

theorem hess_XX {F : Plane → ℝ} {e : ℝ} (hF : ContDiff ℝ ∞ F) (he : 0 < e)
    (p : Plane) :
    pd X (pd X (graph F e)) p = v p + p.1^2 - F p * K2 e (R p) * nx p * nx p -
      K1 e (R p) * (F p * pd X (pd X R) p + pd X F p * nx p + pd X F p * nx p) -
      K e (R p) * pd X (pd X F) p := by
  rw [hess_graph hF he, pd_f0_XX, pd_R_X]
  unfold v
  ring

theorem hess_XY {F : Plane → ℝ} {e : ℝ} (hF : ContDiff ℝ ∞ F) (he : 0 < e)
    (p : Plane) :
    pd X (pd Y (graph F e)) p = p.1 - F p * K2 e (R p) * nx p * ny p -
      K1 e (R p) * (F p * pd X (pd Y R) p + pd X F p * ny p + pd Y F p * nx p) -
      K e (R p) * pd X (pd Y F) p := by
  rw [hess_graph hF he, pd_f0_XY, pd_R_X, pd_R_Y]

theorem hess_YX {F : Plane → ℝ} {e : ℝ} (hF : ContDiff ℝ ∞ F) (he : 0 < e)
    (p : Plane) :
    pd Y (pd X (graph F e)) p = p.1 - F p * K2 e (R p) * ny p * nx p -
      K1 e (R p) * (F p * pd Y (pd X R) p + pd Y F p * nx p + pd X F p * ny p) -
      K e (R p) * pd Y (pd X F) p := by
  rw [hess_graph hF he, pd_f0_YX, pd_R_Y, pd_R_X]

theorem hess_YY {F : Plane → ℝ} {e : ℝ} (hF : ContDiff ℝ ∞ F) (he : 0 < e)
    (p : Plane) :
    pd Y (pd Y (graph F e)) p = 1 - F p * K2 e (R p) * ny p * ny p -
      K1 e (R p) * (F p * pd Y (pd Y R) p + pd Y F p * ny p + pd Y F p * ny p) -
      K e (R p) * pd Y (pd Y F) p := by
  rw [hess_graph hF he, pd_f0_YY, pd_R_Y]

end Arnold1997_6
