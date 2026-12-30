module
public import Encode
public import EncodeExample
public import Mathlib.Algebra.QuadraticAlgebra.Defs
public import Mathlib.LinearAlgebra.Complex.Module

/-!
# Encoding the requirement that every complex critical point be real

An optional stronger reading explicitly rules out any affine root of the
complexified gradient with a nonreal coordinate. A complex point is encoded
as two real tuples. Splitting complex arithmetic into real and imaginary
parts still produces only integer polynomials for the atomic tests.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Filter Topology
variable {n d k : ℕ}

/-- All affine critical points over ℂ lie in ℝⁿ. -/
def noNonreal (f : MvPolynomial (Fin n) ℝ) : Prop :=
  ∀ x : Fin n → ℂ, (∀ i, aeval x (pderiv i f) = 0) → ∀ i, (x i).im = 0

def feasibleComplex (n d k : ℕ) : Prop :=
  ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧ allReal d f ∧ noNonreal f ∧
    ∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧
      ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → eval y f < eval (x i) f

theorem feasibleComplex_feasible (h : feasibleComplex n d k) : feasible n d k true := by
  obtain ⟨f, hd, hreal, _, hx⟩ := h
  exact ⟨f, hd, fun _ => hreal, hx⟩

namespace Encoding
variable {α : Type}

/-- Pairs of integer polynomials, with the second coordinate multiplied by `i`. -/
abbrev Pair (α : Type) := QuadraticAlgebra (Expr α) (-1) 0

def readPair (r : α → ℝ) : Pair α →+* ℂ where
  toFun z := ⟨aeval r z.re, aeval r z.im⟩
  map_zero' := by apply Complex.ext <;> simp
  map_one' := by apply Complex.ext <;> simp [QuadraticAlgebra.re_one, QuadraticAlgebra.im_one]
  map_add' x y := by apply Complex.ext <;> simp
  map_mul' x y := by apply Complex.ext <;> simp [sub_eq_add_neg]

theorem readPair_real (r : α → ℝ) (p : Expr α) :
    readPair r (algebraMap (Expr α) (Pair α) p) = algebraMap ℝ ℂ (aeval r p) := by
  apply Complex.ext <;> simp [readPair, Complex.coe_algebraMap]

theorem readPair_zero (r : α → ℝ) (z : Pair α) :
    readPair r z = 0 ↔ aeval r z.re = 0 ∧ aeval r z.im = 0 := by
  rw [Complex.ext_iff]
  rfl

def vector (x y : Fin n → ℝ) (i : Fin n) : ℂ := ⟨x i, y i⟩

def pairGradient (a : Exponent n d → Expr α) (x y : Fin n → Expr α) (i : Fin n) :
    Pair α :=
  ∑ m, algebraMap (Expr α) (Pair α) (a m * (m.val i : Expr α)) *
    (m.val - Finsupp.single i 1).prod fun j e => (⟨x j, y j⟩ : Pair α)^e

theorem pairGradient_eval (a : Exponent n d → Expr α) (x y : Fin n → Expr α)
    (i : Fin n) (r : α → ℝ) :
    readPair r (pairGradient a x y i) =
      aeval (vector (read r x) (read r y)) (pderiv i (polynomial (read r a))) := by
  simp only [pairGradient, polynomial, read, Finsupp.prod, map_sum, pderiv_monomial,
    aeval_monomial, map_mul, readPair_real, map_prod, map_pow, map_natCast]
  rfl

def complexStationary (a : Exponent n d → Expr α) (x y : Fin n → Expr α) : Sentence α :=
  .all fun i => .and (.zero (pairGradient a x y i).re) (.zero (pairGradient a x y i).im)

theorem complexStationary_iff (a : Exponent n d → Expr α) (x y : Fin n → Expr α)
    (r : α → ℝ) :
    (complexStationary a x y).eval r ↔
      ∀ i, aeval (vector (read r x) (read r y)) (pderiv i (polynomial (read r a))) = 0 := by
  simp only [complexStationary, Sentence.eval, ← readPair_zero, pairGradient_eval]

def onlyReal (a : Exponent n d → Expr α) : Sentence α :=
  each (β := Fin n) (each (β := Fin n)
    (implies (complexStationary (lift (lift a)) (lift vars) vars)
      (.all fun i => .zero (vars (α := (α ⊕ Fin n)) (β := Fin n) i))))

theorem onlyReal_iff (a : Exponent n d → Expr α) (r : α → ℝ) :
    (onlyReal a).eval r ↔ noNonreal (polynomial (read r a)) := by
  simp only [onlyReal, each_iff, implies_iff, complexStationary_iff, read_lift, read_vars,
    Sentence.eval, vars, aeval_X, Sum.elim_inr]
  constructor
  · intro h z hz i
    exact h (fun j => (z j).re) (fun j => (z j).im) hz i
  · intro h x y hy i
    exact h (vector x y) hy i

end Encoding

open Encoding

def encodeComplex (n d k : ℕ) : Sentence Empty :=
  .ex (β := Exponent n d)
    (.and (exactDeg vars)
      (.and (realCritical vars) (.and (onlyReal vars) (maxima k vars))))

theorem encodeComplex_iff (n d k : ℕ) :
    (encodeComplex n d k).eval Empty.elim ↔ feasibleComplex n d k := by
  simp only [encodeComplex, Sentence.eval, exactDeg_iff, realCritical_iff, onlyReal_iff,
    maxima_iff, read_vars]
  constructor
  · rintro ⟨a, hd, hreal, hc, hmax⟩
    exact ⟨polynomial a, hd, hreal, hc, hmax⟩
  · rintro ⟨f, hd, hreal, hc, hmax⟩
    obtain ⟨a, rfl⟩ := exists_array f hd.le
    exact ⟨a, hd, hreal, hc, hmax⟩

namespace Grid

theorem gradient_complex (e : ℕ) (x : Fin n → ℂ) (i : Fin n) :
    aeval x (pderiv i (examplePoly n e)) = Polynomial.aeval (x i) (factor e) := by
  rw [first_derivative, map_sum, Polynomial.aeval_eq_sum_range, degree]
  apply Finset.sum_congr rfl
  intro j _
  rw [aeval_monomial, Finsupp.prod_single_index (by simp), Algebra.smul_def]

theorem no_nonreal (n e : ℕ) : noNonreal (examplePoly n e) := by
  intro x hx i
  have h := hx i
  rw [gradient_complex, factor, map_prod, Finset.prod_eq_zero_iff] at h
  obtain ⟨j, _, hj⟩ := h
  rw [map_sub, Polynomial.aeval_X, Polynomial.aeval_C, sub_eq_zero, Complex.coe_algebraMap] at hj
  rw [hj, Complex.ofReal_im]

end Grid

theorem feasibleComplex_zero (hn : 0 < n) (hd : 0 < d) : feasibleComplex n d 0 := by
  obtain ⟨e, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
  exact ⟨Grid.examplePoly n e, Grid.exact_degree hn e, Grid.full_grid n e, Grid.no_nonreal n e,
    Fin.elim0, fun i => Fin.elim0 i, fun i => Fin.elim0 i⟩

end Arnold1983_5
