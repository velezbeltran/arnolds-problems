module

public import Calculus
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# Hessian coordinates and regular level sets

The three scalar entries give the actual second Fréchet derivative on
arbitrary vectors. A factorization of its determinant near a boundary
point gives the derivative there by the product rule.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open scoped ContDiff Topology

def xx (f : Plane → ℝ) := pd X (pd X f)
def xy (f : Plane → ℝ) := pd X (pd Y f)
def yy (f : Plane → ℝ) := pd Y (pd Y f)

def D (f : Plane → ℝ) (p : Plane) : ℝ := xx f p * yy f p - xy f p ^ 2

private theorem coords (u : Plane) : u = u.1 • X + u.2 • Y := by
  ext <;> simp [X, Y]

theorem fderiv_apply (g : Plane → ℝ) (p u : Plane) :
    fderiv ℝ g p u = pd X g p * u.1 + pd Y g p * u.2 := by
  conv_lhs => rw [coords u]
  simp only [map_add, map_smul, smul_eq_mul, pd]
  ring

theorem hessian_apply {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) (p u w : Plane) :
    fderiv ℝ (fderiv ℝ f) p u w =
      xx f p * u.1 * w.1 + xy f p * (u.1 * w.2 + u.2 * w.1) + yy f p * u.2 * w.2 := by
  conv_lhs => rw [coords u, coords w]
  simp
  simp only [← pd_pd_eq hf, pd_comm hf Y X]
  unfold xx xy yy
  ring

theorem hessian_positive {f : Plane → ℝ} (hf : ContDiff ℝ ∞ f) {p : Plane}
    (hD : 0 < D f p) (hy : 0 < yy f p) :
    ∀ u : Plane, u ≠ 0 → 0 < fderiv ℝ (fderiv ℝ f) p u u := by
  intro u hu
  apply (mul_pos_iff_of_pos_left hy).mp
  have sq : yy f p * fderiv ℝ (fderiv ℝ f) p u u =
      D f p * u.1^2 + (xy f p * u.1 + yy f p * u.2)^2 := by
    rw [hessian_apply hf]
    unfold D
    ring
  rw [sq]
  by_cases hx : u.1 = 0
  · have hu' : u.2 ≠ 0 := fun h => hu (Prod.ext hx h)
    rw [hx, zero_pow (by decide : 2 ≠ 0), mul_zero, zero_add, mul_zero, zero_add]
    exact sq_pos_of_ne_zero (mul_ne_zero hy.ne' hu')
  exact add_pos_of_pos_of_nonneg (mul_pos hD (sq_pos_of_ne_zero hx)) (sq_nonneg _)

theorem level_derivative {f b : Plane → ℝ} {p : Plane} (_hf : ContDiff ℝ ∞ f)
    (hb : DifferentiableAt ℝ b p) (hp : R p = 0)
    (h : D f =ᶠ[𝓝 p] fun q => R q * b q) (u : Plane) :
    fderiv ℝ (D f) p u = (nx p * u.1 + ny p * u.2) * b p := by
  have hR : DifferentiableAt ℝ R p := by unfold R v; fun_prop
  rw [h.fderiv_eq, fderiv_fun_mul hR hb, hp, zero_smul, zero_add]
  change b p * fderiv ℝ R p u = _
  rw [fderiv_apply R p u,
    pd_R_X, pd_R_Y, mul_comm]

end Arnold1997_6
