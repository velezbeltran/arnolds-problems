module
public import EncodeSimple
public import StationaryPolynomial
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Topology.Instances.Matrix

/-!
# Open conditions on closed balls

A strict maximum gives a closed ball on which the center beats every
boundary point. A maximum of the restriction to such a ball is interior.
If the Hessian is also nonsingular at the center, the ball can be taken
small enough for nonsingularity to hold throughout the ball. Both
properties of a fixed ball persist under small perturbations.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Regular
open MvPolynomial Filter Topology Metric

variable {n : ℕ} {f : MvPolynomial (Fin n) ℝ} {x : Fin n → ℝ}

def hess (f : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => eval x (pderiv j (pderiv i f))

theorem nonsingular_iff_det : nonsingular f x ↔ (hess f x).det ≠ 0 := by
  constructor
  · intro h he
    obtain ⟨v, hn, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr he
    exact hn (h v (fun i => congrFun hv i))
  · intro h v hv
    by_contra hn
    exact h (Matrix.exists_mulVec_eq_zero_iff.mp ⟨v, hn, funext hv⟩)

private theorem poly_cont (p : MvPolynomial (Fin n) ℝ) :
    Continuous (fun x => eval x p) := (Arnold1983_4.Stationary.differentiable_eval p).continuous

theorem nonsingular_near (hx : nonsingular f x) :
    ∀ᶠ y in 𝓝 x, nonsingular f y := by
  have hc : Continuous (hess f) := continuous_matrix fun i j =>
    poly_cont (pderiv j (pderiv i f))
  simp only [nonsingular_iff_det] at hx ⊢
  exact hc.matrix_det.continuousAt.eventually_ne hx

private theorem nonsingular_perturb (hx : nonsingular f x) (q : MvPolynomial (Fin n) ℝ) :
    ∀ᶠ z : ℝ × (Fin n → ℝ) in 𝓝 (0, x), nonsingular (f - C z.1 * q) z.2 := by
  have hc : Continuous (fun z : ℝ × (Fin n → ℝ) => hess (f - C z.1 * q) z.2) := by
    apply continuous_matrix
    intro i j
    simp only [hess, Matrix.of_apply, map_sub, pderiv_C_mul, map_mul, eval_C]
    exact ((poly_cont _).comp continuous_snd).sub
      (continuous_fst.mul ((poly_cont _).comp continuous_snd))
  simp only [nonsingular_iff_det] at hx ⊢
  exact hc.matrix_det.continuousAt.eventually_ne (by simpa using hx)

variable {U : Set (Fin n → ℝ)} {processed : Prop}

/-- The last condition is imposed only in the neighborhoods already processed. -/
def Gap (f : MvPolynomial (Fin n) ℝ) (U : Set (Fin n → ℝ)) (processed : Prop) : Prop :=
  ∃ (x : Fin n → ℝ) (r : ℝ), 0 < r ∧ closedBall x r ⊆ U ∧
    (∀ y ∈ sphere x r, eval y f < eval x f) ∧
    (processed → ∀ y ∈ closedBall x r, nonsingular f y)

theorem Gap.of_strict (hu : U ∈ 𝓝 x)
    (hm : ∀ᶠ y in 𝓝 x, y ≠ x → eval y f < eval x f)
    (hn : processed → nonsingular f x) : Gap f U processed := by
  have hs : ∀ᶠ y in 𝓝 x, processed → nonsingular f y := by
    by_cases h : processed
    · exact (nonsingular_near (hn h)).mono fun _ h' _ => h'
    · exact Eventually.of_forall fun _ hp => False.elim (h hp)
  obtain ⟨r, hr, h⟩ := nhds_basis_closedBall.mem_iff.mp
    ((eventually_mem_set.mpr hu).and (hm.and hs))
  refine ⟨x, r, hr, fun _ hy => (h hy).1, ?_, fun hp _ hy => (h hy).2.2 hp⟩
  intro y hy
  apply (h (sphere_subset_closedBall hy)).2.1
  rintro rfl
  simp at hy
  exact hr.ne hy

theorem Gap.interior (h : Gap f U processed) :
    ∃ y, U ∈ 𝓝 y ∧ IsLocalMax (fun z => eval z f) y ∧ (processed → nonsingular f y) := by
  obtain ⟨x, r, hr, hu, hb, hn⟩ := h
  have hx : x ∈ closedBall x r := mem_closedBall_self hr.le
  obtain ⟨y, hy, hm⟩ := (isCompact_closedBall x r).exists_isMaxOn ⟨x,hx⟩
    (poly_cont f).continuousOn
  have hi : y ∈ ball x r := by
    refine mem_ball.mpr ((mem_closedBall.mp hy).lt_of_ne fun he => ?_)
    exact (hb y (mem_sphere.mpr he)).not_ge (hm hx)
  have hv : closedBall x r ∈ 𝓝 y :=
    mem_of_superset (isOpen_ball.mem_nhds hi) ball_subset_closedBall
  exact ⟨y, mem_of_superset hv hu, hm.isLocalMax hv, fun hp => hn hp y hy⟩

/-- The same closed ball preserves a strict boundary gap and any required
nonsingularity for all sufficiently small perturbations in a given direction. -/
theorem Gap.persists (h : Gap f U processed) (q : MvPolynomial (Fin n) ℝ) :
    ∀ᶠ t : ℝ in 𝓝 0, Gap (f - C t * q) U processed := by
  obtain ⟨x, r, hr, hu, hb, hn⟩ := h
  have boundary : ∀ᶠ t : ℝ in 𝓝 0, ∀ y ∈ sphere x r,
      eval y (f - C t * q) < eval x (f - C t * q) := by
    apply (isCompact_sphere x r).eventually_forall_of_forall_eventually
    intro y hy
    have hc : Continuous (fun z : ℝ × (Fin n → ℝ) => eval z.2 (f - C z.1 * q)) := by
      simp only [map_sub, map_mul, eval_C]
      exact ((poly_cont f).comp continuous_snd).sub
        (continuous_fst.mul ((poly_cont q).comp continuous_snd))
    have hc' : Continuous (fun z : ℝ × (Fin n → ℝ) => eval x (f - C z.1 * q)) :=
      hc.comp (continuous_fst.prodMk continuous_const)
    exact hc.continuousAt.eventually_lt hc'.continuousAt (by simpa using hb y hy)
  have interior : ∀ᶠ t : ℝ in 𝓝 0, ∀ y ∈ closedBall x r,
      processed → nonsingular (f - C t * q) y := by
    apply (isCompact_closedBall x r).eventually_forall_of_forall_eventually
    intro y hy
    by_cases hp : processed
    · exact (nonsingular_perturb (hn hp y hy) q).mono fun _ he _ => he
    · exact Eventually.of_forall fun _ h' => False.elim (hp h')
  filter_upwards [boundary, interior] with t ht he
  exact ⟨x, r, hr, hu, ht, fun hp y hy => he y hy hp⟩

end Arnold1983_5.Regular
