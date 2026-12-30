module
public import PlaneGood
public import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! # Persistence of finite lists of plane critical points -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Topology MvPolynomial Arnold1983_4.Stationary

structure SmoothPath (F : ℝ → Poly2) : Prop where
  value : Continuous (fun z : ℝ × Pt => eval z.2 (F z.1))
  grad : ∀ i, ContDiff ℝ 1 (fun z : ℝ × Pt => eval z.2 (pderiv i (F z.1)))
  matrix : ∀ i j, Continuous (fun z : ℝ × Pt => eval z.2 (pderiv j (pderiv i (F z.1))))

def field (F : ℝ → Poly2) (z : ℝ × Pt) : Pt := fun i => eval z.2 (pderiv i (F z.1))

variable {F : ℝ → Poly2} {x : Pt}

private theorem lift_field (hs : SmoothPath F) (hn : nonsingular (F 0) x) :
    Filter.map (fun z : ℝ × Pt => (z.1,field F z)) (𝓝 (0,x)) = 𝓝 (0,field F (0,x)) := by
  have hc : ContDiff ℝ 1 (field F) := contDiff_pi.mpr hs.grad
  have hf := hc.hasStrictFDerivAt (x := (0,x)) one_ne_zero
  have hd := (hasStrictFDerivAt_fst (𝕜 := ℝ) (p := ((0:ℝ),x))).prodMk hf
  apply hd.map_nhds_eq_of_surj
  apply LinearMap.range_eq_top.mpr
  apply LinearMap.surjective_of_injective
  apply (injective_iff_map_eq_zero _).mpr
  rintro ⟨t,v⟩ hv
  have ht : t = 0 := congrArg Prod.fst hv
  subst t
  have h0 : fderiv ℝ (field F) (0,x) (0,v) = 0 := congrArg Prod.snd hv
  have hv0 : v = 0 := by
    apply hn
    intro i
    have hh := ((hasFDerivAt_apply (𝕜 := ℝ) i (field F (0,x))).comp _ hf.hasFDerivAt).comp x
      (hasFDerivAt_prodMk_right (𝕜 := ℝ) (0:ℝ) x)
    let L := fderiv ℝ (fun z => eval z (pderiv i (F 0))) x
    have hL : L v = 0 := by
      have e := hh.fderiv
      change fderiv ℝ _ x = _ at e
      rw [show L = _ from e]
      exact congrFun h0 i
    have he : (∑ j, v j • (Pi.single j (1:ℝ) : Pt)) = v := by
      funext j
      simp [Finset.sum_apply,Pi.single_apply]
    rw [← he,map_sum] at hL
    simp only [eval_pderiv,map_smul,smul_eq_mul,L] at hL ⊢
    simpa only [mul_comm] using hL
  exact Prod.ext rfl hv0

set_option maxHeartbeats 800000 in
theorem SmoothPath.persists (hs : SmoothPath F) {peak : Prop} (h : Good (F 0) x peak)
    {U : Set Pt} (hu : U ∈ 𝓝 x) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∃ y ∈ U, Good (F t) y peak := by
  have hc : Continuous (fun z : ℝ × Pt => Regular.hess (F z.1) z.2) :=
    continuous_matrix hs.matrix
  have hn : ∀ᶠ z : ℝ × Pt in 𝓝 (0,x), nonsingular (F z.1) z.2 := by
    simp only [Regular.nonsingular_iff_det]
    exact hc.matrix_det.continuousAt.eventually_ne (Regular.nonsingular_iff_det.mp h.2.1)
  by_cases hp : peak
  · rw [nhds_prod_eq] at hn
    obtain ⟨A,hA,W,hW,hsub⟩ := mem_prod_iff.mp hn
    have hm := maximum_iff.mp ⟨h.2.2 hp,h.2.1⟩
    have hst := strict_of_pos hm.1 hm.2
    filter_upwards [hA,Bound.persists (F := fun t y => eval y (F t)) hs.value hst
      (inter_mem hu hW)] with t ht he
    obtain ⟨y,hy,hmy⟩ := he
    exact ⟨y,hy.1,critical_of_localMax hmy,hsub (a := (t,y)) (show (t,y) ∈ A ×ˢ W from ⟨ht,hy.2⟩),fun _ => hmy⟩
  · have hu' : Prod.snd ⁻¹' U ∈ 𝓝 ((0:ℝ),x) := continuous_snd.continuousAt hu
    have hv := Filter.image_mem_map (m := fun z : ℝ × Pt => (z.1,field F z)) (inter_mem hu' hn)
    have hz : field F (0,x) = 0 := funext h.1
    rw [lift_field hs h.2.1,hz] at hv
    have hc' : Continuous (fun t : ℝ => (t,(0:Pt))) := continuous_id.prodMk continuous_const
    filter_upwards [(hc'.continuousAt (x := 0)) hv] with t ht
    rcases ht with ⟨⟨s,y⟩,⟨hy,hn'⟩,he⟩
    simp only [Prod.mk.injEq] at he
    obtain ⟨rfl,he⟩ := he
    exact ⟨y,hy,fun i => congrFun he i,hn',fun ha => absurd ha hp⟩
