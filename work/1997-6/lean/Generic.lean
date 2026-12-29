module

public import Jets
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# Geometric meaning of the two-chart jet tests

The charts use frames ((1,m),Y) and ((m,1),X). Their determinants are
1 and -1, so both preserve the Hessian determinant. At a kernel direction
the derivative of the determinant is the transverse Hessian entry times
the derivative of the kernel entry. At a special point we straighten that
frame by an affine change of coordinates and compute the derivative of
the actual characteristic field.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff

def SlopeFrame (u w : Plane) : Prop :=
  (∃ m : ℝ, u = (1,m) ∧ w = Y) ∨ (∃ m : ℝ, u = (m,1) ∧ w = X)

theorem SlopeFrame.ne_zero {u w : Plane} (h : SlopeFrame u w) : u ≠ 0 := by
  rcases h with ⟨m,rfl,rfl⟩ | ⟨m,rfl,rfl⟩ <;> simp

theorem SlopeFrame.spans {u w : Plane} (h : SlopeFrame u w) (z : Plane) :
    ∃ s t : ℝ, z = s • u + t • w := by
  rcases h with ⟨m,rfl,rfl⟩ | ⟨m,rfl,rfl⟩
  · refine ⟨z.1, z.2 - z.1 * m, ?_⟩
    ext <;> simp [Y]
  · refine ⟨z.2, z.1 - z.2 * m, ?_⟩
    ext <;> simp [X]

private theorem frame_D {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) {u w : Plane}
    (h : SlopeFrame u w) :
    D f = fun p => pd u (pd u f) p * pd w (pd w f) p - pd u (pd w f) p ^ 2 := by
  funext p
  simp only [pd_pd_eq hf, hessian_apply hf, D]
  rcases h with ⟨m,rfl,rfl⟩ | ⟨m,rfl,rfl⟩ <;> simp only [X,Y] <;> ring

theorem frame_derivative {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) {p u w : Plane}
    (h : SlopeFrame u w) (ha : pd u (pd u f) p = 0) (hb : pd u (pd w f) p = 0)
    (v : Plane) :
    fderiv ℝ (D f) p v = pd w (pd w f) p * pd v (pd u (pd u f)) p := by
  have h1 := smooth_pd u (smooth_pd u hf)
  have h2 := smooth_pd u (smooth_pd w hf)
  have h3 := smooth_pd w (smooth_pd w hf)
  change pd v (D f) p = _
  rw [frame_D hf h, pd_sub (h1.mul h3) (h2.pow 2), pd_mul h1 h3, pd_pow h2, ha, hb]
  norm_num

theorem frame_kernel {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) {p u w : Plane}
    (h : SlopeFrame u w) (ha : pd u (pd u f) p = 0) (hb : pd u (pd w f) p = 0) :
    fderiv ℝ (fderiv ℝ f) p u = 0 := by
  rw [pd_pd_eq hf] at ha hb
  apply ContinuousLinearMap.ext
  intro z
  obtain ⟨s,t,rfl⟩ := h.spans z
  simp [ha,hb]

private theorem special_jet {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) {p u w : Plane}
    (h : SlopeFrame u w) (ha : pd u (pd u f) p = 0) (hb : pd u (pd w f) p = 0)
    (hk : pd u (pd u (pd u f)) p = 0) : Special f p := by
  exact ⟨by rw [frame_D hf h]; simp [ha, hb], u, h.ne_zero,
    by rw [frame_derivative hf h ha hb, hk, mul_zero], frame_kernel hf h ha hb⟩

/-- A singularity of the characteristic field on Q=0. Its tangent plane
is y'=0 in this chart. The trace, determinant and characteristic
discriminant conditions exclude a center, a degenerate zero and a repeated root. -/
def NondegenerateLift (g : Plane → ℝ) : Prop :=
  let a := xx g
  let b := xy g
  let c := yy g
  ContDiff ℝ ∞ (slopeQ a b c) ∧ ContDiff ℝ ∞ (slopeField a b c) ∧
  slopeQ a b c 0 = 0 ∧ fderiv ℝ (slopeQ a b c) 0 (Y,0) ≠ 0 ∧
  (∀ v, fderiv ℝ (slopeQ a b c) 0 v = 0 ↔ v.1.2 = 0) ∧
  slopeField a b c 0 = 0 ∧
  (∀ x m, (fderiv ℝ (slopeField a b c) 0 ((x,0),m)).1.2 = 0) ∧
  focusTrace a b c ≠ 0 ∧ focusDet a b c ≠ 0 ∧
  focusTrace a b c ^ 2 - 4 * focusDet a b c ≠ 0

