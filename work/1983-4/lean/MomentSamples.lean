module
public import MomentPatterns
public import MomentRoots
public import Score
public import StationarySample
public import Reduction

/-!
# Sampling the stationary equations

The ideal includes all stationary points. The sample set discards exactly
the real points on the wall h = 0. Multiplication by h² implements this
filter inside the sum of signs, including for the empty edge product.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Stationary
open MvPolynomial RealZeros
open scoped QuotientGroup Classical

variable {n : ℕ}

def realPoly (f : Poly n) : MvPolynomial (Fin (2*n)) ℝ :=
  MvPolynomial.map (algebraMap ℤ ℝ) f

theorem aeval_realPoly (f : Poly n) (x : Fin (2*n) → ℝ) :
    aeval x (realPoly f) = aeval x f := by
  rw [aeval_eq_eval]
  exact eval_map _ _ _

def rhs (c : Fin n → Fin n) (i : Fin (2*n)) : MvPolynomial (Fin (2*n)) ℝ :=
  realPoly (pderiv i ((h c)^2))

theorem rhs_degree (c : Fin n → Fin n) (i : Fin (2*n)) :
    (rhs c i).totalDegree < 2 * H c + 1 := by
  rw [rhs, realPoly, ← pderiv_map, map_pow]
  exact pderiv_degree ((homogeneous_h c).map (algebraMap ℤ ℝ)) i

theorem aeval_rhs (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) (i : Fin (2*n)) :
    aeval x (rhs c i) = aeval x (pderiv i ((h c)^2)) :=
  aeval_realPoly _ _

def system (c : Fin n → Fin n) : Ideal (MvPolynomial (Fin (2*n)) ℝ) :=
  Reduction.relations (rhs c) (2 * H c + 1)

abbrev AlgebraAt (c : Fin n → Fin n) := MvPolynomial (Fin (2*n)) ℝ ⧸ system c

variable (c : Fin n → Fin n)

instance finite_algebraAt : FiniteDimensional ℝ (AlgebraAt c) :=
  Reduction.finite (rhs c) (rhs_degree c)

def samples : Finset (Fin (2*n) → ℝ) :=
  (points (system c)).filter (fun x => aeval x (h c) ≠ 0)

theorem mem_samples {c : Fin n → Fin n}
    {x : Fin (2*n) → ℝ} : x ∈ samples c ↔
    aeval x (h c) ≠ 0 ∧ ∀ i, aeval x (pderiv i ((h c)^2)) = x i ^ (2*H c+1) := by
  unfold samples
  rw [Finset.mem_filter, and_comm, mem_points_span (system c)
    (fun i => X i ^ (2 * H c + 1) - rhs c i) rfl]
  refine and_congr_right' (forall_congr' fun i => ?_)
  rw [map_sub, map_pow, aeval_X, aeval_rhs, sub_eq_zero, eq_comm]

theorem samples_card_le : (samples c).card ≤ (2*H c+1)^(2*n) := by
  refine (Finset.card_filter_le _ _).trans ?_
  exact (points_card_le (system c)).trans (Reduction.finrank_le (rhs c) (rhs_degree c))

/-- The polynomial weight is defined entirely over the integers. -/
def weightPoly (c : Fin n → Fin n) (J : Finset (Fin n × Fin n)) : Poly n :=
  (h c)^2 * ∏ e ∈ J, p c e

theorem sum_weightPoly (J : Finset (Fin n × Fin n)) :
    (∑ x ∈ points (system c), sgn (aeval x (weightPoly c J))) =
      ∑ x ∈ samples c, ∏ e ∈ J, sgn (aeval x (p c e)) := by
  rw [samples, Finset.sum_filter]
  refine Finset.sum_congr rfl ?_
  intro x _
  simp only [weightPoly, map_mul, map_pow, map_prod]
  by_cases hh : aeval x (h c) = 0
  · simp [hh]
  · rw [ite_eq_left hh, sgn_mul, sgn_pos (sq_pos_of_ne_zero hh), one_mul, sgn_prod]

end Arnold1983_4.Stationary
