module

public import Statement
public import Hessian
public import Simple

/-!
# A bounded positive Hessian region with one elliptic special point

The determinant has the same sign as R locally along the boundary of
the component. Its derivative there is a positive multiple of dR.
Away from the origin the restriction of the Hessian to the tangent
line is positive definite. At the origin the lift has a simple focus.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6

open Filter Topology
open scoped ContDiff

theorem det_boundary {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0) :
    D (graph F e) p = 0 := by
  rw [det_eq he p (by rw [hp,add_zero]; exact he.ne'), hp, zero_mul]

theorem det_derivative {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0) (u : Plane) :
    fderiv ℝ (D (graph F e)) p u = (nx p*u.1 + ny p*u.2) * factor e p := by
  have h : e + R p ≠ 0 := by rw [hp, add_zero]; exact he.ne'
  apply level_derivative (smooth_graph smooth_F he) (factor_diff h) hp _ u
  have hn := (continuousAt_const (y := e) |>.add (smooth_R.continuous.continuousAt
    (x := p))).eventually_ne h
  exact hn.mono fun q hq => det_eq he q hq

theorem det_regular {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0)
    (hb : 0 < factor e p) : fderiv ℝ (D (graph F e)) p ≠ 0 := by
  intro h
  rcases normal_ne_zero p hp with hx|hy
  · have eq := det_derivative he hp X
    rw [h] at eq
    simp [X,hx,hb.ne'] at eq
  · have eq := det_derivative he hp Y
    rw [h] at eq
    simp [Y,hy,hb.ne'] at eq

/-- On a level tangent the rank-one correction vanishes identically. -/
theorem restricted_hessian {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0)
    {u : Plane} (ht : nx p * u.1 + ny p * u.2 = 0) :
    fderiv ℝ (fderiv ℝ (graph F e)) p u u =
      v p * u.1^2 + (p.1 * u.1 + u.2)^2 := by
  obtain ⟨hxx,hxy,hyy⟩ := entries he p (by rw [hp,add_zero]; exact he.ne')
  rw [hessian_apply (smooth_graph smooth_F he), hxx,hxy,hyy]
  simp only [baseXX,baseXY,baseYY,scale_zero he hp,k2_one,hp,zero_mul,add_zero]
  calc
    _ = v p * u.1^2 + (p.1*u.1 + u.2)^2 - F p * (nx p*u.1 + ny p*u.2)^2 := by ring
    _ = _ := by rw [ht]; ring

theorem tangent_positive {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0)
    (hne : p ≠ 0) {u : Plane} (hu : u ≠ 0) (ht : nx p * u.1 + ny p * u.2 = 0) :
    0 < fderiv ℝ (fderiv ℝ (graph F e)) p u u := by
  rw [restricted_hessian he hp ht]
  by_cases hx : u.1 = 0
  · have hy : u.2 ≠ 0 := fun h => hu (Prod.ext hx h)
    simpa [hx] using sq_pos_of_ne_zero hy
  exact add_pos_of_pos_of_nonneg (mul_pos (v_pos hp.ge hne) (sq_pos_of_ne_zero hx)) (sq_nonneg _)

theorem hessian_ne_zero {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0) :
    fderiv ℝ (fderiv ℝ (graph F e)) p ≠ 0 := by
  intro h
  by_cases hz : p = 0
  · subst p
    have h1 := contact_YY he
    rw [pd_pd_eq (smooth_graph smooth_F he), h] at h1
    exact zero_ne_one h1
  have hn : (-ny p, nx p) ≠ (0 : Plane) := by
    have := normal_ne_zero p hp
    simp only [ne_eq, Prod.mk_eq_zero, neg_eq_zero, not_and]
    exact fun hy => this.resolve_right (not_not.mpr hy)
  have ht := tangent_positive he hp hz hn (by dsimp; ring)
  rw [h] at ht
  exact lt_irrefl _ ht

theorem special_iff {e : ℝ} (he : 0 < e) {p : Plane} (hp : R p = 0)
    (hb : 0 < factor e p) : Special (graph F e) p ↔ p = 0 := by
  constructor
  · rintro ⟨_,u,hu,ht,hk⟩
    by_contra hne
    rw [det_derivative he hp] at ht
    have pos := tangent_positive he hp hne hu ((mul_eq_zero.mp ht).resolve_right hb.ne')
    rw [hk] at pos
    exact lt_irrefl _ pos
  · rintro rfl
    refine ⟨det_boundary he hp, X, by simp [X], (simple_jet he).1, ?_⟩
    apply ContinuousLinearMap.ext
    intro w
    rw [hessian_apply (smooth_graph smooth_F he)]
    simp only [xx, xy, contact_XX he, contact_XY he]
    simp [X]

theorem lifted_focus {e : ℝ} (he : 0 < e) :
    IsFocusAtOrigin (xx (graph F e)) (xy (graph F e)) (yy (graph F e)) := by
  have hf := smooth_graph smooth_F he
  exact focus_of_jet _ _ _ (smooth_pd X (smooth_pd X hf)) (smooth_pd X (smooth_pd Y hf))
    (smooth_pd Y (smooth_pd Y hf)) (contact_XX he) (contact_XY he) (contact_YY he)
    (contact_XXX he) (contact_YXX he) (contact_XXY he) (contact_XXXX he)

/-- For all sufficiently small positive parameters every stated property
holds on the same bounded component. -/
theorem one_focus_family : ∀ᶠ e in 𝓝[>] (0 : ℝ), OneFocusOval (graph F e) region := by
  filter_upwards [factor_positive, self_mem_nhdsWithin] with e hb he
  change 0 < e at he
  have hf := smooth_graph smooth_F he
  have hpos : ∀ p ∈ region, 0 < D (graph F e) p := by
    intro p hp
    change 0 < R p at hp
    rw [det_eq he p (add_pos he hp).ne']
    exact mul_pos hp (hb p hp.le)
  have hz : ∀ p ∈ oval, D (graph F e) p = 0 := fun _ hp => det_boundary he hp
  have hy := positive_vertical (xx (graph F e)) (xy (graph F e)) (yy (graph F e))
    (smooth_pd Y (smooth_pd Y hf)).continuous (contact_YY he) hpos
  obtain ⟨hx,_,ht,ht'⟩ := simple_jet he
  refine {
    smooth := hf
    domain_open := open_region
    domain_connected := connected_region
    bounded := bounded_region
    component := region_component _ hpos hz
    positive_det := hpos
    positive_definite := fun p hp => hessian_positive hf (hpos p hp) (hy p hp)
    boundary_connected := frontier_region.symm ▸ connected_oval
    round_coordinates := ⟨straighten, smooth_straighten, smooth_straighten_symm,
      region_preimage, frontier_region.trans oval_preimage⟩
    regular := ?_
    origin := by rw [frontier_region]; exact zero_oval
    unique_special := ?_
    horizontal := ⟨contact_XX he, contact_XY he, contact_YY he, hx⟩
    simple_contact := ⟨ht, by rw [ht']; exact one_ne_zero⟩
    focus := lifted_focus he
  }
  · rw [frontier_region]
    intro p hp
    change R p = 0 at hp
    exact ⟨hz p hp, det_regular he hp (hb p hp.ge), hessian_ne_zero he hp⟩
  · rw [frontier_region]
    intro p hp
    change R p = 0 at hp
    exact special_iff he hp (hb p hp.ge)

/-- Existence with one simple elliptic focus and no other special point. -/
theorem panov_existence : PanovExistence := by
  obtain ⟨e,he⟩ := one_focus_family.exists
  exact ⟨graph F e, region, he⟩

end Arnold1997_6
