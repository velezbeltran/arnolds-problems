module

public import Perturbation

/-!
# Panov's two questions in Arnold 1997-6, p. 119

A smooth graph on the whole plane, with regular parabolic data everywhere,
has a bounded positive Hessian component bounded by a smooth connected
oval. Its only special point is an elliptic focus. We classify singularities
by the determinant of the linearized characteristic field in an adapted
slope chart, counting every special point on the selected boundary.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open Set
open scoped ContDiff

/-- Precise genericity verified everywhere on the plane. -/
structure GenericParabolicData (f : Plane → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ f
  regular : ∀ p : Plane, D f p = 0 →
    fderiv ℝ (D f) p ≠ 0 ∧ fderiv ℝ (fderiv ℝ f) p ≠ 0
  charts : ∀ p : Plane, Special f p → ∃ u w, SlopeFrame u w ∧ fderiv ℝ (fderiv ℝ f) p u = 0
  simple : ∀ p : Plane, Special f p → ∀ u w, SlopeFrame u w →
    fderiv ℝ (fderiv ℝ f) p u = 0 →
    NondegenerateLift (adapted f p u w) ∧
    tangency (adapted f p u w) 0 = 0 ∧ pd X (tangency (adapted f p u w)) 0 ≠ 0

theorem generic_data {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ∀ p, GeneralAt f p) : GenericParabolicData f := by
  refine ⟨hf, fun p => regular_of_general hf (hg p), ?_, ?_⟩
  · intro p hs
    obtain ⟨u,w,h,k,_⟩ := special_kernel_lift hf (hg p) hs
    exact ⟨u,w,h,k⟩
  · intro p hs u w h k
    exact ⟨special_of_general_in_frame hf (hg p) hs h k,
      simple_special_in_frame hf (hg p) hs h k⟩

/-- The sign of this determinant gives the index at a nondegenerate zero. -/
def liftDet (f : Plane → ℝ) (p u w : Plane) :=
  let g := adapted f p u w
  focusDet (xx g) (xy g) (yy g)

def elliptic (f : Plane → ℝ) (U : Set Plane) :=
  {p ∈ frontier U | Special f p ∧ ∃ u w, SlopeFrame u w ∧
    fderiv ℝ (fderiv ℝ f) p u = 0 ∧ 0 < liftDet f p u w}

def hyperbolic (f : Plane → ℝ) (U : Set Plane) :=
  {p ∈ frontier U | Special f p ∧ ∃ u w, SlopeFrame u w ∧
    fderiv ℝ (fderiv ℝ f) p u = 0 ∧ liftDet f p u w < 0}

theorem slopeQ_hessian {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (p : Plane) (m : ℝ) :
    slopeQ (xx f) (xy f) (yy f) (p,m) = fderiv ℝ (fderiv ℝ f) p (1,m) (1,m) := by
  rw [hessian_apply hf]
  simp only [slopeQ]
  ring

theorem origin_frame {f U} (h : OneFocusOval f U) {u w} (hu : SlopeFrame u w)
    (hk : fderiv ℝ (fderiv ℝ f) 0 u = 0) : u = X ∧ w = Y := by
  have he := hessian_apply h.smooth 0 u Y
  rw [hk, h.horizontal.1, h.horizontal.2.1, h.horizontal.2.2.1] at he
  have huz : u.2 = 0 := by simpa [Y] using he.symm
  rcases hu with ⟨m,rfl,rfl⟩ | ⟨m,rfl,rfl⟩
  · exact ⟨Prod.ext rfl huz, rfl⟩
  · exact (one_ne_zero huz).elim

theorem liftDet_positive {f U} (h : OneFocusOval f U) {u w} (hu : SlopeFrame u w)
    (hk : fderiv ℝ (fderiv ℝ f) 0 u = 0) : 0 < liftDet f 0 u w := by
  obtain ⟨rfl,rfl⟩ := origin_frame h hu hk
  have he : adapted f 0 X Y = f := by
    funext p
    have hh : (0 : Plane) + p.1 • X + p.2 • Y = p := by ext <;> simp [X,Y]
    unfold adapted
    rw [hh]
  obtain ⟨_,_,_,_,_,_,_,_,hd,_⟩ := h.focus
  simpa [liftDet,he] using hd

theorem point_sets {f U} (h : OneFocusOval f U) (hg : GenericParabolicData f) :
    elliptic f U = {0} ∧ hyperbolic f U = ∅ := by
  constructor
  · ext p
    constructor
    · rintro ⟨hp,hs,_⟩
      exact (h.unique_special p hp).mp hs
    · rintro (rfl : p = 0)
      have hs := (h.unique_special 0 h.origin).mpr rfl
      obtain ⟨u,w,hu,hk⟩ := hg.charts 0 hs
      exact ⟨h.origin, hs, u, w, hu, hk, liftDet_positive h hu hk⟩
  · apply Set.eq_empty_of_forall_notMem
    rintro p ⟨hp,hs,u,w,hu,hk,hneg⟩
    obtain rfl := (h.unique_special p hp).mp hs
    exact (liftDet_positive h hu hk).not_gt hneg

/-- Panov's existence question, with the complete point sets on the chosen oval. -/
theorem panov_answer :
    ∃ (f : Plane → ℝ) (U : Set Plane), GenericParabolicData f ∧ OneFocusOval f U ∧
      elliptic f U = {0} ∧ hyperbolic f U = ∅ := by
  obtain ⟨e,_,t,h,hg⟩ := generic_example
  have hgen := generic_data h.smooth hg
  exact ⟨exampleGraph e t, region, hgen, h, point_sets h hgen⟩

/-- Even for a bounded disk with positive definite Hessian and finite special
point sets, the proposed lower bound on the hyperbolic count fails. -/
theorem panov_inequality_false :
    ¬ ∀ (f : Plane → ℝ) (U : Set Plane), GenericParabolicData f →
      IsOpen U → IsConnected U → Bornology.IsBounded U →
      (∀ p ∈ U, 0 < D f p) →
      (∀ p ∈ U, ∀ u : Plane, u ≠ 0 → 0 < fderiv ℝ (fderiv ℝ f) p u u) →
      (∀ p ∈ U, connectedComponentIn {q | 0 < D f q} p = U) →
      IsConnected (frontier U) → (∀ p ∈ frontier U, D f p = 0) →
      (elliptic f U).Finite → (hyperbolic f U).Finite →
      (elliptic f U).ncard ≤ (hyperbolic f U).ncard := by
  intro hall
  obtain ⟨f,U,hg,h,he,hh⟩ := panov_answer
  have hi := hall f U hg h.domain_open h.domain_connected h.bounded h.positive_det
    h.positive_definite h.component h.boundary_connected (fun p hp => (h.regular p hp).1)
  simp [he,hh] at hi

end Arnold1997_6
