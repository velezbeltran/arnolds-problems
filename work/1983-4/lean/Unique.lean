module
public import Board
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# The two color classes are unique up to exchange

Remove the finitely many vertices. This leaves a connected space. If two
colorings agree on one component, the union of the closures of all
components where they agree cannot meet the analogous disagreement set
away from a vertex. They must therefore agree on every component.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4
open Wiring
open scoped Classical
variable {n : ℕ} {m b : Fin n → ℝ} {p q z : Plane}

private def vertices (m b : Fin n → ℝ) : Set Plane :=
  {z | ∃ i j, i ≠ j ∧ height m b i z.1 = z.2 ∧ height m b j z.1 = z.2}

private theorem vertices_finite (hd : Distinct m b) : (vertices m b).Finite := by
  let f := fun ij : Fin n × Fin n =>
    (crossX m b ij.1 ij.2,height m b ij.1 (crossX m b ij.1 ij.2))
  apply (Set.finite_range f).subset
  rintro ⟨x,y⟩ ⟨i,j,hij,hi,hj⟩
  change m i*x+b i = y at hi
  change m j*x+b j = y at hj
  have hne : m j ≠ m i := by
    intro h
    rw [h] at hj
    exact hij (hd i j h.symm (by linarith))
  have he : crossX m b i j = x := by
    rw [crossX,div_eq_iff (sub_ne_zero.mpr hne)]
    linarith
  exact ⟨(i,j),by simp only [f,he,Prod.mk.injEq,true_and]; exact hi⟩

private theorem dense_off (m b : Fin n → ℝ) : Dense (offLines m b) := by
  intro p
  apply Metric.mem_closure_iff.mpr
  intro ε he
  obtain ⟨y,⟨h₁,h₂⟩,hn⟩ :=
    (Set.Ioo_infinite (show p.2 < p.2+ε by linarith)).exists_notMem_finite
      (Set.finite_range (fun i => height m b i p.1))
  refine ⟨(p.1,y), fun i hi => hn ⟨i,hi⟩, ?_⟩
  simp only [Prod.dist_eq, dist_self, max_lt_iff,Real.dist_eq]
  exact ⟨he,abs_lt.mpr ⟨by linarith,by linarith⟩⟩

private theorem off_not_vertex (hp : p ∈ offLines m b) : p ∉ vertices m b := by
  rintro ⟨i,_,_,hi,_⟩
  exact hp i hi

private theorem along (hp : p ∈ offLines m b) (hq : q ∈ offLines m b)
    (hpz : z ∈ closure (regionAt m b p)) (hqz : z ∈ closure (regionAt m b q))
    (hv : z ∉ vertices m b) :
    regionAt m b p = regionAt m b q ∨ adjacent (graph m b) p q := by
  by_cases hz : ∀ i, height m b i z.1 ≠ z.2
  · left
    have he : below m b p = below m b q := by
      ext i
      exact (closure_side hp hpz (hz i)).trans (closure_side hq hqz (hz i)).symm
    rw [regionAt_eq_cell hp,regionAt_eq_cell hq,he]
  · push Not at hz
    obtain ⟨i,hi⟩ := hz
    by_cases h : regionAt m b p = regionAt m b q
    · exact .inl h
    exact .inr ⟨hp,hq,h,z,⟨hpz,hqz⟩,i,hi,fun j hj =>
      Classical.byContradiction fun e => hv ⟨j,i,e,hj,hi⟩⟩

/-- Closed union of the cells meeting A, including their boundaries. -/
private def cover (m b : Fin n → ℝ) (A : Set Plane) : Set Plane :=
  ⋃ s ∈ {s | (cell m b s ∩ A).Nonempty}, closure (cell m b s)

private theorem close_cover (m b : Fin n → ℝ) (A : Set Plane) : IsClosed (cover m b A) :=
  (Set.toFinite _).isClosed_biUnion fun _ _ => isClosed_closure

private theorem mem_cover {A : Set Plane} :
    z ∈ cover m b A ↔ ∃ p ∈ offLines m b, p ∈ A ∧ z ∈ closure (regionAt m b p) := by
  simp only [cover,Set.mem_iUnion,Set.mem_ofPred_eq]
  constructor
  · rintro ⟨s,⟨p,hp,hA⟩,hz⟩
    obtain ⟨ho,rfl⟩ := mem_cell_iff.mp hp
    exact ⟨p,ho,hA,by rwa [regionAt_eq_cell ho]⟩
  · rintro ⟨p,hp,hA,hz⟩
    rw [regionAt_eq_cell hp] at hz
    exact ⟨below m b p,⟨p,mem_cell_iff.mpr ⟨hp,rfl⟩,hA⟩,hz⟩

