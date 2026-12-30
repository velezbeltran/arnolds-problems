module

public import Model

/-!
# Positivity by compactification

The scale t = e / (e + R p) always lies in the unit interval for e > 0 on
the closed region. At e = 0 we retain the relation t * (e + R p) = e rather
than trying to extend the quotient to the boundary. This permits every
limiting t at the boundary and forces t = 0 in the interior.
-/

@[expose] public section

namespace Arnold1997_6
open Filter Set Topology

/-- Positivity of the factor remaining after extracting R from the
determinant, uniformly up to and including the oval. -/
theorem eventually_positive (hc : IsCompact closedRegion)
    {b : Plane × ℝ → ℝ} {W : Plane → ℝ} {w : ℝ → ℝ}
    (hb : Continuous b) (hW : Continuous W) (hw : Continuous w)
    (hWn : ∀ p ∈ closedRegion, 0 ≤ W p)
    (hwp : ∀ t ∈ Icc (0 : ℝ) 1, 0 < w t)
    (hw0 : w 0 = 1)
    (hb0 : ∀ t ∈ Icc (0 : ℝ) 1, 0 < b (0, t))
    (hWo : ∀ p : Plane, R p = 0 → p ≠ 0 → 0 < W p)
    (hi : ∀ p : Plane, 0 < R p → 0 < R p * b (p, 0) + W p) :
    ∀ᶠ e in 𝓝[>] (0 : ℝ), ∀ p ∈ closedRegion,
      0 < b (p, scale e p) + W p * w (scale e p) / (e + R p) := by
  have hR : Continuous R := by unfold R v; fun_prop
  -- A point is good if it is off the constraint, or either of two
  -- strict inequalities witnesses positivity on the constraint.
  let good : Set (ℝ × (Plane × ℝ)) :=
    {z | z.2.2 * (z.1 + R z.2.1) ≠ z.1 ∨ 0 < b z.2 ∨
      0 < (z.1 + R z.2.1) * b z.2 + W z.2.1 * w z.2.2}
  have hop : IsOpen good := by
    unfold good
    rw [ofPred_or, ofPred_or]
    exact (isOpen_ne_fun (by fun_prop) continuous_fst).union
      ((isOpen_lt continuous_const (by fun_prop)).union
        (isOpen_lt continuous_const (by fun_prop)))
  have hsub : ({0} : Set ℝ) ×ˢ (closedRegion ×ˢ Icc (0 : ℝ) 1) ⊆ good := by
    rintro ⟨e, p, t⟩ ⟨(rfl : e = 0), hp, ht⟩
    change 0 ≤ R p at hp
    simp only [good, mem_ofPred_eq, zero_add]
    by_cases h0 : p = 0
    · subst p
      exact .inr (.inl (hb0 t ht))
    rcases hp.eq_or_lt with hr | hr
    · right; right
      rw [← hr, zero_mul, zero_add]
      exact mul_pos (hWo p hr.symm h0) (hwp t ht)
    · by_cases h : t * R p = 0
      · have : t = 0 := (mul_eq_zero.mp h).resolve_right hr.ne'
        subst t
        exact .inr (.inr (by rw [hw0, mul_one]; exact hi p hr))
      exact .inl h
  obtain ⟨U, V, hU, _, h0, hV, hgood⟩ :=
    generalized_tube_lemma isCompact_singleton (hc.prod isCompact_Icc) hop hsub
  filter_upwards [mem_nhdsWithin_of_mem_nhds (hU.mem_nhds (h0 (mem_singleton 0))),
    self_mem_nhdsWithin] with e he he' p hp
  change 0 < e at he'
  have hr : 0 ≤ R p := hp
  have hs := add_pos_of_pos_of_nonneg he' hr
  have ht : scale e p ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg he'.le hs.le, (div_le_one hs).mpr (le_add_of_nonneg_right hr)⟩
  have hrel : scale e p * (e + R p) = e := div_mul_cancel₀ _ hs.ne'
  have hg : (e, p, scale e p) ∈ good := hgood ⟨he, hV ⟨hp, ht⟩⟩
  rcases hg.resolve_left (not_not.mpr hrel) with h | h
  · exact add_pos_of_pos_of_nonneg h
      (div_nonneg (mul_nonneg (hWn p hp) (hwp _ ht).le) hs.le)
  · apply (mul_pos_iff_of_pos_left hs).mp
    rw [mul_add, mul_div_cancel₀ _ hs.ne']
    exact h

end Arnold1997_6
