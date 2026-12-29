module
public import Canonical
import Fiber
import Mathlib.Data.Fintype.Fin

/-! # For two generators the represented fraction is exactly one half -/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset Function

private theorem single_axis {q W : ℕ} {a : Vec 1} {D : Finset (Vec 1)}
    (hc : Cell q a D) (hm : MaxCost a D W) : 2 * (∑ x ∈ D, cost a x) = q*W := by
  have hs : ∑ x ∈ D, deficit a D W x = 0 := by
    obtain ⟨p,hp,hpe⟩ := hm.attained
    refine sum_eq_zero fun x _ => sum_eq_zero fun i _ => ?_
    have he : update p i 0 = update x i 0 := by
      funext j
      rw [Subsingleton.elim j i, update_self, update_self]
    have hm' : p i ≤ roof D i x :=
      Finset.le_sup (f := fun y : Vec 1 => y i) (mem_filter.mpr ⟨hp, he⟩)
    refine Nat.sub_eq_zero_of_le (hpe ▸ cost_mono a ?_)
    intro j
    rw [Subsingleton.elim j i, update_self]
    exact hm'
  simpa only [hs, zero_add, one_mul] using fiber_identity hc hm

theorem pair_count {b : Vec 2} (hb : Valid b) : 2 * count b (conductor b) = conductor b := by
  obtain ⟨q,a,hq,ha,hg,_,_,_,hK,hr⟩ := split_tuple hb
  obtain ⟨D,hc⟩ := cell_exists hq (fun i => hq.trans_le (ha i)) hg
  obtain ⟨W,hm⟩ := hc.maxCost_exists hq
  obtain ⟨K,h,e,hgap⟩ := conductor_data hq hc hm
  rw [((hK K).mpr h).conductor_eq, hr]
  rw [single_axis hc hm] at hgap
  have hr' : represented q a K ≤ K := by have := half_bound h; omega
  have ht : q - 1 + 1 = q := by omega
  apply Nat.eq_of_mul_eq_mul_left hq
  nlinarith only [hgap, congrArg (q * ·) e, congrArg (q * ·) ht,
    congrArg (q * ·) (Nat.sub_add_cancel hr')]

theorem pair_fraction {b : Vec 2} (hb : Valid b) (hk : 0 < conductor b) :
    fraction b = 1 / 2 := by
  have hp : (0 : ℝ) < conductor b := by exact_mod_cast hk
  rw [fraction, div_eq_div_iff hp.ne' (by norm_num), mul_comm, one_mul]
  exact_mod_cast pair_count hb

end Arnold1999_9
