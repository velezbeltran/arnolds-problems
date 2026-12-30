module
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
public import Mathlib.Analysis.Calculus.FDeriv.Pow
public import Mathlib.Analysis.Calculus.FDeriv.Prod
public import Mathlib.Analysis.Calculus.FDeriv.Add
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FunProp

/-!
# Stationary samples of homogeneous sign conditions

Let h be differentiable and homogeneous of degree H. For D = 2H + 1 use
the objective (D+1) h(x)² - ∑ᵢ xᵢ^(D+1). A small radial rescaling of a
strict witness makes the objective positive. On a large level surface of
the power sum the objective is nonpositive. A maximum between these
surfaces stays off all the sign walls because h vanishes on every wall.
Taking all coordinate derivatives gives the desired stationary sample.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4
namespace Stationary

open Filter Topology
variable {k H : ℕ} {h : (Fin k → ℝ) → ℝ}

private def penalty (D : ℕ) (x : Fin k → ℝ) : ℝ := ∑ i, x i ^ (D+1)

private def objective (D : ℕ) (h : (Fin k → ℝ) → ℝ) (x : Fin k → ℝ) : ℝ :=
  ((D:ℝ)+1) * h x ^ 2 - penalty D x

private theorem stationary {D : ℕ} {x : Fin k → ℝ} (hh : Differentiable ℝ h)
    (hmax : IsLocalMax (objective D h) x) (i : Fin k) :
    fderiv ℝ (fun y => h y ^ 2) x (Pi.single i 1) = x i ^ D := by
  have hpen : HasFDerivAt (penalty D)
      (∑ j, ((D+1) • x j ^ D) • (ContinuousLinearMap.proj j : (Fin k → ℝ) →L[ℝ] ℝ)) x := by
    apply HasFDerivAt.fun_sum (A := fun j (x : Fin k → ℝ) => x j ^ (D+1))
    intro j _
    exact (hasFDerivAt_apply (𝕜 := ℝ) j x).pow (D+1)
  have hdiffer : DifferentiableAt ℝ (fun y => h y ^ 2) x := (hh x).pow 2
  have hg := (hdiffer.hasFDerivAt.const_mul ((D:ℝ)+1)).sub hpen
  have hd := hmax.hasFDerivAt_eq_zero hg
  have he := congrArg (ContinuousLinearMap.apply ℝ ℝ (Pi.single i (1:ℝ) : Fin k → ℝ)) hd
  rw [map_sub, map_smul, map_sum, map_zero] at he
  simp [Pi.single_apply, nsmul_eq_mul, mul_ite] at he
  apply mul_left_cancel₀ (show (D:ℝ)+1 ≠ 0 by positivity)
  linarith

private theorem continuous_penalty (D : ℕ) :
    Continuous (penalty D (k := k)) := by unfold penalty; fun_prop

private theorem objective_continuous (hh : Differentiable ℝ h) (D : ℕ) :
    Continuous (objective D h) := by
  have hc := hh.continuous
  unfold objective penalty
  fun_prop

private theorem penalty_nonneg (H : ℕ) (x : Fin k → ℝ) : 0 ≤ penalty (2*H+1) x := by
  have he : Even (2*H+1+1) := ⟨H+1, by omega⟩
  exact Finset.sum_nonneg fun i _ => he.pow_nonneg (x i)

private theorem penalty_smul (D : ℕ) (t : ℝ) (x : Fin k → ℝ) :
    penalty D (t • x) = t ^ (D+1) * penalty D x := by
  simp [penalty, Pi.smul_apply, mul_pow, Finset.mul_sum]

private theorem objective_smul
    (hom : ∀ t : ℝ, 0 < t → ∀ x, h (t • x) = t ^ H * h x)
    {t : ℝ} (ht : 0 < t) (x : Fin k → ℝ) :
    objective (2*H+1) h (t • x) = t ^ (2*H) *
      ((((2*H+1 : ℕ):ℝ)+1) * h x ^ 2 - t ^ 2 * penalty (2*H+1) x) := by
  unfold objective
  rw [hom t ht, penalty_smul, show 2*H+1+1 = 2*H+2 by rfl, pow_add t (2*H), mul_pow,
    show 2*H = H*2 from Nat.mul_comm _ _, pow_mul t H]
  ring