private theorem mixed_third {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) :
    pd X (xy f) = pd Y (xx f) := by
  unfold xx xy
  rw [pd_comm hf X Y, pd_comm (smooth_pd X hf) X Y]

/-- The derivative in adapted coordinates, with t = g_xxy and d = g_xxxx. -/
theorem horizontal_linearization {g : Plane → ℝ} (hg : ContDiff ℝ ∞ g)
    (hxy : xy g 0 = 0) (x m : ℝ) :
    fderiv ℝ (slopeField (xx g) (xy g) (yy g)) 0 ((x,0),m) =
      let t := pd Y (xx g) 0
      let d := pd X (pd X (xx g)) 0
      ((2*t*x + 2*yy g 0*m,0), -d*x - 3*t*m) := by
  have ha : ContDiff ℝ ∞ (xx g) := smooth_pd X (smooth_pd X hg)
  have hb : ContDiff ℝ ∞ (xy g) := smooth_pd X (smooth_pd Y hg)
  have hc : ContDiff ℝ ∞ (yy g) := smooth_pd Y (smooth_pd Y hg)
  have hw : (x, (0:ℝ)) = x • X := by simp [X, Prod.smul_mk]
  have part (f : Plane → ℝ) : pd (x,0) f 0 = x * pd X f 0 := by rw [hw]; exact map_smul _ _ _
  rw [d_slopeField_zero ha hb hc hxy]
  simp only [part, mixed_third hg, Prod.mk.injEq]
  exact ⟨⟨by ring, trivial⟩, by ring⟩

theorem horizontal_invariants {g : Plane → ℝ} (hg : ContDiff ℝ ∞ g) (hxy : xy g 0 = 0) :
    let a := xx g
    let b := xy g
    let c := yy g
    let t := pd Y a 0
    let d := pd X (pd X a) 0
    focusTrace a b c = -t ∧ focusDet a b c = 2 * (c 0 * d - 3*t^2) ∧
      focusTrace a b c ^ 2 - 4 * focusDet a b c = 25*t^2 - 8*c 0*d := by
  have hx := horizontal_linearization hg hxy 1 0
  have hm := horizontal_linearization hg hxy 0 1
  change fderiv ℝ _ 0 (X,0) = _ at hx
  change fderiv ℝ _ 0 (0,1) = _ at hm
  simp only [focusTrace, focusDet, hx, hm]
  exact ⟨by ring, by ring, by ring⟩

