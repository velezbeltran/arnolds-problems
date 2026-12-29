module

public import Calculus
public import Coefficient

/-!
# Contact at the origin

A function has vanishing order at least n here when every iterated
directional partial of order less than n vanishes at zero. Each of the two
summands of F contains four vanishing factors. The factor K adds two more.
-/

@[expose] public section
noncomputable section
open scoped ContDiff
namespace Arnold1997_6

private def Vanish : ℕ → (Plane → ℝ) → Prop
  | 0, f => ContDiff ℝ ∞ f
  | n+1, f => ContDiff ℝ ∞ f ∧ f 0 = 0 ∧ ∀ u, Vanish n (pd u f)

private theorem Vanish.smooth {n : ℕ} {f : Plane → ℝ} (hf : Vanish n f) :
    ContDiff ℝ ∞ f := by
  cases n with
  | zero => exact hf
  | succ => exact hf.1

private theorem Vanish.lower {n : ℕ} {f : Plane → ℝ} (hf : Vanish (n+1) f) :
    Vanish n f := by
  induction n generalizing f with
  | zero => exact hf.1
  | succ n ih => exact ⟨hf.1, hf.2.1, fun u => ih (hf.2.2 u)⟩

private theorem Vanish.add {n : ℕ} {f g : Plane → ℝ} (hf : Vanish n f) (hg : Vanish n g) :
    Vanish n (fun p => f p + g p) := by
  induction n generalizing f g with
  | zero => exact hf.smooth.add hg.smooth
  | succ n ih =>
    refine ⟨hf.1.add hg.1, by simp only [hf.2.1, hg.2.1, zero_add], fun u => ?_⟩
    rw [funext (pd_add hf.1 hg.1 u)]
    exact ih (hf.2.2 u) (hg.2.2 u)

private theorem Vanish.times {n : ℕ} {f g : Plane → ℝ} (hf : Vanish n f)
    (hg : ContDiff ℝ ∞ g) : Vanish n (fun p => f p * g p) := by
  induction n generalizing f g with
  | zero => exact hf.smooth.mul hg
  | succ n ih =>
    refine ⟨hf.1.mul hg, by simp only [hf.2.1, zero_mul], fun u => ?_⟩
    rw [funext (pd_mul hf.1 hg u)]
    apply Vanish.add (ih hf.lower (smooth_pd u hg))
    rw [show (fun p => g p * pd u f p) = (fun p => pd u f p * g p) from
      funext fun _ => mul_comm _ _]
    exact ih (hf.2.2 u) hg

private theorem Vanish.more {n : ℕ} {f g : Plane → ℝ} (hf : Vanish n f)
    (hg : ContDiff ℝ ∞ g) (hg0 : g 0 = 0) : Vanish (n+1) (fun p => f p * g p) := by
  induction n generalizing f with
  | zero =>
    exact ⟨hf.smooth.mul hg, by simp only [hg0, mul_zero], fun u => smooth_pd u (hf.smooth.mul hg)⟩
  | succ n ih =>
    refine ⟨hf.1.mul hg, by simp only [hf.2.1, zero_mul], fun u => ?_⟩
    rw [funext (pd_mul hf.1 hg u)]
    apply Vanish.add (hf.times (smooth_pd u hg))
    rw [show (fun p => g p * pd u f p) = (fun p => pd u f p * g p) from
      funext fun _ => mul_comm _ _]
    exact ih (hf.2.2 u)

