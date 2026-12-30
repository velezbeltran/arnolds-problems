module
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Intervals

/-!
# Dimension count for the planar moment conditions

Group the monomials by total degree n < m and exponent a ≤ n of the
first coordinate. Each degree contributes n+1 rows to the moment matrix.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane

private abbrev Rows (m : ℕ) := Σ n : Fin m, Fin (n.val + 1)

private theorem card_rows (m : ℕ) : Fintype.card (Rows m) = m*(m+1)/2 := by
  unfold Rows
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin]
  rw [Fin.sum_univ_eq_sum_range (fun i => i + 1)]
  have h := Finset.sum_range_id (m+1)
  rw [Finset.sum_range_succ', add_zero, Nat.add_sub_cancel, Nat.mul_comm] at h
  exact h

theorem moment_bound {k m l : ℕ} (x : Fin k → Fin 2 → ℝ) (A : Fin l → Fin k → ℝ)
    (h : ∀ z : Fin k → ℝ,
      (∀ a b : ℕ, a+b < m → ∑ i, z i * (x i 0 ^ a * x i 1 ^ b) = 0) →
      (∀ j, ∑ i, z i * A j i = 0) → z = 0) :
    k ≤ m*(m+1)/2 + l := by
  let M : Matrix (Rows m ⊕ Fin l) (Fin k) ℝ := Matrix.of (Sum.elim
    (fun r i => x i 0 ^ r.2.val * x i 1 ^ (r.1.val-r.2.val)) A)
  have hi : Function.Injective M.mulVecLin := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro z hz
    have hr (r) : ∑ i, z i * M r i = 0 := by
      have he := congrFun hz r
      rw [Matrix.mulVecLin_apply, Matrix.mulVec_apply, dotProduct_comm] at he
      exact he
    apply h
    · intro a b hab
      let r : Rows m := ⟨⟨a+b,hab⟩, ⟨a, by simp⟩⟩
      simpa only [M, Matrix.of_apply, Sum.elim_inl, r, Nat.add_sub_cancel_left] using
        hr (.inl r)
    · exact fun j => hr (.inr j)
  simpa only [Module.finrank_pi, Fintype.card_sum, Fintype.card_fin, card_rows] using
    LinearMap.finrank_le_finrank_of_injective hi

end Arnold1983_5.Plane
