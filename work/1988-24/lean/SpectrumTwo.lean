module
public import Spectrum
public import SpectrumScale
public import Series
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-! The two-dimensional case. We diagonalize every Hermitian matrix in this
size, including repeated roots, and exhibit the two, three, or five real
polynomials in the matrix entries. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix Quaternion

variable {F : Type*} [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F] [SpectralField F]

def hermTwo (x y : ℝ) (u : F) : Matrix (Fin 2) (Fin 2) F :=
  !![algebraMap ℝ F x, u; star u, algebraMap ℝ F y]

theorem hermTwo_hermitian (x y : ℝ) (u : F) : (hermTwo x y u).IsHermitian := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hermTwo, SpectralField.star_real]

theorem hermTwo_cases {A : Matrix (Fin 2) (Fin 2) F} (hA : A.IsHermitian) :
    ∃ x y : ℝ, A = hermTwo x y (A 0 1) := by
  obtain ⟨x,hx⟩ := SpectralField.self_real _ (hA.apply 0 0)
  obtain ⟨y,hy⟩ := SpectralField.self_real _ (hA.apply 1 1)
  refine ⟨x,y,?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hermTwo, hx, hy, hA.apply]

private def basisTwo (u : F) (a b : ℝ) : Matrix (Fin 2) (Fin 2) F :=
  !![u,u;algebraMap ℝ F a, algebraMap ℝ F b]

private theorem basisTwo_unit (u : F) (a b : ℝ) (hu : u ≠ 0) (hp : a*b = -‖u‖^2) :
    IsUnit (basisTwo u a b) := by
  apply unit_orthogonal (d := ![‖u‖^2+a^2,‖u‖^2+b^2])
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [basisTwo, Matrix.mul_apply, Fin.sum_univ_two, SpectralField.star_real,
        SpectralField.star_norm u, sq]
    · rw [← map_mul (algebraMap ℝ F) a b, hp]
      simp [sq]
    · rw [← map_mul (algebraMap ℝ F) b a, mul_comm b, hp]
      simp [sq]
  · intro i
    have h := norm_pos_iff.mpr hu
    fin_cases i <;> simp <;> positivity

private theorem basisTwo_eigen (u : F) (x y a b : ℝ)
    (ha : ‖u‖^2 + y*a = a*(x+a)) (hb : ‖u‖^2 + y*b = b*(x+b)) :
    hermTwo x y u * basisTwo u a b =
      basisTwo u a b * diagonal fun i => algebraMap ℝ F (![x+a,x+b] i) := by
  ext i j
  rw [Matrix.mul_diagonal]
  fin_cases i <;> fin_cases j <;>
    simp [hermTwo, basisTwo, Matrix.mul_apply, Fin.sum_univ_two,
      SpectralField.star_norm u, Algebra.commutes x u, mul_add]
  · simpa [mul_add] using congrArg (algebraMap ℝ F) ha
  · simpa [mul_add] using congrArg (algebraMap ℝ F) hb

theorem disc_two (a b : ℝ) : disc ![a,b] = (a-b)^2 := by
  simp [disc, Fin.prod_univ_two, abs_sub_comm b a, ← sq]

theorem hermTwo_spectral (x y : ℝ) (u : F) :
    ∃ l, Spectral (hermTwo x y u) l ∧ disc l = (x-y)^2 + 4*‖u‖^2 := by
  by_cases hu : u = 0
  · subst u
    refine ⟨![x,y],⟨1,isUnit_one,?_⟩,by simp [disc_two]⟩
    rw [Matrix.one_mul, Matrix.mul_one]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hermTwo]
  let d := Real.sqrt ((x-y)^2 + 4*‖u‖^2)
  have hd : d^2 = (x-y)^2 + 4*‖u‖^2 := Real.sq_sqrt (by positivity)
  let a := (y-x+d)/2
  let b := (y-x-d)/2
  have hp : a*b = -‖u‖^2 := by unfold a b; nlinarith
  have hs : a+b = y-x := by unfold a b; ring
  refine ⟨![x+a,x+b],⟨basisTwo u a b, basisTwo_unit u a b hu hp,
    basisTwo_eigen u x y a b ?_ ?_⟩, ?_⟩
  · linear_combination hp - a*hs
  · linear_combination hp - b*hs
  · rw [disc_two, show x + a - (x + b) = d by unfold a b; ring, hd]

