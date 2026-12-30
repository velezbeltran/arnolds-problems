module
public import Morse

/-!
# Cyclic symmetry with a fixed leading harmonic

Translating the angle by one period of the top harmonic preserves its
phase and induces a rotation on each lower coefficient plane.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open scoped Real
variable {m n r : ℕ}

def turn (n : ℕ) : Circle := Circle.exp (2*π/(n+1:ℝ))

theorem turn_pow (n : ℕ) : turn n ^ (n+1) = 1 := by
  rw [turn, ← Circle.exp_natCast_mul, Nat.cast_add, Nat.cast_one,
    mul_div_cancel₀ _ (by positivity), Circle.exp_two_pi]

theorem turn_pow_ne (hm : 0 < m) (hn : m ≤ n) : turn n ^ m ≠ 1 := by
  let x := (m:ℝ) * (2*π/(n+1:ℝ))
  have hx : 0 < x := by unfold x; positivity
  have hx' : x < 2*π := by
    have hm' : (m:ℝ) < (n+1:ℝ) := by exact_mod_cast Nat.lt_succ_of_le hn
    calc
      x < (n+1:ℝ) * (2*π/(n+1:ℝ)) :=
        mul_lt_mul_of_pos_right hm' (by positivity)
      _ = _ := mul_div_cancel₀ _ (by positivity)
  rw [turn, ← Circle.exp_natCast_mul, ← Circle.exp_zero]
  exact fun h => hx.ne' (Circle.exp_injOn_Ico (show 2*π - 0 ≤ 2*π by simp)
    (show x ∈ Set.Ico 0 (2*π) from ⟨hx.le,hx'⟩) ⟨le_rfl, by positivity⟩ h)

def rotate (a : Coeff n) : Coeff n := fun i => a i * (turn n : ℂ)^(i.val+1)

theorem D_rotate (a : Coeff n) (z : Circle) : D (rotate a) z = D a (turn n * z) := by
  have ht : (turn n : ℂ)^(n+1) = 1 := by
    rw [← Circle.coe_pow, turn_pow, Circle.coe_one]
  simp only [D, wave, rotate, mode, Circle.coe_mul, mul_pow, ht, one_mul, mul_assoc]

theorem slope_rotate (a : Coeff n) (z : Circle) :
    slope (D (rotate a)) z = slope (D a) (turn n * z) := by
  simp only [slope, D_rotate, mul_assoc]

theorem rotate_mem {a : Coeff n} (ha : a ∈ chamber n r) : rotate a ∈ chamber n r := by
  constructor
  · have he : {z | D (rotate a) z = 0} =
        (Equiv.mulLeft (turn n)) ⁻¹' {z | D a z = 0} := by
      ext z
      simp only [Set.mem_ofPred_eq, D_rotate]
      rfl
    rw [he, Set.ncard_preimage_of_injective_subset_range (Equiv.mulLeft (turn n)).injective
      (by rw [(Equiv.mulLeft (turn n)).surjective.range_eq]; exact Set.subset_univ _)]
    exact ha.1
  · intro z h
    rw [D_rotate] at h
    rw [slope_rotate]
    exact ha.2 _ h

def spin (a : ↥(chamber n r)) : ↥(chamber n r) :=
  ⟨rotate a.val, rotate_mem a.property⟩

theorem continuous_spin (n r : ℕ) : Continuous (@spin n r) := by
  apply Continuous.subtype_mk
  unfold rotate
  exact continuous_pi fun i => ((continuous_apply i).comp continuous_subtypeVal).mul
    continuous_const

theorem spin_iterate (a : ↥(chamber n r)) (m : ℕ) (i : Fin n) :
    (spin^[m] a).val i = a.val i * ((turn n : ℂ)^(i.val+1))^m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    change (spin^[m] a).val i * _ = _
    rw [ih, pow_succ _ m, mul_assoc]

theorem spin_order (a : ↥(chamber n r)) : spin^[n+1] a = a := by
  apply Subtype.ext
  funext i
  rw [spin_iterate, ← pow_mul, Nat.mul_comm, pow_mul, ← Circle.coe_pow, turn_pow,
    Circle.coe_one, one_pow, mul_one]

end Arnold2001_5
