module
public import SpectrumBasic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-! Explicit eigenbases for the arrow family and evaluation of the
discriminant including the gaps to all the extra diagonal entries. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix

variable {ι F : Type*} [Fintype ι] [DecidableEq ι] [NormedDivisionRing F] [NormedAlgebra ℝ F]
  {k : ℕ}

theorem Spectral.append {A : Matrix ι ι F} {l : ι → ℝ} (h : Spectral A l)
    (b : Fin k → ℝ) :
    Spectral (fromBlocks A 0 0 (diagonal fun i => algebraMap ℝ F (b i))) (Sum.elim l b) := by
  obtain ⟨U,hU,hm⟩ := h
  refine ⟨fromBlocks U 0 0 1, ?_, ?_⟩
  · obtain ⟨V,hV⟩ := isUnit_iff_exists_inv.mp hU
    refine isUnit_iff_exists_inv.mpr ⟨fromBlocks V 0 0 1, ?_⟩
    simp [fromBlocks_multiply, hV, fromBlocks_one]
  · have hd : (fun i => algebraMap ℝ F (Sum.elim l b i)) =
        Sum.elim (fun i => algebraMap ℝ F (l i)) (fun i => algebraMap ℝ F (b i)) := by
      funext i
      cases i <;> rfl
    rw [hd, ← fromBlocks_diagonal]
    simp [fromBlocks_multiply, hm, -fromBlocks_diagonal]

variable [StarRing F] [SpectralField F]

