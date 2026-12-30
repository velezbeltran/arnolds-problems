module
public import RegularBalls
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.Tactic.Positivity

/-!
# Preserving strict maxima while making the selected Hessians nonsingular

Work in pairwise disjoint neighborhoods. Subtracting a sufficiently small
positive multiple of the squared distance from a chosen maximizer makes
it strict and shifts the Hessian by a scalar matrix. The scalar can
avoid the finitely many eigenvalues of the Hessian. Conditions already
secured on compact balls are retained at each step.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Filter Topology MvPolynomial

namespace Regular
variable {n d k : ℕ} {f : MvPolynomial (Fin n) ℝ} {x : Fin n → ℝ}

def squares (x : Fin n → ℝ) : MvPolynomial (Fin n) ℝ :=
  ∑ i, (X i - C (x i)) ^ 2

theorem squares_degree (x : Fin n → ℝ) : (squares x).totalDegree ≤ 2 := by
  apply (totalDegree_finsetSum _ _).trans
  apply Finset.sup_le
  intro i _
  apply (totalDegree_pow _ _).trans
  have he : (X i - C (x i)).totalDegree ≤ 1 :=
    (totalDegree_sub_C_le _ _).trans_eq (totalDegree_X i)
  omega

theorem squares_pos {y : Fin n → ℝ} (h : y ≠ x) : 0 < eval y (squares x) := by
  obtain ⟨i,hi⟩ : ∃ i, y i ≠ x i := by
    by_contra! he
    exact h (funext he)
  simp only [squares, map_sum, map_pow, map_sub, eval_C, eval_X]
  exact Finset.sum_pos' (fun _ _ => sq_nonneg _)
    ⟨i, Finset.mem_univ i, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

theorem squares_strict (h : IsLocalMax (fun y => eval y f) x) {t : ℝ} (ht : 0 < t) :
    ∀ᶠ y in 𝓝 x, y ≠ x → eval y (f - C t * squares x) < eval x (f - C t * squares x) := by
  have hx : eval x (squares x) = 0 := by simp [squares]
  filter_upwards [h] with y hy hne
  rw [map_sub, map_sub, map_mul, map_mul, eval_C, eval_C, hx, mul_zero, sub_zero]
  exact (sub_lt_self _ (mul_pos ht (squares_pos hne))).trans_le hy

theorem squares_pderiv (x : Fin n → ℝ) (i : Fin n) :
    pderiv i (squares x) = 2 * (X i - C (x i)) := by
  simp [squares, map_sum, pderiv_X, Pi.single_apply, mul_ite]

theorem hess_shift (t : ℝ) :
    hess (f - C t * squares x) x = hess f x - (t * 2) • 1 := by
  ext i j
  simp [hess, squares_pderiv, pderiv_X, Pi.single_apply,
    Matrix.one_apply, mul_ite, eq_comm]
  split <;> simp

theorem nonsingular_shift (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) :
    ∀ᶠ t : ℝ in 𝓝[>] 0, nonsingular (f - C t * squares x) x := by
  let A : Module.End ℝ (Fin n → ℝ) := (hess f x).mulVecLin
  let S := {t : ℝ | A.HasEigenvalue (t * 2)}
  have hS : S.Finite :=
    Set.Finite.preimage (f := fun t : ℝ => t * 2)
      (mul_left_injective₀ (by positivity)).injOn A.finite_hasEigenvalue
  have hsmall : (S \ {0})ᶜ ∈ 𝓝 (0 : ℝ) :=
    hS.sdiff.isClosed.isOpen_compl.mem_nhds (by simp)
  have hpos : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t := self_mem_nhdsWithin
  filter_upwards [mem_nhdsWithin_of_mem_nhds hsmall, hpos] with t ht hp
  rw [nonsingular_iff_det, hess_shift]
  intro h
  obtain ⟨v, hv, he⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h
  rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at he
  apply ht
  refine ⟨?_, hp.ne'⟩
  exact Module.End.hasEigenvalue_of_hasEigenvector (f := A) (μ := t * 2)
    (Module.End.hasEigenvector_iff.mpr ⟨Module.End.mem_eigenspace_iff.mpr he, hv⟩)

