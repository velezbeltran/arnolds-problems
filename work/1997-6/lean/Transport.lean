module

public import Certificate

/-!
# Preserving the selected oval under perturbations of the exterior

Equality on the open interior gives equality of derivatives there. Smoothness
then extends those identities through the boundary, including the fourth
partials defining the focus.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff

private structure Agree (f g : Plane → ℝ) : Prop where
  left : ContDiff ℝ ∞ f
  right : ContDiff ℝ ∞ g
  eq : Set.EqOn f g region

namespace Agree
variable {f g s t : Plane → ℝ}

private theorem closed (h : Agree f g) : Set.EqOn f g (closure region) :=
  h.eq.closure h.left.continuous h.right.continuous

private theorem partialEq (h : Agree f g) (u : Plane) : Agree (pd u f) (pd u g) := by
  refine ⟨smooth_pd u h.left, smooth_pd u h.right, ?_⟩
  intro p hp
  have e := h.eq.eventuallyEq_of_mem (open_region.mem_nhds hp)
  exact congrArg (fun L : Plane →L[ℝ] ℝ => L u) e.fderiv_eq

private theorem derivative (h : Agree f g) :
    Set.EqOn (fderiv ℝ f) (fderiv ℝ g) (closure region) := by
  have e : Set.EqOn (fderiv ℝ f) (fderiv ℝ g) region :=
    fun _ hp => (h.eq.eventuallyEq_of_mem (open_region.mem_nhds hp)).fderiv_eq
  exact e.closure (h.left.continuous_fderiv (by simp)) (h.right.continuous_fderiv (by simp))

private theorem hessian (h : Agree f g) :
    Set.EqOn (fderiv ℝ (fderiv ℝ f)) (fderiv ℝ (fderiv ℝ g)) (closure region) := by
  intro p hp
  apply ContinuousLinearMap.ext
  intro u
  apply ContinuousLinearMap.ext
  intro w
  rw [← pd_pd_eq h.left, ← pd_pd_eq h.right]
  exact ((h.partialEq w).partialEq u).closed hp

private theorem mul (h : Agree f g) (k : Agree s t) :
    Agree (fun p => f p * s p) (fun p => g p * t p) :=
  ⟨h.left.mul k.left, h.right.mul k.right, fun _ hp => congrArg₂ _ (h.eq hp) (k.eq hp)⟩

private theorem sub (h : Agree f g) (k : Agree s t) :
    Agree (fun p => f p - s p) (fun p => g p - t p) :=
  ⟨h.left.sub k.left, h.right.sub k.right, fun _ hp => congrArg₂ _ (h.eq hp) (k.eq hp)⟩

private theorem determinant (h : Agree f g) : Agree (D f) (D g) := by
  have a := (h.partialEq X).partialEq X
  have b := (h.partialEq Y).partialEq X
  have c := (h.partialEq Y).partialEq Y
  unfold D xx xy yy
  simp only [sq]
  exact (a.mul c).sub (b.mul b)

private theorem contact (h : Agree f g) : Agree (tangency f) (tangency g) := by
  have b := (h.partialEq Y).partialEq X
  have c := (h.partialEq Y).partialEq Y
  exact ((h.determinant.partialEq X).mul c).sub ((h.determinant.partialEq Y).mul b)

end Agree

