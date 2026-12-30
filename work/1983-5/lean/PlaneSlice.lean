module
public import Results
public import Mathlib.Algebra.MvPolynomial.Funext

/-! # Restriction to two rays and extraction of the middle block -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial
abbrev Pt := Fin 2 → ℝ
abbrev Vars := Fin 2 ⊕ Fin 2
abbrev PairPoly := MvPolynomial Vars ℝ
abbrev Pow4 := Vars →₀ ℕ
abbrev Poly2 := MvPolynomial (Fin 2) ℝ

def coord (t s : ℝ) : Vars → Poly2 :=
  Sum.elim ![X 0 * C t, X 0] ![X 1 * C s, X 1]

def slice (t s : ℝ) : PairPoly →+* Poly2 := eval₂Hom C (coord t s)

def ldeg (e : Pow4) := e (.inl 0) + e (.inl 1)
def rdeg (e : Pow4) := e (.inr 0) + e (.inr 1)

theorem deg_sum (e : Pow4) : e.degree = ldeg e + rdeg e := by
  rw [Finsupp.degree_eq_sum,Fintype.sum_sum_type,Fin.sum_univ_two,Fin.sum_univ_two]
  rfl

theorem slice_eval (t s : ℝ) (p : PairPoly) (x : Pt) :
    eval x (slice t s p) = eval (Sum.elim ![x 0*t,x 0] ![x 1*s,x 1]) p := by
  induction p using MvPolynomial.induction_on with
  | C a => simp [slice]
  | add a b ha hb => simp [ha,hb]
  | mul_X a i ha =>
    rw [map_mul,map_mul,map_mul,ha]
    congr 1
    cases i with
    | inl i => fin_cases i <;> simp [slice, coord]
    | inr i => fin_cases i <;> simp [slice, coord]

theorem slice_deg (t s : ℝ) (p : PairPoly) :
    (slice t s p).totalDegree ≤ p.totalDegree := by
  conv_lhs => rw [slice, p.as_sum, map_sum]
  apply (totalDegree_finsetSum _ _).trans
  apply Finset.sup_le
  intro e he
  rw [eval₂Hom_monomial,Finsupp.prod]
  refine (totalDegree_mul _ _).trans ?_
  rw [totalDegree_C,zero_add]
  refine (totalDegree_finsetProd _ _).trans ((Finset.sum_le_sum ?_).trans (le_totalDegree he))
  intro i _
  apply (totalDegree_pow _ _).trans
  have h : (coord t s i).totalDegree ≤ 1 := by
    cases i with
    | inl i =>
      fin_cases i
      · exact (totalDegree_mul _ _).trans (by simp)
      · simp [coord]
    | inr i =>
      fin_cases i
      · exact (totalDegree_mul _ _).trans (by simp)
      · simp [coord]
  exact (Nat.mul_le_mul_left _ h).trans_eq (Nat.mul_one _)

def bi (a b : ℕ) : Fin 2 →₀ ℕ := Finsupp.single 0 a + Finsupp.single 1 b

theorem slice_mono (t s : ℝ) (e : Pow4) (a : ℝ) :
    slice t s (monomial e a) =
      monomial (bi (ldeg e) (rdeg e)) (a * t ^ e (.inl 0) * s ^ e (.inr 0)) := by
  rw [slice,eval₂Hom_monomial,Finsupp.prod_fintype _ _ (by simp), Fintype.prod_sum_type,
    Fin.prod_univ_two, Fin.prod_univ_two, bi, monomial_add_single,
    ← zero_add (Finsupp.single (0 : Fin 2) (ldeg e)), monomial_add_single, monomial_zero']
  simp only [coord, Sum.elim_inl,Sum.elim_inr,Matrix.cons_val_zero, Matrix.cons_val_one,
    ldeg,rdeg,map_mul,map_pow,pow_add,mul_pow]
  ring

theorem bi_inj {i j u v} : bi i j = bi u v ↔ i = u ∧ j = v := by
  constructor
  · intro h
    constructor
    · simpa [bi,Finsupp.single_apply] using DFunLike.congr_fun h 0
    · simpa [bi,Finsupp.single_apply] using DFunLike.congr_fun h 1
  · rintro ⟨rfl,rfl⟩; rfl

def middle (m : ℕ) (p : PairPoly) (t s : ℝ) : ℝ :=
  (slice t s p).coeff (bi m m)

theorem middle_eq (m : ℕ) (p : PairPoly) (t s : ℝ) :
    middle m p t s = ∑ e ∈ p.support, if m = ldeg e ∧ m = rdeg e then
      p.coeff e * t ^ e (.inl 0) * s ^ e (.inr 0) else 0 := by
  unfold middle
  conv_lhs => rw [p.as_sum,map_sum,coeff_sum]
  simp only [slice_mono,coeff_monomial,bi_inj]

theorem eval_pair (p : PairPoly) (x y : Pt) :
    eval (Sum.elim x y) p =
      ∑ e ∈ p.support, p.coeff e * (x 0 ^ e (.inl 0) * x 1 ^ e (.inl 1)) *
        (y 0 ^ e (.inr 0) * y 1 ^ e (.inr 1)) := by
  conv_lhs => rw [p.as_sum,map_sum]
  apply Finset.sum_congr rfl
  intro e _
  rw [eval_monomial,Finsupp.prod_fintype _ _ (by simp), Fintype.prod_sum_type,
    Fin.prod_univ_two, Fin.prod_univ_two]
  simp [mul_assoc]

open Filter Topology
theorem continuous_middle (m : ℕ) (p : PairPoly) (t : ℝ) :
    Continuous (middle m p t) := by
  rw [funext (middle_eq m p t)]
  apply continuous_finsetSum
  intro i _
  by_cases h : m = ldeg i ∧ m = rdeg i
  · simp only [ite_eq_left_of_eq_true _ _ (eq_true h)]; fun_prop
  · simp only [ite_eq_right_of_eq_false _ _ (eq_false h)]; fun_prop

end Arnold1983_5.Plane
