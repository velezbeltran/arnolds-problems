module
public import Comb
public import Family
public import CombCount
public import Collision

/-! # A common boundary point of every region -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Filter Topology
variable {n m : ℕ}

/-- Push the first m levels into the interval and the rest outside. -/
def levels (n m : ℕ) (s : ℝ) (i : Fin n) : ℝ :=
  if i.val < m then 1 - (i.val+1:ℝ)*s else 1+s

theorem continuous_levels (n m : ℕ) : Continuous (levels n m) := by
  refine continuous_pi fun i => ?_
  by_cases h : i.val < m <;> simp only [levels,h,↓reduceIte] <;> fun_prop

theorem levels_zero (n m : ℕ) : levels n m 0 = fun _ => 1 := by
  ext; simp [levels]

private theorem level_lt {s : ℝ} (hs : 0 < s) (i : Fin n) :
    levels n m s i < 1 ↔ i.val < m := by
  by_cases h : i.val < m
  · simp [levels,h,mul_pos (by positivity : 0 < (i.val:ℝ)+1) hs]
  · simp [levels,h,hs.not_gt]

theorem inside_count (hm : m ≤ n) {s : ℝ} (hs : 0 < s) :
    (Finset.univ.filter fun i : Fin n => levels n m s i < 1).card = m := by
  simp only [level_lt hs,Fin.card_filter_val_lt,min_eq_right hm]

theorem distinct_inside (n m : ℕ) {s : ℝ} (hs : 0 < s) (i j : Fin n)
    (hi : levels n m s i < 1) (hj : levels n m s j < 1)
    (he : levels n m s i = levels n m s j) : i = j := by
  rw [levels,levels,ite_eq_left ((level_lt hs i).mp hi),
    ite_eq_left ((level_lt hs j).mp hj)] at he
  exact Fin.ext (Nat.cast_injective (R := ℝ)
    (add_right_cancel (mul_right_cancel₀ hs.ne' (sub_right_inj.mp he))))

theorem separate_levels (n m : ℕ) : ∀ᶠ s in 𝓝[>] (0:ℝ), ∀ i : Fin n,
    (-1 < levels n m s i ∧ levels n m s i < 1) ∨ 1 < levels n m s i := by
  apply eventually_all.mpr
  intro i
  have hg : ∀ᶠ s in 𝓝 (0:ℝ), -1 < levels n m s i := by
    apply ((continuous_apply i).comp (continuous_levels n m)).continuousAt.eventually
    exact eventually_gt_nhds (by simp [levels])
  filter_upwards [hg.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with s hl hs
  change 0 < s at hs
  by_cases h : i.val < m
  · exact Or.inl ⟨hl,(level_lt hs i).mpr h⟩
  · exact Or.inr (by simp [levels,h,hs])

def collision (n : ℕ) : Input n := (normalize n).symm (combCoeff (fun _ => 1))

theorem collision_D (n : ℕ) :
    D (normalize n (collision n)) = comb (fun _ : Fin n => 1) := by
  rw [collision,Homeomorph.apply_symm_apply]
  exact funext (comb_spec _)

theorem collision_derivative (n : ℕ) (x : ℝ) :
    deriv (family (collision n)) x =
      (n+1:ℝ) * (-Real.sin x * (2*(Real.cos x - 1))^n) := by
  rw [deriv_family,collision_D]
  simp [comb,mode,Circle.coe_exp,Complex.exp_ofReal_mul_I_re,Complex.exp_ofReal_mul_I_im]

theorem approach_collision (n m : ℕ) :
    Tendsto (fun s => (normalize n).symm (combCoeff (levels n m s)))
      (𝓝[>] 0) (𝓝 (collision n)) := by
  have h := ((normalize n).symm.continuous.comp
    ((continuous_combCoeff n).comp (continuous_levels n m))).tendsto 0
  simpa only [Function.comp_def,levels_zero,collision] using h.mono_left
    (nhdsWithin_le_nhds (s := Set.Ioi (0:ℝ)))

theorem collision_limit_order (n : ℕ) :
    Tendsto (fun x : ℝ => deriv (family (collision n)) x / x^(2*n+1))
      (𝓝[≠] 0) (𝓝 ((n+1:ℝ)*(-1:ℝ)^(n+1))) := by
  simp only [deriv_family, collision_D,mul_div_assoc]
  exact (collision_order n).const_mul _

theorem common_frontier (hn : 0 < n) (hm : 0 < m) (hle : m ≤ n+1) :
    collision n ∈ frontier (domain n (2*m)) := by
  constructor
  · apply mem_closure_of_tendsto (approach_collision n (m-1))
    filter_upwards [separate_levels n (m-1),self_mem_nhdsWithin] with s ht hs
    have h := comb_chamber (comb_spec (levels n (m-1) s)) ht (distinct_inside _ _ hs)
    rw [inside_count (by omega) hs, Nat.sub_add_cancel hm] at h
    rw [mem_domain_iff,Homeomorph.apply_symm_apply]
    exact h
  · intro hi
    have h := (mem_domain_iff.mp (interior_subset hi)).2
    rw [collision_D] at h
    exact h 1 ((collision_zeros _ 1).mpr (.inl rfl)) (collision_slope hn)

theorem all_frontiers_meet (n : ℕ) (hn : 0 < n) :
    ∃ p : Input n, ∀ m : ℕ, 1 ≤ m → m ≤ n+1 → p ∈ frontier (domain n (2*m)) :=
  ⟨collision n,fun _ hm hle => common_frontier hn hm hle⟩

end Arnold2001_5
