module
public import EncodeSimple
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Analysis.Calculus.FDeriv.Prod

/-!
# The complex gradient at a real critical point

For a polynomial with real coefficients the complex differential in each
coordinate is the formal partial derivative. At a real point the resulting
Jacobian has real entries, so a complex kernel vector would supply real
kernel vectors through both its real and imaginary parts.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial
variable {n : ℕ} {f : MvPolynomial (Fin n) ℝ} {x : Fin n → ℝ}

/-- The gradient equations evaluated over the complex numbers. -/
def complexGradient (f : MvPolynomial (Fin n) ℝ) (y : Fin n → ℂ) (i : Fin n) : ℂ :=
  aeval y (pderiv i f)

private theorem lift_eval (p : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) :
    aeval (fun i => (x i : ℂ)) p = (eval x p : ℂ) := by
  induction p using MvPolynomial.induction_on with
  | C c => simp [Complex.coe_algebraMap]
  | add p q hp hq => simp [hp, hq]
  | mul_X p j hp => simp [hp]

theorem complex_critical (h : critical f x) :
    complexGradient f (fun i => (x i : ℂ)) = 0 := by
  funext i
  rw [complexGradient, lift_eval, h i]
  simp

private theorem strict_component (p : MvPolynomial (Fin n) ℝ) (z : Fin n → ℂ) :
    ∃ L : (Fin n → ℂ) →L[ℂ] ℂ, HasStrictFDerivAt (fun y => aeval y p) L z ∧
      ∀ i, L (Pi.single i 1) = aeval z (pderiv i p) := by
  induction p using MvPolynomial.induction_on with
  | C c =>
    simp only [aeval_C]
    exact ⟨0, hasStrictFDerivAt_const _ _, by simp⟩
  | add p q hp hq =>
    obtain ⟨L, hL, eL⟩ := hp
    obtain ⟨M, hM, eM⟩ := hq
    simp only [map_add]
    exact ⟨_, hL.add hM, fun i => by simp [eL, eM]⟩
  | mul_X p j hp =>
    obtain ⟨L, hL, eL⟩ := hp
    simp only [map_mul, aeval_X]
    refine ⟨_, hL.mul (hasStrictFDerivAt_apply (𝕜 := ℂ) j z), ?_⟩
    intro i
    have hsingle : aeval z ((Pi.single i 1 : Fin n → MvPolynomial (Fin n) ℝ) j) =
        (Pi.single i (1 : ℂ) : Fin n → ℂ) j := by
      simp only [Pi.single_apply]
      split <;> simp
    simp only [pderiv_mul, pderiv_X, map_add, map_mul, aeval_X, hsingle]
    change aeval z p * (Pi.single i (1 : ℂ) : Fin n → ℂ) j + z j * L (Pi.single i 1) = _
    rw [eL]
    ac_rfl

/-- A real point with invertible Hessian is also regular for the complex gradient. -/
theorem complex_regular (h : nonsingular f x) :
    ∃ L : (Fin n → ℂ) →L[ℂ] (Fin n → ℂ),
      HasStrictFDerivAt (complexGradient f) L (fun i => (x i : ℂ)) ∧ Function.Injective L := by
  choose L hL eL using fun i => strict_component (pderiv i f) (fun j => (x j : ℂ))
  refine ⟨ContinuousLinearMap.pi L, hasStrictFDerivAt_pi'.mpr hL, ?_⟩
  have hact (i : Fin n) (v : Fin n → ℂ) :
      L i v = ∑ j, (eval x (pderiv j (pderiv i f)) : ℂ) * v j := by
    have he : ∑ j, v j • (Pi.single j 1 : Fin n → ℂ) = v := by
      simp only [← Pi.single_smul, smul_eq_mul, mul_one, Finset.univ_sum_single]
    calc
      L i v = L i (∑ j, v j • (Pi.single j 1 : Fin n → ℂ)) := by rw [he]
      _ = _ := by simp only [map_sum, map_smul, eL, lift_eval, smul_eq_mul, mul_comm]
  intro v w hvw
  apply sub_eq_zero.mp
  have hz (i : Fin n) : ∑ j, (eval x (pderiv j (pderiv i f)) : ℂ) * (v - w) j = 0 := by
    rw [← hact, map_sub]
    exact sub_eq_zero.mpr (congrFun hvw i)
  have hr := h (fun j => ((v - w) j).re) (fun i => by
    simpa [Complex.re_sum] using congrArg Complex.re (hz i))
  have hi := h (fun j => ((v - w) j).im) (fun i => by
    simpa [Complex.im_sum] using congrArg Complex.im (hz i))
  exact funext fun i => Complex.ext (congrFun hr i) (congrFun hi i)

end Arnold1983_5
