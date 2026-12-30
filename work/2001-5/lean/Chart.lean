module
public import Limit

/-! # A closed parametrization by nonnegative factors -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Topology Filter
variable {k : ℕ}

abbrev Params (k : ℕ) := ↥(closure (Positive k))

theorem param_nonneg (t : Params k) : ∀ z, 0 ≤ weight t.val.1 t.val.2 z :=
  (Set.ext_iff.mp (closure_positive k) t.val).mp t.property

def offset (t : Params k) : ℝ := balance t.val.1 (weight t.val.1 t.val.2)

theorem offset_mem (t : Params k) : offset t ∈ Set.Ioo (-1) 1 :=
  balance_weight_mem (param_nonneg t)

theorem continuous_offset : Continuous (@offset k) :=
  continuous_balance_weight (c := fun t : Params k => t.val.1)
    (p := fun t => t.val.2) (by fun_prop) (by fun_prop) param_nonneg

def draw (t : Params k) : Coeff (k+1) :=
  (lowerData t.val.1 (offset t) t.val.2).2

theorem draw_spec (t : Params k) (z : Circle) :
    D (draw t) z = chord t.val.1 (offset t) z * weight t.val.1 t.val.2 z :=
  lowerData_eq ((balance_weight_iff _ (param_nonneg t)).mpr rfl) z

theorem continuous_draw : Continuous (@draw k) := by
  have hc : Continuous (fun t : Params k => ((t.val.1,offset t),t.val.2)) :=
    ((continuous_fst.comp continuous_subtypeVal).prodMk continuous_offset).prodMk
      (continuous_snd.comp continuous_subtypeVal)
  exact (continuous_lowerData.comp hc).snd

/-- No family of unbounded quotient coefficients can converge in the
original coefficient space. This applies also at multiple roots. -/
theorem closed_draw (k : ℕ) : IsClosedMap (@draw k) := by
  intro S hS
  apply IsSeqClosed.isClosed
  intro a b ha hb
  choose t ht he using ha
  let data : ℕ → Circle × Set.Icc (-1:ℝ) 1 := fun i =>
    ((t i).val.1,⟨offset (t i),Set.Ioo_subset_Icc_self (offset_mem _)⟩)
  obtain ⟨⟨x,r⟩,φ,hφ,hlim⟩ := CompactSpace.tendsto_subseq data
  have hc : Tendsto (fun i => (t (φ i)).val.1) atTop (𝓝 x) := hlim.fst_nhds
  have hs : Tendsto (fun i => offset (t (φ i))) atTop (𝓝 r.val) :=
    (continuous_subtypeVal.tendsto _).comp hlim.snd_nhds
  obtain ⟨q,hq⟩ := quotient_limit (p := fun i => (t (φ i)).val.2)
    hc hs (hb.comp hφ.tendsto_atTop) r.property (fun i z => by
      rw [Function.comp_apply,← he]; exact draw_spec _ _)
  have hpair : Tendsto (fun i => (t (φ i)).val) atTop (𝓝 (x,q)) := hc.prodMk_nhds hq
  have hxq : (x,q) ∈ closure (Positive k) :=
    isClosed_closure.mem_of_tendsto hpair (Eventually.of_forall fun i => (t (φ i)).property)
  let w : Params k := ⟨(x,q),hxq⟩
  have hw : Tendsto (t ∘ φ) atTop (𝓝 w) := tendsto_subtype_rng.mpr hpair
  refine ⟨w,hS.mem_of_tendsto hw (Eventually.of_forall fun i => ht _),?_⟩
  apply tendsto_nhds_unique ((continuous_draw.tendsto w).comp hw)
  have eq : draw ∘ (t ∘ φ) = a ∘ φ := funext fun i => he _
  rw [eq]
  exact hb.comp hφ.tendsto_atTop

theorem draw_positive {t : Params k} (h : t.val ∈ Positive k) :
    draw t ∈ chamber (k+1) 2 := by
  obtain ⟨u,v,hd⟩ := chord_exists t.val.1 (offset_mem t)
  exact chamber_two_iff.mpr ⟨u,v,positive_crossings hd (draw_spec t) h⟩

theorem chamber_draw {a : Coeff (k+1)} (ha : a ∈ chamber (k+1) 2) :
    ∃ t : Params k, t.val ∈ Positive k ∧ draw t = a := by
  obtain ⟨u,v,huv⟩ := chamber_two_iff.mp ha
  have h := chord_data huv.1
  obtain ⟨p,hp⟩ := divide_D (b := a) h ((huv.2.2.2 _).mpr (.inl rfl))
    ((huv.2.2.2 _).mpr (.inr rfl))
  have hn : (center u v,p) ∈ Positive k := crossings_positive h huv hp
  let t : Params k := ⟨(center u v,p),subset_closure hn⟩
  have hs : level u v = offset t := by
    apply (balance_weight_iff _ (param_nonneg t)).mp
    exact (congrArg avg (funext hp)).symm.trans (avg_D a)
  refine ⟨t,hn,D_injective (funext fun z => ?_)⟩
  rw [draw_spec,← hs,hp]

def positivePart (k : ℕ) : Set (Params k) := {t | t.val ∈ Positive k}

theorem draw_image (k : ℕ) : draw '' positivePart k = chamber (k+1) 2 := by
  ext a
  exact ⟨by rintro ⟨t,ht,rfl⟩; exact draw_positive ht, chamber_draw⟩

theorem draw_range (k : ℕ) : Set.range (@draw k) = closure (chamber (k+1) 2) := by
  have hd : Dense (positivePart k) := by
    apply Subtype.dense_iff.mpr
    apply closure_mono
    exact fun t ht => ⟨⟨t,subset_closure ht⟩,ht,rfl⟩
  rw [← draw_image, (closed_draw k).closure_image_eq_of_continuous continuous_draw,
    hd.closure_eq, Set.image_univ]

end Arnold2001_5
