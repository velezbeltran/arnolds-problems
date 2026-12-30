module

public import Model
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Data.Finset.Sigma
public import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Ring

/-!
# The conductor and gap count from one representative per residue

For the least represented integer w in a residue class modulo q, the gaps
in that class are precisely r + q*k for r = w % q and 0 ≤ k < w / q.
This counts integers once, independently of how many representations
they have. The formulas also hold when the conductor is zero.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset
open scoped Classical

private theorem gap_terms {α : Type} {q : ℕ} (hq : 0 < q) (D : Finset α) (w : α → ℕ)
    (hinj : ∀ x ∈ D, ∀ y ∈ D, w x % q = w y % q → x = y)
    (hsurj : ∀ j < q, ∃ x ∈ D, w x % q = j) :
    2 * q * (∑ x ∈ D, w x / q) + q * (q - 1) = 2 * ∑ x ∈ D, w x := by
  have hsum : ∑ x ∈ D, w x % q = ∑ j ∈ range q, j := by
    exact sum_bij (fun x _ => w x % q)
      (fun _ _ => mem_range.mpr (Nat.mod_lt _ hq)) hinj
      (fun j hj => by obtain ⟨x,hx,he⟩ := hsurj j (mem_range.mp hj); exact ⟨x,hx,he⟩) (fun _ _ => rfl)
  rw [← sum_range_id_mul_two, ← hsum, Finset.mul_sum, Finset.sum_mul, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  exact sum_congr rfl fun x _ => by
    rw [mul_assoc, mul_comm _ 2, ← mul_add, add_comm _ (w x % q), Nat.mod_add_div]

variable {d q W K L : ℕ} {a : Vec d} {D : Finset (Vec d)}

/-- Membership in a fixed residue class is a single threshold test. -/
theorem Cell.rep_iff (hc : Cell q a D) {x : Vec d} (hx : x ∈ D) {r : ℕ}
    (hr : cost a x % q = r % q) : Rep q a r ↔ cost a x ≤ r := by
  constructor
  · rintro ⟨y,k,rfl⟩
    rw [Nat.add_mul_mod_self_left] at hr
    exact (hc.minimal x hx y hr).trans (Nat.le_add_right _ _)
  · intro h
    obtain ⟨k,hk⟩ := (Nat.modEq_iff_dvd' h).mp hr
    exact ⟨x,k,by omega⟩

theorem IsConductor.unique (hK : IsConductor q a K) (hL : IsConductor q a L) : K = L := by
  rcases lt_trichotomy K L with h|h|h
  · exact (hL.2 (by omega) (hK.1 _ (by omega))).elim
  · exact h
  · exact (hK.2 (by omega) (hL.1 _ (by omega))).elim

private theorem conductor_from_max (hq : 0 < q) (hc : Cell q a D) (hm : MaxCost a D W) :
    ∃ K, IsConductor q a K ∧ K+q=W+1 := by
  obtain ⟨y,hy,hyq⟩ := hc.cover (q-1) (by omega)
  have h := Nat.mod_le (cost a y) q
  have hqW : q ≤ W+1 := by have := hm.bound y hy; omega
  refine ⟨W+1-q, ⟨?_,?_⟩,by omega⟩
  · intro r hr
    obtain ⟨x,hx,hxr⟩ := hc.cover (r%q) (Nat.mod_lt r hq)
    have := hm.bound x hx
    exact (hc.rep_iff hx hxr).mpr (Nat.ModEq.le_of_lt_add hxr (by omega))
  · intro hpos
    obtain ⟨x,hx,hxW⟩ := hm.attained
    have he : W = (W+1-q-1)+q := by omega
    have hr : cost a x % q = (W+1-q-1)%q := by
      rw [hxW]
      exact (congrArg (· % q) he).trans (Nat.add_mod_right _ _)
    exact fun hr' => (show W+1-q-1 < cost a x by omega).not_ge ((hc.rep_iff hx hr).mp hr')

private theorem gap_count (hq : 0 < q) (hc : Cell q a D) (hK : IsConductor q a K) :
    ∑ x ∈ D, cost a x / q = K - represented q a K := by
  let G := (range K).filter fun r => ¬ Rep q a r
  have ht : represented q a K + G.card = K := by
    rw [represented]
    exact (card_filter_add_card_filter_not (s := range K) (Rep q a)).trans (card_range K)
  have hcG : G.card = K - represented q a K := by omega
  rw [← hcG]
  let R (x : Vec d) := range (cost a x / q)
  have hcR : (D.sigma R).card = ∑ x ∈ D, cost a x / q := by simp [card_sigma,R]
  rw [← hcR]
  let u (x : Vec d) (j : ℕ) := cost a x % q + q*j
  have hu (x : Vec d) (j : ℕ) : u x j % q = cost a x % q := by
    simp [u, Nat.add_mul_mod_self_left]
  refine card_bij (fun p _ => u p.1 p.2) ?_ ?_ ?_
  · rintro ⟨x,j⟩ h
    obtain ⟨hx,hj⟩ := mem_sigma.mp h
    have hj' : j < cost a x / q := mem_range.mp hj
    have hlt : u x j < cost a x := by
      have := Nat.mul_lt_mul_of_pos_left hj' hq
      exact (Nat.add_lt_add_left this (cost a x % q)).trans_eq (Nat.mod_add_div _ _)
    have hg := mt (hc.rep_iff hx (hu x j).symm).mp hlt.not_ge
    exact mem_filter.mpr ⟨mem_range.mpr (lt_of_not_ge fun hk => hg (hK.1 _ hk)),hg⟩
  · rintro ⟨x,i⟩ hxi ⟨y,j⟩ hyj (he : u x i = u y j)
    have heq : cost a x % q = cost a y % q :=
      (hu x i).symm.trans ((congrArg (· % q) he).trans (hu y j))
    obtain rfl := hc.unique x (mem_sigma.mp hxi).1 y (mem_sigma.mp hyj).1 heq
    have hij := Nat.eq_of_mul_eq_mul_left hq (Nat.add_left_cancel he)
    rw [hij]
  · intro r hr
    obtain ⟨x,hx,her⟩ := hc.cover (r%q) (Nat.mod_lt r hq)
    have hlt := lt_of_not_ge (mt (hc.rep_iff hx her).mpr (mem_filter.mp hr).2)
    have hdiv : r / q < cost a x / q := by
      by_contra! he
      have hle := Nat.add_le_add_left (Nat.mul_le_mul_left q he) (cost a x % q)
      rw [Nat.mod_add_div, her, Nat.mod_add_div] at hle
      exact hlt.not_ge hle
    exact ⟨⟨x,r/q⟩,mem_sigma.mpr ⟨hx,mem_range.mpr hdiv⟩,by
      change cost a x % q + q*(r/q) = r
      rw [her,Nat.mod_add_div]⟩

theorem conductor_data (hq : 0 < q) (hc : Cell q a D) (hm : MaxCost a D W) :
    ∃ K, IsConductor q a K ∧ K+q=W+1 ∧
      2*q*(K - represented q a K) + q*(q-1)=2*∑ x ∈ D, cost a x := by
  obtain ⟨K,hK,he⟩ := conductor_from_max hq hc hm
  refine ⟨K,hK,he,?_⟩
  rw [← gap_count hq hc hK]
  exact gap_terms hq D (cost a) hc.unique hc.cover

theorem Rep.add {u v : ℕ} (hu : Rep q a u) (hv : Rep q a v) : Rep q a (u+v) := by
  obtain ⟨x,i,rfl⟩ := hu
  obtain ⟨y,j,rfl⟩ := hv
  exact ⟨x+y,i+j,by rw [cost_add,Nat.mul_add]; omega⟩

/-- Reflection across the last gap injects represented values below K
into the unrepresented values in the same interval. -/
theorem half_bound (hK : IsConductor q a K) : 2 * represented q a K ≤ K := by
  let S := (range K).filter (Rep q a)
  let G := (range K).filter fun r => ¬Rep q a r
  have ht : S.card + G.card = K :=
    (card_filter_add_card_filter_not (s := range K) (Rep q a)).trans (card_range K)
  have h : S.card ≤ G.card := by
    refine card_le_card_of_injOn (fun r => K-1-r) ?_ ?_
    · intro r hr
      obtain ⟨hle,hrep⟩ := mem_filter.mp hr
      have hrK := mem_range.mp hle
      change K-1-r ∈ G
      refine mem_filter.mpr ⟨mem_range.mpr (by omega), fun hc => hK.2 (by omega) ?_⟩
      have e : r + (K-1-r) = K-1 := by omega
      exact e ▸ hrep.add hc
    · intro r hr s hs he
      have hrK := mem_range.mp (mem_filter.mp hr).1
      have hsK := mem_range.mp (mem_filter.mp hs).1
      change K-1-r = K-1-s at he
      omega
  change 2 * S.card ≤ K
  omega

end Arnold1999_9
