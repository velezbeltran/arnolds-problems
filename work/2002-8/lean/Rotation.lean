module

public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.Data.Nat.ModEq

/-!
# Three reversed blocks in Arnold's problem 2002-8

Positions are numbered from zero. The permutation sends each old position to
its new position in CBA. We recover the cycle partition by projecting a
rotation of the larger circle with (a+b)+(b+c) positions.
-/

@[expose] public section

namespace Arnold2002_8

/-- Move blocks of lengths a,b,c into reverse order, preserving internal order. -/
def reversal (a b c : ℕ) : Equiv.Perm (Fin (a+b+c)) where
  toFun i := ⟨if i.val < a then i.val + (b+c)
    else if i.val < a+b then i.val - a + c else i.val - (a+b), by split_ifs <;> omega⟩
  invFun i := ⟨if i.val < c then i.val + (b+a)
    else if i.val < c+b then i.val - c + a else i.val - (c+b), by split_ifs <;> omega⟩
  left_inv i := by apply Fin.ext; dsimp; split_ifs <;> omega
  right_inv i := by apply Fin.ext; dsimp; split_ifs <;> omega

theorem reversal_apply (a b c : ℕ) (i : Fin (a+b+c)) :
    (reversal a b c i).val = if i.val < a then i.val + (b+c)
      else if i.val < a+b then i.val - a + c else i.val - (a+b) := rfl

private theorem reversal_mod (a b c : ℕ) (i : Fin (a+b+c)) :
    (reversal a b c i).val ≡ i.val [MOD Nat.gcd (b+c) (a+b)] := by
  have hu := Nat.gcd_dvd_left (b+c) (a+b)
  have hv := Nat.gcd_dvd_right (b+c) (a+b)
  rw [reversal_apply]
  split
  · exact Nat.add_modEq_left_iff.mpr hu
  · split
    · have he : i.val - a + c + (a+b) = i.val + (b+c) := by omega
      apply (Nat.left_modEq_add_iff.mpr hv).trans
      rw [he]
      exact Nat.add_modEq_left_iff.mpr hu
    · have he : i.val - (a+b) + (a+b) = i.val := by omega
      apply (Nat.left_modEq_add_iff.mpr hv).trans
      rw [he]

/-- Project a point of the larger circle to its first visit (including time
zero) to the original interval. Each deleted point returns in one step. -/
private def project {a b c : ℕ} (h : 0 < a+b+(b+c)) (x : ℕ) : Fin (a+b+c) :=
  let r := x % (a+b+(b+c))
  ⟨if r < a+b+c then r else r - (a+b), by
    have hr : r < a+b+(b+c) := Nat.mod_lt x h
    split <;> omega⟩

/-- A rotation step either leaves the projection unchanged or moves by one
step of the block permutation. -/
private theorem project_step {a b c : ℕ} (h : 0 < a+b+(b+c)) (x : ℕ) :
    (reversal a b c).SameCycle (project h x) (project h (x + (b+c))) := by
  have hr := Nat.mod_lt x h
  have hs : (x + (b+c)) % (a+b+(b+c)) =
      if x % (a+b+(b+c)) < a+b then x % (a+b+(b+c)) + (b+c)
      else x % (a+b+(b+c)) - (a+b) := by
    rw [← Nat.mod_add_mod]
    split
    · exact Nat.mod_eq_of_lt (by omega)
    · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
      omega
  by_cases hbase : x % (a+b+(b+c)) < a+b+c
  · rw [← Equiv.Perm.sameCycle_apply_left]
    apply Eq.sameCycle
    apply Fin.ext
    simp only [reversal_apply, project, hs, ite_eq_left hbase]
    split_ifs <;> omega
  · apply Eq.sameCycle
    apply Fin.ext
    simp only [project, hs, ite_eq_right hbase]
    split_ifs <;> omega

/-- Repeated rotation connects the projection of x to the projection of
its remainder modulo the step. -/
private theorem project_mod {a b c : ℕ} (h : 0 < a+b+(b+c)) (x : ℕ) :
    (reversal a b c).SameCycle (project h (x % (b+c))) (project h x) := by
  suffices ∀ k : ℕ, (reversal a b c).SameCycle
      (project h (x % (b+c))) (project h (x % (b+c) + (b+c) * k)) by
    simpa only [Nat.mod_add_div] using this (x / (b+c))
  intro k
  induction k with
  | zero => simp; exact Equiv.Perm.SameCycle.rfl
  | succ k ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc]
    exact ih.trans (project_step h _)

private theorem project_eq {a b c : ℕ} (h : 0 < a+b+(b+c)) (x : ℕ) (i : Fin (a+b+c))
    (hi : x ≡ i.val [MOD a+b+(b+c)]) : project h x = i := by
  have him : i.val % (a+b+(b+c)) = i.val := Nat.mod_eq_of_lt (by omega)
  apply Fin.ext
  simp only [project, show x % (a+b+(b+c)) = i.val from Eq.trans hi him, ite_eq_left i.isLt]

/-- Two old positions are in the same orbit exactly when their labels
have the same residue modulo the gcd of the two outer shift magnitudes. -/
theorem sameCycle_iff {a b c : ℕ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (i j : Fin (a+b+c)) :
    (reversal a b c).SameCycle i j ↔
      i.val % Nat.gcd (b+c) (a+b) = j.val % Nat.gcd (b+c) (a+b) := by
  constructor
  · intro hij
    obtain ⟨k, rfl⟩ := hij.exists_nat_pow_eq
    clear hij
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      exact ih.trans (reversal_mod a b c _).symm
  · intro hij
    have h : 0 < a+b+(b+c) := by omega
    -- The generalized Chinese remainder theorem gives a lift of j
    -- to the larger circle whose label agrees with i modulo the step.
    have hg : i.val ≡ j.val [MOD Nat.gcd (b+c) (a+b+(b+c))] := by
      rw [Nat.gcd_add_self_right]
      exact hij
    obtain ⟨z, hz, hj⟩ := Nat.chineseRemainder' hg
    have horb := project_mod h z
    rw [show z % (b+c) = i.val % (b+c) from hz, project_eq h z j hj] at horb
    have hstart := project_mod h i.val
    rw [project_eq h i.val i Nat.ModEq.rfl] at hstart
    exact hstart.symm.trans horb

end Arnold2002_8
