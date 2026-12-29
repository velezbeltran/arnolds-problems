module
public import DegreeTwo
public import Chord

/-!
# Singularities and exact critical point counts on the astroid

At a degenerate zero z the derivative factors as a tangent circle equation
times a genuine secant. The tangent contributes a double zero. The secant
passes through it exactly at the four axis points, producing a triple zero.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Complex

private theorem slope_two_modes (a b : ℂ) :
    slope (fun w => mode a 1 w + mode b 2 w) =
      (fun w => mode (a*I) 1 w + mode (b*2*I) 2 w) := by
  funext w
  simpa only [slope,Pi.add_def,Nat.cast_one, Nat.cast_ofNat, mul_one] using
    ((hasDerivAt_mode a 1 w).add (hasDerivAt_mode b 2 w)).deriv

private theorem D_eq_two_modes (a : Coeff 1) :
    D a = fun w => mode (a 0) 1 w + mode I 2 w := by
  funext w
  simp [D, wave]

theorem astroid_derivatives (z : Circle) :
    slope (slope (D (astroidChart z))) z = 6*(z:ℂ).re*(z:ℂ).im ∧
    slope (slope (slope (D (astroidChart z)))) z = 6*((z:ℂ).re^2-(z:ℂ).im^2) := by
  simp only [D_eq_two_modes, slope_two_modes]
  have h := unit_circle_eq z
  constructor
  · simp [mode,pow_two]
    linear_combination -2*(z:ℂ).re*(z:ℂ).im * h
  · simp [mode,pow_two]
    linear_combination (2*((z:ℂ).im^2 - (z:ℂ).re^2)) * h

/-- At the four cusps the critical point has multiplicity exactly three. -/
def tripleLocus : Set (Coeff 1) :=
  {a | ∃ z, D a z = 0 ∧ slope (D a) z = 0 ∧ slope (slope (D a)) z = 0}

theorem astroid_triple_iff (z : Circle) :
    astroidChart z ∈ tripleLocus ↔ (z:ℂ).re = 0 ∨ (z:ℂ).im = 0 := by
  constructor
  · rintro ⟨w,hw,h1,h2⟩
    have he := astroidChart.injective ((double_zero_chart _ _).mp ⟨hw,h1⟩)
    obtain rfl := Circle.ext he
    rw [(astroid_derivatives z).1] at h2
    simpa using h2
  · intro h
    have hh := (double_zero_chart (astroidChart z) z).mpr rfl
    exact ⟨z,hh.1,hh.2,by rw [(astroid_derivatives z).1]; simpa using h⟩

theorem triple_count : tripleLocus.ncard = 4 := by
  let A := {z : Circle | (z:ℂ).re = 0 ∨ (z:ℂ).im = 0}
  have he : tripleLocus = (fun z : Circle => astroidChart z) '' A := by
    ext a
    constructor
    · rintro ⟨z,h,h1,h2⟩
      obtain rfl := (double_zero_chart a z).mp ⟨h,h1⟩
      exact ⟨z,(astroid_triple_iff z).mp ⟨z,h,h1,h2⟩,rfl⟩
    · rintro ⟨z,hz,rfl⟩
      exact (astroid_triple_iff z).mpr hz
  have hi : Function.Injective (fun z : Circle => astroidChart z) :=
    fun _ _ h => Circle.ext (astroidChart.injective h)
  rw [he, Set.ncard_image_of_injective _ hi]
  exact axis_count

theorem no_fourfold (a : Coeff 1) (z : Circle) (h : D a z = 0)
    (h1 : slope (D a) z = 0) (h2 : slope (slope (D a)) z = 0) :
    slope (slope (slope (D a))) z ≠ 0 := by
  obtain rfl := (double_zero_chart _ _).mp ⟨h,h1⟩
  have he := (astroid_triple_iff z).mp ⟨z,h,h1,h2⟩
  have hu := unit_circle_eq z
  rw [(astroid_derivatives z).2]
  rcases he with hr | hi
  · rw [hr] at hu ⊢
    linarith
  · rw [hi] at hu ⊢
    linarith

private def normal (z : Circle) : Circle :=
  ⟨⟨-(z:ℂ).im,-(z:ℂ).re⟩,mem_sphere_zero_iff_norm.mpr (by
    rw [Complex.norm_def,normSq_apply]
    change Real.sqrt (-(z:ℂ).im * -(z:ℂ).im + -(z:ℂ).re * -(z:ℂ).re) = 1
    rw [← sq, ← sq, neg_sq, neg_sq, add_comm, unit_circle_eq, Real.sqrt_one])⟩

private theorem normal_chord (z w : Circle) :
    chord (normal z) ((z:ℂ).re*(z:ℂ).im) w =
      (z:ℂ).re*(z:ℂ).im + (z:ℂ).im*(w:ℂ).re + (z:ℂ).re*(w:ℂ).im := by
  simp [chord,mode,normal]
  ring

private theorem tangent_chord (z w : Circle) : chord z 1 w = 0 ↔ w = z := by
  constructor
  · intro h
    simp [chord,mode] at h
    have he : ((w:ℂ).re - (z:ℂ).re)^2 + ((w:ℂ).im - (z:ℂ).im)^2 = 0 := by
      linear_combination unit_circle_eq z + unit_circle_eq w + 2*h
    have he1 : (w:ℂ).re = (z:ℂ).re := by
      nlinarith [sq_nonneg ((w:ℂ).im - (z:ℂ).im)]
    have he2 : (w:ℂ).im = (z:ℂ).im := by
      nlinarith [sq_nonneg ((w:ℂ).re - (z:ℂ).re)]
    exact Circle.ext (Complex.ext he1 he2)
  · rintro rfl
    rw [chord_self,sub_self]

