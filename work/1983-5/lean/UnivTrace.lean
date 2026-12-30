module
public import HermiteMatrix
public import Mathlib.RingTheory.AdjoinRoot

/-!
# A coefficient formula for signs at the real roots of one polynomial

For nonzero p, the sum of the signs of w at the distinct real roots of p
is a difference of two characteristic polynomial sign variations. Every
matrix entry uses just the coefficients and field operations. Repeated
roots and nonzero constant p are allowed.
-/

@[expose] public section
noncomputable section
open Polynomial Matrix Arnold1983_4
open scoped Classical
namespace Arnold1983_5

/-- Multiplication by X on the ascending powers basis of ℝ[X]/(p). -/
def companion (n : ℕ) (p : ℝ[X]) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j =>
    if j.val + 1 = n then -(p.coeff i.val / p.coeff n)
    else if i.val = j.val + 1 then 1 else 0

@[simp] theorem companion_apply {n : ℕ} (p : ℝ[X]) (i j : Fin n) :
    companion n p i j = if j.val + 1 = n then -(p.coeff i.val / p.coeff n)
      else if i.val = j.val + 1 then 1 else 0 := rfl

/-- Matrix of the w-weighted trace pairing, with entries expressed using the companion. -/
def queryMatrix (n : ℕ) (p w : ℝ[X]) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => Matrix.trace
    (aeval (companion n p) w * (companion n p) ^ i.val * (companion n p) ^ j.val)

theorem queryMatrix_apply {n B : ℕ} (p w : ℝ[X]) (hw : w.natDegree ≤ B) (i j : Fin n) :
    queryMatrix n p w i j = Matrix.trace
      ((∑ r ∈ Finset.range (B+1), w.coeff r • (companion n p) ^ r)
        * (companion n p) ^ i.val * (companion n p) ^ j.val) := by
  rw [queryMatrix, Matrix.of_apply, aeval_eq_sum_range' (Nat.lt_succ_of_le hw)]

variable {p : ℝ[X]} (hp : p ≠ 0)

private theorem basis_pow (i : Fin p.natDegree) :
    AdjoinRoot.powerBasisAux hp i = AdjoinRoot.root p ^ i.val :=
  (AdjoinRoot.powerBasis hp).basis_eq_pow i

private theorem top_coord (i : Fin p.natDegree) :
    (AdjoinRoot.powerBasisAux hp).coord i (AdjoinRoot.root p ^ p.natDegree) =
      -(p.coeff i.val / p.coeff p.natDegree) := by
  let r := AdjoinRoot.root p
  let b := AdjoinRoot.powerBasisAux hp
  have heval : aeval r p = 0 := by rw [AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]
  rw [aeval_eq_sum_range, Finset.sum_range_succ,
    ← Fin.sum_univ_eq_sum_range (fun j => p.coeff j • r^j)] at heval
  have he := congrArg (b.coord i) heval
  have hc (j : Fin p.natDegree) : b.coord i (r ^ j.val) = if j = i then 1 else 0 := by
    rw [← basis_pow hp j]
    exact b.repr_self_apply j i
  simp only [map_add, map_sum, map_smul, hc, smul_eq_mul, map_zero,
    mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true] at he
  have hl : p.coeff p.natDegree ≠ 0 := leadingCoeff_ne_zero.mpr hp
  rw [← neg_div, eq_div_iff hl, mul_comm]
  exact eq_neg_of_add_eq_zero_right he

private theorem companion_repr :
    Algebra.leftMulMatrix (AdjoinRoot.powerBasisAux hp) (AdjoinRoot.root p) =
      companion p.natDegree p := by
  ext i j
  rw [Algebra.leftMulMatrix_eq_repr_mul, basis_pow, ← pow_succ', companion_apply]
  split
  next hj =>
    rw [hj]
    exact top_coord hp i
  next hj =>
    let k : Fin p.natDegree := ⟨j.val+1, by omega⟩
    rw [← basis_pow hp k, Module.Basis.repr_self_apply]
    simp [k, Fin.ext_iff, eq_comm]

private theorem companion_trace (w : ℝ[X]) :
    queryMatrix p.natDegree p w =
      Hermite.traceMatrix (AdjoinRoot.powerBasisAux hp) (aeval (AdjoinRoot.root p) w) := by
  ext i j
  rw [queryMatrix, Hermite.traceMatrix, Matrix.of_apply, Matrix.of_apply,
    Algebra.trace_eq_matrix_trace (AdjoinRoot.powerBasisAux hp),
    basis_pow, basis_pow, map_mul, map_mul, map_pow, map_pow, ← aeval_algHom_apply,
    companion_repr]

/-- The two sign-variation counts give the Tarski query. The roots are counted
once each, including if p has a nontrivial multiple factor. -/
theorem queryMatrix_eq {n : ℕ} (p w : ℝ[X]) (hp : p ≠ 0) (hn : p.natDegree = n) :
    Hermite.variations (queryMatrix n p w) =
      ∑ x ∈ p.roots.toFinset, sgn (w.eval x) := by
  subst n
  let : FiniteDimensional ℝ (AdjoinRoot p) := (AdjoinRoot.powerBasis hp).finite
  rw [companion_trace hp, Hermite.variations_sum]
  let e := AdjoinRoot.equiv ℝ ℝ p hp
  have hroots : p.aroots ℝ = p.roots := by simp [aroots_def]
  apply Finset.sum_bij (fun χ _ => (e χ).val)
  · intro χ _
    rw [Multiset.mem_toFinset, ← hroots]
    exact (e χ).property
  · intro χ _ ψ _ heq
    exact e.injective (Subtype.ext heq)
  · intro x hx
    rw [Multiset.mem_toFinset, ← hroots] at hx
    obtain ⟨χ, hχ⟩ := e.surjective ⟨x, hx⟩
    exact ⟨χ, Finset.mem_univ _, congrArg Subtype.val hχ⟩
  · intro χ _
    rw [← aeval_algHom_apply]
    change sgn (aeval (χ (AdjoinRoot.root p)) w) =
      sgn (w.eval (χ (AdjoinRoot.root p)))
    rfl


end Arnold1983_5
