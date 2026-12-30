module
public import Model

/-! # Frequency arithmetic for multiplication by a chord -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open scoped ComplexConjugate
open Complex
variable {n k : ℕ}

def synth (k : ℕ) : Aux k →ₗ[ℝ] (Circle → ℝ) where
  toFun p z := p.1 + wave p.2 z
  map_add' p q := by
    ext z
    simp [wave, mode, add_mul, Finset.sum_add_distrib]
    ring
  map_smul' t p := by
    ext z
    simp [wave, mode, mul_add, Finset.mul_sum, mul_sub, mul_assoc]

theorem synth_apply (p : Aux k) (z : Circle) :
    synth k p z = p.1 + wave p.2 z := rfl

def band (k : ℕ) := LinearMap.range (synth k)

theorem const_mem (r : ℝ) (k : ℕ) : (fun _ => r) ∈ band k := by
  refine ⟨(r,0),?_⟩
  ext z
  simp [synth_apply, wave, mode]

theorem mode_mem (a : ℂ) {j k : ℕ} (h : j ≤ k) : mode a j ∈ band k := by
  cases j with
  | zero => rw [show mode a 0 = fun _ => a.re by ext; simp [mode]]; exact const_mem _ _
  | succ j =>
    let l : Fin k := ⟨j,h⟩
    refine ⟨(0, fun i => if l = i then a else 0),?_⟩
    ext z
    simp [synth_apply, wave, mode, ite_mul, apply_ite Complex.re, l]

theorem wave_as_sum (a : Coeff n) : wave a = ∑ i, mode (a i) (i.val+1) := by
  ext z
  simp [wave, Finset.sum_apply]

private theorem mul_re_re (a b : ℂ) :
    a.re * b.re = (1/2 : ℝ) * ((a*b).re + (conj a*b).re) := by
  simp only [Complex.mul_re, conj_re, conj_im]
  ring

theorem mode_mul (a b : ℂ) (j : ℕ) :
    mode a 1 * mode b (j+1) =
      (1/2 : ℝ) • (mode (a*b) (j+2) + mode (conj a*b) j) := by
  ext z
  have e : conj (z:ℂ)*(z:ℂ) = 1 := by
    rw [mul_comm, Complex.mul_conj, Circle.normSq_coe, Complex.ofReal_one]
  simp only [Pi.mul_apply, mode, pow_one, mul_re_re, Pi.smul_apply, Pi.add_apply, smul_eq_mul,
    map_mul]
  rw [show a*(z:ℂ)*(b*(z:ℂ)^(j+1)) = a*b*(z:ℂ)^(j+2) by ring,
    show conj a*conj (z:ℂ)*(b*(z:ℂ)^(j+1)) = conj a*b*(z:ℂ)^j by
      calc
        _ = conj a*b*(z:ℂ)^j*(conj (z:ℂ)*(z:ℂ)) := by ring
        _ = _ := by rw [e,mul_one]]

theorem chord_mode (c : Circle) (s : ℝ) (a : ℂ) (j : ℕ) :
    chord c s * mode a (j+1) = s • mode a (j+1) -
      (1/2 : ℝ) • (mode (conj (c:ℂ)*a) (j+2) + mode ((c:ℂ)*a) j) := by
  rw [show chord c s = (fun _ => s) - mode (conj (c:ℂ)) 1 from rfl,
    sub_mul, mode_mul, starRingEnd_self_apply]
  rfl

theorem wave_mem (a : Coeff n) : wave a ∈ band n := by
  rw [wave_as_sum]
  exact (band n).sum_mem fun i _ => mode_mem _ i.isLt

theorem chord_synth_mem (c : Circle) (s : ℝ) (p : Aux k) :
    chord c s * synth k p ∈ band (k+1) := by
  change chord c s * ((fun _ => p.1) + wave p.2) ∈ _
  rw [mul_add, wave_as_sum, Finset.mul_sum]
  apply Submodule.add_mem
  · rw [show chord c s * (fun _ => p.1) = p.1 • chord c s by ext; exact mul_comm _ _]
    exact (band _).smul_mem _ ((band _).sub_mem (const_mem s _) (mode_mem (conj (c:ℂ)) (by omega : 1 ≤ k+1)))
  · apply Submodule.sum_mem
    intro i _
    rw [chord_mode]
    apply Submodule.sub_mem
    · exact (band _).smul_mem _ (mode_mem _ (by omega))
    · exact (band _).smul_mem _ ((band _).add_mem (mode_mem _ (by omega)) (mode_mem _ (by omega)))

theorem chord_top (k : ℕ) (c : Circle) (s : ℝ) :
    chord c s * mode (-2*I*(c:ℂ)) (k+1) - mode I (k+2) ∈ band (k+1) := by
  rw [chord_mode,show conj (c:ℂ)*(-2*I*(c:ℂ)) = -2*I by
    rw [mul_comm (conj _),mul_assoc,Complex.mul_conj, Circle.normSq_coe, ofReal_one, mul_one]]
  have e : mode (-2*I) (k+2) = (-2:ℝ) • mode I (k+2) := by
    ext z
    simp [mode]
  rw [e, smul_add, smul_smul, show (1/2:ℝ)*(-2) = -1 by norm_num, neg_one_smul,
    sub_add_eq_sub_sub, sub_neg_eq_add, add_sub_right_comm, add_sub_cancel_right]
  exact (band _).sub_mem ((band _).smul_mem _ (mode_mem _ le_rfl))
    ((band _).smul_mem _ (mode_mem _ (by omega)))

theorem product_mem (c : Circle) (s : ℝ) (p : Aux k) :
    chord c s * weight c p - mode I (k+2) ∈ band (k+1) := by
  change chord c s * (synth k p + mode (-2*I*(c:ℂ)) (k+1)) - _ ∈ _
  rw [mul_add,add_sub_assoc]
  exact (band _).add_mem (chord_synth_mem c s p) (chord_top k c s)

end Arnold2001_5
