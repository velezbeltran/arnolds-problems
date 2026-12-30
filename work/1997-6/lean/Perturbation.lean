module

public import Incidence
public import Transport
public import Generic
public import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# Genericity on the entire plane

In place of modifying the interior by a small polynomial multiple of R⁵,
use a smooth multiplier flat on the closed disk. It is strictly positive
on the entire exterior. Thus the jet argument works there and the graph
on the chosen component is left unchanged.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open Set Filter Topology
open scoped ContDiff

def exteriorWeight (p : Plane) : ℝ := expNegInvGlue (-R p)

theorem smooth_weight : ContDiff ℝ ∞ exteriorWeight :=
  expNegInvGlue.contDiff.comp smooth_R.neg

def exampleGraph (e : ℝ) := perturb (graph F e) exteriorWeight

theorem unchanged (e : ℝ) (t : Coeff) :
    EqOn (exampleGraph e t) (graph F e) closedRegion := by
  intro p hp
  change 0 ≤ R p at hp
  simp [exampleGraph, perturb, exteriorWeight, expNegInvGlue.zero_of_nonpos (neg_nonpos.mpr hp)]

theorem dense_examples {e : ℝ} (he : 0 < e) (h : OneFocusOval (graph F e) region) :
    Dense {t : Coeff | OneFocusOval (exampleGraph e t) region ∧
      ∀ p : Plane, GeneralAt (exampleGraph e t) p} := by
  refine (dense_general h.smooth smooth_weight).mono ?_
  intro t ht
  have heq : EqOn (exampleGraph e t) (graph F e) region :=
    (unchanged e t).mono (fun q hq => (show 0 < R q from hq).le)
  have ho := transport_oval he h (smooth_perturb h.smooth smooth_weight t) heq
  refine ⟨ho, fun p => ?_⟩
  by_cases hp : p ∈ closedRegion
  · exact general_on_closure ho p (closure_region.symm ▸ hp)
  · change ¬ 0 ≤ R p at hp
    exact ht p (expNegInvGlue.pos_of_pos (neg_pos.mpr (lt_of_not_ge hp))).ne'

theorem generic_example :
    ∃ e : ℝ, 0 < e ∧ ∃ t : Coeff, OneFocusOval (exampleGraph e t) region ∧
      ∀ p : Plane, GeneralAt (exampleGraph e t) p := by
  obtain ⟨e,h,he⟩ := (one_focus_family.and self_mem_nhdsWithin).exists
  exact ⟨e,he,(dense_examples he h).nonempty⟩

end Arnold1997_6