theorem focus_good_jet {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f)
    (h : IsFocusAtOrigin (xx f) (xy f) (yy f)) : GoodJet (jet f 0 X Y) := by
  rintro _ hb _
  obtain ⟨_,_,_,_,_,_,_,ht,hd,hc⟩ := h
  obtain ⟨ht',hd',hc'⟩ := horizontal_invariants hf hb
  rw [ht'] at ht
  rw [hd'] at hd
  rw [hc'] at hc
  exact ⟨neg_ne_zero.mp ht, sub_ne_zero.mp (right_ne_zero_of_mul (ne_of_gt hd)),
    (sub_ne_zero.mp (ne_of_lt hc)).symm⟩

private theorem nonzero_of_hessian {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) {p : Plane}
    (hn : fderiv ℝ (fderiv ℝ f) p ≠ 0) : xx f p ≠ 0 ∨ xy f p ≠ 0 ∨ yy f p ≠ 0 := by
  by_contra! h
  apply hn
  apply ContinuousLinearMap.ext
  intro u
  apply ContinuousLinearMap.ext
  intro w
  simp [hessian_apply hf, h.1, h.2.1, h.2.2]

private theorem on_closure_frame {f : Plane → ℝ} {U : Set Plane}
    (h : OneFocusOval f U) {p : Plane} (hp : p ∈ closure U) {u w : Plane}
    (hu : SlopeFrame u w) : GoodJet (jet f p u w) := by
  intro ha hb hk
  have hs := special_jet h.smooth hu ha hb hk
  have hbd : p ∈ frontier U := by
    rw [h.domain_open.frontier_eq]
    exact ⟨hp, fun hi => (h.positive_det p hi).ne' hs.1⟩
  obtain rfl := (h.unique_special p hbd).mp hs
  obtain ⟨hx, hxy, hy, _⟩ := h.horizontal
  have haa := ha
  rw [pd_pd_eq h.smooth, hessian_apply h.smooth, hx, hxy, hy] at ha
  have huz : u.2 = 0 := by nlinarith [sq_nonneg u.2]
  have he : u = X ∧ w = Y := by
    rcases hu with ⟨m,rfl,rfl⟩ | ⟨m,rfl,rfl⟩
    · exact ⟨Prod.ext rfl huz, rfl⟩
    · exact (one_ne_zero huz).elim
  obtain ⟨rfl,rfl⟩ := he
  exact focus_good_jet h.smooth h.focus haa hb hk

/-- On the chosen oval all jets are good: only the origin can be special,
and there the focus test rules out every forbidden invariant. -/
theorem general_on_closure {f : Plane → ℝ} {U : Set Plane} (h : OneFocusOval f U) :
    ∀ p ∈ closure U, GeneralAt f p := by
  intro p hp
  refine ⟨?_, fun m => on_closure_frame h hp (.inl ⟨m,rfl,rfl⟩),
    fun m => on_closure_frame h hp (.inr ⟨m,rfl,rfl⟩)⟩
  by_cases hU : p ∈ U
  · have hd := h.positive_det p hU
    by_contra! he
    simp [D, he.1, he.2.1] at hd
  · have hbd : p ∈ frontier U := by
      rw [h.domain_open.frontier_eq]
      exact ⟨hp, hU⟩
    exact nonzero_of_hessian h.smooth (h.regular p hbd).2.2

private theorem good_frame {f : Plane → ℝ} {p u w : Plane}
    (hg : GeneralAt f p) (hu : SlopeFrame u w) : GoodJet (jet f p u w) := by
  rcases hu with ⟨m,rfl,rfl⟩ | ⟨m,rfl,rfl⟩
  · exact hg.2.1 m
  · exact hg.2.2 m

/-- Every singular nonzero Hessian has a kernel frame in one of the two charts. -/
theorem kernel_frame {f : Plane → ℝ} {p : Plane} (hf : ContDiff ℝ ∞ f)
    (hg : GeneralAt f p) (hD : D f p = 0) :
    ∃ u w, SlopeFrame u w ∧ pd u (pd u f) p = 0 ∧ pd u (pd w f) p = 0 ∧
      pd w (pd w f) p ≠ 0 := by
  by_cases hyy : yy f p = 0
  · have hxy : xy f p = 0 := by
      unfold D at hD
      rw [hyy] at hD
      nlinarith
    have hxx := (hg.1.resolve_right (not_or.mpr ⟨not_not.mpr hxy,not_not.mpr hyy⟩))
    exact ⟨Y, X, .inr ⟨0, rfl, rfl⟩, hyy, by rw [pd_comm hf Y X]; exact hxy, hxx⟩
  · let m := -xy f p / yy f p
    have h : SlopeFrame (1,m) Y := .inl ⟨m,rfl,rfl⟩
    have hb : pd (1,m) (pd Y f) p = 0 := by
      rw [pd_pd_eq hf, hessian_apply hf]
      simp [Y, m, mul_div_cancel₀ _ hyy]
    have hzero : pd (1,m) (pd (1,m) f) p * yy f p = 0 := by
      simpa [frame_D hf h, hb, yy] using hD
    exact ⟨_, _, h, (mul_eq_zero.mp hzero).resolve_right hyy, hb, hyy⟩

/-- At a parabolic point the rank is one and the determinant cuts the zero
level transversely. A zero differential would force two vanishing third
derivatives, excluded by the generic jet condition. -/
theorem regular_of_general {f : Plane → ℝ} {p : Plane} (hf : ContDiff ℝ ∞ f)
    (hg : GeneralAt f p) (hD : D f p = 0) :
    fderiv ℝ (D f) p ≠ 0 ∧ fderiv ℝ (fderiv ℝ f) p ≠ 0 := by
  obtain ⟨u,w,h,ha,hb,hc⟩ := kernel_frame hf hg hD
  constructor
  · intro hz
    have vanishes (v : Plane) : pd v (pd u (pd u f)) p = 0 := by
      have he := frame_derivative hf h ha hb v
      rw [hz] at he
      exact (mul_eq_zero.mp he.symm).resolve_left hc
    exact (good_frame hg h ha hb (vanishes u)).1 (vanishes w)
  · intro hz
    rw [pd_pd_eq hf, hz] at hc
    exact hc rfl

private theorem third_vanish {f : Plane → ℝ} {p u w : Plane} (hf : ContDiff ℝ ∞ f)
    (hs : Special f p) (h : SlopeFrame u w) (ha : pd u (pd u f) p = 0)
    (hb : pd u (pd w f) p = 0) (hc : pd w (pd w f) p ≠ 0) :
    pd u (pd u (pd u f)) p = 0 := by
  obtain ⟨_,z,hz,ht,hk⟩ := hs
  obtain ⟨s,t,rfl⟩ := h.spans z
  have hker := frame_kernel hf h ha hb
  have ht0 : t = 0 := by
    have he := congrArg (fun a : Plane →L[ℝ] ℝ => a w) hk
    simp [hker, ← pd_pd_eq hf, hc] at he
    exact he
  subst t
  have hs0 : s ≠ 0 := by
    intro h
    simp [h] at hz
  rw [zero_smul, add_zero, map_smul, smul_eq_mul, frame_derivative hf h ha hb] at ht
  exact (mul_eq_zero.mp ((mul_eq_zero.mp ht).resolve_left hs0)).resolve_left hc

/-- Translate p to the origin and use u and w as the coordinate axes. -/
def adapted (f : Plane → ℝ) (p u w z : Plane) : ℝ :=
  f (p + z.1 • u + z.2 • w)

theorem smooth_adapted {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (p u w : Plane) :
    ContDiff ℝ ∞ (adapted f p u w) := by
  unfold adapted
  fun_prop

theorem pd_adapted {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (p u w v : Plane) :
    pd v (adapted f p u w) = adapted (pd (v.1 • u + v.2 • w) f) p u w := by
  let A : Plane →L[ℝ] Plane := (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight u
  let B : Plane →L[ℝ] Plane := (ContinuousLinearMap.snd ℝ ℝ ℝ).smulRight w
  funext z
  have hz : HasFDerivAt (fun q : Plane => p + q.1 • u + q.2 • w) (A + B) z := by
    have ht := ((hasFDerivAt_const (𝕜 := ℝ) p z).fun_add A.hasFDerivAt).fun_add B.hasFDerivAt
    rw [zero_add] at ht
    exact ht
  have he := ((hf.differentiable (by simp) _).hasFDerivAt.comp z hz).fderiv
  change fderiv ℝ (f ∘ fun q : Plane => p + q.1 • u + q.2 • w) z v = _
  rw [he]
  rfl

private theorem pd_adapted_X {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (p u w : Plane) :
    pd X (adapted f p u w) = adapted (pd u f) p u w := by
  simp [pd_adapted hf, X]

private theorem pd_adapted_Y {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (p u w : Plane) :
    pd Y (adapted f p u w) = adapted (pd w f) p u w := by
  simp [pd_adapted hf, Y]

theorem jet_adapted {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (p u w : Plane) :
    jet (adapted f p u w) 0 X Y = jet f p u w := by
  unfold jet
  simp (disch := repeat' first | apply smooth_pd | exact hf) only [pd_adapted_X, pd_adapted_Y]
  simp [adapted]

private theorem nondegenerate_horizontal {g : Plane → ℝ} (hg : ContDiff ℝ ∞ g)
    (h : GoodJet (jet g 0 X Y)) (ha : xx g 0 = 0) (hb : xy g 0 = 0)
    (hk : pd X (xx g) 0 = 0) : NondegenerateLift g := by
  obtain ⟨ht, hd, hi⟩ := h ha hb hk
  change pd Y (xx g) 0 ≠ 0 at ht
  have h1 : ContDiff ℝ ∞ (xx g) := smooth_pd X (smooth_pd X hg)
  have h2 : ContDiff ℝ ∞ (xy g) := smooth_pd X (smooth_pd Y hg)
  have h3 : ContDiff ℝ ∞ (yy g) := smooth_pd Y (smooth_pd Y hg)
  have hQ (v : SlopeSpace) :
      fderiv ℝ (slopeQ (xx g) (xy g) (yy g)) 0 v = pd Y (xx g) 0 * v.1.2 := by
    rw [d_slopeQ h1 h2 h3]
    simp [slopeQ, hb]
    change fderiv ℝ (xx g) 0 v.1 = _
    rw [fderiv_apply, hk, zero_mul, zero_add]
  obtain ⟨htr,hde,hdi⟩ := horizontal_invariants hg hb
  refine ⟨smooth_slopeQ h1 h2 h3, smooth_slopeField h1 h2 h3, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [slopeQ, ha]
  · rw [hQ]
    exact mul_ne_zero ht one_ne_zero
  · intro v
    rw [hQ, mul_eq_zero, or_iff_right ht]
  · unfold slopeField
    simp [hQ, X]
  · intro x m
    rw [horizontal_linearization hg hb]
  · rw [htr]
    exact neg_ne_zero.mpr ht
  · rw [hde]
    exact mul_ne_zero two_ne_zero (sub_ne_zero.mpr hd)
  · rw [hdi]
    exact sub_ne_zero.mpr hi.symm

private theorem adapted_jet_special {f : Plane → ℝ} {p u w : Plane}
    (hf : ContDiff ℝ ∞ f) (hg : GeneralAt f p) (hs : Special f p)
    (h : SlopeFrame u w) (hu : fderiv ℝ (fderiv ℝ f) p u = 0) :
    let g := adapted f p u w
    xx g 0 = 0 ∧ xy g 0 = 0 ∧ yy g 0 ≠ 0 ∧ pd X (xx g) 0 = 0 := by
  have ha : pd u (pd u f) p = 0 := by rw [pd_pd_eq hf, hu]; rfl
  have hb : pd u (pd w f) p = 0 := by rw [pd_pd_eq hf, hu]; rfl
  have hc : pd w (pd w f) p ≠ 0 := by
    intro he
    apply (regular_of_general hf hg hs.1).1
    apply ContinuousLinearMap.ext
    intro v
    rw [frame_derivative hf h ha hb, he, zero_mul]
    rfl
  have hk := third_vanish hf hs h ha hb hc
  have hj := jet_adapted hf p u w
  exact ⟨(congrArg Prod.fst hj).trans ha,
    (congrArg (fun j : Jet => j.2.1) hj).trans hb,
    (congrArg (fun j : Jet => j.2.2.1) hj).trans_ne hc,
    (congrArg (fun j : Jet => j.2.2.2.1) hj).trans hk⟩


/-- At every special point, every chart aligned with the kernel has a
regular lifted surface and a nondegenerate singularity with simple spectrum. -/
theorem special_of_general_in_frame {f : Plane → ℝ} {p u w : Plane}
    (hf : ContDiff ℝ ∞ f) (hg : GeneralAt f p) (hs : Special f p)
    (h : SlopeFrame u w) (hu : fderiv ℝ (fderiv ℝ f) p u = 0) :
    NondegenerateLift (adapted f p u w) := by
  obtain ⟨ha,hb,_,hk⟩ := adapted_jet_special hf hg hs h hu
  have hgj : GoodJet (jet (adapted f p u w) 0 X Y) := by
    rw [jet_adapted hf]
    exact good_frame hg h
  exact nondegenerate_horizontal (smooth_adapted hf p u w) hgj ha hb hk

theorem special_of_general {f : Plane → ℝ} {p : Plane} (hf : ContDiff ℝ ∞ f)
    (hg : GeneralAt f p) (hs : Special f p) :
    ∃ u w, SlopeFrame u w ∧ NondegenerateLift (adapted f p u w) := by
  obtain ⟨u,w,h,ha,hb,_⟩ := kernel_frame hf hg hs.1
  exact ⟨u,w,h,special_of_general_in_frame hf hg hs h (frame_kernel hf h ha hb)⟩

theorem special_kernel_lift {f : Plane → ℝ} {p : Plane} (hf : ContDiff ℝ ∞ f)
    (hg : GeneralAt f p) (hs : Special f p) :
    ∃ u w, SlopeFrame u w ∧ fderiv ℝ (fderiv ℝ f) p u = 0 ∧
      NondegenerateLift (adapted f p u w) := by
  obtain ⟨u,w,h,ha,hb,_⟩ := kernel_frame hf hg hs.1
  have hu := frame_kernel hf h ha hb
  exact ⟨u,w,h,hu,special_of_general_in_frame hf hg hs h hu⟩

private theorem pd_D_entry {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (u : Plane) :
    pd u (D f) = fun p =>
      xx f p * pd u (yy f) p + yy f p * pd u (xx f) p -
      (xy f p * pd u (xy f) p + xy f p * pd u (xy f) p) := by
  have ha : ContDiff ℝ ∞ (xx f) := smooth_pd X (smooth_pd X hf)
  have hb : ContDiff ℝ ∞ (xy f) := smooth_pd X (smooth_pd Y hf)
  have hc : ContDiff ℝ ∞ (yy f) := smooth_pd Y (smooth_pd Y hf)
  funext p
  unfold D
  simp only [sq]
  rw [pd_sub (ha.mul hc) (hb.mul hb), pd_mul ha hc, pd_mul hb hb]

/-- The simple contact test is the transverse Hessian entry times half
the determinant of the linearized characteristic field. -/
theorem tangency_invariant {g : Plane → ℝ} (hg : ContDiff ℝ ∞ g)
    (ha : xx g 0 = 0) (hb : xy g 0 = 0) (hk : pd X (xx g) 0 = 0) :
    tangency g 0 = 0 ∧ 2 * pd X (tangency g) 0 =
      yy g 0 * focusDet (xx g) (xy g) (yy g) := by
  have h1 : ContDiff ℝ ∞ (xx g) := smooth_pd X (smooth_pd X hg)
  have h2 : ContDiff ℝ ∞ (xy g) := smooth_pd X (smooth_pd Y hg)
  have h3 : ContDiff ℝ ∞ (yy g) := smooth_pd Y (smooth_pd Y hg)
  have hD : ContDiff ℝ ∞ (D g) := (h1.mul h3).sub (h2.pow 2)
  have hDX : pd X (D g) 0 = 0 := by simp [pd_D_entry hg, ha, hb, hk]
  have hDY : pd Y (D g) 0 = yy g 0 * pd Y (xx g) 0 := by simp [pd_D_entry hg, ha, hb]
  have hDXX : pd X (pd X (D g)) 0 =
      yy g 0 * pd X (pd X (xx g)) 0 - 2 * pd Y (xx g) 0 ^ 2 := by
    have h1' := smooth_pd X h1
    have h2' := smooth_pd X h2
    have h3' := smooth_pd X h3
    rw [pd_D_entry hg X, pd_sub ((h1.mul h3').add (h3.mul h1')) ((h2.mul h2').add (h2.mul h2')),
      pd_add (h1.mul h3') (h3.mul h1'), pd_add (h2.mul h2') (h2.mul h2'),
      pd_mul h1 h3', pd_mul h3 h1', pd_mul h2 h2', ha, hb, hk, mixed_third hg]
    ring
  constructor
  · simp [tangency, hDX, hb]
  unfold tangency
  rw [pd_sub ((smooth_pd X hD).mul h3) ((smooth_pd Y hD).mul h2), pd_mul (smooth_pd X hD) h3,
    pd_mul (smooth_pd Y hD) h2, hDX, hDY, hDXX, hb, mixed_third hg,
    (horizontal_invariants hg hb).2.1]
  ring

theorem simple_special_in_frame {f : Plane → ℝ} {p u w : Plane}
    (hf : ContDiff ℝ ∞ f) (hg : GeneralAt f p) (hs : Special f p)
    (h : SlopeFrame u w) (hu : fderiv ℝ (fderiv ℝ f) p u = 0) :
    tangency (adapted f p u w) 0 = 0 ∧ pd X (tangency (adapted f p u w)) 0 ≠ 0 := by
  obtain ⟨ha,hb,hc,hk⟩ := adapted_jet_special hf hg hs h hu
  obtain ⟨_,_,_,_,_,_,_,_,hd,_⟩ := special_of_general_in_frame hf hg hs h hu
  obtain ⟨hz,he⟩ := tangency_invariant (smooth_adapted hf p u w) ha hb hk
  exact ⟨hz, right_ne_zero_of_mul (he.trans_ne (mul_ne_zero hc hd))⟩


end Arnold1997_6