private theorem astroid_factor (z w : Circle) :
    D (astroidChart z) w =
      2 * chord z 1 w * chord (normal z) ((z:ℂ).re*(z:ℂ).im) w := by
  rw [D_two,astroidChart_re,astroidChart_im,normal_chord]
  simp [chord,mode]
  linear_combination (2*((z:ℂ).im*(w:ℂ).re + (z:ℂ).re*(w:ℂ).im + (w:ℂ).re*(w:ℂ).im)) *
    unit_circle_eq z + (2*(z:ℂ).re*(z:ℂ).im) * unit_circle_eq w

theorem astroid_counts (z : Circle) :
    {w | D (astroidChart z) w = 0}.ncard =
      if (z:ℂ).re = 0 ∨ (z:ℂ).im = 0 then 2 else 3 := by
  have hr : (z:ℂ).re*(z:ℂ).im ∈ Set.Ioo (-1) 1 := by
    constructor
    · nlinarith [unit_circle_eq z,sq_nonneg ((z:ℂ).re + (z:ℂ).im)]
    · nlinarith [unit_circle_eq z,sq_nonneg ((z:ℂ).re - (z:ℂ).im)]
  obtain ⟨u,v,h⟩ := chord_exists (normal z) hr
  have hz : z = u ∨ z = v ↔ (z:ℂ).re = 0 ∨ (z:ℂ).im = 0 := by
    rw [← h.zeros,normal_chord]
    rw [show (z:ℂ).re*(z:ℂ).im + (z:ℂ).im*(z:ℂ).re + (z:ℂ).re*(z:ℂ).im =
      3*(z:ℂ).re*(z:ℂ).im by ring]
    simp
  have he : {w | D (astroidChart z) w = 0} = {z,u,v} := by
    ext w
    simp [astroid_factor, tangent_chord, h.zeros]
  rw [he]
  split
  next hz' =>
    have hm : z ∈ ({u,v} : Set Circle) := by simpa using hz.mpr hz'
    rw [Set.insert_eq_of_mem hm, Set.ncard_pair h.ne]
  next hz' =>
    rw [Set.ncard_insert_of_notMem (show z ∉ ({u,v} : Set Circle) by
      simpa using mt hz.mp hz'), Set.ncard_pair h.ne]

/-- Coordinates of the boundary parametrization in the actual D chart. -/
def astroidX (z : Circle) := (astroidChart z 0).re

def astroidY (z : Circle) := (astroidChart z 0).im

private theorem astroid_x_modes :
    astroidX = fun w => mode (-3*I/2) 1 w + mode (I/2) 3 w := by
  funext w
  simp [astroidX,mode,pow_succ]
  linear_combination (3/2*(w:ℂ).im)*unit_circle_eq w

private theorem astroid_y_modes :
    astroidY = fun w => mode (-3/2) 1 w + mode (-1/2) 3 w := by
  funext w
  simp [astroidY,mode,pow_succ]
  linear_combination (-3/2*(w:ℂ).re)*unit_circle_eq w

private theorem slope_cubic_modes (a b : ℂ) :
    slope (fun w => mode a 1 w + mode b 3 w) =
      (fun w => mode (a*I) 1 w + mode (b*3*I) 3 w) := by
  funext w
  simpa only [slope,Pi.add_def,Nat.cast_one,Nat.cast_ofNat,mul_one] using
    ((hasDerivAt_mode a 1 w).add (hasDerivAt_mode b 3 w)).deriv

theorem astroid_velocity (z : Circle) :
    slope astroidX z = 6*(z:ℂ).im^2*(z:ℂ).re ∧
    slope astroidY z = 6*(z:ℂ).re^2*(z:ℂ).im := by
  simp only [astroid_x_modes,astroid_y_modes,slope_cubic_modes]
  constructor
  · simp [mode,pow_succ]
    linear_combination (-3/2*(z:ℂ).re)*unit_circle_eq z
  · simp [mode,pow_succ]
    linear_combination (-3/2*(z:ℂ).im)*unit_circle_eq z

theorem astroid_velocity_zero (z : Circle) :
    slope astroidX z = 0 ∧ slope astroidY z = 0 ↔ astroidChart z ∈ tripleLocus := by
  rw [(astroid_velocity z).1, (astroid_velocity z).2, astroid_triple_iff]
  simp [or_comm]

theorem astroid_cusp (z : Circle) (h : astroidChart z ∈ tripleLocus) :
    slope (slope astroidX) z * slope (slope (slope astroidY)) z -
    slope (slope astroidY) z * slope (slope (slope astroidX)) z = -72 := by
  simp only [astroid_x_modes, astroid_y_modes, slope_cubic_modes]
  rcases (astroid_triple_iff z).mp h with hr | hi
  · have h1 := unit_circle_eq z
    rw [hr,zero_pow (by decide),zero_add] at h1
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (h1.trans (one_pow 2).symm) with hs | hs <;>
      norm_num [mode,pow_succ,hr,hs]
  · have h1 := unit_circle_eq z
    rw [hi,zero_pow (by decide),add_zero] at h1
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (h1.trans (one_pow 2).symm) with hs | hs <;>
      norm_num [mode,pow_succ,hi,hs]

end Arnold2001_5
