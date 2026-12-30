module
public import LexSigns
public import StationaryPolynomial
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FunProp

/-!
# Deciding whether a real polynomial vanishes

The cost at x is the sum of an even power of each coordinate and a
large penalty for a nonzero value. The order of the two large parameters
prevents unbounded sequences with values tending to zero from passing.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Direct
open Filter Topology
variable {m : ℕ} {h : (Fin m → ℝ) → ℝ}

def budget (D : ℕ) (x : Fin m → ℝ) : ℝ := ∑ i, x i ^ (D+1)

def cost (D : ℕ) (h : (Fin m → ℝ) → ℝ) (t : ℝ) (x : Fin m → ℝ) : ℝ :=
  budget D x + (((D:ℝ)+1) * t^2) * h x ^ 2

theorem stationary {D : ℕ} {x : Fin m → ℝ} {t : ℝ} (hh : Differentiable ℝ h)
    (hmin : IsLocalMin (cost D h t) x) (i : Fin m) :
    x i ^ D = -(t^2) * fderiv ℝ (fun y => h y ^ 2) x (Pi.single i 1) := by
  have hp : HasFDerivAt (budget D)
      (∑ j, ((D+1) • x j ^ D) • (ContinuousLinearMap.proj j : (Fin m → ℝ) →L[ℝ] ℝ)) x := by
    apply HasFDerivAt.fun_sum (A := fun j (x : Fin m → ℝ) => x j ^ (D+1))
    intro j _
    exact (hasFDerivAt_apply (𝕜 := ℝ) j x).pow (D+1)
  have hd : DifferentiableAt ℝ (fun y => h y ^ 2) x := (hh x).pow 2
  have hg := hp.add (hd.hasFDerivAt.const_mul (((D:ℝ)+1)*t^2))
  have hs := hmin.hasFDerivAt_eq_zero hg
  have he := congrArg (ContinuousLinearMap.apply ℝ ℝ (Pi.single i (1:ℝ) : Fin m → ℝ)) hs
  rw [map_add, map_sum, map_smul, map_zero] at he
  simp [Pi.single_apply, nsmul_eq_mul, mul_ite] at he
  apply mul_left_cancel₀ (show (D:ℝ)+1 ≠ 0 by positivity)
  linarith

theorem budget_le_cost (D : ℕ) (h : (Fin m → ℝ) → ℝ) (t : ℝ) (x : Fin m → ℝ) :
    budget D x ≤ cost D h t x := by
  unfold cost
  exact le_add_of_nonneg_right (by positivity)

theorem budget_continuous (D : ℕ) :
    Continuous (budget (m := m) D) := by unfold budget; fun_prop

theorem budget_compact {D : ℕ} (he : Even (D+1)) (b : ℝ) :
    IsCompact {x : Fin m → ℝ | budget D x ≤ b} := by
  let R := max 1 b
  have hr : 1 ≤ R := le_max_left _ _
  have hp : 0 < R := by linarith
  have hbp : b ≤ R^(D+1) := (le_max_right _ _).trans (by
    rw [pow_succ]
    exact le_mul_of_one_le_left hp.le (one_le_pow₀ hr))
  apply (isCompact_Icc (a := fun _ : Fin m => -R) (b := fun _ => R)).of_isClosed_subset
  · exact isClosed_le (budget_continuous _) continuous_const
  intro x hx
  have hbound (i : Fin m) : |x i| ≤ R := by
    apply le_of_pow_le_pow_left₀ (n := D+1) (by omega) hp.le
    rw [he.pow_abs]
    exact (Finset.single_le_sum
      (f := fun j => x j ^ (D+1)) (fun j _ => he.pow_nonneg _) (Finset.mem_univ i)).trans
      (le_trans hx hbp)
  exact ⟨fun i => (abs_le.mp (hbound i)).1, fun i => (abs_le.mp (hbound i)).2⟩

