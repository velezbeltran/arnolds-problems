module
public import Division
public import Morse

/-! # Two simple critical points correspond to a positive quotient -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Complex
variable {k : ℕ} {c u v : Circle} {s : ℝ}
variable {a : Coeff (k+1)} {p : Aux k}

theorem weight_cont (c : Circle) (p : Aux k) : Continuous (weight c p) := by
  unfold weight wave mode
  fun_prop

theorem slope_product (h : ∀ z, D a z = chord c s z * weight c p z)
    {z : Circle} (hz : chord c s z = 0) :
    slope (D a) z = slope (chord c s) z * weight c p z := by
  have hw := ((hasDerivAt_const (0:ℝ) p.1).add (hasDerivAt_wave p.2 z)).add
    (hasDerivAt_mode (-2*I*(c:ℂ)) (k+1) z)
  have he := ((chord_hasDerivAt c s z).fun_mul hw).deriv
  unfold slope
  simp only [h,weight]
  simpa only [Pi.add_apply, Circle.exp_zero, mul_one, hz, zero_mul,add_zero, slope] using he

theorem positive_crossings (h : ChordData c s u v)
    (he : ∀ z, D a z = chord c s z * weight c p z) (hp : ∀ z, 0 < weight c p z) :
    Crossings a u v := by
  refine ⟨h.ne,?_,?_,?_⟩
  · rw [slope_product he ((h.zeros _).mpr (.inl rfl))]
    exact mul_pos h.pos (hp _)
  · rw [slope_product he ((h.zeros _).mpr (.inr rfl))]
    exact mul_neg_of_neg_of_pos h.neg (hp _)
  · intro z
    rw [he, mul_eq_zero, or_iff_left (hp z).ne', h.zeros]

theorem crossings_positive (h : ChordData c s u v) (ha : Crossings a u v)
    (he : ∀ z, D a z = chord c s z * weight c p z) :
    ∀ z, 0 < weight c p z := by
  obtain ⟨_,hu,hv,hh⟩ := ha
  rw [slope_product he ((h.zeros _).mpr (.inl rfl))] at hu
  rw [slope_product he ((h.zeros _).mpr (.inr rfl))] at hv
  have hp := pos_of_mul_pos_right hu h.pos.le
  intro z
  by_contra! hz
  obtain ⟨y,hy⟩ := intermediate_value_univ z u (weight_cont c p) (Set.mem_Icc.mpr ⟨hz,hp.le⟩)
  have hy' : D a y = 0 := by rw [he,hy,mul_zero]
  rcases (hh _).mp hy' with rfl | rfl
  · exact hp.ne' hy
  · rw [hy,mul_zero] at hv
    exact lt_irrefl _ hv

/-- Discard the constant term after multiplying out. The correct choice
of the level of the chord will make this term zero. -/
def lowerData (c : Circle) (s : ℝ) (p : Aux k) : Aux (k+1) :=
  (product_mem c s p).choose

theorem lowerData_spec (c : Circle) (s : ℝ) (p : Aux k) :
    synth (k+1) (lowerData c s p) = chord c s * weight c p - mode I (k+2) :=
  (product_mem c s p).choose_spec

theorem continuous_lowerData :
    Continuous (fun t : (Circle × ℝ) × Aux k => lowerData t.1.1 t.1.2 t.2) := by
  apply (LinearMap.isClosedEmbedding_of_injective
    (LinearMap.ker_eq_bot.mpr (synth_injective (k+1)))).isEmbedding.continuous_iff.mpr
  apply continuous_pi
  intro z
  simp only [Function.comp_apply,lowerData_spec,Pi.sub_apply,Pi.mul_apply,chord,weight,wave,mode]
  fun_prop

theorem lowerData_eq (hz : avg (fun z => chord c s z * weight c p z) = 0) :
    ∀ z, D (lowerData c s p).2 z = chord c s z * weight c p z := by
  let b := lowerData c s p
  have h : (fun z => chord c s z * weight c p z) = (fun z => b.1 + D b.2 z) := by
    funext z
    have he : b.1 + wave b.2 z = chord c s z * weight c p z - mode I (k+2) z :=
      congrFun (lowerData_spec c s p) z
    unfold D
    linarith
  have hd : Continuous (D b.2) := by unfold D wave mode; fun_prop
  rw [h,avg_add (continuous_const (y := b.1)) hd,avg_const,avg_D,add_zero] at hz
  intro z
  simpa only [hz,zero_add] using (congrFun h z).symm

theorem D_injective {n : ℕ} : Function.Injective (@D n) := by
  intro a b h
  exact wave_injective (funext fun z => add_right_cancel (congrFun h z))

end Arnold2001_5