/-- Retain one particular top-degree coefficient. This matters when d = 2. -/
theorem exact_shift (hd : f.totalDegree = d) (hd2 : 2 ≤ d) (x : Fin n → ℝ) :
    ∀ᶠ t : ℝ in 𝓝 0, (f - C t * squares x).totalDegree = d := by
  have hne : f.support.Nonempty := by
    apply Finset.ne_empty_iff_nonempty.mp
    intro he
    rw [totalDegree, he, Finset.sup_empty] at hd
    change 0 = d at hd
    omega
  obtain ⟨m, hm, he⟩ := Finset.exists_mem_eq_sup f.support hne Finsupp.degree
  change f.totalDegree = m.degree at he
  have hc : Continuous (fun t : ℝ => f.coeff m - t * (squares x).coeff m) :=
    continuous_const.sub (continuous_id.mul continuous_const)
  have hp : f.coeff m - 0 * (squares x).coeff m ≠ 0 := by
    simpa using (mem_support_iff.mp hm)
  filter_upwards [hc.continuousAt.eventually_ne hp] with t ht
  apply le_antisymm
  · apply (totalDegree_sub _ _).trans
    refine max_le hd.le ((totalDegree_mul _ _).trans ?_)
    rw [totalDegree_C, zero_add]
    exact (squares_degree x).trans hd2
  · have hs : m ∈ (f - C t * squares x).support := by
      rwa [mem_support_iff, AddMonoidAlgebra.coeff_sub_apply, coeff_C_mul]
    exact (hd.symm.trans he).le.trans (le_totalDegree hs)

/-- Process one neighborhood at a time. At each stage all boundary
gaps remain strict and nonsingularity persists in the processed balls. -/
theorem process (hd : f.totalDegree = d) (hd2 : 2 ≤ d) (U : Fin k → Set (Fin n → ℝ))
    (hU : ∀ i, Gap f (U i) False) (s : Finset (Fin k)) :
    ∃ g : MvPolynomial (Fin n) ℝ, g.totalDegree = d ∧ ∀ i, Gap g (U i) (i ∈ s) := by
  induction s using Finset.induction_on with
  | empty => exact ⟨f, hd, by simpa using hU⟩
  | @insert i s _ ih =>
    obtain ⟨g, hg, hall⟩ := ih
    obtain ⟨x, hx, hm, _⟩ := (hall i).interior
    have ha : ∀ᶠ t : ℝ in 𝓝 0, ∀ j, Gap (g - C t * squares x) (U j) (j ∈ s) :=
      eventually_all.mpr fun j => (hall j).persists _
    have hp : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t := self_mem_nhdsWithin
    obtain ⟨t, ht, hn, he, hb⟩ :=
      (hp.and ((nonsingular_shift g x).and
        (((exact_shift hg hd2 x).and ha).filter_mono nhdsWithin_le_nhds))).exists
    refine ⟨g - C t * squares x, he, fun j => ?_⟩
    by_cases hji : j = i
    · subst j
      exact Gap.of_strict hx (squares_strict hm ht) (fun _ => hn)
    · simpa only [Finset.mem_insert, hji, false_or] using hb j

end Regular

/-- For any finite list of strict maxima, there is a polynomial of the
same degree with that many distinct local maxima having trivial Hessian
kernel. The new polynomial need not preserve the other critical points. -/
theorem regularize {n d k : ℕ} {f : MvPolynomial (Fin n) ℝ}
    (hd : f.totalDegree = d) (hd2 : 2 ≤ d)
    {x : Fin k → Fin n → ℝ} (hinj : Function.Injective x)
    (hmax : ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → eval y f < eval (x i) f) :
    ∃ g : MvPolynomial (Fin n) ℝ, g.totalDegree = d ∧
      ∃ y : Fin k → Fin n → ℝ, Function.Injective y ∧
        ∀ i, IsLocalMax (fun z => eval z g) (y i) ∧ nonsingular g (y i) := by
  obtain ⟨U, hu, hdis⟩ := (Set.finite_range x).t2_separation
  have hU (i : Fin k) : Regular.Gap f (U (x i)) False :=
    Regular.Gap.of_strict ((hu _).2.mem_nhds (hu _).1) (hmax i) False.elim
  obtain ⟨g, hg, hall⟩ := Regular.process hd hd2 (U ∘ x) hU Finset.univ
  choose y hy hm hn using fun i => (hall i).interior
  refine ⟨g, hg, y, ?_, fun i => ⟨hm i, hn i (Finset.mem_univ _)⟩⟩
  intro i j he
  apply hinj
  apply hdis.elim (Set.mem_range_self i) (Set.mem_range_self j)
  exact fun h => Set.disjoint_left.mp h (mem_of_mem_nhds (hy i))
    (he.symm ▸ mem_of_mem_nhds (hy j))

end Arnold1983_5
