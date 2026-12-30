module
public import PlanePersist
public import PlaneSeeds
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity

/-! # Finite sums with rational powers of a small parameter -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Topology MvPolynomial

private theorem smooth_eval (p : Poly2) : ContDiff ℝ 1 (fun z : ℝ × Pt => eval z.2 p) := by
  induction p using MvPolynomial.induction_on with
  | C c => simp only [eval_C]; fun_prop
  | add a b h g => simp only [map_add]; exact h.add g
  | mul_X a i h =>
    simp only [map_mul,eval_X]
    exact h.mul (by fun_prop)

theorem smooth_mono (p : Poly2) (n : ℕ) : SmoothPath (fun t => C (t^n) * p) := by
  constructor
  · simp only [map_mul,eval_C]
    exact (continuous_fst.pow _).mul (smooth_eval _).continuous
  · intro i
    simp only [pderiv_C_mul,map_mul,eval_C]
    exact (contDiff_fst.pow _).mul (smooth_eval _)
  · intro i j
    simp only [pderiv_C_mul,map_mul,eval_C]
    exact (continuous_fst.pow _).mul (smooth_eval _).continuous

variable {ι : Type}
theorem SmoothPath.sum (S : Finset ι) (F : ι → ℝ → Poly2)
    (h : ∀ i ∈ S, SmoothPath (F i)) : SmoothPath (fun t => ∑ i ∈ S, F i t) := by
  constructor
  · simp only [map_sum]
    exact continuous_finsetSum _ fun i hi => (h i hi).value
  · intro j
    simp only [map_sum]
    exact ContDiff.sum fun i hi => (h i hi).grad j
  · intro j l
    simp only [map_sum]
    exact continuous_finsetSum _ fun i hi => (h i hi).matrix j l

/-- Clear denominators only on the chart under consideration. -/
theorem clear_scales (S : Finset ι) (g : ι → ℚ) (hg : ∀ i ∈ S, 0 ≤ g i) :
    ∃ (R : ℝ) (n : ι → ℕ), 0 < R ∧ ∀ i ∈ S, R * n i = (g i : ℝ) := by
  classical
  let D := ∏ i ∈ S, (g i).den
  have hD : 0 < D := Finset.prod_pos fun i _ => (g i).den_pos
  have hd (i) : ∃ j : ℕ, i ∈ S → D = (g i).den * j := by
    by_cases hi : i ∈ S
    · obtain ⟨j,hj⟩ := Finset.dvd_prod_of_mem (fun i => (g i).den) hi
      exact ⟨j,fun _ => hj⟩
    · exact ⟨0,by simp [hi]⟩
  choose u hu using hd
  refine ⟨(D:ℝ)⁻¹,fun i => (g i).num.toNat * u i,by positivity,?_⟩
  intro i hi
  have hden := (g i).den_pos
  have hnum : 0 ≤ (g i).num := Rat.num_nonneg.mpr (hg i hi)
  rw [Rat.cast_def,Nat.cast_mul,← Int.cast_natCast (R := ℝ) (g i).num.toNat,Int.toNat_of_nonneg hnum]
  have hu' : 0 < u i := Nat.pos_of_ne_zero fun e => by
    have := hu i hi
    rw [e,mul_zero] at this
    omega
  rw [hu i hi,Nat.cast_mul]
  field_simp

/-- Continuation at a rationally weighted initial form. -/
theorem on_scale (S : Finset ι) (p : ι → Poly2) (g : ι → ℚ)
    (hg : ∀ i ∈ S, 0 ≤ g i) {x : Pt} {U : Set Pt} (hu : U ∈ 𝓝 x)
    {peak : Prop} (hx : Good (∑ i ∈ S, if g i = 0 then p i else 0) x peak) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∃ y ∈ U, Good (∑ i ∈ S, C (t ^ (g i : ℝ)) * p i) y peak := by
  obtain ⟨R,n,hR,he⟩ := clear_scales S g hg
  let F := fun u : ℝ => ∑ i ∈ S, C (u ^ n i) * p i
  have hF : SmoothPath F := SmoothPath.sum S (fun i u => C (u ^ n i) * p i)
    fun i _ => smooth_mono _ _
  have hzero : F 0 = ∑ i ∈ S, if g i = 0 then p i else 0 := by
    apply Finset.sum_congr rfl
    intro i hi
    have hiff : g i = 0 ↔ n i = 0 := by
      rw [← Rat.cast_eq_zero (α := ℝ),← he i hi,mul_eq_zero]
      simp [hR.ne']
    by_cases h : n i = 0 <;> simp [hiff,h]
  have h0 : Good (F 0) x peak := hzero.symm ▸ hx
  have ht : Tendsto (fun t : ℝ => t ^ R) (𝓝[>] 0) (𝓝 0) := by
    have hc := (Real.continuousAt_rpow_const 0 R (Or.inr hR.le)).continuousWithinAt
      (s := Set.Ioi 0)
    simpa [ContinuousWithinAt,Real.zero_rpow hR.ne'] using hc
  filter_upwards [ht.eventually (hF.persists h0 hu),self_mem_nhdsWithin] with t h hpos
  have eq : (∑ i ∈ S, C (t ^ (g i : ℝ)) * p i) = F (t ^ R) := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [← he i hi, Real.rpow_mul_natCast (le_of_lt hpos)]
  rw [eq]
  exact h

end Arnold1983_5.Plane
