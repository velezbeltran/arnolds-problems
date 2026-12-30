module
public import VariationSigns
public import HermiteMatrix
public import Mathlib.Analysis.Polynomial.Order

/-!
# Two large positive parameters, removed by leading coefficients

For a sufficiently large budget b and then a sufficiently large penalty t,
all matrix signatures can be computed in ℤ[b][t] by retaining the leading
coefficient in t, then the leading coefficient in b, for each entry of
the characteristic coefficient list.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Direct
open Polynomial Filter Arnold1983_4

abbrev Coef := Polynomial (Polynomial ℤ)
def large : Filter (ℝ × ℝ) := (atTop : Filter ℝ).curry atTop

def inner (r : ℝ) : Polynomial ℤ →+* ℝ :=
  (evalRingHom r).comp (mapRingHom (Int.castRingHom ℝ))

def specialize (r t : ℝ) : Coef →+* ℝ :=
  (evalRingHom t).comp (mapRingHom (inner r))

def coeffSign (p : Coef) : ℤ :=
  let z := p.leadingCoeff.leadingCoeff
  if 0 < z then 1 else if z < 0 then -1 else 0

private theorem leading_sign (p : ℝ[X]) :
    ∀ᶠ t : ℝ in atTop, sgn (p.eval t) = sgn p.leadingCoeff := by
  by_cases hp : p = 0
  · simp [hp]
  obtain ⟨m,hm⟩ := p.roots.toFinset.finite_toSet.bddAbove
  filter_upwards [eventually_gt_atTop m] with t ht
  have hr (y : ℝ) (hy : p.IsRoot y) : y < t :=
    lt_of_le_of_lt (hm (Multiset.mem_toFinset.mpr ((mem_roots hp).mpr hy))) ht
  rcases (leadingCoeff_ne_zero.mpr hp).lt_or_gt with h|h
  · rw [sgn_neg h,sgn_neg (eval_lt_zero_of_roots_lt_of_leadingCoeff_nonpos hr h.le)]
  · rw [sgn_pos h,sgn_pos (zero_lt_eval_of_roots_lt_of_leadingCoeff_nonneg hr h.le)]

theorem eventual_coeff (p : Coef) :
    ∀ᶠ z in large, sgn (specialize z.1 z.2 p) = coeffSign p := by
  by_cases hp : p = 0
  · simp [hp, coeffSign]
  rw [large, eventually_curry_iff]
  let a := p.leadingCoeff
  have ha : a.leadingCoeff ≠ 0 :=
    leadingCoeff_ne_zero.mpr (leadingCoeff_ne_zero.mpr hp)
  have he : ∀ᶠ r : ℝ in atTop, sgn (inner r a) = sgn (a.leadingCoeff : ℝ) := by
    have hi : Function.Injective (Int.castRingHom ℝ) := Int.cast_injective
    have h := leading_sign (a.map (Int.castRingHom ℝ))
    rw [leadingCoeff_map_of_injective hi] at h
    exact h
  filter_upwards [he] with r hr
  have hn : inner r a ≠ 0 := by
    intro h
    rw [h,sgn_zero] at hr
    have hn' : (a.leadingCoeff : ℝ) ≠ 0 := Int.cast_ne_zero.mpr ha
    rcases sgn_unit hn' with h'|h' <;> omega
  filter_upwards [leading_sign (p.map (inner r))] with t ht
  change sgn ((p.map (inner r)).eval t) = _
  rw [ht, leadingCoeff_map_of_leadingCoeff_ne_zero (inner r) hn, hr]
  simp [sgn, coeffSign, a]

variable {ι : Type} [Fintype ι] [DecidableEq ι]

def changes (M : Matrix ι ι Coef) : ℕ :=
  variationFromSigns (Fintype.card ι) fun j => coeffSign (M.charpoly.coeff j.val)

def signature (M : Matrix ι ι Coef) : ℤ :=
  (changes M : ℤ) - changes (-M)

theorem eventual_changes (M : Matrix ι ι Coef) :
    ∀ᶠ z in large, (M.map (specialize z.1 z.2)).charpoly.signVariations = changes M := by
  have hc : ∀ᶠ z in large, ∀ j : Fin (Fintype.card ι + 1),
      sgn (specialize z.1 z.2 (M.charpoly.coeff j.val)) =
      coeffSign (M.charpoly.coeff j.val) := eventually_all.mpr fun _ => eventual_coeff _
  filter_upwards [hc] with z hz
  rw [← variationFromSigns_eq (Fintype.card ι) _ (Matrix.charpoly_natDegree_eq_dim _).le,
    Matrix.charpoly_map,changes]
  simp only [coeff_map,hz]

theorem eventual_signature (M : Matrix ι ι Coef) :
    ∀ᶠ z in large, Hermite.variations (M.map (specialize z.1 z.2)) = signature M := by
  filter_upwards [eventual_changes M, eventual_changes (-M)] with z hp hn
  rw [Matrix.map_neg (specialize z.1 z.2) (map_neg _)] at hn
  rw [Hermite.variations, hp, hn, signature]

end Arnold1983_5.Direct
