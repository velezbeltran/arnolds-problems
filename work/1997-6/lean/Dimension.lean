module

public import Mathlib.Analysis.Calculus.Implicit
public import Mathlib.Analysis.Calculus.ContDiff.RCLike
public import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# Dimension of the exceptional parameters

The zero fiber of a submersion lies locally in a Lipschitz image of
the kernel of its derivative. The Hausdorff dimension bound is local
in a second-countable space and passes to every linear projection.
Only points of the chosen subset of the fiber need be regular.
-/

@[expose] public section

namespace Arnold1997_6
open Filter Set Module
open scoped Topology ContDiff

variable {E Y P : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y] [FiniteDimensional ℝ Y]
  [NormedAddCommGroup P] [NormedSpace ℝ P]

omit [FiniteDimensional ℝ Y] in
private theorem kernel_dimension (L : E →L[ℝ] Y) (hs : Function.Surjective L) :
    finrank ℝ L.ker = finrank ℝ E - finrank ℝ Y := by
  have hr : LinearMap.range L.toLinearMap = ⊤ := LinearMap.range_eq_top.mpr hs
  have h := L.toLinearMap.finrank_range_add_finrank_ker
  rw [hr, finrank_top] at h
  change finrank ℝ (LinearMap.ker L.toLinearMap) = _
  omega

/-- A subset of a single regular fiber satisfies the codimension bound. -/
theorem dimH_submersion_zero {F : E → Y} {S : Set E}
    (hs : ∀ x ∈ S, ContDiffAt ℝ ∞ F x) (hz : ∀ x ∈ S, F x = 0)
    (hsurj : ∀ x ∈ S, Function.Surjective (fderiv ℝ F x)) :
    dimH S ≤ ↑(finrank ℝ E - finrank ℝ Y : ℕ) := by
  have := FiniteDimensional.completeSpace ℝ E
  by_contra! h
  obtain ⟨x, hx, hbig⟩ := exists_mem_nhdsWithin_lt_dimH_of_lt_dimH h
  let L := fderiv ℝ F x
  have hf : HasStrictFDerivAt F L x := (hs x hx).hasStrictFDerivAt_fderiv (by simp)
  have hL : L.range = ⊤ := L.range_eq_top_of_surjective (hsurj x hx)
  let g := hf.implicitFunction F L hL (F x)
  let chart := hf.implicitToOpenPartialHomeomorph F L hL
  obtain ⟨K, U, hU, hLip⟩ := (hf.to_implicitFunction hL).exists_lipschitzOnWith
  have hchart : Tendsto (fun y => (chart y).2) (𝓝 x) (𝓝 0) := by
    have ht : Tendsto chart (𝓝 x) (𝓝 (chart x)) :=
      chart.continuousAt (hf.mem_implicitToOpenPartialHomeomorph_source hL)
    simpa only [chart, hf.implicitToOpenPartialHomeomorph_self hL] using ht.snd_nhds
  have hnb : g '' U ∈ 𝓝[S] x := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (hchart hU),
      mem_nhdsWithin_of_mem_nhds (hf.eq_implicitFunction hL)] with y hy hUy heq
    refine ⟨(chart y).2, hUy, ?_⟩
    change hf.implicitFunction F L hL (F x) (chart y).2 = y
    rw [show F x = F y from (hz x hx).trans (hz y hy).symm]
    exact heq
  apply (hbig _ hnb).not_ge
  calc
    dimH (g '' U) ≤ dimH U := hLip.dimH_image_le
    _ ≤ dimH (univ : Set L.ker) := dimH_mono (subset_univ _)
    _ = ↑(finrank ℝ E - finrank ℝ Y : ℕ) := by
      rw [Real.dimH_univ_eq_finrank, kernel_dimension L (hsurj x hx)]

theorem dimH_submersion_image {F : E → Y} (π : E →L[ℝ] P) {S : Set E}
    (hs : ∀ x ∈ S, ContDiffAt ℝ ∞ F x) (hz : ∀ x ∈ S, F x = 0)
    (hsurj : ∀ x ∈ S, Function.Surjective (fderiv ℝ F x)) :
    dimH (π '' S) ≤ ↑(finrank ℝ E - finrank ℝ Y : ℕ) :=
  (π.lipschitzWith.dimH_image_le S).trans (dimH_submersion_zero hs hz hsurj)

theorem dimH_submersion_image_lt {F : E → Y} (π : E →L[ℝ] P) {S : Set E}
    (hs : ∀ x ∈ S, ContDiffAt ℝ ∞ F x) (hz : ∀ x ∈ S, F x = 0)
    (hsurj : ∀ x ∈ S, Function.Surjective (fderiv ℝ F x))
    (hP : 0 < finrank ℝ P) (hd : finrank ℝ E < finrank ℝ Y + finrank ℝ P) :
    dimH (π '' S) < finrank ℝ P := by
  refine lt_of_le_of_lt (dimH_submersion_image π hs hz hsurj) ?_
  exact Nat.cast_lt.mpr (by omega)

end Arnold1997_6