omit [SpectralField F] in
theorem unit_orthogonal {U : Matrix ι ι F} {d : ι → ℝ}
    (h : Uᴴ * U = diagonal fun i => algebraMap ℝ F (d i)) (hd : ∀ i, 0 < d i) : IsUnit U := by
  apply isUnit_of_mul_isUnit_right (x := Uᴴ)
  rw [h, ← diagonalRingHom_apply]
  apply IsUnit.map
  exact Pi.isUnit_iff.mpr (fun i => isUnit_iff_ne_zero.mpr
    ((map_ne_zero (algebraMap ℝ F)).mpr (hd i).ne'))

private def basisThree (u : F) (r x y : ℝ) : Matrix (Fin 3) (Fin 3) F :=
  !![algebraMap ℝ F r, u, u;
     -star u, algebraMap ℝ F r, algebraMap ℝ F r;
     0, algebraMap ℝ F x, algebraMap ℝ F y]

private theorem basisThree_gram (u : F) (r x y : ℝ)
    (hxy : x*y = -(‖u‖^2+r^2)) :
    (basisThree u r x y)ᴴ * basisThree u r x y =
    diagonal (fun i => algebraMap ℝ F
      (![‖u‖^2+r^2, ‖u‖^2+r^2+x^2, ‖u‖^2+r^2+y^2] i)) := by
  have hyx : y*x = -(‖u‖^2+r^2) := by rw [mul_comm, hxy]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [basisThree, Matrix.mul_apply, Fin.sum_univ_three, SpectralField.star_real,
      SpectralField.star_norm u, SpectralField.norm_star u,
      Algebra.commutes r u, Algebra.commutes r (star u), sq]
  · exact add_comm _ _
  · rw [← map_mul (algebraMap ℝ F) x y, hxy]; simp [sq]
  · rw [← map_mul (algebraMap ℝ F) y x, hyx]; simp [sq]

private theorem basisThree_eigen (u : F) (r t x y : ℝ)
    (hx : ‖u‖^2+r^2+t*x = x*x) (hy : ‖u‖^2+r^2+t*y = y*y) :
    arrowThree u r t * basisThree u r x y =
      basisThree u r x y * diagonal fun i => algebraMap ℝ F (![0,x,y] i) := by
  ext i j
  rw [Matrix.mul_diagonal]
  fin_cases i <;> fin_cases j <;>
    simp [arrowThree, basisThree, Matrix.mul_apply, Fin.sum_univ_three,
      SpectralField.star_norm u, Algebra.commutes r (star u), sq]
  · simpa [sq] using congrArg (algebraMap ℝ F) hx
  · simpa [sq] using congrArg (algebraMap ℝ F) hy

private theorem root_identity (q t : ℝ) (hq : 0 ≤ q) :
    let x := (t + Real.sqrt (t^2+4*q))/2
    let y := (t - Real.sqrt (t^2+4*q))/2
    x*y = -q ∧ x+y = t ∧ (x-y)^2 = t^2 + 4*q := by
  dsimp only
  have h := Real.sq_sqrt (show 0 ≤ t^2 + 4*q by positivity)
  constructor
  · nlinarith
  exact ⟨by ring, by nlinarith⟩

private theorem arrowThree_pos (u : F) (r t : ℝ) (hq : 0 < ‖u‖^2+r^2) :
    Spectral (arrowThree u r t) (arrowRoots (‖u‖^2+r^2) t) := by
  let q := ‖u‖^2+r^2
  let x := (t + Real.sqrt (t^2+4*q))/2
  let y := (t - Real.sqrt (t^2+4*q))/2
  obtain ⟨hp,hs,_⟩ := root_identity q t hq.le
  change x*y = -q at hp
  change x+y = t at hs
  refine ⟨basisThree u r x y, unit_orthogonal (basisThree_gram _ _ _ _ hp) ?_,
    basisThree_eigen _ _ _ _ _ ?_ ?_⟩
  · intro i
    fin_cases i <;> simp <;> positivity
  · change q+t*x = x*x
    rw [← hs]
    linarith
  · change q+t*y = y*y
    rw [← hs]
    linarith

omit [SpectralField F] in
private theorem arrowThree_zero (t : ℝ) :
    Spectral (arrowThree (0 : F) 0 t) (arrowRoots 0 t) := by
  rcases le_total t 0 with ht|ht
  · have h : arrowRoots 0 t = ![0,0,t] := by
      simp [arrowRoots, Real.sqrt_sq_eq_abs, abs_of_nonpos ht]
    rw [h]
    refine ⟨1,isUnit_one,?_⟩
    rw [Matrix.mul_one, Matrix.one_mul]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [arrowThree]
  · have h : arrowRoots 0 t = ![0,t,0] := by
      simp [arrowRoots, Real.sqrt_sq_eq_abs, abs_of_nonneg ht]
    rw [h]
    let U : Matrix (Fin 3) (Fin 3) F := !![1,0,0; 0,0,1; 0,1,0]
    refine ⟨U, isUnit_iff_exists_inv.mpr ⟨U,?_⟩, ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [U, Matrix.mul_apply, Fin.sum_univ_three]
    · ext i j
      rw [Matrix.mul_diagonal]
      fin_cases i <;> fin_cases j <;>
        simp [U, arrowThree, Matrix.mul_apply, Fin.sum_univ_three]

theorem arrow_spectral (u : F) (r t : ℝ) (b : Fin k → ℝ) :
    Spectral (arrow u r t b) (arrowValues (‖u‖^2+r^2) t b) := by
  refine Spectral.append ?_ b
  rcases (show 0 ≤ ‖u‖^2+r^2 by positivity).eq_or_lt with h|h
  · have hu : u = 0 := norm_eq_zero.mp (by nlinarith [sq_nonneg r])
    have hr : r = 0 := by nlinarith [sq_nonneg ‖u‖]
    rw [← h, hu, hr]
    exact arrowThree_zero t
  exact arrowThree_pos u r t h

theorem disc_append (l : ι → ℝ) (b : Fin k → ℝ) :
    disc (Sum.elim l b) = disc l * disc b * ∏ j, (∏ i, (b j - l i))^2 := by
  unfold disc
  simp only [Fintype.prod_sum_type, Finset.prod_mul_distrib, Sum.elim_inl, Sum.elim_inr,
    Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq, ↓reduceIte]
  rw [Finset.prod_comm (f := fun i j => |l i - b j|)]
  simp_rw [abs_sub_comm (l _) (b _)]
  have he : (∏ j, (∏ i, (b j - l i))^2) = (∏ j, ∏ i, |b j - l i|)^2 := by
    rw [← Finset.prod_pow]
    simp_rw [← Finset.abs_prod, sq_abs]
  rw [he]
  ring

theorem disc_three (x y : ℝ) :
    disc ![0,x,y] = (x*y)^2 * (x-y)^2 := by
  simp [disc, Fin.prod_univ_three, abs_sub_comm y x]
  calc
    _ = (|x| * |y|)^2 * |x-y|^2 := by ring
    _ = _ := by rw [← abs_mul, sq_abs, sq_abs]

theorem disc_arrowValues {q : ℝ} (hq : 0 ≤ q) (t : ℝ) (b : Fin k → ℝ) :
    disc (arrowValues q t b) =
      q^2*(t^2+4*q)*disc b * ∏ i, (b i * ((b i)^2-t*b i-q))^2 := by
  let x := (t + Real.sqrt (t^2+4*q))/2
  let y := (t - Real.sqrt (t^2+4*q))/2
  obtain ⟨hp,hs,hd⟩ := root_identity q t hq
  change x*y = -q at hp
  change x+y = t at hs
  change (x-y)^2 = t^2+4*q at hd
  change disc (Sum.elim ![0,x,y] b) = _
  rw [disc_append, disc_three, hp, hd, neg_sq]
  congr 1
  apply Finset.prod_congr rfl
  intro i _
  rw [Fin.prod_univ_three]
  simp
  congr 1
  rw [← hs]
  linear_combination b i * hp

end Arnold1988_24
