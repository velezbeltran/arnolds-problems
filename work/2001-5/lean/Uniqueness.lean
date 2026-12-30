module
public import BoundaryWeight
public import Factor
import Mathlib.Analysis.Calculus.LocalExtr.Basic

/-!
# The sign-changing pair is still determined on the boundary

Two nonnegative factorizations force the product of the chords to be
nonnegative first away from the derivative zeros, then everywhere.
Each zero of one chord is a minimum of the product. Simplicity forces
the other chord to vanish there, even if a weight has additional zeros.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
variable {k : ℕ} {a : Coeff (k+1)} {c d : Circle} {s t : ℝ} {p q : Aux k}

private theorem chord_product_nonneg (hd : Dense {z | D a z ≠ 0})
    (hp : ∀ z, 0 ≤ weight c p z) (hq : ∀ z, 0 ≤ weight d q z)
    (he : ∀ z, D a z = chord c s z * weight c p z)
    (hf : ∀ z, D a z = chord d t z * weight d q z) :
    ∀ z, 0 ≤ chord c s z * chord d t z := by
  have hs : {z | D a z ≠ 0} ⊆ {z | 0 ≤ chord c s z * chord d t z} := by
    intro z hz
    have h : 0 < chord c s z * chord d t z * (weight c p z * weight d q z) := by
      rw [mul_mul_mul_comm, ← he z, ← hf z, ← sq]
      exact sq_pos_of_ne_zero hz
    exact (pos_of_mul_pos_left h (mul_nonneg (hp z) (hq z))).le
  exact fun z => closure_minimal hs (isClosed_le continuous_const
    (by unfold chord mode; fun_prop)) (hd z)

private theorem shared_zero (h : ∀ z, 0 ≤ chord c s z * chord d t z)
    {u : Circle} (hu : chord c s u = 0) (hs : slope (chord c s) u ≠ 0) : chord d t u = 0 := by
  have hm : IsLocalMin (fun x => chord c s (u * Circle.exp x) * chord d t (u * Circle.exp x)) 0 := by
    apply Filter.Eventually.of_forall
    intro x
    simp only [Circle.exp_zero, mul_one, hu, zero_mul]
    exact h _
  have he := hm.hasDerivAt_eq_zero ((chord_hasDerivAt c s u).fun_mul (chord_hasDerivAt d t u))
  simp only [Circle.exp_zero, mul_one, hu, zero_mul, add_zero] at he
  exact (mul_eq_zero.mp he).resolve_left hs

private theorem same_chord {u v u' v' : Circle}
    (h : ∀ z, 0 ≤ chord c s z * chord d t z) (hu : ChordData c s u v)
    (hv : ChordData d t u' v') : c = d ∧ s = t := by
  have h₁ := (hv.zeros u).mp (shared_zero h ((hu.zeros _).mpr (.inl rfl)) hu.pos.ne')
  have h₂ := (hv.zeros v).mp (shared_zero h ((hu.zeros _).mpr (.inr rfl)) hu.neg.ne)
  rcases h₁ with he | he <;> rcases h₂ with hf | hf
  · exact (hu.ne (he.trans hf.symm)).elim
  · subst u' v'
    exact ⟨hu.center_eq.symm.trans hv.center_eq, hu.level_eq.symm.trans hv.level_eq⟩
  · subst v' u'
    have hh := h c
    rw [← hv.center_eq, ← hv.level_eq, center_swap hu.ne, level_swap hu.ne,
      hu.center_eq, hu.level_eq, chord_neg, chord_self, mul_neg, ← sq] at hh
    exact (not_le.mpr (neg_neg_of_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr hu.range.2.ne))) hh).elim
  · exact (hu.ne (he.trans hf.symm)).elim

private theorem factor_level (hp : ∀ z, 0 ≤ weight c p z)
    (he : ∀ z, D a z = chord c s z * weight c p z) : s ∈ Set.Ioo (-1) 1 := by
  have hs := (balance_weight_iff s hp).mp (by rw [← funext he, avg_D])
  rw [hs]
  exact balance_weight_mem hp

theorem factor_unique (hd : Dense {z | D a z ≠ 0})
    (hp : ∀ z, 0 ≤ weight c p z) (hq : ∀ z, 0 ≤ weight d q z)
    (he : ∀ z, D a z = chord c s z * weight c p z)
    (hf : ∀ z, D a z = chord d t z * weight d q z) : c = d ∧ s = t ∧ p = q := by
  obtain ⟨u,v,hu⟩ := chord_exists c (factor_level hp he)
  obtain ⟨u',v',hv⟩ := chord_exists d (factor_level hq hf)
  obtain ⟨rfl,rfl⟩ := same_chord (chord_product_nonneg hd hp hq he hf) hu hv
  exact ⟨rfl,rfl,weight_unique hu he hf⟩

end Arnold2001_5
