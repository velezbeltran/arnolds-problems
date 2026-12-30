module
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Algebra.MvPolynomial.Rename
public import Mathlib.Data.Finsupp.Weight
public import Mathlib.Basic.Real.Basic

/-!
# Coefficient coordinates for polynomials of prescribed degree

The unknown polynomial has one real coefficient for each exponent tuple
of total degree at most d. Its evaluation and the evaluations of its
first derivatives are integer polynomials in these coefficients and the
coordinates of a point.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Encoding
open MvPolynomial

/-- The finite list of exponents needed for the coefficients. -/
abbrev Exponent (n d : ℕ) := {m : Fin n →₀ ℕ // m.degree ≤ d}

instance (n d : ℕ) : Fintype (Exponent n d) :=
  (Finsupp.finite_of_degree_le (σ := Fin n) d).fintype

variable {n d : ℕ}

/-- Read an array of real coefficients as an actual polynomial. -/
def polynomial (a : Exponent n d → ℝ) : MvPolynomial (Fin n) ℝ :=
  ∑ m, monomial m.val (a m)

theorem polynomial_coeff (a : Exponent n d → ℝ) (m : Exponent n d) :
    (polynomial a).coeff m.val = a m := by
  simp only [polynomial, coeff_sum, coeff_monomial, ← Subtype.ext_iff,
    Finset.sum_ite_eq, Finset.mem_univ, ite_true]

theorem polynomial_coeff_high (a : Exponent n d → ℝ) (m : Fin n →₀ ℕ)
    (h : d < m.degree) : (polynomial a).coeff m = 0 := by
  rw [polynomial, coeff_sum]
  apply Finset.sum_eq_zero
  intro t _
  rw [coeff_monomial]
  exact ite_eq_right (show m ≠ t.val by intro he; exact h.not_ge (he ▸ t.property))

theorem polynomial_degree_le (a : Exponent n d → ℝ) : (polynomial a).totalDegree ≤ d := by
  apply Finset.sup_le
  intro m hm
  change m.degree ≤ d
  exact le_of_not_gt fun h => (mem_support_iff.mp hm) (polynomial_coeff_high a m h)

theorem exists_array (p : MvPolynomial (Fin n) ℝ) (h : p.totalDegree ≤ d) :
    ∃ a : Exponent n d → ℝ, polynomial a = p := by
  refine ⟨fun e => p.coeff e.val, MvPolynomial.ext _ _ fun m => ?_⟩
  by_cases hmd : m.degree ≤ d
  · exact polynomial_coeff _ ⟨m, hmd⟩
  · rw [polynomial_coeff_high _ _ (lt_of_not_ge hmd), notMem_support_iff.mp]
    exact fun hm => hmd ((le_totalDegree hm).trans h)

theorem exact_degree (a : Exponent n d → ℝ) :
    (polynomial a).totalDegree = d ↔ d = 0 ∨ ∃ m : Exponent n d, m.val.degree = d ∧ a m ≠ 0 := by
  constructor
  · intro h
    by_cases hd : d = 0
    · exact Or.inl hd
    have hne : (polynomial a).support.Nonempty := by
      apply Finset.ne_empty_iff_nonempty.mp
      intro hem
      rw [totalDegree, hem, Finset.sup_empty] at h
      exact hd h.symm
    obtain ⟨m, hm, he⟩ := Finset.exists_mem_eq_sup (polynomial a).support hne Finsupp.degree
    change (polynomial a).totalDegree = m.degree at he
    have eq := he.symm.trans h
    refine Or.inr ⟨⟨m, eq.le⟩, eq, ?_⟩
    rw [← polynomial_coeff a ⟨m, eq.le⟩]
    exact mem_support_iff.mp hm
  · intro h
    refine le_antisymm (polynomial_degree_le _) ?_
    rcases h with hd | ⟨m, he, hne⟩
    · exact hd.le.trans (Nat.zero_le _)
    · have hm : m.val ∈ (polynomial a).support := by
        rw [mem_support_iff, polynomial_coeff]
        exact hne
      exact he.ge.trans (le_totalDegree hm)

variable {α : Type}
abbrev Expr (α : Type) := MvPolynomial α ℤ

def power (x : Fin n → Expr α) (m : Fin n →₀ ℕ) : Expr α :=
  m.prod fun j e => x j ^ e

def value (a : Exponent n d → Expr α) (x : Fin n → Expr α) : Expr α :=
  ∑ m, a m * power x m.val

def gradient (a : Exponent n d → Expr α) (x : Fin n → Expr α) (i : Fin n) : Expr α :=
  ∑ m, a m * (m.val i : Expr α) * power x (m.val - Finsupp.single i 1)

/-- Evaluate an array of integer polynomials at a single assignment. -/
def read {ι : Type} (r : α → ℝ) (v : ι → Expr α) (i : ι) : ℝ := aeval r (v i)

theorem value_eval (r : α → ℝ) (a : Exponent n d → Expr α) (x : Fin n → Expr α) :
    aeval r (value a x) = eval (read r x) (polynomial (read r a)) := by
  simp only [value, power, Finsupp.prod, polynomial, eval_monomial, read, map_sum,
    map_mul, map_prod, map_pow]

theorem gradient_eval (r : α → ℝ) (a : Exponent n d → Expr α) (x : Fin n → Expr α)
    (i : Fin n) :
    aeval r (gradient a x i) = eval (read r x) (pderiv i (polynomial (read r a))) := by
  simp only [gradient, power, Finsupp.prod, polynomial, eval_monomial, read, map_sum,
    pderiv_monomial, map_mul, map_prod, map_pow, map_natCast]

end Arnold1983_5.Encoding
