module

public import Model
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# A missing lattice point well below the maximum cost

Assume the cell contains the entire lower cost simplex. Begin with an
interior vector z and move just beyond the maximum cost in either of
two coordinate directions. A representative of either exit point has
small cost, since a large common subvector could be cancelled to give
a collision in the lower simplex. Subtracting the common starting point
then gives a collision between two short vectors on different axes.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
namespace Missing

variable {d q W T : ℕ} {a : Vec d} {D : Finset (Vec d)}

private def step (a : Vec d) (i : Fin d) (r : ℕ) : Vec d :=
  Pi.single i (r / a i)

private theorem cost_single (a : Vec d) (i : Fin d) (r : ℕ) :
    cost a (Pi.single i r) = a i * r := by
  simp [cost, Pi.single_apply]

private theorem step_upper (a : Vec d) (i : Fin d) (r : ℕ) :
    cost a (step a i r) ≤ r := by
  rw [step, cost_single]
  exact Nat.mul_div_le _ _

private theorem step_lower (a : Vec d) (i : Fin d) (r : ℕ) (hi : 0 < a i) :
    r < cost a (step a i r) + a i := by
  rw [step, cost_single, Nat.mul_comm]
  exact Nat.lt_div_mul_add hi

private theorem common {x y : Vec d} {r : ℕ}
    (hx : ∀ i, r ≤ a i * x i) (hy : r ≤ cost a y) :
    ∃ u : Vec d, u ≤ x ∧ u ≤ y ∧ r ≤ cost a u := by
  by_cases h : y ≤ x
  · exact ⟨y,h,le_rfl,hy⟩
  have hh : ¬∀ i, y i ≤ x i := h
  obtain ⟨i,hi⟩ := not_forall.mp hh
  refine ⟨Pi.single i (x i),?_,?_,?_⟩
  · intro j
    by_cases hj : j = i
    · subst j
      simp
    simp [Pi.single_eq_of_ne hj]
  · intro j
    by_cases hj : j = i
    · subst j
      simpa using ((lt_of_not_ge hi).le)
    simp [Pi.single_eq_of_ne hj]
  · rw [cost_single]
    exact hx i

private theorem split {u x : Vec d} (hu : u ≤ x) :
    cost a (x-u) + cost a u = cost a x := by
  rw [← cost_add]
  have e : x-u+u = x := by
    ext i
    exact Nat.sub_add_cancel (hu i)
  rw [e]

/-- A representative for an interior exit point must have small cost. -/
private theorem short_rep
    (hbound : ∀ x ∈ D, cost a x ≤ W)
    (hinj : ∀ x ∈ D, ∀ y ∈ D, cost a x ≡ cost a y [MOD q] → x = y)
    (hfull : ∀ v, cost a v + 2*T ≤ W → v ∈ D)
    {x y : Vec d} (hx : W < cost a x) (hcap : cost a x ≤ W + 2*T)
    (hdeep : ∀ i, 4*T ≤ a i * x i)
    (hy : y ∈ D) (hres : cost a x ≡ cost a y [MOD q]) : cost a y < 4*T := by
  by_contra! hlarge
  obtain ⟨u,ux,uy,hu⟩ := common hdeep hlarge
  have hyW := hbound _ hy
  have h1 := split (a := a) ux
  have h2 := split (a := a) uy
  have hsame : cost a (x-u) ≡ cost a (y-u) [MOD q] := by
    apply Nat.ModEq.add_right_cancel' (cost a u)
    rw [h1,h2]
    exact hres
  have he := hinj _ (hfull _ (by omega)) _ (hfull _ (by omega)) hsame
  rw [he] at h1
  omega

private theorem start (ha : ∀ i, 0 < a i) (hsmall : ∀ i, a i ≤ T)
    (hspace : 100*d*T ≤ W) (hd : 2 ≤ d) (i : Fin d) :
    ∃ z : Vec d, (∀ j, 4*T ≤ a j * z j) ∧ cost a z + 10*T ≤ W ∧ W < cost a z + 11*T := by
  let b : Vec d := fun j => 5*T / a j
  have hco : cost a b ≤ d*(5*T) := by
    have hi : ∀ j ∈ (Finset.univ : Finset (Fin d)), a j * b j ≤ 5*T :=
      fun j _ => Nat.mul_div_le _ _
    simpa [cost] using Finset.sum_le_card_nsmul Finset.univ _ _ hi
  have hh := Nat.mul_le_mul_right T hd
  have hle : cost a b + 10*T ≤ W := by nlinarith
  let r := W - (cost a b + 10*T)
  refine ⟨b + step a i r, ?_, ?_, ?_⟩
  · intro j
    have hu : 5*T < a j * b j + a j := by
      simpa [Nat.mul_add, b] using Nat.lt_mul_div_succ (5*T) (ha j)
    have hj := hsmall j
    exact le_trans (show 4*T ≤ a j * b j by omega) (Nat.mul_le_mul_left _ (Nat.le_add_right _ _))
  · rw [cost_add]
    have he := step_upper a i r
    unfold r at *
    omega
  · rw [cost_add]
    have he := step_lower a i r (ha i)
    have hi := hsmall i
    unfold r at *
    omega

