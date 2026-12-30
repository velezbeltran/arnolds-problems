module
public import MultiTrace
public import Penalty
import Mathlib.Tactic.Ring

/-!
# A real zero test by two polynomial matrices

The principal test 'positive' has no real inputs, no root finding
and no quantifier elimination. Integer leading coefficients suffice.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Direct
open MvPolynomial Arnold1983_4
open scoped Classical

variable {m : ℕ} (p : MvPolynomial (Fin m) ℤ)

def B : Coef := Polynomial.C Polynomial.X
def T : Coef := Polynomial.X

@[simp] theorem specialize_B (b t : ℝ) : specialize b t B = b := by
  simp [specialize,B,inner]

@[simp] theorem specialize_T (b t : ℝ) : specialize b t T = t := by
  simp [specialize,T]

def order := 2 * p.totalDegree + 1

theorem even_order : Even (order p + 1) :=
  ⟨p.totalDegree+1,by unfold order; omega⟩

def liftZ (q : MvPolynomial (Fin m) ℤ) : MvPolynomial (Fin m) Coef :=
  MvPolynomial.map (Int.castRingHom Coef) q

def rhs (i : Fin m) : MvPolynomial (Fin m) Coef :=
  C (-(T^2)) * liftZ (pderiv i (p^2))

theorem rhs_degree (i : Fin m) : (rhs p i).totalDegree < order p := by
  refine (totalDegree_mul _ _).trans_lt ?_
  rw [totalDegree_C,zero_add]
  apply Nat.lt_succ_of_le
  apply Finset.sup_le
  intro a ha
  have ha' : a ∈ (pderiv i (p^2)).support := support_map_subset (Int.castRingHom Coef) _ ha
  have hh : a + Finsupp.single i 1 ∈ (p^2).support := by
    rw [mem_support_iff]
    intro hz
    exact mem_support_iff.mp ha' (by rw [coeff_pderiv,hz,zero_mul])
  have h : (a + Finsupp.single i 1).degree ≤ 2*p.totalDegree := (le_totalDegree hh).trans (totalDegree_pow _ 2)
  rw [map_add] at h
  exact le_trans (Nat.le_add_right _ _) h

def weight : MvPolynomial (Fin m) Coef :=
  C B - ((∑ i : Fin m, X i ^ (order p + 1)) +
    C ((((order p : ℕ) : Coef)+1) * T^2) * liftZ p ^ 2)

def real (q : MvPolynomial (Fin m) ℤ) : MvPolynomial (Fin m) ℝ :=
  MvPolynomial.map (algebraMap ℤ ℝ) q

theorem eval_lift (q : MvPolynomial (Fin m) ℤ) (x : Fin m → ℝ) (b t : ℝ) :
    eval₂ (specialize b t) x (liftZ q) = eval x (real q) := by
  rw [liftZ,real,eval₂_map,eval_map]
  have h : (specialize b t).comp (Int.castRingHom Coef) = algebraMap ℤ ℝ :=
    Subsingleton.elim _ _
  rw [h]

def funReal (x : Fin m → ℝ) : ℝ := eval x (real p)

theorem eval_rhs (x : Fin m → ℝ) (b t : ℝ) (i : Fin m) :
    eval₂ (specialize b t) x (rhs p i) = -(t^2) *
      fderiv ℝ (fun y => funReal p y ^ 2) x (Pi.single i 1) := by
  rw [rhs, eval₂_mul, eval₂_C, map_neg, map_pow, specialize_T, eval_lift]
  rw [show real (pderiv i (p^2)) = pderiv i (real p ^ 2) by
    rw [real,real,← pderiv_map,map_pow],Stationary.eval_pderiv]
  simp only [funReal,map_pow]

theorem eval_weight (x : Fin m → ℝ) (b t : ℝ) :
    eval₂ (specialize b t) x (weight p) = b - cost (order p) (funReal p) t x := by
  change eval₂Hom (specialize b t) x _ = _
  have h : eval₂Hom (specialize b t) x (liftZ p) = funReal p x := eval_lift p x b t
  rw [weight,map_sub,map_add,map_sum,map_mul,map_pow,h,eval₂Hom_C,eval₂Hom_C]
  simp [cost,budget]

def value : ℤ :=
  signature (multiMatrix (rhs p) (rhs_degree p) (weight p)) +
  signature (multiMatrix (rhs p) (rhs_degree p) (weight p ^ 2))

def positive : Bool := decide (0 < value p)

theorem value_pass :
    ∀ᶠ z in large, 0 < value p ↔ passes (order p) (funReal p) z.1 z.2 := by
  filter_upwards [eventual_signature (multiMatrix (rhs p) (rhs_degree p) (weight p)),
    eventual_signature (multiMatrix (rhs p) (rhs_degree p) (weight p ^ 2))] with z h1 h2
  rw [value,← h1,← h2,multiMatrix_positive,passes]
  simp only [eval_rhs,eval_weight,sub_pos]

theorem positive_iff : positive p = true ↔ ∃ x : Fin m → ℝ, aeval x p = 0 := by
  have hd : Differentiable ℝ (funReal p) := Stationary.differentiable_eval _
  have he (x : Fin m → ℝ) : aeval x p = funReal p x := by
    rw [funReal,real,eval_map]
    rfl
  simp only [positive,decide_eq_true_eq,he]
  rw [← passes_iff (even_order p) hd]
  constructor
  · intro h
    exact (value_pass p).mono fun _ hi => hi.mp h
  · intro h
    have both := h.and (value_pass p)
    rw [large,Filter.eventually_curry_iff] at both
    obtain ⟨_,ht⟩ := both.exists
    obtain ⟨_,hp,hv⟩ := ht.exists
    exact hv.mpr hp

variable {α : Type} [Fintype α]

def solve (q : MvPolynomial α ℤ) : Bool :=
  positive (rename (Fintype.equivFin α) q)

theorem solve_iff (q : MvPolynomial α ℤ) :
    solve q = true ↔ ∃ x : α → ℝ, aeval x q = 0 := by
  rw [solve,positive_iff]
  simp only [aeval_rename]
  constructor
  · rintro ⟨x,hx⟩
    exact ⟨_,hx⟩
  · rintro ⟨x,hx⟩
    refine ⟨x ∘ (Fintype.equivFin α).symm,?_⟩
    simpa [Function.comp_assoc] using hx

end Arnold1983_5.Direct
