module
public import Unique
import Mathlib.Tactic.FieldSimp

/-! # Eliminate vertical lines without changing any color count -/

@[expose] public section
noncomputable section
namespace Arnold1983_4
open Wiring
variable {n : ℕ} {L K : Fin n → Set Plane}

private def shear (t : ℝ) : Plane ≃ₜ Plane where
  toFun p := (p.1 + t*p.2, p.2)
  invFun p := (p.1 - t*p.2, p.2)
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem choose_axes (h : Arrangement L) :
    ∃ (m b : Fin n → ℝ) (e : Plane ≃ₜ Plane),
      Distinct m b ∧ ∀ i p, p ∈ graph m b i ↔ e p ∈ L i := by
  choose a d c hform using h.2
  obtain ⟨t,_,ht⟩ := (Set.infinite_univ (α := ℝ)).exists_notMem_finite
    (Set.finite_range (fun i => -d i / a i))
  have hn (i) : a i*t + d i ≠ 0 := by
    intro hz
    by_cases hi : a i = 0
    · exact ((hform i).1.resolve_left (not_not.mpr hi)) (by simpa [hi] using hz)
    exact ht ⟨i,(div_eq_iff hi).mpr (by linarith)⟩
  let m := fun i => -a i / (a i*t + d i)
  let b := fun i => -c i / (a i*t + d i)
  have axes (i) (p : Plane) : p ∈ graph m b i ↔ shear t p ∈ L i := by
    rw [(hform i).2]
    change m i * p.1 + b i = p.2 ↔ a i*(p.1+t*p.2) + d i*p.2 + c i = 0
    unfold m b
    rw [div_mul_eq_mul_div,← add_div,div_eq_iff (hn i)]
    constructor <;> intro he <;> linarith
  refine ⟨m,b,shear t,?_,axes⟩
  intro i j hm hb
  apply h.1
  ext p
  obtain ⟨q,rfl⟩ := (shear t).surjective p
  rw [← axes,← axes]
  change m i*q.1 + b i = q.2 ↔ m j*q.1 + b j = q.2
  rw [hm,hb]

namespace Transport

variable {e : Plane ≃ₜ Plane} (h : ∀ i p, p ∈ K i ↔ e p ∈ L i)
include h

theorem mem (p : Plane) : p ∈ away K ↔ e p ∈ away L :=
  forall_congr' fun i => not_congr (h i p)

theorem domain : e '' away K = away L := by
  ext p
  obtain ⟨q,rfl⟩ := e.surjective p
  exact (e.injective.mem_set_image).trans (mem h q)

theorem component {p : Plane} (hp : p ∈ away K) :
    e '' connectedComponentIn (away K) p = connectedComponentIn (away L) (e p) := by
  rw [e.image_connectedComponentIn hp,domain h]

theorem edges {p q : Plane} (ha : adjacent K p q) : adjacent L (e p) (e q) := by
  obtain ⟨hp,hq,hne,z,⟨hpz,hqz⟩,i,hi,hu⟩ := ha
  refine ⟨(mem h _).mp hp,(mem h _).mp hq,?_,e z,⟨?_,?_⟩,i,(h _ _).mp hi,?_⟩
  · rw [← component h hp,← component h hq]
    exact mt (Set.image_eq_image e.injective).mp hne
  · rw [← component h hp,← e.image_closure]
    exact Set.mem_image_of_mem _ hpz
  · rw [← component h hq,← e.image_closure]
    exact Set.mem_image_of_mem _ hqz
  · exact fun j hj => hu j ((h _ _).mpr hj)

theorem preserves {paint : Plane → Bool} (hc : Checkerboard L paint) :
    Checkerboard K (paint ∘ e) := by
  refine ⟨fun p hp q hq => ?_,fun p q ha => hc.2 _ _ (edges h ha)⟩
  have hmem := Set.mem_image_of_mem e hq
  rw [component h hp] at hmem
  exact hc.1 _ ((mem h p).mp hp) _ hmem

theorem rooms (paint : Plane → Bool) (t : Bool) :
    Set.image e '' painted K (paint ∘ e) t = painted L paint t := by
  ext R
  constructor
  · rintro ⟨_,⟨p,hp,rfl,hc⟩,rfl⟩
    exact ⟨e p,(mem h p).mp hp,component h hp,hc⟩
  · rintro ⟨p,hp,rfl,hc⟩
    obtain ⟨q,rfl⟩ := e.surjective p
    have hq := (mem h q).mpr hp
    exact ⟨_,⟨q,hq,rfl,hc⟩,component h hq⟩

theorem balance (paint : Plane → Bool) : imbalance L paint = imbalance K (paint ∘ e) := by
  have hi := (Set.image_injective.mpr e.injective).injOn
    (s := painted K (paint ∘ e) true)
  have hj := (Set.image_injective.mpr e.injective).injOn
    (s := painted K (paint ∘ e) false)
  rw [imbalance,imbalance,← rooms h paint true, ← rooms h paint false,hi.ncard_image,hj.ncard_image]

end Transport

theorem painted_finite (h : Arrangement L) (paint : Plane → Bool) (t : Bool) :
    (painted L paint t).Finite := by
  obtain ⟨m,b,e,_,he⟩ := choose_axes h
  rw [← Transport.rooms he paint t]
  exact (graph_painted_finite m b _ _).image _

theorem reduce_to_graph {k : ℕ} (h : k ∈ possible n) :
    ∃ m b : Fin n → ℝ, Distinct m b ∧ NoThree m b ∧ k ≤ (excess m b).natAbs := by
  obtain ⟨L,paint,hL,hc,rfl⟩ := h
  obtain ⟨m,b,e,hd,he⟩ := choose_axes hL
  rw [Transport.balance he,graph_imbalance hd (Transport.preserves he hc)]
  obtain ⟨a,ha,ho,hle⟩ := remove_concurrences hd
  exact ⟨m,a,ha,ho,hle⟩

end Arnold1983_4
