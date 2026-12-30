module
public import OpenChamber
public import Parity

/-! # The product of the minima varies continuously -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped Real
variable {n r : ℕ}

def minima (a : Coeff n) : Set Circle := {z | D a z = 0 ∧ 0 < slope (D a) z}

theorem minima_finite (a : Coeff n) : (minima a).Finite :=
  (D_finite_zeros a).subset (fun _ hx => hx.1)

def rootProduct (a : Coeff n) : Circle := ∏ z ∈ (minima_finite a).toFinset, z

theorem twice_minima {a : Coeff n} (ha : a ∈ chamber n r) :
    2 * (minima a).ncard = r := (morse_even ha.2).symm.trans ha.1

/-- Near one polynomial, label a simple minimum by the arc containing it.
The choice outside that neighborhood has no effect on continuity at the center. -/
private theorem local_minimum {a : Coeff n} {x : Circle} (hx : x ∈ minima a) {U : Set Circle}
    (hU : U ∈ 𝓝 x) :
    ∃ f : Coeff n → Circle, ContinuousAt f a ∧ ∀ᶠ b in 𝓝 a, f b ∈ U ∧ f b ∈ minima b := by
  obtain ⟨V,ho,hV,hs,h⟩ := simple_arc hx.1 hx.2.ne' hU
  let f (b : Coeff n) := Classical.epsilon fun z => z ∈ V ∧ D b z = 0
  have hf : ∀ᶠ b in 𝓝 a, f b ∈ V ∧ D b (f b) = 0 ∧ ∀ z ∈ V, D b z = 0 → f b = z := by
    filter_upwards [h] with b hb
    obtain ⟨y,hy,he,_,hu⟩ := hb
    have hh : f b ∈ V ∧ D b (f b) = 0 :=
      Classical.epsilon_spec (show ∃ z ∈ V, D b z = 0 from ⟨y,hy,he⟩)
    exact ⟨hh.1,hh.2,fun z hz hz' => (hu _ hh.1 hh.2).symm.trans (hu _ hz hz')⟩
  have he : f a = x := hf.self_of_nhds.2.2 _ hV hx.1
  have hc : ContinuousAt f a := by
    rw [ContinuousAt,he]
    refine tendsto_def.mpr fun W hW => ?_
    obtain ⟨S,_,_,hsub,h'⟩ := simple_arc hx.1 hx.2.ne' (inter_mem (ho.mem_nhds hV) hW)
    filter_upwards [hf,h'] with b hb hb'
    obtain ⟨z,hz,hz',_⟩ := hb'
    change f b ∈ W
    exact (hb.2.2 z (hsub hz).1 hz').symm ▸ (hsub hz).2
  have hp : ∀ᶠ b in 𝓝 a, 0 < slope (D b) (f b) := by
    have hc' : ContinuousAt (fun b : Coeff n => slope (D b) (f b)) a :=
      continuous_slope_D.continuousAt.comp (continuousAt_id.prodMk_nhds hc)
    exact hc'.eventually (eventually_gt_nhds (show 0 < slope (D a) (f a) by rw [he]; exact hx.2))
  refine ⟨f,hc,?_⟩
  filter_upwards [hf,hp] with b hb hbp
  exact ⟨hs hb.1,hb.2.1,hbp⟩

theorem continuousAt_rootProduct {a : Coeff n} (ha : a ∈ chamber n r) :
    ContinuousAt rootProduct a := by
  classical
  let S := minima a
  let : Fintype S := (minima_finite a).fintype
  obtain ⟨U,hU,hd⟩ := (minima_finite a).t2_separation
  have h (x : S) := local_minimum x.property ((hU x.val).2.mem_nhds (hU x.val).1)
  choose f hf hmin using h
  have hp : ContinuousAt (fun b => ∏ i : S, f i b) a := by
    exact tendsto_finsetProd _ fun i _ => hf i
  apply hp.congr
  filter_upwards [(isOpen_chamber n r).mem_nhds ha,eventually_all.mpr hmin] with b hb hm
  let F := fun i : S => f i b
  have hi : Function.Injective F := by
    intro i j he
    apply Subtype.ext
    by_contra hne
    have hj : F i ∈ U j.val := he.symm ▸ (show F j ∈ U j.val from (hm j).1)
    exact disjoint_left.mp (hd i.property j.property hne) (hm i).1 hj
  have he : F '' univ = minima b := by
    apply eq_of_subset_of_ncard_le _ _ (minima_finite b)
    · rintro _ ⟨i,_,rfl⟩
      exact (hm i).2
    · rw [ncard_image_of_injective _ hi, ncard_coe]
      have he₁ := twice_minima ha
      have he₂ := twice_minima hb
      dsimp [S]
      omega
  have he' : Finset.univ.image F = (minima_finite b).toFinset := by
    apply Finset.coe_injective
    simpa only [Finset.coe_image,Finset.coe_univ,Set.Finite.coe_toFinset] using he
  unfold rootProduct
  rw [← he',Finset.prod_image hi.injOn]

theorem continuous_rootProduct (n r : ℕ) :
    Continuous (fun a : ↥(chamber n r) => rootProduct a.val) :=
  continuous_iff_continuousAt.mpr fun a =>
    (continuousAt_rootProduct a.property).comp continuousAt_subtypeVal

end Arnold2001_5