theorem spectral_two {A : Matrix (Fin 2) (Fin 2) F} (hA : A.IsHermitian) :
    ∃ l, Spectral A l := by
  obtain ⟨x,y,h⟩ := hermTwo_cases hA
  rw [h]
  obtain ⟨l,hl,_⟩ := hermTwo_spectral x y (A 0 1)
  exact ⟨l,hl⟩

theorem disc_hermTwo {x y : ℝ} {u : F} {l : Fin 2 → ℝ} (h : Spectral (hermTwo x y u) l) :
    disc l = (x-y)^2 + 4*‖u‖^2 := by
  obtain ⟨m,hm,he⟩ := hermTwo_spectral x y u
  exact (h.disc_eq hm).trans he

/-- The first square uses the difference of diagonal entries.
The others use twice each real component of the off-diagonal entry. -/
theorem two_upper {d : ℕ} (re : F →L[ℝ] ℝ) (c : Fin d → F →L[ℝ] ℝ)
    (hre : ∀ x : ℝ, re (algebraMap ℝ F x) = x) (hn : ∀ u, ∑ i, (c i u)^2 = ‖u‖^2) :
    PolynomialSOS (fun (A : Matrix (Fin 2) (Fin 2) F) z =>
      A.IsHermitian ∧ ∃ l, Spectral A l ∧ z = disc l) (d+1) := by
  let E (i j : Fin 2) : Matrix (Fin 2) (Fin 2) F →L[ℝ] F :=
    ⟨entryLinearMap ℝ F i j, continuous_id.matrix_elem i j⟩
  let L : Fin (d+1) → Matrix (Fin 2) (Fin 2) F →L[ℝ] ℝ :=
    Fin.cons (re.comp (E 0 0) - re.comp (E 1 1))
      (fun i => (2 : ℝ) • (c i).comp (E 0 1))
  refine ⟨fun i A => L i A, fun i => IsPoly.linear (L i), ?_⟩
  rintro A z ⟨hA,l,hs,rfl⟩
  obtain ⟨x,y,h⟩ := hermTwo_cases hA
  rw [h] at hs ⊢
  rw [disc_hermTwo hs, Fin.sum_univ_succ]
  change (re (algebraMap ℝ F x) - re (algebraMap ℝ F y))^2 +
      (∑ i, (2 * (c i) (A 0 1))^2) = _
  simp only [hre, mul_pow, ← Finset.mul_sum, hn]
  norm_num

theorem two_real_upper :
    PolynomialSOS (fun (A : Matrix (Fin 2) (Fin 2) ℝ) z =>
      A.IsHermitian ∧ ∃ l, Spectral A l ∧ z = disc l) 2 := by
  exact two_upper (d := 1) (.id ℝ ℝ) (fun _ => .id ℝ ℝ)
    (fun _ => rfl) (fun u => by simp)

theorem two_complex_upper :
    PolynomialSOS (fun (A : Matrix (Fin 2) (Fin 2) ℂ) z =>
      A.IsHermitian ∧ ∃ l, Spectral A l ∧ z = disc l) 3 := by
  refine two_upper (d := 2) Complex.reCLM ![Complex.reCLM, Complex.imCLM] (fun _ => rfl) ?_
  intro u
  rw [Fin.sum_univ_two, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  simp [sq]

theorem two_quaternion_upper :
    PolynomialSOS (fun (A : Matrix (Fin 2) (Fin 2) ℍ) z =>
      A.IsHermitian ∧ ∃ l, Spectral A l ∧ z = disc l) 5 := by
  let re : ℍ →L[ℝ] ℝ := LinearMap.toContinuousLinearMap (QuaternionAlgebra.reₗ (-1) 0 (-1))
  let i : ℍ →L[ℝ] ℝ := LinearMap.toContinuousLinearMap (QuaternionAlgebra.imIₗ (-1) 0 (-1))
  let j : ℍ →L[ℝ] ℝ := LinearMap.toContinuousLinearMap (QuaternionAlgebra.imJₗ (-1) 0 (-1))
  let k : ℍ →L[ℝ] ℝ := LinearMap.toContinuousLinearMap (QuaternionAlgebra.imKₗ (-1) 0 (-1))
  refine two_upper (d := 4) re ![re,i,j,k] (fun _ => rfl) ?_
  intro u
  rw [Fin.sum_univ_four, sq ‖u‖, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
  rfl

end Arnold1988_24
