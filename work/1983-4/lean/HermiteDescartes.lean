module
public import Mathlib.Algebra.Polynomial.RuleOfSigns
public import Mathlib.Algebra.Polynomial.Splits
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section
open Polynomial
namespace Arnold1983_4.Hermite

/-!
# Exact Descartes rule for a split polynomial

Apply the upper bounds for positive and negative roots together. Erasing
leading terms gives a matching upper bound on the sum of both variations,
with the multiplicity at zero accounted for separately.
-/

theorem eraseLead_flip (p : ℝ[X]) :
    (p.comp (-X)).eraseLead = p.eraseLead.comp (-X) := by
  have h := congrArg (fun q : ℝ[X] => q.comp (-X)) p.eraseLead_add_C_mul_X_pow
  simp only [add_comp, mul_comp, C_comp, pow_comp, X_comp] at h
  apply add_right_cancel (b := C (p.comp (-X)).leadingCoeff * X ^ (p.comp (-X)).natDegree)
  rw [eraseLead_add_C_mul_X_pow, comp_neg_X_leadingCoeff_eq, natDegree_comp_neg_X, ← h]
  rw [map_mul, map_pow, map_neg, map_one, neg_pow (X : ℝ[X])]
  ring

private theorem variation_step {a b : ℝ} (ha : a ≠ 0) (n : ℕ) :
    (if SignType.sign a = -SignType.sign b then 1 else 0) +
    (if SignType.sign ((-1) ^ (n + 1) * a) = -SignType.sign ((-1) ^ n * b) then 1 else 0) ≤
      (1 : ℕ) := by
  have h := (show SignType.sign a ≠ 0 by simp [ha])
  rw [pow_succ]
  rcases neg_one_pow_eq_or ℝ n with hn | hn <;>
    simp only [hn, one_mul, neg_mul, neg_neg, Left.sign_neg] <;>
    revert h <;> cases SignType.sign a <;> cases SignType.sign b <;> decide


/-- Each nonzero coefficient contributes at most the gap to the next degree.
At adjacent degrees the signs can switch in at most one of p and p(-X). -/
theorem variation_bound (p : ℝ[X]) (m : ℕ) (hp : p ≠ 0) (hm : X ^ m ∣ p) :
    p.signVariations + (p.comp (-X)).signVariations + m ≤ p.natDegree := by
  have hflip : p.comp (-X) ≠ 0 := comp_neg_X_eq_zero_iff.not.mpr hp
  by_cases he : p.eraseLead = 0
  · have hm' : m ≤ p.natDegree := by
      by_contra! h
      exact (leadingCoeff_ne_zero.mpr hp) ((X_pow_dvd_iff.mp hm) _ h)
    rw [signVariations_eq_eraseLead_add_ite hp,
      signVariations_eq_eraseLead_add_ite hflip, eraseLead_flip, he]
    simpa [hp, hflip] using hm'
  · have hd := p.eraseLead_natDegree_lt_or_eraseLead_eq_zero.resolve_right he
    have hm' : X ^ m ∣ p.eraseLead := by
      apply X_pow_dvd_iff.mpr
      intro i hi
      simp only [eraseLead_coeff, X_pow_dvd_iff.mp hm _ hi, ite_self]
    have ih := variation_bound p.eraseLead m he hm'
    by_cases hgap : p.natDegree = p.eraseLead.natDegree + 1
    · have hs := variation_step (b := p.eraseLead.leadingCoeff) (leadingCoeff_ne_zero.mpr hp)
        p.eraseLead.natDegree
      rw [signVariations_eq_eraseLead_add_ite hp,
        signVariations_eq_eraseLead_add_ite hflip, eraseLead_flip,
        comp_neg_X_leadingCoeff_eq, comp_neg_X_leadingCoeff_eq, hgap]
      omega
    · have h1 := p.signVariations_le_eraseLead_succ
      have h2 := (p.comp (-X)).signVariations_le_eraseLead_succ
      rw [eraseLead_flip] at h2
      omega
termination_by p.natDegree


private theorem count_signs (s : Multiset ℝ) :
    s.countP (0 < ·) + (s.map fun x => -x).countP (0 < ·) + s.count 0 = s.card := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rcases lt_trichotomy a 0 with ha | rfl | ha
    · simp [ha, ha.not_gt, ha.ne'] at *
      omega
    · simp at *
      omega
    · simp [ha, ha.not_gt, ha.ne] at *
      omega

/-- Descartes' bound is attained, counting multiplicities, for every split polynomial. -/
theorem variations_eq_count_pos (p : ℝ[X]) (hs : p.Splits) :
    p.signVariations = p.roots.countP (0 < ·) := by
  by_cases hp : p = 0
  · simp [hp]
  have hd := variation_bound p (p.rootMultiplicity 0) hp (by
    simpa using pow_rootMultiplicity_dvd p 0)
  rw [hs.natDegree_eq_card_roots, ← count_roots] at hd
  have h1 := p.roots_countP_pos_le_signVariations
  have h2 := (p.comp (-X)).roots_countP_pos_le_signVariations
  rw [roots_comp_neg_X] at h2
  have h3 := count_signs p.roots
  omega

end Arnold1983_4.Hermite
