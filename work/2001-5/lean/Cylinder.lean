module
public import Chart
public import Uniqueness
public import ZeroSet
public import OpenChamber

/-!
# The open two-point chamber, its closure and its frontier

Nonnegative weights parametrize the entire closure. The minimum value
of the weight is a half-line coordinate, zero precisely on the frontier.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Topology
variable {k : ℕ}

theorem draw_injective : Function.Injective (@draw k) := by
  intro p q he
  have h := factor_unique (D_dense_nonzero (draw p)) (param_nonneg p) (param_nonneg q)
    (draw_spec p) (fun z => by rw [he]; exact draw_spec q z)
  exact Subtype.ext (Prod.ext h.1 h.2.2)

theorem embedding_draw (k : ℕ) : IsClosedEmbedding (@draw k) :=
  IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_draw draw_injective
    (closed_draw k)

theorem draw_mem (p : Params k) : draw p ∈ chamber (k+1) 2 ↔ p.val ∈ Positive k := by
  refine ⟨fun h => ?_, draw_positive⟩
  obtain ⟨t,ht,he⟩ := chamber_draw h
  rwa [← draw_injective he]

theorem draw_frontier (p : Params k) :
    draw p ∈ frontier (chamber (k+1) 2) ↔ p.val ∉ Positive k := by
  rw [frontier,(isOpen_chamber _ _).interior_eq, ← draw_range,Set.mem_sdiff, draw_mem]
  exact and_iff_right ⟨p,rfl⟩

def openChart (k : ℕ) : ↥(chamber (k+1) 2) ≃ₜ Circle × Aux k := by
  let inc := Set.inclusion (subset_closure (s := Positive k))
  have hi : IsEmbedding (draw ∘ inc) :=
    (embedding_draw k).isEmbedding.comp (IsEmbedding.inclusion _)
  have he : Set.range (draw ∘ inc) = chamber (k+1) 2 := by
    rw [Set.range_comp,show Set.range inc = positivePart k from Set.range_inclusion _,draw_image]
  exact (Homeomorph.setCongr he.symm).trans
    (hi.toHomeomorph.symm.trans (positiveHomeo k))

theorem param_iff {p : Circle × Aux k} :
    p ∈ closure (Positive k) ↔ 0 ≤ p.2.1 + weightMin p.1 p.2.2 := by
  constructor
  · exact fun hp => closure_minimal (t := {q : Circle × Aux k |
        0 ≤ q.2.1 + weightMin q.1 q.2.2}) (fun _ h => (positive_iff.mp h).le)
        (isClosed_le continuous_const continuous_weightTotal) hp
  · intro hp
    rw [closure_positive]
    intro z
    have hw := weight_cont p.1 ((0,p.2.2) : Aux k)
    have hz : weightMin p.1 p.2.2 ≤ weight p.1 (0,p.2.2) z :=
      csInf_le (isCompact_univ.image hw).bddBelow (Set.mem_image_of_mem _ (Set.mem_univ z))
    have he : weight p.1 p.2 z = p.2.1 + weight p.1 (0,p.2.2) z := by
      simp only [weight,zero_add,add_assoc]
    rw [he]
    exact hp.trans (add_le_add_right hz _)

/-- The nonnegative coordinate is the minimum value of the factor. -/
def closedParam (k : ℕ) : Params k ≃ₜ Circle × Set.Ici (0:ℝ) × Coeff k where
  toFun p := (p.val.1, ⟨_, param_iff.mp p.property⟩, p.val.2.2)
  invFun p := ⟨(p.1, p.2.1.val - weightMin p.1 p.2.2, p.2.2),
    param_iff.mpr (by simpa only [sub_add_cancel,Set.mem_Ici] using p.2.1.property)⟩
  left_inv p := by apply Subtype.ext; simp only [add_sub_cancel_right]
  right_inv p := by
    exact Prod.ext rfl (Prod.ext (Subtype.ext (sub_add_cancel _ _)) rfl)
  continuous_toFun :=
    Continuous.prodMk (by fun_prop) (Continuous.prodMk
      (((continuous_weightTotal (k := k)).comp continuous_subtypeVal).subtype_mk _)
      (by fun_prop))
  continuous_invFun := by
    apply Continuous.subtype_mk
    have hf : Continuous (fun p : Circle × Set.Ici (0:ℝ) × Coeff k =>
        ((p.1, p.2.1.val, p.2.2) : Circle × Aux k)) := by fun_prop
    have hc := continuous_weightFree.comp hf
    exact Continuous.prodMk continuous_fst (Continuous.prodMk
      (Continuous.sub (by fun_prop) hc) (continuous_snd.comp continuous_snd))

def closedChart (k : ℕ) :
    ↥(closure (chamber (k+1) 2)) ≃ₜ Circle × Set.Ici (0:ℝ) × Coeff k :=
  (Homeomorph.setCongr (draw_range k).symm).trans
    ((embedding_draw k).isEmbedding.toHomeomorph.symm.trans (closedParam k))

def rim (k : ℕ) (x : Circle × Coeff k) : Params k :=
  (closedParam k).symm (x.1, ⟨0,le_rfl⟩, x.2)

theorem rim_embed (k : ℕ) : IsEmbedding (rim k) := by
  let f : Circle × Coeff k → Circle × Set.Ici (0:ℝ) × Coeff k :=
    fun x => (x.1, ⟨0,le_rfl⟩,x.2)
  have hf : IsEmbedding f :=
    IsEmbedding.of_leftInverse (f := fun x => (x.1,x.2.2)) (fun _ => rfl)
      (by fun_prop) (by unfold f; fun_prop)
  exact (closedParam k).symm.isEmbedding.comp hf

theorem draw_rim (k : ℕ) : Set.range (draw ∘ rim k) = frontier (chamber (k+1) 2) := by
  ext a
  constructor
  · rintro ⟨x,rfl⟩
    apply (draw_frontier _).mpr
    rw [positive_iff]
    change ¬0 < 0 - weightMin x.1 x.2 + weightMin x.1 x.2
    simp
  · intro ha
    obtain ⟨p,rfl⟩ := (show a ∈ Set.range (@draw k) by
      rw [draw_range]; exact frontier_subset_closure ha)
    have hz := (draw_frontier _).mp ha
    rw [positive_iff, not_lt] at hz
    have he := le_antisymm hz (param_iff.mp p.property)
    refine ⟨(p.val.1,p.val.2.2),congrArg draw ?_⟩
    apply (closedParam k).injective
    rw [rim,Homeomorph.apply_symm_apply]
    exact Prod.ext rfl (Prod.ext (Subtype.ext he.symm) rfl)

def frontierChart (k : ℕ) : ↥(frontier (chamber (k+1) 2)) ≃ₜ Circle × Coeff k :=
  (Homeomorph.setCongr (draw_rim k).symm).trans
    ((embedding_draw k).isEmbedding.comp (rim_embed k)).toHomeomorph.symm

end Arnold2001_5