private theorem collide (hd : 2 ≤ d) (ha : ∀ i, 0 < a i)
    (hsmall : ∀ i, a i ≤ T) (hspace : 100*d*T ≤ W)
    (hbound : ∀ x ∈ D, cost a x ≤ W)
    (hres : ∀ x : Vec d, ∃ y ∈ D, cost a x ≡ cost a y [MOD q])
    (hinj : ∀ x ∈ D, ∀ y ∈ D, cost a x ≡ cost a y [MOD q] → x = y)
    (hfull : ∀ v, cost a v + 2*T ≤ W → v ∈ D) : False := by
  let i : Fin d := ⟨0, by omega⟩
  let j : Fin d := ⟨1, by omega⟩
  have hij : i ≠ j := by simp [i,j]
  obtain ⟨z,hdeep,hz,hz'⟩ := start ha hsmall hspace hd i
  let u : Fin d → Vec d := fun k => step a k (12*T)
  have hu (k : Fin d) : cost a (u k) ≤ 12*T := step_upper a k _
  have hl (k : Fin d) : 11*T < cost a (u k) := by
    have he := step_lower a k (12*T) (ha k)
    have hk := hsmall k
    unfold u
    omega
  choose r hr hs using fun k => hres (z + u k)
  have hshort (k : Fin d) : cost a (r k) < 4*T := by
    refine short_rep hbound hinj hfull ?_ ?_ ?_ (hr k) (hs k)
    · rw [cost_add]
      have := hl k
      omega
    · rw [cost_add]
      have := hu k
      omega
    · intro l
      exact le_trans (hdeep l) (Nat.mul_le_mul_left _ (Nat.le_add_right _ _))
  have hm (k l : Fin d) : u k + r l ∈ D := by
    apply hfull
    rw [cost_add]
    have hbig : 200*T ≤ W := by nlinarith [Nat.mul_le_mul_right T hd]
    have := hu k
    have := hshort l
    omega
  have hsame : cost a (u i + r j) ≡ cost a (u j + r i) [MOD q] := by
    apply Nat.ModEq.add_left_cancel' (cost a z)
    rw [← cost_add, ← cost_add, ← add_assoc, ← add_assoc z (u j), cost_add, cost_add _ (z + u j)]
    have hleft := (hs i).add_right (cost a (r j))
    have hright := (hs j).add_right (cost a (r i))
    rw [Nat.add_comm (cost a (r i)) (cost a (r j))] at hleft
    exact hleft.trans hright.symm
  have he := congrFun (hinj _ (hm i j) _ (hm j i) hsame) i
  simp only [Pi.add_apply,show u j i = 0 by simp [u,step,Pi.single_eq_of_ne hij],zero_add] at he
  have hle : cost a (u i) ≤ cost a (r i) := by
    apply cost_mono
    intro k
    by_cases hk : k = i
    · subst k
      exact Nat.le.intro he
    · simp [u,step,Pi.single_eq_of_ne hk]
  have := hl i
  have := hshort i
  omega

end Missing

variable {d q W : ℕ} {a : Vec d} {D : Finset (Vec d)}

theorem hole (hd : 2 ≤ d) (ha : ∀ i, 0 < a i) (hw : 0 < W)
    (htiny : ∀ i, 1000*d*a i ≤ W) (hbound : ∀ x ∈ D, cost a x ≤ W)
    (hres : ∀ x : Vec d, ∃ y ∈ D, cost a x ≡ cost a y [MOD q])
    (hinj : ∀ x ∈ D, ∀ y ∈ D, cost a x ≡ cost a y [MOD q] → x = y) :
    ∃ v : Vec d, v ∉ D ∧ 100*d*cost a v ≤ (100*d-1)*W := by
  let T := W / (100*d)
  have hp : 0 < 100*d := by omega
  have hsmall (i : Fin d) : a i ≤ T := by
    unfold T
    rw [Nat.le_div_iff_mul_le hp]
    nlinarith [htiny i, Nat.zero_le (d*a i)]
  have ht : 0 < T := lt_of_lt_of_le (ha ⟨0,by omega⟩) (hsmall _)
  have hspace : 100*d*T ≤ W := Nat.mul_div_le _ _
  have hsize : W ≤ 100*d*(2*T) :=
    (Nat.lt_mul_div_succ W hp).le.trans (Nat.mul_le_mul_left _ (show T+1 ≤ 2*T by omega))
  by_contra! h
  refine Missing.collide hd ha hsmall hspace hbound hres hinj fun v hv => ?_
  by_contra hnot
  have hbad := h v hnot
  have hh := Nat.mul_le_mul_left (100*d) hv
  rw [Nat.mul_add] at hh
  rw [Nat.sub_mul,one_mul] at hbad
  omega

theorem Cell.hole (h : Cell q a D) (hW : MaxCost a D W) (hq : 0 < q)
    (hd : 2 ≤ d) (ha : ∀ i, 0 < a i) (hw : 0 < W) (htiny : ∀ i, 1000*d*a i ≤ W) :
    ∃ v : Vec d, v ∉ D ∧ 100*d*cost a v ≤ (100*d-1)*W := by
  refine Arnold1999_9.hole hd ha hw htiny hW.bound (q := q) ?_ h.unique
  intro x
  obtain ⟨y,hy,he⟩ := h.cover _ (Nat.mod_lt (cost a x) hq)
  exact ⟨y,hy,he.symm⟩

end Arnold1999_9
