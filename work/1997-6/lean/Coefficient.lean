module

public import Model
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-! The rational coefficient of the boundary correction in §3. -/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff

def L (p : Plane) := -(1 - v p) + 3*p.1^4
def A (p : Plane) := (nx p - p.1 * ny p)^2 + v p * ny p^2
def B (p : Plane) := 4*((2 - v p)*L p^2 + p.1^4*(1-v p)^2)
def den (p : Plane) := A p^4 + B p^4 + R p^2
def F (p : Plane) := (v p*A p^3 + p.1^4*B p^3) / den p
def G (p : Plane) := (v p * R p + 4*B p^3*L p^2) / den p
def W (p : Plane) := F p * A p

theorem zero_oval : R 0 = 0 := by norm_num [R,v]
theorem A_zero : A 0 = 0 := by norm_num [A,nx,ny,v]
theorem B_zero : B 0 = 8 := by norm_num [B,L,v]
theorem v_bounds {p : Plane} (hp : 0 ≤ R p) : 0 ≤ v p ∧ v p ≤ 2 := by
  unfold R at hp
  constructor <;> nlinarith [sq_nonneg (v p - 2), sq_nonneg (v p), show 0 ≤ p.1^6 by positivity]

theorem v_pos {p : Plane} (hp : 0 ≤ R p) (hne : p ≠ 0) : 0 < v p := by
  refine (v_bounds hp).1.lt_of_ne ?_
  intro he
  unfold R at hp
  rw [← he] at hp
  have hx : p.1^6 = 0 := le_antisymm (by linarith) (by positivity)
  have hx0 := eq_zero_of_pow_eq_zero hx
  apply hne
  exact Prod.ext hx0 (by simpa [v,hx0] using he.symm)

theorem A_formula (p : Plane) : A p = 4*(p.1^2*L p^2 + v p*(1-v p)^2) := by
  unfold A L nx ny
  ring

theorem A_pos {p : Plane} (hp : R p = 0) (hne : p ≠ 0) : 0 < A p := by
  have hv := v_pos hp.ge hne
  rw [A_formula]
  by_cases h : v p = 1
  · have hx : p.1 ≠ 0 := by
      intro he
      norm_num [R,h,he] at hp
    simp only [L,h,sub_self,neg_zero,zero_add]
    positivity
  · have : 1 - v p ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
    positivity

theorem den_pos (p : Plane) : 0 < den p := by
  unfold den
  by_cases hp : R p = 0
  · by_cases hz : p = 0
    · subst p
      norm_num [A_zero,B_zero,zero_oval]
    · have := A_pos hp hz
      positivity
  · positivity

theorem smooth_den : ContDiff ℝ ∞ den := by
  unfold den A B L R nx ny v
  fun_prop

theorem smooth_A : ContDiff ℝ ∞ A := by unfold A nx ny v; fun_prop
theorem smooth_B : ContDiff ℝ ∞ B := by unfold B L v; fun_prop

theorem smooth_F : ContDiff ℝ ∞ F := by
  unfold F
  exact ContDiff.div (by unfold A B L nx ny v; fun_prop) smooth_den (fun p => (den_pos p).ne')

theorem smooth_G : ContDiff ℝ ∞ G := by
  unfold G
  exact ContDiff.div (by unfold B L R v; fun_prop) smooth_den (fun p => (den_pos p).ne')

theorem smooth_W : ContDiff ℝ ∞ W := smooth_F.mul smooth_A

theorem F_zero : F 0 = 0 := by simp [F,A_zero]
theorem G_zero : G 0 = 1/2 := by
  norm_num [G,den,A_zero,B_zero,zero_oval,L,v]

theorem W_nonneg (p : Plane) (hp : p ∈ closedRegion) : 0 ≤ W p := by
  obtain ⟨hv,hv'⟩ := v_bounds (p := p) hp
  have hA : 0 ≤ A p := by unfold A; positivity
  have hB : 0 ≤ B p := by
    have h := sub_nonneg.mpr hv'
    unfold B
    positivity
  have hd := den_pos p
  unfold W F
  positivity

theorem cancellation (p : Plane) :
    v p * B p - p.1^4 * A p = 4 * R p * L p^2 := by
  rw [A_formula]
  unfold B R
  ring

theorem decomposition (p : Plane) : v p - W p = R p * G p := by
  have hd := (den_pos p).ne'
  unfold W G F
  field_simp
  have h := cancellation p
  unfold den
  linear_combination B p^3 * h

theorem W_oval (p : Plane) (hp : R p = 0) : W p = v p := by
  have h := decomposition p
  rw [hp, zero_mul] at h
  exact (sub_eq_zero.mp h).symm

end Arnold1997_6
