module

public import Series
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.RingTheory.MvPowerSeries.Trunc

/-!
# Coordinate polynomials and formal power series

Ordinary multivariate polynomials in real linear coordinates are polynomial
functions. An identity of multivariate power series in those coordinates
also gives a formal SOS identity in the homogeneous-parts formulation.
Only the target polynomial is evaluated at a point. The series are handled
degree by degree, without a convergence assumption.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

open MvPolynomial

variable {V σ : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]
    {ok : V → ℝ → Prop} {h m : ℕ}

theorem isPoly_eval (L : σ → V →L[ℝ] ℝ) (P : MvPolynomial σ ℝ) :
    IsPoly (fun x => eval (fun j => L j x) P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simpa only [eval_C] using (IsPoly.const (V := V) a)
  | add p q hp hq =>
    simp only [map_add]
    exact hp.add hq
  | mul_X p j hp =>
    simp only [map_mul, eval_X]
    exact hp.mul (.linear (L j))

theorem polynomialSOS_of_mvPolynomial (L : σ → V →L[ℝ] ℝ)
    (s : Fin m → MvPolynomial σ ℝ)
    (hs : ∀ x d, ok x d → ∑ i, eval (fun j => L j x) (s i) ^ 2 = d) :
    PolynomialSOS ok m :=
  ⟨fun i x => eval (fun j => L j x) (s i), fun i => isPoly_eval L (s i), hs⟩

variable [Finite σ]

/-- The degree-n polynomial part of a multivariate power series. -/
def degreePart (n : ℕ) : MvPowerSeries σ ℝ →ₗ[ℝ] MvPolynomial σ ℝ :=
  (homogeneousComponent n).comp (MvPowerSeries.truncTotal (n+1))

private theorem coeff_part (n : ℕ) (P : MvPowerSeries σ ℝ) (u : σ →₀ ℕ) :
    (degreePart n P).coeff u = if u.degree = n then P.coeff u else 0 := by
  rw [degreePart, LinearMap.comp_apply, coeff_homogeneousComponent]
  split
  · exact MvPowerSeries.coeff_truncTotal _ (by omega)
  · rfl

private theorem part_coe (n : ℕ) (P : MvPolynomial σ ℝ) :
    degreePart n (P : MvPowerSeries σ ℝ) = homogeneousComponent n P := by
  ext1 u
  rw [coeff_part, coeff_homogeneousComponent, coeff_coe]

private theorem part_mul (n : ℕ) (P Q : MvPowerSeries σ ℝ) :
    degreePart n (P * Q) =
      ∑ i ∈ Finset.range (n+1), degreePart i P * degreePart (n-i) Q := by
  classical
  ext1 u
  rw [coeff_part, coeff_sum, MvPowerSeries.coeff_mul]
  simp only [MvPolynomial.coeff_mul, coeff_part]
  rw [Finset.sum_comm]
  by_cases hu : u.degree = n
  · rw [ite_eq_left hu]
    apply Finset.sum_congr rfl
    rintro ⟨v,w⟩ hvw
    rw [Finset.mem_antidiagonal] at hvw
    have h : v.degree + w.degree = n := by rw [← map_add, hvw, hu]
    rw [Finset.sum_eq_single v.degree]
    · simp [show n - v.degree = w.degree by omega]
    · intro i _ hi
      simp [Ne.symm hi]
    · intro hno
      simp only [Finset.mem_range] at hno
      omega
  · rw [ite_eq_right hu]
    symm
    apply Finset.sum_eq_zero
    rintro ⟨v,w⟩ hvw
    rw [Finset.mem_antidiagonal] at hvw
    have h : v.degree + w.degree ≠ n := by rw [← map_add, hvw]; exact hu
    apply Finset.sum_eq_zero
    intro i hi
    rw [Finset.mem_range] at hi
    by_cases hv : v.degree = i
    · simp [show w.degree ≠ n-i by omega]
    · simp [hv]

theorem isForm_degreePart (L : σ → V →L[ℝ] ℝ) (n : ℕ) (P : MvPowerSeries σ ℝ) :
    IsForm n (fun x => eval (fun j => L j x) (degreePart n P)) := by
  refine ⟨isPoly_eval _ _, ?_⟩
  intro r x
  have h : (fun j => L j (r • x)) = r • (fun j => L j x) := by
    ext j
    exact (L j).map_smul r x
  dsimp only
  rw [h]
  exact (homogeneousComponent_isHomogeneous n (P.truncTotal (n+1))).eval_smul r _

omit [Finite σ] in
private theorem eval_component (P : MvPolynomial σ ℝ) (u : σ → ℝ) {d : ℝ}
    (hp : ∀ r : ℝ, eval (r • u) P = r^(2*h) * d) (n : ℕ) :
    eval u (homogeneousComponent n P) = if n = 2*h then d else 0 := by
  have he : (∑ i ∈ Finset.range (P.totalDegree+1),
      Polynomial.C (eval u (homogeneousComponent i P)) * Polynomial.X ^ i) =
      Polynomial.C d * Polynomial.X ^ (2*h) := by
    apply Polynomial.funext
    intro r
    rw [Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_C,
      Polynomial.eval_pow, Polynomial.eval_X, mul_comm d, ← hp]
    conv_rhs => rw [← sum_homogeneousComponent P, map_sum]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
      Polynomial.eval_X, (homogeneousComponent_isHomogeneous i P).eval_smul, mul_comm]
  have hcoeff := congrArg (fun q : Polynomial ℝ => q.coeff n) he
  rw [Polynomial.finsetSum_coeff, Polynomial.coeff_C_mul_X_pow] at hcoeff
  simp only [Polynomial.coeff_C_mul_X_pow, Finset.sum_ite_eq, Finset.mem_range] at hcoeff
  rw [← hcoeff]
  split
  · rfl
  · rw [homogeneousComponent_eq_zero _ _ (by omega), map_zero]

/-- Any exact power-series decomposition of a polynomial taking the
specified values gives a formal decomposition on the same directions.
The polynomial need not be homogeneous off the specified set. -/
theorem formalSOS_of_mvPowerSeries
    (L : σ → V →L[ℝ] ℝ) (P : MvPolynomial σ ℝ) (s : Fin m → MvPowerSeries σ ℝ)
    (hp : ∀ x d, ok x d → eval (fun j => L j x) P = d)
    (hs : ∑ i, (s i)^2 = (P : MvPowerSeries σ ℝ))
    (hscale : ∀ x d, ok x d → ∀ t : ℝ, ok (t • x) (t^(2*h)*d)) :
    FormalSOS ok h m := by
  refine ⟨fun i n x => eval (fun j => L j x) (degreePart n (s i)),
    fun i n => isForm_degreePart L n (s i), ?_⟩
  intro x d hx n
  let u := fun j => L j x
  have hline : ∀ r : ℝ, eval (r • u) P = r^(2*h) * d := by
    intro r
    have he : r • u = (fun j => L j (r • x)) := by
      ext j
      exact ((L j).map_smul r x).symm
    rw [he]
    exact hp _ _ (hscale x d hx r)
  rw [← eval_component P u hline n, ← part_coe, ← hs]
  simp only [map_sum, sq, part_mul, map_mul, u]

end Arnold1988_24
