module
public import Prefix
public import Hole

/-!
# A witness at a fixed relative scale

When every step is small, a collision between residues supplies a missing
point. Otherwise, take several steps in a cheap direction to travel a
distance strictly between zero and one step in an expensive direction.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset

variable {d q W C : ℕ} {a v : Vec d} {D : Finset (Vec d)}

def scale (d : ℕ) := 10000*d

theorem scale_ge (hd : 2 ≤ d) : 4 ≤ scale d := by unfold scale; omega

theorem blocker_exists (hc : Cell q a D) (hm : MaxCost a D W)
    (hd : 2 ≤ d) (ha : ∀ i, 0 < a i) (hw : 0 < W) (hq : (scale d)^d < q) :
    ∃ v, Blocker a D W (scale d) v := by
  by_cases ht : ∀ i, 1000*d*a i ≤ W
  · obtain ⟨v,hv,hb⟩ := hc.hole hm (by omega) hd ha hw ht
    refine ⟨v,?_,Or.inl hv⟩
    have hge : 1 ≤ 100*d := by omega
    rw [Nat.sub_mul,one_mul] at hb
    have hu := Nat.mul_le_mul_right W hge
    rw [one_mul] at hu
    change scale d * cost a v + 2*W ≤ scale d * W
    unfold scale
    rw [show 10000*d = 100*(100*d) by ring, mul_assoc 100 (100*d), mul_assoc 100 (100*d)]
    omega
  push Not at ht
  obtain ⟨i,hi⟩ := ht
  obtain ⟨j,hj⟩ := cheap_axis hc hm hq
  let C := scale d
  have hC : 4 ≤ C := scale_ge hd
  have hC' : 0 < C := by omega
  have hi' : 10*W ≤ C*a i := by
    calc
      _ ≤ 10*(1000*d*a i) := Nat.mul_le_mul_left 10 hi.le
      _ = _ := by unfold C scale; ring
  let k := W/(C*a j)+1
  let v : Vec d := Pi.single j k
  have he : cost a v = a j * k := by
    simp [cost,v,Pi.single_apply, mul_ite]
  have hl : W < C*cost a v := by
    rw [he, ← mul_assoc]
    exact Nat.lt_mul_div_succ W (Nat.mul_pos hC' (ha j))
  have hu : C*cost a v ≤ W+W := by
    rw [he, ← mul_assoc]
    unfold k
    rw [Nat.mul_succ]
    exact Nat.add_le_add (Nat.mul_div_le _ _) hj
  refine ⟨v,?_,Or.inr ⟨i,hl.le,?_⟩⟩
  · have hcw := Nat.mul_le_mul_right W hC
    change C*cost a v + 2*W ≤ C*W
    omega
  · change C*cost a v + W ≤ C*a i
    omega

def gapDen (d : ℕ) : ℕ := (scale d)^d * (d+1) * scale d

theorem gapDen_pos (hd : 2 ≤ d) : 0 < gapDen d := by
  have : 0 < scale d := lt_of_lt_of_le (by decide : 0 < 4) (scale_ge hd)
  unfold gapDen
  positivity

/-- Each low point is determined by a point with large deficit and its
position along the path. This costs at most a factor of d+1. -/
theorem loss (hc : Cell q a D) (hm : MaxCost a D W) (hv : Blocker a D W C v)
    (hC : 0 < C) :
    q*W ≤ C^d * (d+1) * C * ∑ x ∈ D, deficit a D W x := by
  let L := low a D W C
  let H := D.filter fun x => W ≤ C * deficit a D W x
  have hL : L.card ≤ H.card * (d+1) := by
    have hit : ∀ x : L, ∃ k ≤ d, x.val + prefixAt v k ∈ H := by
      intro x
      obtain ⟨k,hk,hx,hg⟩ := hit_deficit hc hm hv x.property
      exact ⟨k,hk,mem_filter.mpr ⟨hx,hg⟩⟩
    choose k hk hmem using hit
    let g : L → H × Fin (d+1) :=
      fun x => (⟨x.val + prefixAt v (k x),hmem x⟩,⟨k x,Nat.lt_succ_of_le (hk x)⟩)
    have hi : Function.Injective g := by
      intro x y he
      have he1 : x.val + prefixAt v (k x) = y.val + prefixAt v (k y) :=
        congrArg Subtype.val (congrArg Prod.fst he)
      have he2 : k x = k y := congrArg Fin.val (congrArg Prod.snd he)
      rw [he2] at he1
      exact Subtype.ext (add_right_cancel he1)
    simpa using Fintype.card_le_of_injective g hi
  have hH : H.card * W ≤ C * ∑ x ∈ D, deficit a D W x := by
    calc
      _ = ∑ _x ∈ H, W := by simp
      _ ≤ ∑ x ∈ H, C * deficit a D W x :=
        sum_le_sum fun _ hx => (mem_filter.mp hx).2
      _ ≤ ∑ x ∈ D, C * deficit a D W x := sum_le_sum_of_subset (filter_subset _ _)
      _ = _ := (Finset.mul_sum ..).symm
  calc
    q * W ≤ (L.card * C^d) * W := Nat.mul_le_mul_right W (low_card hc hm hC)
    _ ≤ H.card * (d+1) * C^d * W :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hL)
    _ = C^d * (d+1) * (H.card * W) := by ring
    _ ≤ _ := by rw [mul_assoc (C^d * (d+1)) C]; exact Nat.mul_le_mul_left _ hH

end Arnold1999_9
