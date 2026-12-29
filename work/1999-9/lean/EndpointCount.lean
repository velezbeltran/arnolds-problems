module
public import EndpointCell
public import Conductor
import Mathlib.Tactic.Positivity

/-! # The conductor and the represented count on the triple sequence -/

@[expose] public section
noncomputable section
namespace Arnold1999_9.Triple

variable {m : ℕ}

private def W (m : ℕ) := cost (a m) ![m,2*m-1]

private theorem expression (m : ℕ) (p : Vec 2) :
    cost (a m) p = (q m+3*m)*(p 0+p 1) + p 1 := by
  simp [cost,Fin.sum_univ_two,a]
  ring

private theorem maximum (hm : 0 < m) : MaxCost (a m) (shape m) (W m) := by
  constructor
  · intro p hp
    rw [shape_mem] at hp
    rw [W,expression,expression]
    simp only [Matrix.cons_val_zero,Matrix.cons_val_one]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (by omega)) (by omega)
  · refine ⟨![m,2*m-1],?_,rfl⟩
    rw [shape_mem]
    simp only [Matrix.cons_val_zero,Matrix.cons_val_one]
    omega

theorem K_formula (hm : 0 < m) : K m + 5*m = 9*m^3 + 9*m^2 := by
  unfold K
  exact Nat.sub_add_cancel (by nlinarith [Nat.mul_le_mul_left m hm, Nat.zero_le (m^3)])

theorem K_lower (hm : 0 < m) : 9*m^3 ≤ K m := by
  nlinarith [K_formula hm,Nat.mul_le_mul_left m hm]

theorem K_pos (hm : 0 < m) : 0 < K m :=
  (show 0 < 9*m^3 by positivity).trans_le (K_lower hm)

private theorem maximum_formula (hm : 0 < m) : W m + 1 = K m + q m := by
  rw [W,expression]
  simp only [Matrix.cons_val_zero,Matrix.cons_val_one]
  have h := K_formula hm
  have he : (2*m-1)+1 = 2*m := by omega
  unfold q
  nlinarith [congrArg (fun t => (3*m^2+5*m)*t) he]

theorem conductor (hm : 0 < m) : IsConductor (q m) (a m) (K m) := by
  obtain ⟨k,hk,he,_⟩ := conductor_data (q_pos hm) (shape_cell hm) (maximum hm)
  rw [maximum_formula hm] at he
  exact (Nat.add_right_cancel he) ▸ hk

private theorem moment (m : ℕ) :
    2 * (∑ p ∈ shape m, cost (a m) p) + q m*(3*m+1) = q m*(10*m^3+14*m^2) := by
  have h := (shape_data (a m) (by omega) (by omega) (shape_mem m)).2
  rw [shape_card] at h
  simp only [a,Matrix.cons_val_zero,Matrix.cons_val_one] at h ⊢
  unfold q at *
  linarith only [h]

theorem count_formula (hm : 0 < m) :
    2 * represented (q m) (a m) (K m) + 5*m = 8*m^3 + 7*m^2 := by
  obtain ⟨k,hk,he,hg⟩ := conductor_data (q_pos hm) (shape_cell hm) (maximum hm)
  rw [maximum_formula hm] at he
  have heq : k = K m := Nat.add_right_cancel he
  subst k
  have hp := q_pos hm
  have hsub : q m - 1 + 1 = q m := by omega
  have hgap : 2 * (K m - represented (q m) (a m) (K m)) + 5*m = 10*m^3 + 11*m^2 := by
    apply Nat.mul_left_cancel hp
    have hx := congrArg (fun t => q m * t) hsub
    have hc := moment m
    unfold q at hg hc hx ⊢
    linarith only [hg, hc, hx]
  have hb := half_bound (conductor hm)
  have hc := K_formula hm
  omega

end Arnold1999_9.Triple