private theorem vanish_F : Vanish 4 F := by
  have hv : Vanish 1 v :=
    ⟨by unfold v; fun_prop, by simp [v], fun w => smooth_pd w (by unfold v; fun_prop)⟩
  have hx : Vanish 1 (fun p => p.1) :=
    ⟨by fun_prop, rfl, fun w => smooth_pd w (by fun_prop)⟩
  have hfirst := ((hv.more smooth_A A_zero).more smooth_A A_zero).more smooth_A A_zero
  have hx4 := ((hx.more hx.smooth rfl).more hx.smooth rfl).more hx.smooth rfl
  have hsum := hfirst.add (hx4.times (g := fun p => B p ^ 3) (smooth_B.pow 3))
  have hden : ContDiff ℝ ∞ (fun p => (den p)⁻¹) :=
    smooth_den.inv (fun p => (den_pos p).ne')
  convert hsum.times hden using 1
  funext p
  unfold F
  rw [div_eq_mul_inv]
  ring

theorem pd_X_F_zero : pd X F 0 = 0 := (vanish_F.2.2 X).2.1
theorem pd_Y_F_zero : pd Y F 0 = 0 := (vanish_F.2.2 Y).2.1

private theorem vanish_correction {e : ℝ} (he : 0 < e) :
    Vanish 6 (fun p => f0 p - graph F e p) := by
  have hn : ContDiff ℝ ∞ (fun p => e^2/(2*(e^2+e*R p + R p^2))) := by
    apply ContDiff.fun_div (by fun_prop) (by unfold R v; fun_prop)
    intro p
    have : 0 < e^2 + e*R p + R p^2 := by
      nlinarith [sq_nonneg (e + R p), sq_pos_of_pos he, sq_nonneg (R p)]
    exact mul_ne_zero two_ne_zero this.ne'
  have h := (vanish_F.more smooth_R zero_oval).more smooth_R zero_oval
  convert h.times hn using 1
  funext p
  unfold graph K
  simp only [div_eq_mul_inv]
  ring

private theorem Vanish.step {n : ℕ} {f g : Plane → ℝ}
    (hz : Vanish (n+1) (fun p => f p - g p)) (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (w : Plane) :
    Vanish n (fun p => pd w f p - pd w g p) := by
  rw [← funext (pd_sub hf hg w)]
  exact hz.2.2 w

private theorem Vanish.agree {n : ℕ} {f g : Plane → ℝ}
    (hz : Vanish (n+1) (fun p => f p - g p)) : g 0 = f 0 :=
  (sub_eq_zero.mp hz.2.1).symm

private theorem vanish_second {e : ℝ} (he : 0 < e) (u w : Plane) :
    Vanish 4 (fun p => pd u (pd w f0) p - pd u (pd w (graph F e)) p) := by
  have hf := smooth_graph smooth_F he
  exact ((vanish_correction he).step smooth_f0 hf w).step
    (smooth_pd w smooth_f0) (smooth_pd w hf) u

private theorem vanish_third {e : ℝ} (he : 0 < e) (t u w : Plane) :
    Vanish 3 (fun p => pd t (pd u (pd w f0)) p - pd t (pd u (pd w (graph F e))) p) :=
  (vanish_second he u w).step (smooth_pd u (smooth_pd w smooth_f0))
    (smooth_pd u (smooth_pd w (smooth_graph smooth_F he))) t

theorem contact_second {e : ℝ} (he : 0 < e) (u w : Plane) :
    pd u (pd w (graph F e)) 0 = pd u (pd w f0) 0 :=
  (vanish_second he u w).agree

theorem contact_third {e : ℝ} (he : 0 < e) (t u w : Plane) :
    pd t (pd u (pd w (graph F e))) 0 = pd t (pd u (pd w f0)) 0 :=
  (vanish_third he t u w).agree

theorem contact_fourth {e : ℝ} (he : 0 < e) (s t u w : Plane) :
    pd s (pd t (pd u (pd w (graph F e)))) 0 = pd s (pd t (pd u (pd w f0))) 0 :=
  ((vanish_third he t u w).step (smooth_pd t (smooth_pd u (smooth_pd w smooth_f0)))
    (smooth_pd t (smooth_pd u (smooth_pd w (smooth_graph smooth_F he)))) s).agree

theorem contact_XX {e : ℝ} (he : 0 < e) : pd X (pd X (graph F e)) 0 = 0 := by
  rw [contact_second he, pd_f0_XX]
  norm_num

theorem contact_XY {e : ℝ} (he : 0 < e) : pd X (pd Y (graph F e)) 0 = 0 := by
  rw [contact_second he, pd_f0_XY]
  rfl

theorem contact_YY {e : ℝ} (he : 0 < e) : pd Y (pd Y (graph F e)) 0 = 1 := by
  rw [contact_second he, pd_f0_YY]

private theorem pd_f0_XXX : pd X (pd X (pd X f0)) = fun p => 4*p.1 := by
  rw [pd_f0_XX]
  funext p
  simp (disch := fun_prop) only [pd_add, pd_mul, pd_pow, pd_snd, pd_fst, pd_const, X]
  norm_num
  ring

theorem contact_XXX {e : ℝ} (he : 0 < e) : pd X (pd X (pd X (graph F e))) 0 = 0 := by
  rw [contact_third he, pd_f0_XXX]
  norm_num

theorem contact_YXX {e : ℝ} (he : 0 < e) : pd Y (pd X (pd X (graph F e))) 0 = 1 := by
  rw [contact_third he, pd_f0_XX]
  simp (disch := fun_prop) only [pd_add, pd_mul, pd_pow, pd_snd, pd_fst, pd_const, Y]
  norm_num

theorem contact_XXY {e : ℝ} (he : 0 < e) : pd X (pd X (pd Y (graph F e))) 0 = 1 := by
  rw [contact_third he, pd_f0_XY, pd_fst]
  rfl

theorem contact_XXXX {e : ℝ} (he : 0 < e) : pd X (pd X (pd X (pd X (graph F e)))) 0 = 4 := by
  rw [contact_fourth he, pd_f0_XXX]
  simp (disch := fun_prop) only [pd_mul, pd_fst, pd_const, X]
  norm_num

end Arnold1997_6