def passes (D : ℕ) (h : (Fin m → ℝ) → ℝ) (b t : ℝ) : Prop :=
  ∃ x, (∀ i, x i ^ D = -(t^2) * fderiv ℝ (fun y => h y ^ 2) x (Pi.single i 1)) ∧
    cost D h t x < b

theorem eventually_passes {D : ℕ} (he : Even (D+1)) (hh : Differentiable ℝ h)
    {a : Fin m → ℝ} (ha : h a = 0) : ∀ᶠ z in large, passes D h z.1 z.2 := by
  rw [large,eventually_curry_iff]
  filter_upwards [eventually_gt_atTop (budget D a)] with b hb
  refine Eventually.of_forall fun t => ?_
  have hc : Continuous (cost D h t) := by
    have hh' := hh.continuous
    have := budget_continuous (m := m) D
    unfold cost
    fun_prop
  obtain ⟨x,_,hx⟩ := (budget_compact (m := m) he b).exists_isMinOn ⟨a,hb.le⟩ hc.continuousOn
  have hxb : cost D h t x < b := by
    apply lt_of_le_of_lt (hx (show budget D a ≤ b from hb.le))
    simpa [cost,ha] using hb
  have hu : IsLocalMin (cost D h t) x :=
    hx.isLocalMin (mem_of_superset ((budget_continuous D).continuousAt.eventually_lt
      continuousAt_const ((budget_le_cost D h t x).trans_lt hxb)) fun _ hj => hj.le)
  exact ⟨x,stationary hh hu,hxb⟩

theorem zero_of_passes {D : ℕ} (he : Even (D+1)) (hh : Differentiable ℝ h)
    (hpass : ∀ᶠ z in large, passes D h z.1 z.2) : ∃ x, h x = 0 := by
  rw [large,eventually_curry_iff] at hpass
  obtain ⟨b,hb,hpos⟩ := (hpass.and (eventually_gt_atTop 0)).exists
  obtain ⟨t₀,x,_,hx⟩ := hb.exists
  have hx' := (budget_le_cost D h t₀ x).trans_lt hx
  obtain ⟨a,_,ha⟩ := (budget_compact (m := m) he b).exists_isMinOn ⟨x,hx'.le⟩
    (show Continuous fun y => (h y)^2 from hh.continuous.pow _).continuousOn
  refine ⟨a,?_⟩
  by_contra hne
  have ha' : 0 < h a ^ 2 := sq_pos_of_ne_zero hne
  obtain ⟨t,⟨y,_,hy⟩,ht,ht'⟩ :=
    (hb.and ((eventually_gt_atTop 1).and (eventually_gt_atTop (b / (h a)^2)))).exists
  have ht0 : 0 < t := lt_trans zero_lt_one ht
  have hay : h a ^ 2 ≤ h y ^ 2 := ha (show budget D y ≤ b from
    ((budget_le_cost D h t y).trans_lt hy).le)
  apply (not_le.mpr hy)
  calc
    b ≤ t * h a ^ 2 := (div_lt_iff₀ ha').mp ht' |>.le
    _ ≤ (((D:ℝ)+1)*t^2) * h y ^ 2 := by
      refine mul_le_mul ?_ hay ha'.le (by positivity)
      exact (show t ≤ t^2 by nlinarith).trans
        (le_mul_of_one_le_left (sq_nonneg _) (by simp))
    _ ≤ cost D h t y := le_add_of_nonneg_left
      (Finset.sum_nonneg fun _ _ => he.pow_nonneg _)

theorem passes_iff {D : ℕ} (he : Even (D+1)) (hh : Differentiable ℝ h) :
    (∀ᶠ z in large, passes D h z.1 z.2) ↔ ∃ x, h x = 0 :=
  ⟨zero_of_passes he hh,fun ⟨_,ha⟩ => eventually_passes he hh ha⟩

end Arnold1983_5.Direct
