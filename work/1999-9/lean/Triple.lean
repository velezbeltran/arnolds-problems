module

public import Shape
public import TripleRect
public import TripleMoment

/-!
# The bound 4/9 for the corrected occupied fraction in three generators

Scale each side of the two rectangles by the corresponding generator.
The cost bound W applies at each last grid point, so W + a 0 + a 1
bounds the full rectangles, including their far corners.
-/

@[expose] public section
namespace Arnold1999_9

variable {q W : ℕ} {a : Vec 2} {D : Finset (Vec 2)}

private theorem corner_bound (hm : MaxCost a D W) {i j : ℕ} (hi : 0 < i) (hj : 0 < j)
    (hp : ![i-1,j-1] ∈ D) : a 0*i + a 1*j ≤ W + a 0 + a 1 := by
  have h := hm.bound _ hp
  simp [cost,Fin.sum_univ_two] at h
  have hi' : a 0*(i-1) + a 0 = a 0*i := by
    rw [← Nat.mul_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel hi]
  have hj' : a 1*(j-1) + a 1 = a 1*j := by
    rw [← Nat.mul_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel hj]
  omega

theorem triple_bound (hq : 0 < q) (ha : ∀ i, 0 < a i) (hc : Cell q a D)
    (hm : MaxCost a D W) :
    9*(2*(∑ x ∈ D, cost a x) + q*(a 0+a 1)) ≤ 10*q*(W+a 0+a 1) := by
  obtain ⟨X,Y,u,v,hu,huX,hv,hvY,hs⟩ := cell_shape hq hc
  obtain ⟨hc',hm'⟩ := shape_data a huX hvY hs
  rw [hc.card] at hc' hm'
  have hr := corner_bound hm (hu.trans_le huX) hv
    ((hs _).mpr (by simp; omega))
  have ht := corner_bound hm hu (hv.trans_le hvY)
    ((hs _).mpr (by simp; omega))
  have ex : a 0*u + a 0*(X-u) = a 0*X := by
    rw [← Nat.mul_add,Nat.add_sub_of_le huX]
  have ey : a 1*v + a 1*(Y-v) = a 1*Y := by
    rw [← Nat.mul_add,Nat.add_sub_of_le hvY]
  let V := a 0*a 1*q
  let T := a 0*a 1*(2*(∑ x ∈ D, cost a x) + q*(a 0+a 1))
  have he : 9*T ≤ 10*V*(W+a 0+a 1) := by
    refine moment_bound (x := a 0*u) (y := a 1*v) (z := a 0*(X-u)) (w := a 1*(Y-v))
      ?_ ?_ ?_ ?_
    · suffices V + a 0*u*(a 1*v) =
          (a 0*u + a 0*(X-u))*(a 1*v) + a 0*u*(a 1*v+a 1*(Y-v)) by
        linarith only [this]
      rw [ex,ey]
      unfold V
      linarith only [congrArg (fun n => a 0*a 1*n) hc']
    · rw [ex,ey,add_assoc (a 0*u) (a 1*v),ey]
      unfold T
      linarith only [congrArg (fun n => a 0*a 1*n) hm']
    · rw [ex]
      exact hr
    · rw [add_assoc (a 0*u) (a 1*v),ey]
      exact ht
  apply Nat.le_of_mul_le_mul_left _ (Nat.mul_pos (ha 0) (ha 1))
  unfold V T at he
  linarith only [he]

end Arnold1999_9
