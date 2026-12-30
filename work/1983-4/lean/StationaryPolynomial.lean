module
public import Stationary
public import Mathlib.RingTheory.MvPolynomial.EulerIdentity
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Ring

/-!
# Stationary equations with polynomial coefficients

The Fréchet derivative in a coordinate direction agrees with evaluation
of the corresponding formal partial derivative. In particular, each
stationary equation has a pure power as its leading monomial.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4
namespace Stationary
open MvPolynomial

variable {k H : ℕ}

theorem differentiable_eval (p : MvPolynomial (Fin k) ℝ) :
    Differentiable ℝ (fun x => eval x p) := by
  induction p using MvPolynomial.induction_on with
  | C c => simp only [eval_C]; exact differentiable_const _
  | add p q hp hq =>
    simp only [map_add]
    exact hp.add hq
  | mul_X p j hp =>
    simp only [map_mul, eval_X]
    exact hp.mul (fun x => (hasFDerivAt_apply (𝕜 := ℝ) j x).differentiableAt)

theorem eval_pderiv (p : MvPolynomial (Fin k) ℝ) (x : Fin k → ℝ) (i : Fin k) :
    eval x (pderiv i p) = fderiv ℝ (fun y => eval y p) x (Pi.single i 1) := by
  induction p using MvPolynomial.induction_on with
  | C c => simp
  | add p q hp hq =>
    simp only [map_add]
    rw [fderiv_fun_add (differentiable_eval p x) (differentiable_eval q x), hp, hq]
    rfl
  | mul_X p j hp =>
    have hj := hasFDerivAt_apply (𝕜 := ℝ) j x
    simp only [pderiv_mul, pderiv_X, map_add, map_mul, eval_X]
    rw [fderiv_fun_mul (differentiable_eval p x) hj.differentiableAt, hp, hj.fderiv]
    have hsingle : eval x ((Pi.single i 1 : Fin k → MvPolynomial (Fin k) ℝ) j) =
        (Pi.single i (1 : ℝ) : Fin k → ℝ) j := by
      simp only [Pi.single_apply]
      split <;> simp
    rw [hsingle]
    change _ = eval x p * (Pi.single i (1 : ℝ) : Fin k → ℝ) j +
      x j * fderiv ℝ (fun y => eval y p) x (Pi.single i 1)
    ring

theorem pderiv_degree {R : Type*} [CommSemiring R] {h : MvPolynomial (Fin k) R}
    (hom : h.IsHomogeneous H) (i : Fin k) :
    (pderiv i (h ^ 2)).totalDegree < 2*H+1 := by
  have hd := ((hom.pow 2).pderiv (i := i)).totalDegree_le
  omega

/-- The stationary samples can be found among the common real zeros of
explicit equations having lower-degree partial derivatives on one side. -/
theorem exists_polynomial {ι : Type*} [Finite ι]
    (P : ι → MvPolynomial (Fin k) ℝ)
    (h : MvPolynomial (Fin k) ℝ)
    (hnz : ∀ x : Fin k → ℝ, eval x h ≠ 0 → ∀ j, eval x (P j) ≠ 0)
    (H : ℕ) (hom : h.IsHomogeneous H)
    (x₀ : Fin k → ℝ) (h₀ : eval x₀ h ≠ 0) :
    ∃ x : Fin k → ℝ, eval x h ≠ 0 ∧ (∀ j, 0 < eval x (P j) * eval x₀ (P j)) ∧
      ∀ i, eval x (pderiv i (h ^ 2)) = x i ^ (2*H+1) := by
  obtain ⟨x, hx, hs, hd⟩ := exists_homogeneous (fun j x => eval x (P j))
    (fun j => (differentiable_eval (P j)).continuous) (fun x => eval x h) (differentiable_eval h)
    hnz H (fun t _ x => hom.eval_smul t x) x₀ h₀
  refine ⟨x, hx, hs, fun i => ?_⟩
  rw [eval_pderiv]
  simp only [map_pow]
  exact hd i

/-- Arbitrary source coefficients, including integer and rational ones. -/
theorem exists_polynomial_aeval {R : Type*} [CommSemiring R] [Algebra R ℝ]
    {ι : Type*} [Finite ι]
    (P : ι → MvPolynomial (Fin k) R)
    (h : MvPolynomial (Fin k) R)
    (hnz : ∀ x : Fin k → ℝ, aeval x h ≠ 0 → ∀ j, aeval x (P j) ≠ 0)
    (H : ℕ) (hom : h.IsHomogeneous H)
    (x₀ : Fin k → ℝ) (h₀ : aeval x₀ h ≠ 0) :
    ∃ x : Fin k → ℝ, aeval x h ≠ 0 ∧ (∀ j, 0 < aeval x (P j) * aeval x₀ (P j)) ∧
      ∀ i, aeval x (pderiv i (h ^ 2)) = x i ^ (2*H+1) := by
  let φ := algebraMap R ℝ
  have hmap (x : Fin k → ℝ) (f : MvPolynomial (Fin k) R) :
      eval x (MvPolynomial.map φ f) = aeval x f := eval_map φ x f
  have hnz' : ∀ x : Fin k → ℝ, eval x (MvPolynomial.map φ h) ≠ 0 →
      ∀ j, eval x (MvPolynomial.map φ (P j)) ≠ 0 := by
    simpa only [hmap] using hnz
  obtain ⟨x, hx, hs, hd⟩ := exists_polynomial (fun j => MvPolynomial.map φ (P j))
    (MvPolynomial.map φ h) hnz' H (hom.map φ) x₀ (by rwa [hmap])
  refine ⟨x, by rwa [hmap] at hx, by simpa only [hmap] using hs, fun i => ?_⟩
  rw [← hmap, ← pderiv_map, map_pow]
  exact hd i

end Stationary
end Arnold1983_4
