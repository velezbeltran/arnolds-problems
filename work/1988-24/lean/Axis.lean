module

public import SpectrumFull
public import SpectrumScale
public import Deform
public import Mathlib.Analysis.Matrix.Normed
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity

/-!
# The three-by-three slice, with all other eigenvalues frozen

Write n = 3+k. At the base point the top block vanishes and the
remaining eigenvalues are 1,...,k. Varying the entire top block along
a ray gives a sixth-order zero of the discriminant on generic rays.
The variation of its cross terms is kept as an actual polynomial.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix Polynomial
open scoped Matrix.Norms.Elementwise

abbrev Idx (k : ℕ) := Fin 3 ⊕ Fin k
variable {k : ℕ} {F : Type} [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F]
    [SpectralField F]

def trailing (i : Fin k) : ℝ := i.val + 1

theorem trailing_pos (i : Fin k) : 0 < trailing i := by unfold trailing; positivity

theorem trailing_disc (k : ℕ) : 0 < disc (@trailing k) := by
  apply Finset.prod_pos
  intro i _
  apply Finset.prod_pos
  intro j _
  split
  · exact zero_lt_one
  · rename_i h
    apply abs_pos.mpr
    refine sub_ne_zero.mpr ?_
    unfold trailing
    exact fun he => h (Fin.ext (Nat.cast_injective (add_right_cancel he)))

/-- Contribution of the other eigenvalues along the ray parametrized by X. -/
def extra (k : ℕ) (q t : ℝ) : ℝ[X] :=
  C (disc (@trailing k)) * ∏ i : Fin k,
    (C (trailing i) * (C (trailing i)^2 - X*C t*C (trailing i) - X^2*C q))^2

theorem extra_zero (k : ℕ) (q t : ℝ) :
    (extra k q t).eval 0 = disc (@trailing k) * ∏ i : Fin k, (trailing i * trailing i^2)^2 := by
  simp [extra,eval_prod]

theorem extra_pos (k : ℕ) : 0 < (extra k 0 0).eval 0 := by
  rw [extra_zero]
  apply mul_pos (trailing_disc k)
  apply Finset.prod_pos
  intro i _
  have := trailing_pos i
  positivity

theorem scaled_disc (k : ℕ) (q t s : ℝ) (hq : 0 ≤ q) :
    disc (arrowValues (s^2*q) (s*t) (@trailing k)) =
    s^6 * (C (q^2*(t^2+4*q)) * extra k q t).eval s := by
  rw [disc_arrowValues (mul_nonneg (sq_nonneg _) hq)]
  simp only [extra, eval_mul, eval_C, eval_prod, eval_pow, eval_sub, eval_X]
  ring

def arrowMap (k : ℕ) : (F × F) →ₗ[ℝ] Matrix (Idx k) (Idx k) F where
  toFun x := fullArrow x.1 x.2 0 0
  map_add' x y := by
    simp only [fullArrow, fromBlocks_add, zero_add, Pi.zero_apply, map_zero, diagonal_zero]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  map_smul' r x := by
    simp only [fullArrow, fromBlocks_smul, smul_zero, Pi.zero_apply, map_zero, diagonal_zero,
      RingHom.id_apply]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Algebra.smul_def,SpectralField.star_real,Algebra.commutes]

def corner (k : ℕ) (F : Type) [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F] :=
  fullArrow (0 : F) 0 1 (0 : Fin k → ℝ)

def base (k : ℕ) (F : Type) [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F] :=
  fullArrow (0 : F) 0 0 (@trailing k)

theorem arrow_ray (k : ℕ) (x : F × F) (t s : ℝ) :
    base k F + s • (arrowMap k x + t • corner k F) =
    fullArrow (s • x.1) (s • x.2) (s*t) (@trailing k) := by
  change base k F + s • (fullArrow x.1 x.2 0 0 + t • corner k F) = _
  simp only [base,corner,fullArrow,fromBlocks_smul,fromBlocks_add,smul_zero,
    Pi.zero_apply,map_zero,diagonal_zero,add_zero]
  congr 1
  ext i j
  simp only [Matrix.smul_apply, Matrix.add_apply]
  fin_cases i <;> fin_cases j <;>
    simp [Algebra.smul_def,SpectralField.star_real,Algebra.commutes s (star x.1),
      Algebra.commutes s (star x.2)]

theorem ray_spectral (k : ℕ) (x : F × F) (t s : ℝ) :
    Spectral (base k F + s • (arrowMap k x + t • corner k F))
      (arrowValues (s^2*(‖x.1‖^2+‖x.2‖^2)) (s*t) (@trailing k)) := by
  rw [arrow_ray]
  simpa only [norm_smul, Real.norm_eq_abs,mul_pow,sq_abs,← mul_add] using
    fullArrow_spectral (s • x.1) (s • x.2) (s*t) (@trailing k)

variable [FiniteDimensional ℝ F]

/-- Every polynomial identity valid on the arrow rays needs strictly
more squares than the real dimension of the two off-diagonal entries. -/
theorem arrow_bound {m : ℕ} (p : Fin m → Matrix (Idx k) (Idx k) F → ℝ)
    (hp : ∀ i, IsPoly (p i))
    (h : ∀ (x : F × F) (t s : ℝ), ∑ i, p i (base k F +
      s • (arrowMap k x + t • corner k F)) ^ 2 =
      disc (arrowValues (s^2*(‖x.1‖^2+‖x.2‖^2)) (s*t) (@trailing k))) :
    2 * Module.finrank ℝ F < m := by
  obtain ⟨c,hc,hs⟩ := slice_leading hp (base k F)
  rw [two_mul, ← Module.finrank_prod]
  apply cubic_bound hc (LinearMap.toContinuousLinearMap (arrowMap k)) (corner k F)
    Module.finrank_pos
  intro x hx
  let q := ‖x.1‖^2+‖x.2‖^2
  have hq : 0 < q := by
    by_cases h1 : x.1 = 0
    · have h2 : x.2 ≠ 0 := fun h2 => hx (Prod.ext h1 h2)
      exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr h2))
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr h1)) (sq_nonneg _)
  have hk := extra_pos k
  refine ⟨q^2*(4*q)*(extra k 0 0).eval 0, q^2*(extra k 0 0).eval 0,
    by positivity, by positivity, fun t => ?_⟩
  have eq := hs (arrowMap k x + t • corner k F) (C (q^2*(t^2+4*q)) * extra k q t)
    (fun s => (h x t s).trans (scaled_disc k q t s hq.le))
  change ∑ i, c i (arrowMap k x + t • corner k F)^2 = _
  rw [eq,eval_mul,eval_C,extra_zero,extra_zero]
  ring

end Arnold1988_24
