module

public import Statement

/-!
# Cycle lengths of a three-block reversal

Every residue class modulo h occurs. Quotient and remainder give the size of
each class in the interval, including one-element orbits.
-/

@[expose] public section

namespace Arnold2002_8

private theorem position_lt {n h r t : ℕ} (hr : r < h) :
    h * t + r < n ↔ t < n / h + if r < n % h then 1 else 0 := by
  have hn := Nat.div_add_mod n h
  have hm := Nat.mod_lt n (show 0 < h by omega)
  rcases lt_trichotomy t (n / h) with ht | ht | ht
  · have hlt := Nat.mul_le_mul_left h ht
    rw [Nat.mul_succ] at hlt
    split <;> omega
  · subst t
    split <;> omega
  · have hgt := Nat.mul_le_mul_left h ht
    rw [Nat.mul_succ] at hgt
    split <;> omega

/-- If the cycles are residue classes modulo h, quotient by h numbers the
points of the cycle through i, starting at zero. -/
theorem orbit_card {n h : ℕ} {σ : Equiv.Perm (Fin n)} (hh : 0 < h)
    (hs : ∀ i j, σ.SameCycle i j ↔ i.val % h = j.val % h) (i : Fin n) :
    Nat.card {j // σ.SameCycle i j} = n / h + if i.val % h < n % h then 1 else 0 := by
  have hr := Nat.mod_lt i.val hh
  apply Eq.trans _ (Nat.card_fin _)
  apply Nat.card_congr
  exact {
    toFun := fun j => ⟨j.val.val / h, by
      rw [← position_lt hr, (hs _ _).mp j.property, Nat.div_add_mod]
      exact j.val.isLt⟩
    invFun := fun k => ⟨⟨h * k.val + i.val % h, (position_lt hr).mpr k.isLt⟩, by
      rw [hs]
      dsimp
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hr]⟩
    left_inv := by
      intro j
      apply Subtype.ext
      apply Fin.ext
      dsimp
      rw [(hs _ _).mp j.property, Nat.div_add_mod]
    right_inv := by
      intro k
      apply Fin.ext
      dsimp
      rw [Nat.mul_add_div hh, Nat.div_eq_of_lt hr, Nat.add_zero]
  }

/-- The cycle through each position has the quotient length, with one
additional point precisely in the first remainder-many classes. -/
theorem cycle_card {a b c : ℕ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (i : Fin (a+b+c)) :
    Nat.card {j // (reversal a b c).SameCycle i j} =
      let h := Nat.gcd (b+c) (a+b)
      (a+b+c) / h + if i.val % h < (a+b+c) % h then 1 else 0 :=
  orbit_card (Nat.gcd_pos_of_pos_left _ (by omega)) (sameCycle_iff ha hb hc) i

/-- All cycles have the same length exactly when h divides the total. -/
theorem uniform_iff {a b c : ℕ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    UniformCycles (reversal a b c) ↔ Nat.gcd (b+c) (a+b) ∣ a+b+c := by
  rw [Nat.dvd_iff_mod_eq_zero]
  constructor
  · intro he
    let h := Nat.gcd (b+c) (a+b)
    let r := (a+b+c) % h
    have hh : 0 < h := Nat.gcd_pos_of_pos_left _ (by omega)
    have hle : h ≤ b+c := Nat.gcd_le_left _ (by omega)
    have hr : r < h := Nat.mod_lt _ hh
    have heq := he ⟨0, by omega⟩ ⟨r, by omega⟩
    rw [cycle_card ha hb hc, cycle_card ha hb hc] at heq
    change (a+b+c) / h + (if 0 % h < r then 1 else 0) =
      (a+b+c) / h + (if r % h < r then 1 else 0) at heq
    rw [Nat.zero_mod, Nat.mod_eq_of_lt hr] at heq
    change r = 0
    split_ifs at heq <;> omega
  · intro hdiv i j
    simp only [cycle_card ha hb hc, hdiv, Nat.not_lt_zero, ↓reduceIte]

/-- There is one orbit exactly when the two shifts are coprime. -/
theorem transitive_iff {a b c : ℕ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    TransitiveCycles (reversal a b c) ↔ Nat.gcd (b+c) (a+b) = 1 := by
  constructor
  · intro ht
    have hm := (sameCycle_iff ha hb hc ⟨1, by omega⟩ ⟨0, by omega⟩).mp (ht _ _)
    exact Nat.dvd_one.mp (Nat.modEq_zero_iff_dvd.mp hm)
  · intro h i j
    rw [sameCycle_iff ha hb hc, h]
    rw [Nat.mod_one, Nat.mod_one]

end Arnold2002_8
