module

public import Series
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Rank obstruction in degree two

The linear coefficients in a polynomial give a linear map. When all terms
have degree one this map is the original function. A positive definite
restriction of a quadratic sum of squares therefore forces at least as
many squares as there are dimensions in the restriction.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

open Polynomial

variable {V W : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]
    [AddCommGroup W] [Module ℝ W] {f : V → ℝ}

private theorem linear_coefficient (hf : IsPoly f) :
    ∃ L : V →ₗ[ℝ] ℝ, ∀ x, ∃ P : Polynomial ℝ,
      (∀ t : ℝ, P.eval t = f (t • x)) ∧ P.coeff 1 = L x := by
  induction hf with
  | const a =>
    exact ⟨0, fun x => ⟨C a, by simp, by simp⟩⟩
  | linear L =>
    refine ⟨L.toLinearMap, fun x => ⟨C (L x) * X, ?_, ?_⟩⟩
    · intro t
      simp only [eval_mul, eval_C, eval_X, map_smul, smul_eq_mul, mul_comm t]
    · rw [coeff_C_mul_X, ite_eq_left rfl]
      rfl
  | add _ _ ih ig =>
    obtain ⟨L,hL⟩ := ih
    obtain ⟨M,hM⟩ := ig
    refine ⟨L + M, fun x => ?_⟩
    obtain ⟨P,hP,hp⟩ := hL x
    obtain ⟨Q,hQ,hq⟩ := hM x
    exact ⟨P + Q, by simp [hP,hQ], by rw [coeff_add,hp,hq]; rfl⟩
  | @mul f g _ _ ih ig =>
    obtain ⟨L,hL⟩ := ih
    obtain ⟨M,hM⟩ := ig
    refine ⟨f 0 • M + g 0 • L, fun x => ?_⟩
    obtain ⟨P,hP,hp⟩ := hL x
    obtain ⟨Q,hQ,hq⟩ := hM x
    refine ⟨P * Q, by simp [hP,hQ], ?_⟩
    rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => P.coeff i * Q.coeff j)]
    simp [Finset.sum_range_succ, coeff_zero_eq_eval_zero, hP, hQ, hp, hq, mul_comm]

theorem IsForm.linear_map (hf : IsForm 1 f) : ∃ L : V →ₗ[ℝ] ℝ, ∀ x, L x = f x := by
  obtain ⟨L, hL⟩ := linear_coefficient hf.1
  refine ⟨L, fun x => ?_⟩
  obtain ⟨P,hP,hp⟩ := hL x
  have h : P = C (f x) * X := by
    apply Polynomial.funext
    intro t
    rw [hP, hf.2, pow_one, eval_mul, eval_C, eval_X, mul_comm t]
  rw [← hp, h, coeff_C_mul_X, ite_eq_left rfl]

theorem rank_lower {m : ℕ} {ok : V → ℝ → Prop}
    (h : FormalSOS ok 1 m) (A : W →ₗ[ℝ] V)
    (ho : ∀ x : W, x ≠ 0 → ∃ d, ok (A x) d ∧ 0 < d) :
    Module.finrank ℝ W ≤ m := by
  obtain ⟨p,hp,he⟩ := h.leading
  choose L hL using (fun i => (hp i).linear_map)
  let T : W →ₗ[ℝ] Fin m → ℝ := (LinearMap.pi L).comp A
  have ht : Function.Injective T := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    by_contra hne
    obtain ⟨d,hd,hpos⟩ := ho x hne
    have hz : ∀ i, p i (A x) = 0 := fun i => (hL i (A x)).symm.trans (congrFun hx i)
    have hval := he (A x) d hd
    simp [hz] at hval
    exact hpos.ne hval
  simpa [Module.finrank_pi] using LinearMap.finrank_le_finrank_of_injective ht

end Arnold1988_24