private theorem compact_sublevel (H : ℕ) {R : ℝ} (hR : 0 < R) :
    IsCompact {x : Fin k → ℝ | penalty (2*H+1) x ≤ R ^ (2*H+1+1)} := by
  apply (isCompact_Icc (a := fun _ : Fin k => -R) (b := fun _ => R)).of_isClosed_subset
  · exact isClosed_le (continuous_penalty _) continuous_const
  intro x hx
  have he : Even (2*H+1+1) := ⟨H+1, by omega⟩
  have hbound (i : Fin k) : |x i| ≤ R := by
    apply le_of_pow_le_pow_left₀ (n := 2*H+1+1) (by omega) hR.le
    rw [he.pow_abs]
    exact le_trans (Finset.single_le_sum
      (f := fun j => x j ^ (2*H+1+1)) (fun j _ => he.pow_nonneg _) (Finset.mem_univ i)) hx
  exact ⟨fun i => (abs_le.mp (hbound i)).1, fun i => (abs_le.mp (hbound i)).2⟩

private theorem positive_ray
    (hom : ∀ t : ℝ, 0 < t → ∀ x, h (t • x) = t ^ H * h x)
    {x₀ : Fin k → ℝ} (h₀ : h x₀ ≠ 0) :
    ∃ t : ℝ, 0 < t ∧ t ≤ 1 ∧ 0 < objective (2*H+1) h (t • x₀) := by
  let c := (((2*H+1 : ℕ):ℝ)+1) * h x₀ ^ 2
  have hp : 0 < c := mul_pos (by positivity) (sq_pos_of_ne_zero h₀)
  have hc : ContinuousAt (fun t : ℝ => t^2 * penalty (2*H+1) x₀) 0 := by fun_prop
  have ev : ∀ᶠ t : ℝ in 𝓝 0, t^2 * penalty (2*H+1) x₀ < c :=
    hc.eventually_lt continuousAt_const (by simpa using hp)
  have small : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t := self_mem_nhdsWithin
  obtain ⟨t, ht, ht₁, hineq⟩ := (small.and
    (((eventually_lt_nhds zero_lt_one).and ev).filter_mono nhdsWithin_le_nhds)).exists
  refine ⟨t, ht, ht₁.le, ?_⟩
  rw [objective_smul hom ht]
  exact mul_pos (pow_pos ht _) (sub_pos.mpr hineq)

