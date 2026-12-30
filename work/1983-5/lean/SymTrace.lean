module
public import UnivTrace
public import Mathlib.Algebra.MvPolynomial.CommRing

/-!
# A polynomial matrix for univariate sign queries

To make elimination work even if the degree drops on specialization, use
the coefficient at the selected degree n to scale the companion matrix.
For each entry take the same even total exponent 2(B+n) of this coefficient.
After specialization the new pairing has the old weight multiplied by a
positive constant, so every real-root contribution is unchanged.
-/

@[expose] public section
noncomputable section
open Polynomial Matrix Arnold1983_4
namespace Arnold1983_5

variable {R : Type*} [CommRing R]

/-- The formal companion multiplied by the selected leading coefficient. -/
def scaledCompanion (n : ℕ) (p : R[X]) : Matrix (Fin n) (Fin n) R :=
  Matrix.of fun i j =>
    if j.val + 1 = n then -(p.coeff i.val)
    else if i.val = j.val + 1 then p.coeff n else 0

/-- Clearing denominators before specialization. Here n is the degree of
the specialized p, and B is an upper bound on the degree of w. -/
def symMatrix (n B : ℕ) (p w : R[X]) : Matrix (Fin n) (Fin n) R :=
  Matrix.of fun i j => ∑ r ∈ Finset.range (B+1),
    (w.coeff r * (p.coeff n) ^ (2*(B+n) - (r+i.val+j.val))) *
      Matrix.trace ((scaledCompanion n p) ^ (r+i.val+j.val))

variable {n B : ℕ} (f : R →+* ℝ) (p w : R[X])
  (hp : p.map f ≠ 0) (hn : (p.map f).natDegree = n) (hw : w.natDegree ≤ B)

include hp hn in
private theorem coeff_ne : f (p.coeff n) ≠ 0 := by
  rw [← coeff_map, ← hn]
  exact leadingCoeff_ne_zero.mpr hp

include hp hn in
private theorem map_scaledCompanion :
    (scaledCompanion n p).map f = f (p.coeff n) • companion n (p.map f) := by
  have hc := coeff_ne f p hp hn
  ext i j
  rw [Matrix.map_apply, scaledCompanion, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul,
    companion_apply, coeff_map, coeff_map]
  split
  · rw [map_neg, mul_neg, mul_div_cancel₀ _ hc]
  · split <;> simp

private theorem map_trace (a : Matrix (Fin n) (Fin n) R) :
    f (Matrix.trace a) = Matrix.trace (a.map f) := by
  simp [Matrix.trace]

include hp hn hw in
private theorem map_symMatrix :
    (symMatrix n B p w).map f =
      queryMatrix n (p.map f) (C (f (p.coeff n) ^ (2*(B+n))) * w.map f) := by
  have he := (natDegree_C_mul_le (f (p.coeff n) ^ (2*(B+n))) (w.map f)).trans
    (natDegree_map_le.trans hw)
  ext i j
  rw [Matrix.map_apply, symMatrix, Matrix.of_apply, map_sum, queryMatrix_apply _ _ he,
    Finset.sum_mul, Finset.sum_mul, Matrix.trace_sum]
  apply Finset.sum_congr rfl
  intro r hr
  rw [map_mul, map_mul, map_pow, map_trace, Matrix.map_pow, map_scaledCompanion f p hp hn,
    smul_pow, Matrix.trace_smul, smul_eq_mul, coeff_C_mul, coeff_map, Matrix.smul_mul,
    Matrix.smul_mul, ← pow_add, ← pow_add, Matrix.trace_smul, smul_eq_mul]
  have he' : r + i.val + j.val ≤ 2 * (B + n) := by
    have := Finset.mem_range.mp hr
    omega
  rw [← mul_assoc, mul_assoc (f (w.coeff r)), ← pow_add, Nat.sub_add_cancel he', mul_comm (f _)]

include hp hn hw in
theorem symMatrix_map_query :
    Hermite.variations ((symMatrix n B p w).map f) =
      ∑ x ∈ (p.map f).roots.toFinset, sgn ((w.map f).eval x) := by
  rw [map_symMatrix f p w hp hn hw, queryMatrix_eq _ _ hp hn]
  have hpos : 0 < f (p.coeff n) ^ (2*(B+n)) :=
    (even_two_mul (B+n)).pow_pos (coeff_ne f p hp hn)
  exact Finset.sum_congr rfl fun x _ => by rw [eval_mul, eval_C, sgn_mul, sgn_pos hpos, one_mul]

/-- Specialization of the polynomial matrix at a tuple of real parameters. -/
theorem symMatrix_query {α : Type*} {n B : ℕ} (x : α → ℝ)
    (p w : Polynomial (MvPolynomial α ℤ))
    (hp : p.map (MvPolynomial.aeval x).toRingHom ≠ 0)
    (hn : (p.map (MvPolynomial.aeval x).toRingHom).natDegree = n)
    (hw : w.natDegree ≤ B) :
    Hermite.variations ((symMatrix n B p w).map (MvPolynomial.aeval x)) =
      ∑ y ∈ (p.map (MvPolynomial.aeval x).toRingHom).roots.toFinset,
        sgn ((w.map (MvPolynomial.aeval x).toRingHom).eval y) :=
  symMatrix_map_query _ p w hp hn hw


end Arnold1983_5
