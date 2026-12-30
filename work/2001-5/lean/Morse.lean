module
public import Model

/-! # Ordered simple zeros of the normalized derivative -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped Real
variable {n r : ℕ}

theorem hasDerivAt_mode (a : ℂ) (j : ℕ) (z : Circle) :
    HasDerivAt (fun t : ℝ => mode a j (z * Circle.exp t))
      (mode (a * j * Complex.I) j z) 0 := by
  have h := ((((hasDerivAt_id' ((0 : ℝ):ℂ)).mul_const ((j:ℂ)*Complex.I)).cexp).const_mul
    (a * (z:ℂ)^j)).real_of_complex
  have he (t : ℝ) : mode a j (z * Circle.exp t) =
      (a * (z:ℂ)^j * Complex.exp ((t:ℂ)*((j:ℂ)*Complex.I))).re := by
    rw [mode, Circle.coe_mul, Circle.coe_exp, mul_pow,
      show (t:ℂ)*((j:ℂ)*Complex.I) = j*(t*Complex.I) by ring, Complex.exp_natCast_mul, mul_assoc]
  simp only [he]
  simpa only [mode, Complex.ofReal_zero, zero_mul, mul_zero, Complex.exp_zero, one_mul, mul_one,
    mul_assoc, mul_comm, mul_left_comm] using h

theorem hasDerivAt_wave (a : Coeff n) (z : Circle) :
    HasDerivAt (fun t : ℝ => wave a (z * Circle.exp t))
      (∑ i, mode (a i * ((i.val+1:ℕ):ℂ) * Complex.I) (i.val+1) z) 0 := by
  unfold wave
  exact HasDerivAt.fun_sum (fun i _ => hasDerivAt_mode _ _ _)

theorem slope_D (a : Coeff n) (z : Circle) :
    slope (D a) z =
      (∑ i, mode (a i * ((i.val+1:ℕ):ℂ) * Complex.I) (i.val+1) z) +
        mode (Complex.I * ((n+1:ℕ):ℂ) * Complex.I) (n+1) z :=
  ((hasDerivAt_wave a z).add (hasDerivAt_mode Complex.I (n+1) z)).deriv

theorem hasDerivAt_D (a : Coeff n) (z : Circle) :
    HasDerivAt (fun t : ℝ => D a (z * Circle.exp t)) (slope (D a) z) 0 := by
  rw [slope_D]
  exact (hasDerivAt_wave a z).add (hasDerivAt_mode Complex.I (n+1) z)

theorem hasDerivAt_D_shift (a : Coeff n) (z : Circle) (t : ℝ) :
    HasDerivAt (fun u : ℝ => D a (z * Circle.exp u)) (slope (D a) (z * Circle.exp t)) t := by
  have h := HasDerivAt.comp_add_const t (-t) (show HasDerivAt
    (fun u : ℝ => D a (z * Circle.exp t * Circle.exp u)) (slope (D a) (z * Circle.exp t))
      (t + -t) by rw [add_neg_cancel]; exact hasDerivAt_D _ _)
  simpa only [mul_assoc, ← Circle.exp_add, add_comm t, add_assoc, neg_add_cancel, add_zero] using h

theorem continuous_D : Continuous (fun p : Coeff n × Circle => D p.1 p.2) := by
  unfold D wave mode
  fun_prop

theorem continuous_slope_D : Continuous (fun p : Coeff n × Circle => slope (D p.1) p.2) := by
  simp only [slope_D, mode]
  fun_prop

/-- Two successive simple zeros cannot both be upward crossings. -/
theorem intermediate_root {f : ℝ → ℝ} {t u v : ℝ} (ht : 0 < t) (hf : Continuous f)
    (h0 : f 0 = 0) (he : f t = 0) (hu : HasDerivAt f u 0) (hv : HasDerivAt f v t)
    (hup : 0 < u) (hvp : 0 < v) : ∃ x ∈ Ioo 0 t, f x = 0 := by
  have h₁ : ∀ᶠ x in 𝓝[>] (0:ℝ), (0 < x ∧ x < t/2) ∧ 0 < f x := by
    filter_upwards [self_mem_nhdsWithin,
      (eventually_lt_nhds (show (0:ℝ) < t/2 by linarith)).filter_mono nhdsWithin_le_nhds,
      (hu.tendsto_slope.eventually (eventually_gt_nhds hup)).filter_mono
        (nhdsGT_le_nhdsNE 0)] with x hx hx' hs
    change 0 < x at hx
    rw [slope_def_field, h0, sub_zero, sub_zero, lt_div_iff₀ hx, zero_mul] at hs
    exact ⟨⟨hx,hx'⟩,hs⟩
  have h₂ : ∀ᶠ y in 𝓝[<] t, (t/2 < y ∧ y < t) ∧ f y < 0 := by
    filter_upwards [self_mem_nhdsWithin,
      (eventually_gt_nhds (show t/2 < t by linarith)).filter_mono nhdsWithin_le_nhds,
      (hv.tendsto_slope.eventually (eventually_gt_nhds hvp)).filter_mono
        (nhdsLT_le_nhdsNE t)] with y hy hy' hs
    change y < t at hy
    rw [slope_def_field, he, sub_zero, lt_div_iff_of_neg (sub_neg.mpr hy), zero_mul] at hs
    exact ⟨⟨hy',hy⟩,hs⟩
  obtain ⟨x,⟨hx,hx'⟩,hxu⟩ := h₁.exists
  obtain ⟨y,⟨hy',hy⟩,hyv⟩ := h₂.exists
  obtain ⟨z,hz,heq⟩ := intermediate_value_Icc' (hx'.trans hy').le hf.continuousOn
    (show 0 ∈ Icc (f y) (f x) from ⟨hyv.le,hxu.le⟩)
  exact ⟨z,⟨hx.trans_le hz.1, hz.2.trans_lt hy⟩,heq⟩

private theorem opposite {a : Coeff n} {x y : Circle} (h : x ≠ y)
    (hc : ∀ z, D a z = 0 ↔ z = x ∨ z = y) (hx : slope (D a) x ≠ 0)
    (hy : slope (D a) y ≠ 0) :
    (0 < slope (D a) x ∧ slope (D a) y < 0) ∨
      (0 < slope (D a) y ∧ slope (D a) x < 0) := by
  let t := x.angleDiff y
  let f := fun u : ℝ => D a (x * Circle.exp u)
  have ht : 0 < t := Circle.angleDiff_pos h
  have e0 : x * Circle.exp 0 = x := by simp
  have et : x * Circle.exp t = y := by rw [mul_comm]; exact Circle.exp_angleDiff_mul
  have h0 : f 0 = 0 := by unfold f; rw [e0]; exact (hc _).mpr (.inl rfl)
  have he : f t = 0 := by unfold f; rw [et]; exact (hc _).mpr (.inr rfl)
  have hu : HasDerivAt f (slope (D a) x) 0 := hasDerivAt_D _ _
  have hv : HasDerivAt f (slope (D a) y) t := by
    simpa only [et] using hasDerivAt_D_shift a x t
  have hf : Continuous f := continuous_iff_continuousAt.mpr (fun u =>
    (hasDerivAt_D_shift a x u).continuousAt)
  have hn (z : ℝ) (hz : z ∈ Ioo 0 t) (hzero : f z = 0) : False := by
    have hinj := Circle.exp_injOn_Icc (a := 0) (b := t)
      (by rw [sub_zero]; exact Circle.angleDiff_lt_two_pi x y)
    have hm : z ∈ Icc 0 t := ⟨hz.1.le,hz.2.le⟩
    rcases (hc _).mp hzero with hzx | hzy
    · exact hz.1.ne' (hinj hm (left_mem_Icc.mpr ht.le) (mul_left_cancel (hzx.trans e0.symm)))
    · exact hz.2.ne (hinj hm (right_mem_Icc.mpr ht.le) (mul_left_cancel (hzy.trans et.symm)))
  rcases hx.lt_or_gt with hu' | hu' <;> rcases hy.lt_or_gt with hv' | hv'
  · obtain ⟨z,hz,heq⟩ := intermediate_root ht hf.neg (by simp [h0]) (by simp [he])
      hu.neg hv.neg (neg_pos.mpr hu') (neg_pos.mpr hv')
    exact (hn z hz (neg_eq_zero.mp heq)).elim
  · exact Or.inr ⟨hv',hu'⟩
  · exact Or.inl ⟨hu',hv'⟩
  · obtain ⟨z,hz,heq⟩ := intermediate_root ht hf h0 he hu hv hu' hv'
    exact (hn z hz heq).elim

/-- The ordered pair starts at the local minimum and ends at the local maximum. -/
def Crossings (a : Coeff n) (x y : Circle) : Prop :=
  x ≠ y ∧ 0 < slope (D a) x ∧ slope (D a) y < 0 ∧
    ∀ z, D a z = 0 ↔ z = x ∨ z = y

theorem chamber_two_iff {a : Coeff n} :
    a ∈ chamber n 2 ↔ ∃ x y, Crossings a x y := by
  constructor
  · rintro ⟨h,h'⟩
    obtain ⟨x,y,hxy,e⟩ := ncard_eq_two.mp h
    have hc (z : Circle) : D a z = 0 ↔ z = x ∨ z = y := by
      change z ∈ {w | D a w = 0} ↔ _
      rw [e]; simp
    have hx := h' x ((hc x).mpr (Or.inl rfl))
    have hy := h' y ((hc y).mpr (Or.inr rfl))
    rcases opposite hxy hc hx hy with ⟨hp,hn⟩ | ⟨hp,hn⟩
    · exact ⟨x,y,hxy,hp,hn,hc⟩
    · exact ⟨y,x,hxy.symm,hp,hn,fun z => (hc z).trans or_comm⟩
  · rintro ⟨x,y,hxy,hp,hn,hc⟩
    refine ⟨ncard_eq_two.mpr ⟨x,y,hxy,?_⟩,?_⟩
    · ext z
      simp [hc z]
    · intro z hz
      rcases (hc z).mp hz with rfl | rfl
      · exact hp.ne'
      · exact hn.ne

variable (a : ↥(chamber n 2))

def rising : Circle := (chamber_two_iff.mp a.property).choose

def falling : Circle := (chamber_two_iff.mp a.property).choose_spec.choose

theorem crossings : Crossings a.val (rising a) (falling a) :=
  (chamber_two_iff.mp a.property).choose_spec.choose_spec

theorem rising_ne_falling : rising a ≠ falling a := (crossings a).1

theorem slope_rising_pos : 0 < slope (D a.val) (rising a) := (crossings a).2.1

theorem slope_falling_neg : slope (D a.val) (falling a) < 0 := (crossings a).2.2.1

theorem zeros_iff (z : Circle) : D a.val z = 0 ↔ z = rising a ∨ z = falling a :=
  (crossings a).2.2.2 z

theorem D_rising : D a.val (rising a) = 0 := (zeros_iff a _).mpr (.inl rfl)

theorem D_falling : D a.val (falling a) = 0 := (zeros_iff a _).mpr (.inr rfl)

theorem rising_eq_iff (z : Circle) :
    rising a = z ↔ D a.val z = 0 ∧ 0 ≤ slope (D a.val) z := by
  refine ⟨fun h => h ▸ And.intro (D_rising a) (slope_rising_pos a).le,?_⟩
  rintro ⟨hz,hs⟩
  rcases (zeros_iff a z).mp hz with rfl | rfl
  · rfl
  · exact ((slope_falling_neg a).not_ge hs).elim

theorem falling_eq_iff (z : Circle) :
    falling a = z ↔ D a.val z = 0 ∧ slope (D a.val) z ≤ 0 := by
  refine ⟨fun h => h ▸ And.intro (D_falling a) (slope_falling_neg a).le,?_⟩
  rintro ⟨hz,hs⟩
  rcases (zeros_iff a z).mp hz with rfl | rfl
  · exact ((slope_rising_pos a).not_ge hs).elim
  · rfl

theorem crossings_unique {x y : Circle} (h : Crossings a.val x y) :
    rising a = x ∧ falling a = y :=
  ⟨(rising_eq_iff a _).mpr ⟨(h.2.2.2 x).mpr (.inl rfl), h.2.1.le⟩,
    (falling_eq_iff a _).mpr ⟨(h.2.2.2 y).mpr (.inr rfl), h.2.2.1.le⟩⟩

private theorem continuous_forget : Continuous (fun p : ↥(chamber n 2) × Circle =>
    (p.1.val,p.2)) := by fun_prop

theorem continuous_rising : Continuous (@rising n) := by
  apply continuous_of_isClosed_graph
  have he : Function.graph (@rising n) =
      {p : ↥(chamber n 2) × Circle | D p.1.val p.2 = 0} ∩
        {p | 0 ≤ slope (D p.1.val) p.2} := by
    ext ⟨x,z⟩
    exact (Function.mem_graph.trans (rising_eq_iff x z))
  rw [he]
  exact (isClosed_eq (continuous_D.comp continuous_forget) continuous_const).inter
    (isClosed_le continuous_const (continuous_slope_D.comp continuous_forget))

theorem continuous_falling : Continuous (@falling n) := by
  apply continuous_of_isClosed_graph
  have he : Function.graph (@falling n) =
      {p : ↥(chamber n 2) × Circle | D p.1.val p.2 = 0} ∩
        {p | slope (D p.1.val) p.2 ≤ 0} := by
    ext ⟨x,z⟩
    exact (Function.mem_graph.trans (falling_eq_iff x z))
  rw [he]
  exact (isClosed_eq (continuous_D.comp continuous_forget) continuous_const).inter
    (isClosed_le (continuous_slope_D.comp continuous_forget) continuous_const)

end Arnold2001_5