/-- The construction can be changed arbitrarily outside the selected
component so long as the resulting function is globally smooth. -/
theorem transport_oval {e : ℝ} (he : 0 < e) (h : OneFocusOval (graph F e) region)
    {g : Plane → ℝ} (hg : ContDiff ℝ ∞ g) (heq : Set.EqOn g (graph F e) region) :
    OneFocusOval g region := by
  have eq : Agree g (graph F e) := ⟨hg, h.smooth, heq⟩
  have d := eq.determinant
  have hh := eq.hessian
  have a := (eq.partialEq X).partialEq X
  have b := (eq.partialEq Y).partialEq X
  have c := (eq.partialEq Y).partialEq Y
  have hpos : ∀ p ∈ region, 0 < D g p := by
    intro p hp
    rw [d.eq hp]
    exact h.positive_det p hp
  have hz : ∀ p ∈ oval, D g p = 0 := by
    rw [← frontier_region]
    intro p hp
    exact (d.closed (frontier_subset_closure hp)).trans (h.regular p hp).1
  have h0 := frontier_subset_closure h.origin
  have ha : xx g 0 = 0 := (a.closed h0).trans h.horizontal.1
  have hb : xy g 0 = 0 := (b.closed h0).trans h.horizontal.2.1
  have hc : yy g 0 = 1 := (c.closed h0).trans h.horizontal.2.2.1
  refine {
    smooth := hg
    domain_open := h.domain_open
    domain_connected := h.domain_connected
    bounded := h.bounded
    component := region_component _ hpos hz
    positive_det := hpos
    positive_definite := ?_
    boundary_connected := h.boundary_connected
    round_coordinates := h.round_coordinates
    regular := ?_
    origin := h.origin
    unique_special := ?_
    horizontal := ⟨ha,hb,hc,((d.partialEq X).closed h0).trans h.horizontal.2.2.2⟩
    simple_contact := ?_
    focus := ?_
  }
  · intro p hp u hu
    rw [hh (subset_closure hp)]
    exact h.positive_definite p hp u hu
  · intro p hp
    have hcl := frontier_subset_closure hp
    rw [d.closed hcl, d.derivative hcl, hh hcl]
    exact h.regular p hp
  · intro p hp
    have hcl := frontier_subset_closure hp
    unfold Special
    rw [d.closed hcl, d.derivative hcl, hh hcl]
    exact h.unique_special p hp
  · rw [eq.contact.closed h0, (eq.contact.partialEq X).closed h0]
    exact h.simple_contact
  · exact focus_of_jet _ _ _ a.left b.left c.left ha hb hc
      (((a.partialEq X).closed h0).trans (contact_XXX he))
      (((a.partialEq Y).closed h0).trans (contact_YXX he))
      (((b.partialEq X).closed h0).trans (contact_XXY he))
      ((((a.partialEq X).partialEq X).closed h0).trans (contact_XXXX he))

/-- Exact linearization, invariants and contact for every smooth extension. -/
theorem transport_matrix {e : ℝ} (he : 0 < e) {g : Plane → ℝ} (hg : ContDiff ℝ ∞ g)
    (heq : Set.EqOn g (graph F e) region) :
    (∀ x m : ℝ, fderiv ℝ (slopeField (xx g) (xy g) (yy g)) 0 ((x,0),m) =
      ((2*x + 2*m,0), -4*x - 3*m)) ∧
    focusTrace (xx g) (xy g) (yy g) = -1 ∧ focusDet (xx g) (xy g) (yy g) = 2 ∧
    focusTrace (xx g) (xy g) (yy g) ^ 2 - 4 * focusDet (xx g) (xy g) (yy g) = -7 ∧
    pd X (tangency g) 0 = 1 := by
  have eq : Agree g (graph F e) := ⟨hg, smooth_graph smooth_F he, heq⟩
  have h0 : (0 : Plane) ∈ closure region := by
    rw [closure_region]
    norm_num [closedRegion, R, v]
  have a := (eq.partialEq X).partialEq X
  have b := (eq.partialEq Y).partialEq X
  have c := (eq.partialEq Y).partialEq Y
  have hb := (b.closed h0).trans (contact_XY he)
  have hc := (c.closed h0).trans (contact_YY he)
  have hay := ((a.partialEq Y).closed h0).trans (contact_YXX he)
  have hbx := ((b.partialEq X).closed h0).trans (contact_XXY he)
  have haxx := (((a.partialEq X).partialEq X).closed h0).trans (contact_XXXX he)
  obtain ⟨ht,hd,hdisc⟩ := focus_invariants a.left b.left c.left hb hc hay hbx haxx
  exact ⟨slope_linearization a.left b.left c.left hb hc hay hbx haxx, ht, hd, hdisc,
    ((eq.contact.partialEq X).closed h0).trans (simple_jet he).2.2.2⟩

end Arnold1997_6
