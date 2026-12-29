module
public import Small

/-! # How a missing point forces a loss on a coordinate fiber -/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset Function

variable {d q W C : ℕ} {a x v : Vec d} {D : Finset (Vec d)}

def prefixAt (v : Vec d) (k : ℕ) : Vec d := fun i => if i.val < k then v i else 0

@[simp] theorem prefixAt_zero (v : Vec d) : prefixAt v 0 = 0 := by
  ext i
  simp [prefixAt]

@[simp] theorem prefixAt_full (v : Vec d) : prefixAt v d = v := by
  ext i
  simp [prefixAt]

theorem prefixAt_le (v : Vec d) (k : ℕ) : prefixAt v k ≤ v := by
  intro i
  unfold prefixAt
  split <;> simp

theorem prefixAt_next (v x : Vec d) (i : Fin d) :
    x + prefixAt v (i.val + 1) = update (x + prefixAt v i.val) i (x i + v i) := by
  ext j
  by_cases he : j = i
  · subst j
    simp [prefixAt]
  · have hn : j.val ≠ i.val := fun h => he (Fin.ext h)
    simp only [update_of_ne he, Pi.add_apply,prefixAt, show (j.val < i.val + 1) = (j.val < i.val)
      from propext (by omega)]

/-- If all the visited points have small slack, one can reach the
translated point by increasing one coordinate at a time. -/
theorem path_reachable (hc : Cell q a D) (hx : x ∈ D) (hb : C*cost a (x+v)+W ≤ C*W)
    (hg : ∀ k ≤ d, x + prefixAt v k ∈ D → C * deficit a D W (x + prefixAt v k) < W) :
    x + v ∈ D := by
  suffices h : ∀ k ≤ d, x + prefixAt v k ∈ D by simpa using h d le_rfl
  intro k hk
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    let i : Fin d := ⟨k,hk⟩
    let y := x + prefixAt v k
    have hy : y ∈ D := ih (by omega)
    have hs : C * slack a D W y i < W :=
      lt_of_le_of_lt (Nat.mul_le_mul_left _ (slack_le ..)) (hg k (by omega) hy)
    rw [prefixAt_next v x i]
    apply hc.fiber_mem hy i
    by_contra! hr
    have hl : update y i (roof D i y) ≤ x + v := by
      intro j
      by_cases he : j = i
      · subst j
        simpa [y] using hr.le
      · rw [update_of_ne he]
        exact Nat.add_le_add_left (prefixAt_le v k j) _
    have hw : W ≤ slack a D W y i + cost a (x+v) := by
      have := cost_mono a hl
      unfold slack
      omega
    have hw' := Nat.mul_le_mul_left C hw
    rw [Nat.mul_add] at hw'
    omega

/-- Two near-maximal ends cannot be separated by an intermediate cost
modulo a single large jump. -/
theorem shift_obstruction (hm : MaxCost a D W) (i : Fin d)
    (hx : x ∈ D) (hy : x + v ∈ D)
    (hl : W ≤ C*cost a v) (hu : C*cost a v + W ≤ C*a i)
    (hs : C * deficit a D W x < W) (ht : C * deficit a D W (x+v) < W) : False := by
  have hx' := (Nat.mul_le_mul_left C (slack_le a D W x i)).trans_lt hs
  have hy' := (Nat.mul_le_mul_left C (slack_le a D W (x+v) i)).trans_lt ht
  have e := congrArg (fun t => C*t) ((fiber_eq hm hx i).trans (fiber_eq hm hy i).symm)
  simp only [cost_add, Nat.mul_add] at e
  rcases le_or_gt (flipAt D i x i) (flipAt D i (x+v) i) with h|h
  · have := Nat.mul_le_mul_left C (Nat.mul_le_mul_left (a i) h)
    omega
  · have h' := Nat.mul_le_mul_left C (Nat.mul_le_mul_left (a i) h)
    rw [Nat.mul_succ, Nat.mul_add] at h'
    omega

def Blocker (a : Vec d) (D : Finset (Vec d)) (W C : ℕ) (v : Vec d) : Prop :=
  C * cost a v + 2*W ≤ C*W ∧
    (v ∉ D ∨ ∃ i, W ≤ C*cost a v ∧ C*cost a v + W ≤ C*a i)

theorem hit_deficit (hc : Cell q a D) (hm : MaxCost a D W) (hv : Blocker a D W C v)
    (hx : x ∈ low a D W C) :
    ∃ k ≤ d, x + prefixAt v k ∈ D ∧ W ≤ C * deficit a D W (x + prefixAt v k) := by
  obtain ⟨hx,hsmall⟩ := mem_filter.mp hx
  obtain ⟨hb,hor⟩ := hv
  by_contra! h
  have hcost : C*cost a (x+v) + W ≤ C*W := by rw [cost_add,Nat.mul_add]; omega
  have hy := path_reachable hc hx hcost h
  rcases hor with hn|⟨i,hl,hu⟩
  · exact hn (hc.down _ hy _ (fun i => Nat.le_add_left (v i) (x i)))
  · exact shift_obstruction hm i hx hy hl hu
      (by simpa [hx] using h 0 (Nat.zero_le d)) (by simpa [hy] using h d le_rfl)

end Arnold1999_9