private theorem ray_sign {p : (Fin k → ℝ) → ℝ} (hc : Continuous p)
    (hnz : ∀ x, h x ≠ 0 → p x ≠ 0)
    (hom : ∀ t : ℝ, 0 < t → ∀ x, h (t • x) = t ^ H * h x)
    {x₀ : Fin k → ℝ} (h₀ : h x₀ ≠ 0) {t : ℝ} (ht : 0 < t) (ht₁ : t ≤ 1) :
    0 < p (t • x₀) * p x₀ := by
  let f := fun u : ℝ => p (u • x₀) * p x₀
  have cf : Continuous f := by unfold f; fun_prop
  have hp : 0 < f 1 := by simpa [f] using mul_self_pos.mpr (hnz x₀ h₀)
  by_contra hn
  obtain ⟨u, hu, he⟩ := intermediate_value_Icc ht₁ cf.continuousOn
    (show 0 ∈ Set.Icc (f t) (f 1) from ⟨not_lt.mp hn, hp.le⟩)
  have hu' := ht.trans_le hu.1
  have hne : h (u • x₀) ≠ 0 := by
    rw [hom u hu']
    exact mul_ne_zero (pow_pos hu' H).ne' h₀
  exact mul_ne_zero (hnz _ hne) (hnz _ h₀) he

/-- A power-sum level surface outside the given sample on which the
objective cannot be positive. Rescaling reduces to a fixed compact set. -/
private theorem outer_bound (hh : Differentiable ℝ h)
    (hom : ∀ t : ℝ, 0 < t → ∀ x, h (t • x) = t ^ H * h x) (y : Fin k → ℝ) :
    ∃ R : ℝ, 0 < R ∧ penalty (2*H+1) y < R^(2*H+1+1) ∧
      ∀ x, penalty (2*H+1) x = R^(2*H+1+1) → objective (2*H+1) h x ≤ 0 := by
  let f := fun x => (((2*H+1 : ℕ):ℝ)+1) * h x ^ 2
  have cf : Continuous f := continuous_const.mul (hh.continuous.pow 2)
  have hne : {x : Fin k → ℝ | penalty (2*H+1) x ≤ (1:ℝ)^(2*H+1+1)}.Nonempty :=
    ⟨0, by simp [penalty]⟩
  obtain ⟨a, _, ha⟩ := (compact_sublevel H zero_lt_one).exists_isMaxOn hne cf.continuousOn
  obtain ⟨R, hR⟩ := exists_gt (max 1 (max (penalty (2*H+1) y) (f a)))
  obtain ⟨hr₁, hr₂⟩ := max_lt_iff.mp hR
  obtain ⟨hy, hf⟩ := max_lt_iff.mp hr₂
  have hr := zero_lt_one.trans hr₁
  refine ⟨R, hr, hy.trans_le ?_, ?_⟩
  · rw [pow_succ]
    exact le_mul_of_one_le_left hr.le (one_le_pow₀ hr₁.le)
  intro x hx
  let w := R⁻¹ • x
  have hw : penalty (2*H+1) w = 1 ^ (2*H+1+1) := by
    unfold w
    rw [penalty_smul, hx, ← mul_pow, inv_mul_cancel₀ hr.ne']
  have hfw : f w ≤ R^2 :=
    (show f w ≤ f a from ha hw.le).trans (hf.le.trans (by
      rw [pow_two]; exact le_mul_of_one_le_left hr.le hr₁.le))
  have hscale : R • w = x := smul_inv_smul₀ hr.ne' x
  rw [← hscale, objective_smul hom hr, hw, one_pow, mul_one]
  exact mul_nonpos_of_nonneg_of_nonpos (pow_pos hr _).le (sub_nonpos.mpr hfw)

/-- Each witnessed strict sign vector of P is attained at a solution of the
stationary equations. The proof requires only continuity of the sign tests
and differentiability and positive-scale homogeneity of the wall polynomial. -/
theorem exists_homogeneous {ι : Type*} [Finite ι]
    (P : ι → (Fin k → ℝ) → ℝ) (hc : ∀ j, Continuous (P j))
    (h : (Fin k → ℝ) → ℝ) (hh : Differentiable ℝ h)
    (hnz : ∀ x, h x ≠ 0 → ∀ j, P j x ≠ 0)
    (H : ℕ) (hom : ∀ t : ℝ, 0 < t → ∀ x, h (t • x) = t ^ H * h x)
    (x₀ : Fin k → ℝ) (h₀ : h x₀ ≠ 0) :
    ∃ x : Fin k → ℝ, h x ≠ 0 ∧ (∀ j, 0 < P j x * P j x₀) ∧
      ∀ i, fderiv ℝ (fun y => h y ^ 2) x (Pi.single i 1) = x i ^ (2*H+1) := by
  obtain ⟨t, ht, ht₁, hpos⟩ := positive_ray hom h₀
  obtain ⟨R, hr, hy, hbound⟩ := outer_bound hh hom (t • x₀)
  let S := {x : Fin k → ℝ | penalty (2*H+1) x ≤ R^(2*H+1+1)} ∩
    ⋂ j, {x | 0 ≤ P j x * P j x₀}
  have hcompact : IsCompact S :=
    (compact_sublevel H hr).inter_right (isClosed_iInter fun j =>
      isClosed_le continuous_const ((hc j).mul continuous_const))
  have hmem : t • x₀ ∈ S := ⟨hy.le, Set.mem_iInter.mpr fun j =>
    (ray_sign (hc j) (fun x hnx => hnz x hnx j) hom h₀ ht ht₁).le⟩
  obtain ⟨x, hx, hmax⟩ := hcompact.exists_isMaxOn ⟨_, hmem⟩
    (objective_continuous hh (2*H+1)).continuousOn
  have hp : 0 < objective (2*H+1) h x := hpos.trans_le (hmax hmem)
  have hi : penalty (2*H+1) x < R^(2*H+1+1) :=
    lt_of_le_of_ne hx.1 (fun he => hp.not_ge (hbound x he))
  have hnx : h x ≠ 0 := by
    intro he
    simp only [objective, he, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      mul_zero, zero_sub] at hp
    exact hp.not_ge (neg_nonpos.mpr (penalty_nonneg H x))
  have signs : ∀ j, 0 < P j x * P j x₀ := fun j =>
    lt_of_le_of_ne (Set.mem_iInter.mp hx.2 j) (mul_ne_zero (hnz x hnx j) (hnz x₀ h₀ j)).symm
  let U := {y : Fin k → ℝ | penalty (2*H+1) y < R^(2*H+1+1)} ∩
    ⋂ j, {y | 0 < P j y * P j x₀}
  have ho : IsOpen U :=
    (isOpen_lt (continuous_penalty _) continuous_const).inter
      (isOpen_iInter_of_finite fun j => isOpen_lt continuous_const ((hc j).mul continuous_const))
  have hs : S ∈ 𝓝 x := by
    apply mem_of_superset (ho.mem_nhds (show x ∈ U from ⟨hi, Set.mem_iInter.mpr signs⟩))
    intro y hym
    exact ⟨(show penalty (2*H+1) y < R^(2*H+1+1) from hym.1).le,
      Set.mem_iInter.mpr fun j => (show 0 < P j y * P j x₀ from Set.mem_iInter.mp hym.2 j).le⟩
  exact ⟨x, hnx, signs, stationary hh (hmax.isLocalMax hs)⟩

end Stationary
end Arnold1983_4
