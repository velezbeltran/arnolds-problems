module

public import Dimension
public import Variation
public import JetBasis

/-!
# Projecting the forbidden jets

Use the point and, for corank one, a slope as extra coordinates.
There are three equations in the first case and four in the second.
Variation in the polynomial coefficients alone realizes every target
direction for the derivative of these equations.
-/

@[expose] public section
noncomputable section
namespace Arnold1997_6
open Set Module
open scoped ContDiff

def Small (s : Set Coeff) : Prop := dimH s < finrank ℝ Coeff

theorem Small.union {s t : Set Coeff} (h : Small s) (k : Small t) : Small (s ∪ t) := by
  unfold Small
  rw [dimH_union]
  exact max_lt h k

theorem Small.mono {s t : Set Coeff} (h : Small s) (ht : t ⊆ s) : Small t :=
  lt_of_le_of_lt (dimH_mono ht) h

variable {E V : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  {f ρ : Plane → ℝ}

def badSet (f ρ : Plane → ℝ) (p u w : E → Plane) (g : Jet → V) (valid : Jet → Prop) :=
  {t : Coeff | ∃ z : E, ρ (p z) ≠ 0 ∧
    valid (jet (perturb f ρ t) (p z) (u z) (w z)) ∧
    g (jet (perturb f ρ t) (p z) (u z) (w z)) = 0}

theorem small_bad (hf : ContDiff ℝ ∞ f) (hr : ContDiff ℝ ∞ ρ)
    {p u w : E → Plane} {g : Jet → V} {valid : Jet → Prop}
    (hp : ContDiff ℝ ∞ p) (hu : ContDiff ℝ ∞ u) (hw : ContDiff ℝ ∞ w)
    (hi : ∀ z, (u z).1 * (w z).2 - (u z).2 * (w z).1 ≠ 0)
    (hg : ContDiff ℝ ∞ g)
    (hmove : ∀ j, valid j → ∀ y : V, ∃ k : Jet, ∀ r : ℝ, g (j + r • k) = g j + r • y)
    (hd : finrank ℝ E < finrank ℝ V) :
    Small (badSet f ρ p u w g valid) := by
  let J : Coeff × E → Jet := fun z => jet (perturb f ρ z.1) (p z.2) (u z.2) (w z.2)
  let S := {z : Coeff × E | ρ (p z.2) ≠ 0 ∧ valid (J z) ∧ g (J z) = 0}
  let proj := ContinuousLinearMap.fst ℝ Coeff E
  have hs : ContDiff ℝ ∞ (g ∘ J) := hg.comp (smooth_moving_jet hf hr hp hu hw)
  have surj : ∀ z ∈ S, Function.Surjective (fderiv ℝ (g ∘ J) z) := by
    rintro ⟨t,x⟩ ⟨hpx, hv, _⟩ y
    obtain ⟨k, hk⟩ := hmove _ hv y
    obtain ⟨s, hsk⟩ := jet_surjective hr (p x) (u x) (w x) hpx (hi x) k
    refine ⟨(s,0),affine_direction (hs.differentiable (by simp) _) ?_⟩
    intro r
    simp only [Function.comp_apply, J, Prod.smul_mk, smul_zero, Prod.mk_add_mk, add_zero]
    dsimp only at hsk
    rw [move_jet hf hr, hsk]
    exact hk r
  have hco : 0 < finrank ℝ Coeff := Module.finrank_pos
  have he : finrank ℝ (Coeff × E) < finrank ℝ V + finrank ℝ Coeff := by
    rw [Module.finrank_prod]
    omega
  have hsmall : Small (proj '' S) :=
    dimH_submersion_image_lt proj (fun _ _ => hs.contDiffAt) (fun _ hz => hz.2.2) surj hco he
  refine hsmall.mono ?_
  rintro t ⟨x,hx⟩
  exact ⟨(t,x), hx, rfl⟩

abbrev Triple := ℝ × ℝ × ℝ
abbrev Quad := ℝ × ℝ × ℝ × ℝ

def rankTest (j : Jet) : Triple := (j.1,j.2.1,j.2.2.1)

def singularTest (j : Jet) : Quad :=
  (j.1,j.2.1,j.2.2.2.1,j.2.2.2.2.1)

def resonance (k : ℝ) (j : Jet) : Quad :=
  let (a,b,c,s,t,d) := j
  (a,b,s,c*d-k*t^2)

def rankBad (f ρ : Plane → ℝ) :=
  badSet f ρ id (fun _ => X) (fun _ => Y) rankTest (fun _ => True)

theorem small_rank (hf : ContDiff ℝ ∞ f) (hr : ContDiff ℝ ∞ ρ) : Small (rankBad f ρ) := by
  refine small_bad hf hr contDiff_id contDiff_const contDiff_const ?_ ?_ ?_ ?_
  · intro z
    norm_num [X,Y]
  · unfold rankTest
    fun_prop
  · rintro j _ ⟨x,y,z⟩
    exact ⟨(x,y,z,0,0,0),fun _ => rfl⟩
  · norm_num [Plane, Triple, Module.finrank_prod]

abbrev FrameMap := (Plane × ℝ) → Plane

def chartBad (f ρ : Plane → ℝ) (u : FrameMap) (w : Plane) :=
  badSet f ρ Prod.fst u (fun _ => w) singularTest (fun _ => True) ∪
  badSet f ρ Prod.fst u (fun _ => w) (resonance 3) (fun j => j.2.2.1 ≠ 0) ∪
  badSet f ρ Prod.fst u (fun _ => w) (resonance (25/8)) (fun j => j.2.2.1 ≠ 0)

theorem small_chart (hf : ContDiff ℝ ∞ f) (hr : ContDiff ℝ ∞ ρ)
    (u : FrameMap) (w : Plane) (hu : ContDiff ℝ ∞ u)
    (hi : ∀ z, (u z).1 * w.2 - (u z).2 * w.1 ≠ 0) :
    Small (chartBad f ρ u w) := by
  have hd : finrank ℝ (Plane × ℝ) < finrank ℝ Quad := by
    norm_num [Plane, Quad, Module.finrank_prod]
  have reson (k : ℝ) : Small (badSet f ρ Prod.fst u (fun _ => w)
      (resonance k) (fun j => j.2.2.1 ≠ 0)) := by
    refine small_bad hf hr contDiff_fst hu contDiff_const hi ?_ ?_ hd
    · unfold resonance
      fun_prop
    · rintro ⟨a,b,c,s,t,d⟩ (hc : c ≠ 0) ⟨x,y,z,v'⟩
      refine ⟨(x,y,0,z,0,v'/c), fun r => ?_⟩
      simp [resonance]
      field_simp
      ring
  refine Small.union (Small.union ?_ (reson 3)) (reson _)
  refine small_bad hf hr contDiff_fst hu contDiff_const hi ?_ ?_ hd
  · unfold singularTest
    fun_prop
  · rintro j _ ⟨x,y,z,v'⟩
    exact ⟨(x,y,0,z,v',0),fun _ => rfl⟩

/-- Outside a chart's three exceptional projections, no forbidden
corank-one jet is possible. -/
theorem chart_good {t : Coeff} {u : FrameMap} {w : Plane} (h : t ∉ chartBad f ρ u w)
    (z : Plane × ℝ) (hp : ρ z.1 ≠ 0) :
    GoodJet (jet (perturb f ρ t) z.1 (u z) w) := by
  generalize hj : jet (perturb f ρ t) z.1 (u z) w = j
  obtain ⟨a,b,c,s,r,d⟩ := j
  change a = 0 → b = 0 → s = 0 → r ≠ 0 ∧ c*d ≠ 3*r^2 ∧ 8*c*d ≠ 25*r^2
  rintro rfl rfl rfl
  have hr : r ≠ 0 := by
    rintro rfl
    apply h
    refine Or.inl (Or.inl ⟨z,hp,trivial,?_⟩)
    dsimp only
    rw [hj]
    rfl
  refine ⟨hr,?_⟩
  by_cases hc : c = 0
  · subst c
    constructor <;> nlinarith [sq_pos_of_ne_zero hr]
  constructor
  · intro he
    apply h
    refine Or.inl (Or.inr ⟨z,hp,?_,?_⟩)
    · dsimp only
      rw [hj]
      exact hc
    · dsimp only
      rw [hj]
      simp [resonance,he]
  · intro he
    apply h
    refine Or.inr ⟨z,hp,?_,?_⟩
    · dsimp only
      rw [hj]
      exact hc
    · dsimp only
      rw [hj]
      have he' : c*d - 25/8*r^2 = 0 := by linarith
      rw [resonance]
      exact Prod.ext rfl (Prod.ext rfl (Prod.ext rfl he'))

/-- Simultaneous genericity at every point with nonzero multiplier.
There are only seven exceptional projections, each of dimension strictly
less than the parameter space. -/
theorem dense_general (hf : ContDiff ℝ ∞ f) (hr : ContDiff ℝ ∞ ρ) :
    Dense {t : Coeff | ∀ p : Plane, ρ p ≠ 0 → GeneralAt (perturb f ρ t) p} := by
  let u : FrameMap := fun z => (1,z.2)
  let v' : FrameMap := fun z => (z.2,1)
  have hu := small_chart hf hr u Y (by unfold u; fun_prop) (by simp [u,Y])
  have hv := small_chart hf hr v' X (by unfold v'; fun_prop) (by simp [v',X])
  have hs := (small_rank hf hr).union (hu.union hv)
  refine (dense_compl_of_dimH_lt_finrank hs).mono ?_
  intro t ht p hp
  have ha : t ∉ rankBad f ρ := fun h => ht (Or.inl h)
  have hb : t ∉ chartBad f ρ u Y := fun h => ht (Or.inr (Or.inl h))
  have hc : t ∉ chartBad f ρ v' X := fun h => ht (Or.inr (Or.inr h))
  refine ⟨?_,fun m => chart_good hb (p,m) hp,fun m => chart_good hc (p,m) hp⟩
  by_contra! he
  exact ha ⟨p,hp,trivial,Prod.ext he.1 (Prod.ext he.2.1 he.2.2)⟩

end Arnold1997_6