private theorem in_cover {A : Set Plane} (hp : p ∈ offLines m b) (ha : p ∈ A) :
    p ∈ cover m b A := mem_cover.mpr ⟨p,hp,ha,subset_closure (mem_connectedComponentIn hp)⟩

private theorem same_paint {paint : Plane → Bool} (hc : Checkerboard (graph m b) paint)
    (hp : p ∈ offLines m b) (hq : q ∈ offLines m b)
    (he : regionAt m b p = regionAt m b q) : paint p = paint q := by
  have h : p ∈ regionAt m b q := he ▸ mem_connectedComponentIn hp
  exact hc.1 q hq p h

theorem checkerboard_unique {a d : Plane → Bool} (hd : Distinct m b)
    (ha : Checkerboard (graph m b) a) (hc : Checkerboard (graph m b) d) :
    (∀ p ∈ offLines m b, a p = d p) ∨ (∀ p ∈ offLines m b, a p ≠ d p) := by
  let A := {p | a p = d p}
  have hdense : offLines m b ⊆ cover m b A ∪ cover m b Aᶜ := by
    intro p hp
    by_cases he : a p = d p
    · exact .inl (in_cover hp he)
    · exact .inr (in_cover hp he)
  have full : (vertices m b)ᶜ ⊆ cover m b A ∪ cover m b Aᶜ :=
    fun p _ => closure_minimal hdense ((close_cover _ _ _).union (close_cover _ _ _))
      (dense_off m b p)
  have dis : (vertices m b)ᶜ ∩ (cover m b A ∩ cover m b Aᶜ) = ∅ := by
    apply Set.eq_empty_of_forall_notMem
    rintro z ⟨hz,hp,hq⟩
    obtain ⟨p,hpo,hpA,hpz⟩ := mem_cover.mp hp
    obtain ⟨q,hqo,hqA,hqz⟩ := mem_cover.mp hq
    change a p = d p at hpA
    change a q ≠ d q at hqA
    rcases along hpo hqo hpz hqz hz with h|h
    · exact hqA ((same_paint ha hpo hqo h).symm.trans
        (hpA.trans (same_paint hc hpo hqo h)))
    · have ha' := ha.2 p q h
      have hd' := hc.2 p q h
      rw [hpA] at ha'
      cases hx : d p <;> cases hy : a q <;> cases hw : d q <;>
        simp_all only [ne_eq, Bool.false_eq_true, Bool.true_eq_false, not_false_eq_true,
          not_true_eq_false]
  have hdim : 1 < Module.rank ℝ Plane := by
    apply Module.one_lt_rank_of_one_lt_finrank
    simp [Plane,Module.finrank_prod]
  have conn := ((vertices_finite hd).countable.isPathConnected_compl_of_one_lt_rank hdim).isConnected
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp conn.isPreconnected _ _
    (close_cover _ _ _) (close_cover _ _ _) full dis with ht|ht
  · left
    intro p hp
    by_contra he
    have hv := off_not_vertex hp
    exact Set.notMem_empty p (dis ▸ ⟨hv,ht hv,in_cover hp he⟩)
  · right
    intro p hp he
    have hv := off_not_vertex hp
    exact Set.notMem_empty p (dis ▸ ⟨hv,in_cover hp he,ht hv⟩)

theorem graph_imbalance (hd : Distinct m b) {paint : Plane → Bool}
    (hc : Checkerboard (graph m b) paint) :
    imbalance (graph m b) paint = (excess m b).natAbs := by
  rw [← standard_imbalance]
  rcases checkerboard_unique hd hc (standard_checkerboard m b) with h|h
  · have e (t : Bool) : painted (graph m b) paint t = painted (graph m b) (standard m b) t := by
      ext R
      constructor
      · rintro ⟨p,hp,rfl,ht⟩
        exact ⟨p,hp,rfl,(h p hp).symm.trans ht⟩
      · rintro ⟨p,hp,rfl,ht⟩
        exact ⟨p,hp,rfl,(h p hp).trans ht⟩
    rw [imbalance,imbalance,e,e]
  · have e (t : Bool) :
        painted (graph m b) paint t = painted (graph m b) (standard m b) (!t) := by
      have iff (p : Plane) (hp : p ∈ offLines m b) : paint p = t ↔ standard m b p = !t := by
        have he := h p hp
        revert he
        cases paint p <;> cases standard m b p <;> cases t <;> decide
      ext R
      constructor
      · rintro ⟨p,hp,rfl,ht⟩
        exact ⟨p,hp,rfl,(iff p hp).mp ht⟩
      · rintro ⟨p,hp,rfl,ht⟩
        exact ⟨p,hp,rfl,(iff p hp).mpr ht⟩
    rw [imbalance,imbalance,e,e]
    rw [← neg_sub,Int.natAbs_neg]
    rfl

end Arnold1983_4
