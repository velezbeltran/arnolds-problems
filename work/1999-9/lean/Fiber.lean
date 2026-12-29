module
public import Model
public import Mathlib.Data.Finset.Lattice.Fold

/-! # Counting the slack at the ends of coordinate fibers -/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset Function
variable {d q W : ℕ} {a x : Vec d} {D : Finset (Vec d)}

def roof (D : Finset (Vec d)) (i : Fin d) (x : Vec d) : ℕ :=
  (D.filter (fun y => update y i 0 = update x i 0)).sup (fun y => y i)

theorem le_roof (hx : x ∈ D) (i : Fin d) : x i ≤ roof D i x :=
  Finset.le_sup (f := fun y : Vec d => y i) (mem_filter.mpr ⟨hx,rfl⟩)

theorem roof_mem (hx : x ∈ D) (i : Fin d) : update x i (roof D i x) ∈ D := by
  let s := D.filter fun y => update y i 0 = update x i 0
  obtain ⟨y,hy,e⟩ := s.exists_mem_eq_sup ⟨x,mem_filter.mpr ⟨hx,rfl⟩⟩ (fun y => y i)
  obtain ⟨hy,h⟩ := mem_filter.mp hy
  have e' := congrArg (fun v : Vec d => update v i (y i)) h
  simp only [update_idem,update_eq_self] at e'
  rw [show roof D i x = y i from e,← e']
  exact hy

theorem Cell.fiber_mem (hc : Cell q a D) (hx : x ∈ D) (i : Fin d) {v : ℕ}
    (hv : v ≤ roof D i x) : update x i v ∈ D := by
  refine hc.down _ (roof_mem hx i) _ (fun j => ?_)
  by_cases hj : j = i
  · subst j
    simpa only [update_self] using hv
  · simp [update_of_ne hj]

def flipAt (D : Finset (Vec d)) (i : Fin d) (x : Vec d) :=
  update x i (roof D i x - x i)

theorem Cell.flip_mem (hc : Cell q a D) (hx : x ∈ D) (i : Fin d) :
    flipAt D i x ∈ D := hc.fiber_mem hx i (Nat.sub_le _ _)

theorem flip_flip (hx : x ∈ D) (i : Fin d) : flipAt D i (flipAt D i x) = x := by
  have he : roof D i (flipAt D i x) = roof D i x := by
    simp [roof,flipAt]
  change update (flipAt D i x) i (roof D i (flipAt D i x) - flipAt D i x i) = x
  rw [he]
  simp [flipAt,Nat.sub_sub_self (le_roof hx i)]

theorem cost_update (a x : Vec d) (i : Fin d) (v : ℕ) :
    cost a (update x i v) + a i * x i = cost a x + a i * v := by
  unfold cost
  rw [← add_sum_erase _ _ (mem_univ i), ← add_sum_erase _ (fun j => a j * x j) (mem_univ i)]
  rw [update_self]
  have e : ∑ j ∈ univ.erase i, a j * update x i v j = ∑ j ∈ univ.erase i, a j * x j :=
    sum_congr rfl fun j hj => by rw [update_of_ne (mem_erase.mp hj).1]
  rw [e]
  ac_rfl

def slack (a : Vec d) (D : Finset (Vec d)) (W : ℕ) (x : Vec d) (i : Fin d) :=
  W - cost a (update x i (roof D i x))

def deficit (a : Vec d) (D : Finset (Vec d)) (W : ℕ) (x : Vec d) :=
  ∑ i, slack a D W x i

theorem slack_le (a : Vec d) (D : Finset (Vec d)) (W : ℕ) (x : Vec d) (i : Fin d) :
    slack a D W x i ≤ deficit a D W x :=
  single_le_sum (f := slack a D W x) (fun _ _ => Nat.zero_le _) (mem_univ i)

theorem fiber_eq (hm : MaxCost a D W) (hx : x ∈ D) (i : Fin d) :
    slack a D W x i + cost a x + a i * flipAt D i x i = W := by
  have h := cost_update a x i (roof D i x)
  have hk := hm.bound (update x i (roof D i x)) (roof_mem hx i)
  have he : x i + flipAt D i x i = roof D i x := by simp [flipAt,Nat.add_sub_of_le (le_roof hx i)]
  have hh := congrArg (fun z => a i * z) he
  simp only [Nat.mul_add] at hh
  unfold slack
  omega

theorem fiber_identity (hc : Cell q a D) (hm : MaxCost a D W) :
    (∑ x ∈ D, deficit a D W x) + (d+1)*(∑ x ∈ D, cost a x) = d*q*W := by
  have hi (i : Fin d) :
      ∑ x ∈ D, (slack a D W x i + cost a x + a i * x i) = q*W := by
    have he : (∑ x ∈ D, a i * x i) = ∑ x ∈ D, a i * flipAt D i x i :=
      sum_nbij' (flipAt D i) (flipAt D i) (fun _ h => hc.flip_mem h i)
        (fun _ h => hc.flip_mem h i) (fun _ h => flip_flip h i) (fun _ h => flip_flip h i)
        (fun _ h => by rw [flip_flip h i])
    rw [sum_add_distrib, he, ← sum_add_distrib, sum_const_nat (fun x hx => fiber_eq hm hx i), hc.card]
  have h := congrArg (fun f : Fin d → ℕ => ∑ i, f i) (funext hi)
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul] at h
  rw [sum_comm] at h
  simp only [sum_add_distrib,sum_const,card_univ,Fintype.card_fin,smul_eq_mul,
    ← Finset.mul_sum] at h
  unfold deficit cost
  unfold cost at h
  rw [add_mul, one_mul,← add_assoc, mul_assoc]
  exact h

end Arnold1999_9
