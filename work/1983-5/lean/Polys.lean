module
public import Panel
public import SymTrace
public import VariationSigns

/-! # Degrees, zero tests and sign queries after parameter substitution -/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Polynomial Arnold1983_4
open scoped Classical

abbrev Param (α : Type) := Polynomial (MvPolynomial α ℤ)
variable {α : Type}

abbrev atPoint (x : α → ℝ) := (MvPolynomial.aeval (R := ℤ) x).toRingHom

theorem sgn_vanish (x : ℝ) : sgn x = 0 ↔ x = 0 := by
  rcases lt_trichotomy x 0 with h|rfl|h
  · simp [sgn_neg h,h.ne]
  · simp
  · simp [sgn_pos h,h.ne']

theorem sgn_positive (x : ℝ) : 0 < sgn x ↔ 0 < x := by
  rcases lt_trichotomy x 0 with h|rfl|h
  · simp [sgn_neg h,h.not_gt]
  · simp
  · simp [sgn_pos h,h]

namespace Panel
variable (x : α → ℝ)

/-- Test for the zero polynomial after applying the parameter assignment. -/
def isZero (p : Param α) : Panel α Bool :=
  (seq fun i : Fin (p.natDegree+1) => sign (p.coeff i.val)).map fun s =>
    decide (∀ i, s i = 0)

theorem eval_isZero (p : Param α) :
    (isZero p).eval x = true ↔ p.map (atPoint x) = 0 := by
  simp only [isZero,eval_map,eval_seq,eval_sign,decide_eq_true_eq,sgn_vanish]
  constructor
  · intro h
    ext i
    rw [coeff_zero]
    by_cases hi : i < p.natDegree + 1
    · rw [coeff_map]
      exact h ⟨i,hi⟩
    · exact coeff_eq_zero_of_natDegree_lt (natDegree_map_le.trans_lt (by omega))
  · intro h i
    have he := congrArg (fun q : ℝ[X] => q.coeff i.val) h
    simp only [coeff_map, coeff_zero] at he
    exact he

def degree (p : Param α) : Panel α ℕ :=
  (seq fun i : Fin (p.natDegree+1) => sign (p.coeff i.val)).map fun s =>
    Finset.univ.sup fun i => if s i = 0 then 0 else i.val

theorem eval_degree (p : Param α) (hp : p.map (atPoint x) ≠ 0) :
    (degree p).eval x = (p.map (atPoint x)).natDegree := by
  let q := p.map (atPoint x)
  have he (i : ℕ) : sgn (MvPolynomial.aeval x (p.coeff i)) = 0 ↔ q.coeff i = 0 := by
    unfold q
    rw [sgn_vanish,coeff_map]
    rfl
  simp only [degree,eval_map,eval_seq,eval_sign,he]
  apply le_antisymm
  · apply Finset.sup_le
    intro i _
    split
    · exact Nat.zero_le _
    next h => exact le_of_not_gt fun hg => h (coeff_eq_zero_of_natDegree_lt hg)
  · let i : Fin (p.natDegree+1) := ⟨q.natDegree, Nat.lt_succ_of_le natDegree_map_le⟩
    refine le_trans ?_ (Finset.le_sup (Finset.mem_univ i))
    change q.natDegree ≤ if q.coeff q.natDegree = 0 then 0 else q.natDegree
    rw [coeff_natDegree, ite_eq_right (leadingCoeff_ne_zero.mpr hp)]

variable {n : ℕ}

def variations (M : Matrix (Fin n) (Fin n) (MvPolynomial α ℤ)) : Panel α ℕ :=
  (seq fun i : Fin (n+1) => sign (M.charpoly.coeff i.val)).map (variationFromSigns n)

theorem eval_variations (M : Matrix (Fin n) (Fin n) (MvPolynomial α ℤ)) :
    (variations M).eval x = (M.map (atPoint x)).charpoly.signVariations := by
  rw [Matrix.charpoly_map, ← variationFromSigns_eq n]
  · simp only [variations,eval_map,eval_seq,eval_sign,coeff_map]
    rfl
  · exact natDegree_map_le.trans (by rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin])

def signature (M : Matrix (Fin n) (Fin n) (MvPolynomial α ℤ)) : Panel α ℤ :=
  (pair (variations M) (variations (-M))).map fun v => (v.1 : ℤ) - v.2

theorem eval_signature (M : Matrix (Fin n) (Fin n) (MvPolynomial α ℤ)) :
    (signature M).eval x = Hermite.variations (M.map (atPoint x)) := by
  simp only [signature,eval_map,eval_pair,eval_variations,Hermite.variations,
    Matrix.map_neg (atPoint x) (map_neg _)]

def query (p w : Param α) : Panel α ℤ :=
  (degree p).bind fun k => signature (symMatrix k w.natDegree p w)

theorem eval_query (p w : Param α) (hp : p.map (atPoint x) ≠ 0) :
    (query p w).eval x =
      ∑ y ∈ (p.map (atPoint x)).roots.toFinset, sgn ((w.map (atPoint x)).eval y) := by
  rw [query,eval_bind,eval_signature,eval_degree _ _ hp]
  exact symMatrix_map_query _ _ _ hp rfl le_rfl

end Panel
end Arnold1983_5
