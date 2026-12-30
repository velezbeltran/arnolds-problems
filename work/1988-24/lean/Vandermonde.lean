module

public import SpectrumBasic
public import Mathlib.LinearAlgebra.Vandermonde

/-! The ordered product defining the discriminant equals a polynomial
in the power sums, including at spectra with repeated entries. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix

/-- The power-sum matrix is the Gram matrix of the Vandermonde columns.
Pairing opposite orders of each spectral gap gives one square. -/
theorem gram_disc {n : ℕ} (l : Fin n → ℝ) :
    Matrix.det (Matrix.of fun i j : Fin n => ∑ a, (l a)^(i.val+j.val)) = disc l := by
  have hgram : (Matrix.of fun i j : Fin n => ∑ a, (l a)^(i.val+j.val)) =
      (vandermonde l)ᵀ * vandermonde l :=
    Matrix.ext fun i j => (vandermonde_transpose_mul_vandermonde l i j).symm
  let upper (i j : Fin n) := if i < j then |l j - l i| else 1
  have hdet : |(vandermonde l).det| = ∏ i, ∏ j, upper i j := by
    rw [det_vandermonde, Finset.abs_prod]
    refine Finset.prod_congr rfl ?_
    intro i _
    have hi : Finset.Ioi i = Finset.univ.filter (fun j => i < j) := by ext; simp
    rw [hi, Finset.abs_prod, Finset.prod_filter]
  have hpair (i j : Fin n) :
      (if i = j then 1 else |l i - l j|) = upper i j * upper j i := by
    rcases lt_trichotomy i j with h|rfl|h
    · simp [upper,h,h.ne,h.not_gt,abs_sub_comm (l i) (l j)]
    · simp [upper]
    · simp [upper,h,h.ne',h.not_gt]
  rw [hgram, det_mul, det_transpose, ← sq, ← sq_abs, hdet, sq]
  unfold disc
  simp only [hpair, Finset.prod_mul_distrib]
  exact congrArg (fun z => (∏ i, ∏ j, upper i j) * z) Finset.prod_comm

end Arnold1988_24
