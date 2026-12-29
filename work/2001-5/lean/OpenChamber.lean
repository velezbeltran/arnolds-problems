module
public import Morse

/-! # Stability of the count on the Morse locus -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped Real
variable {n r : ℕ}

/-- A simple zero persists uniquely on a small arc for all nearby coefficients. -/
theorem simple_arc {a : Coeff n} {x : Circle} (hx : D a x = 0)
    (hs : slope (D a) x ≠ 0) {U : Set Circle} (hU : U ∈ 𝓝 x) :
    ∃ V : Set Circle, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∀ᶠ b in 𝓝 a, ∃ y ∈ V, D b y = 0 ∧ slope (D b) y ≠ 0 ∧
        ∀ w ∈ V, D b w = 0 → y = w := by
  let X : ℝ → Circle := fun t => x * Circle.exp t
  have X0 : X 0 = x := by simp [X]
  have hX : Continuous X := by unfold X; fun_prop
  let c := slope (D a) x
  let f (b : Coeff n) (t : ℝ) := c * D b (X t)
  let g (b : Coeff n) (t : ℝ) := c * slope (D b) (X t)
  have hg : Continuous (fun p : Coeff n × ℝ => g p.1 p.2) :=
    continuous_const.mul (continuous_slope_D.comp (continuous_fst.prodMk (hX.comp continuous_snd)))
  have hf (b : Coeff n) (t : ℝ) : HasDerivAt (f b) (g b t) t :=
    (hasDerivAt_D_shift b x t).const_mul _
  have hpos : {p : Coeff n × ℝ | 0 < g p.1 p.2} ∈ 𝓝 (a,0) :=
    hg.continuousAt.eventually (eventually_gt_nhds
      (show 0 < g a 0 by rw [show g a 0 = c * c by simp [g,c,X0], ← sq]; exact sq_pos_of_ne_zero hs))
  obtain ⟨A,hA,B,hB,hAB⟩ := mem_nhds_prod_iff.mp hpos
  have hXU : X ⁻¹' U ∈ 𝓝 (0:ℝ) := hX.continuousAt.preimage_mem_nhds (by rw [X0]; exact hU)
  obtain ⟨δ,hδ,hsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (inter_mem hB hXU)
  rw [Real.closedBall_eq_Icc, zero_sub, zero_add] at hsub
  have hg' (b : Coeff n) (hb : b ∈ A) (t : ℝ) (ht : t ∈ Icc (-δ) δ) : 0 < g b t :=
    hAB (show (b,t) ∈ A ×ˢ B from ⟨hb,(hsub ht).1⟩)
  have hm (b : Coeff n) (hb : b ∈ A) : StrictMonoOn (f b) (Icc (-δ) δ) :=
    strictMonoOn_of_deriv_pos (convex_Icc _ _)
      (fun t _ => (hf b t).continuousAt.continuousWithinAt)
      (fun t ht => by rw [(hf b t).deriv]; exact hg' b hb t (interior_subset ht))
  have hcont (t : ℝ) : Continuous (fun b : Coeff n => f b t) :=
    continuous_const.mul (continuous_D.comp (continuous_id.prodMk continuous_const))
  have hne : -δ < (0:ℝ) := neg_neg_of_pos hδ
  have hle : -δ ≤ δ := (hne.trans hδ).le
  have h0 : (0:ℝ) ∈ Icc (-δ) δ := ⟨hne.le,hδ.le⟩
  have ha := hm a (mem_of_mem_nhds hA)
  have he : f a 0 = 0 := by simp [f,X0,hx]
  have hlo : f a (-δ) < 0 := (ha (left_mem_Icc.mpr hle) h0 hne).trans_eq he
  have hhi : 0 < f a δ := he.symm.trans_lt (ha h0 (right_mem_Icc.mpr hle) hδ)
  refine ⟨X '' Ioo (-δ) δ,
    (IsOpenMap.comp (isOpenMap_mul_left x) isLocalHomeomorph_circleExp.isOpenMap) _ isOpen_Ioo,
    ⟨0,⟨hne,hδ⟩,X0⟩,image_subset_iff.mpr (fun _ ht => (hsub (Ioo_subset_Icc_self ht)).2),?_⟩
  filter_upwards [hA,(hcont (-δ)).continuousAt.eventually (eventually_lt_nhds hlo),
    (hcont δ).continuousAt.eventually (eventually_gt_nhds hhi)] with b hb hbl hbh
  have hcont' : Continuous (f b) := continuous_iff_continuousAt.mpr fun t => (hf b t).continuousAt
  obtain ⟨t,ht,ht0⟩ := intermediate_value_Icc hle hcont'.continuousOn
    (show 0 ∈ Icc (f b (-δ)) (f b δ) from ⟨hbl.le,hbh.le⟩)
  have htl : -δ < t := ht.1.lt_of_ne (by rintro rfl; exact hbl.ne ht0)
  have hth : t < δ := ht.2.lt_of_ne (by rintro rfl; exact hbh.ne' ht0)
  refine ⟨X t,⟨t,⟨htl,hth⟩,rfl⟩,(mul_eq_zero.mp ht0).resolve_left hs,
    right_ne_zero_of_mul (hg' b hb t ht).ne',?_⟩
  rintro _ ⟨u,hu,rfl⟩ hu0
  exact congrArg X ((hm b hb).injOn ht (Ioo_subset_Icc_self hu) (by rw [ht0]; simp [f,hu0]))

theorem morse_zeros_finite {a : Coeff n} (ha : ∀ z, D a z = 0 → slope (D a) z ≠ 0) :
    {z | D a z = 0}.Finite := by
  have hc : Continuous (D a) := continuous_D.comp (continuous_const.prodMk continuous_id)
  apply (isClosed_eq hc continuous_const).isCompact.finite
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨V,hV,hxV,_,h⟩ := simple_arc hx (ha x hx) (univ_mem : univ ∈ 𝓝 x)
  obtain ⟨y,_,_,_,hy⟩ := h.self_of_nhds
  refine ⟨V,hV,subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hxV,hx⟩)⟩
  exact fun z hz => (hy z hz.1 hz.2).symm.trans (hy x hxV hx)

/-- No new zeros can appear away from the selected arcs. -/
private theorem no_new_zeros {a : Coeff n} {V : Set Circle} (hV : IsOpen V)
    (ha : ∀ z, D a z = 0 → z ∈ V) :
    ∀ᶠ b in 𝓝 a, ∀ z, D b z = 0 → z ∈ V := by
  let S : Set (Coeff n × Circle) := {p | D p.1 p.2 = 0} ∩ Prod.snd ⁻¹' Vᶜ
  have hc : IsClosed (Prod.fst '' S) := isClosedMap_fst_of_compactSpace _
    ((isClosed_eq continuous_D continuous_const).inter (hV.isClosed_compl.preimage continuous_snd))
  have ha' : a ∈ (Prod.fst '' S)ᶜ := by
    rintro ⟨⟨b,z⟩,⟨hz,hz'⟩,he⟩
    change b = a at he
    subst b
    exact hz' (ha z hz)
  filter_upwards [hc.isOpen_compl.mem_nhds ha'] with b hb z hz
  by_contra hn
  exact hb ⟨(b,z),⟨hz,hn⟩,rfl⟩

theorem isOpen_chamber (n r : ℕ) : IsOpen (chamber n r) := by
  rw [isOpen_iff_mem_nhds]
  intro a ha
  let Z := {x | D a x = 0}
  have hZ : Z.Finite := morse_zeros_finite ha.2
  let : Finite Z := hZ.to_subtype
  obtain ⟨U,hU,hd⟩ := hZ.t2_separation
  have h (x : Z) := simple_arc x.property (ha.2 x.val x.property)
    ((hU x.val).2.mem_nhds (hU x.val).1)
  choose V ho hx hsub hp using h
  have hm : ∀ᶠ b in 𝓝 a, ∀ i : Z, ∃ y ∈ V i, D b y = 0 ∧ slope (D b) y ≠ 0 ∧
      ∀ w ∈ V i, D b w = 0 → y = w := eventually_all.mpr hp
  have hn := no_new_zeros (a := a) (isOpen_iUnion ho)
    (fun z hz => mem_iUnion.mpr ⟨⟨z,hz⟩,hx _⟩)
  filter_upwards [hm,hn] with b hb hb'
  choose y hy he hs hu using hb
  have hcover (z : Circle) (hz : D b z = 0) : ∃ i, y i = z := by
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hb' z hz)
    exact ⟨i,hu i z hi hz⟩
  refine ⟨?_,?_⟩
  · rw [← ha.1]
    symm
    refine Set.ncard_congr (fun x h => y ⟨x,h⟩) (fun _ _ => he _) ?_ ?_
    · intro x w h1 h2 heq
      by_contra hn'
      have hw := hsub ⟨w,h2⟩ (hy ⟨w,h2⟩)
      rw [← heq] at hw
      exact disjoint_left.mp (hd h1 h2 hn') (hsub ⟨x,h1⟩ (hy ⟨x,h1⟩)) hw
    · intro z hz
      obtain ⟨i,hi⟩ := hcover z hz
      exact ⟨i.val,i.property,hi⟩
  · intro z hz
    obtain ⟨i,rfl⟩ := hcover z hz
    exact hs i

/-- The number of simple roots is constant on every connected subset
of the complement of the non-Morse discriminant. -/
theorem subset_chamber_of_preconnected {S : Set (Coeff n)} {a : Coeff n} {r : ℕ}
    (hc : IsPreconnected S) (hm : ∀ b ∈ S, ∀ z, D b z = 0 → slope (D b) z ≠ 0)
    (ha : a ∈ S) (hr : a ∈ chamber n r) : S ⊆ chamber n r := by
  let V := ⋃ k ∈ ({r} : Set ℕ)ᶜ, chamber n k
  have hv : IsOpen V := isOpen_biUnion fun k _ => isOpen_chamber n k
  refine hc.subset_left_of_subset_union (isOpen_chamber n r) hv ?_ ?_ ⟨a,ha,hr⟩
  · refine disjoint_left.mpr fun b hb hb' => ?_
    obtain ⟨k,hk,hbk⟩ := mem_iUnion₂.mp hb'
    exact hk (hbk.1.symm.trans hb.1)
  · intro b hb
    by_cases h : {z | D b z = 0}.ncard = r
    · exact Or.inl ⟨h,hm b hb⟩
    · exact Or.inr (mem_iUnion₂.mpr ⟨_,h,rfl,hm b hb⟩)

end Arnold2001_5
