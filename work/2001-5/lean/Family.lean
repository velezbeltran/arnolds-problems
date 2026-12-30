module
public import Morse

/-!
# The real coefficient coordinates of the printed family

A pair of real vectors specifies the cosine and sine coefficients in
this order. The leading cosine has coefficient one and fixed phase.
The real derivatives use the angle as variable. Distinct critical
points are counted on the circle, allowing repeated critical values.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
variable {n r : ℕ}

abbrev Input (n : ℕ) := (Fin n → ℝ) × (Fin n → ℝ)

def family (p : Input n) (x : ℝ) : ℝ :=
  Real.cos ((n+1:ℝ)*x) + ∑ i : Fin n, (p.1 i * Real.cos ((i.val+1:ℝ)*x) +
    p.2 i * Real.sin ((i.val+1:ℝ)*x))

def domain (n r : ℕ) : Set (Input n) :=
  {p | {z : Circle | ∃ t : ℝ, Circle.exp t = z ∧ deriv (family p) t = 0}.ncard = r ∧
    ∀ t : ℝ, deriv (family p) t = 0 → deriv (deriv (family p)) t ≠ 0}

def ratio (i : Fin n) : ℝ := (i.val+1:ℝ) / (n+1:ℝ)

theorem ratio_ne (i : Fin n) : ratio i ≠ 0 := by
  unfold ratio
  positivity

/-- Coefficients of the derivative divided by the positive highest frequency. -/
def normalize (n : ℕ) : Input n ≃ₜ Coeff n where
  toFun p i := ⟨ratio i * p.2 i, ratio i * p.1 i⟩
  invFun a := (fun i => (a i).im / ratio i, fun i => (a i).re / ratio i)
  left_inv p := by
    ext i <;> exact mul_div_cancel_left₀ _ (ratio_ne i)
  right_inv a := by
    funext i
    apply Complex.ext <;> exact mul_div_cancel₀ _ (ratio_ne i)
  continuous_toFun := by
    apply continuous_pi
    intro i
    exact Complex.equivRealProdCLM.symm.continuous.comp
      (show Continuous (fun p : Input n => (ratio i * p.2 i, ratio i * p.1 i)) by fun_prop)
  continuous_invFun := by fun_prop

theorem normalize_apply (p : Input n) (i : Fin n) :
    normalize n p i = ((i.val+1:ℝ)/(n+1:ℝ) : ℝ) •
      ((p.2 i : ℂ) + (p.1 i : ℂ) * Complex.I) := by
  change normalize n p i = ratio i • ((p.2 i : ℂ) + (p.1 i : ℂ) * Complex.I)
  apply Complex.ext <;> simp [normalize]

private theorem mode_angle (a : ℂ) (j : ℕ) (x : ℝ) :
    mode a j (Circle.exp x) = a.re * Real.cos (j*x) - a.im * Real.sin (j*x) := by
  rw [mode, ← Circle.coe_pow, ← Circle.exp_natCast_mul, Circle.coe_exp, Complex.mul_re,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]

private theorem term_deriv (p : Input n) (i : Fin n) (x : ℝ) :
    HasDerivAt (fun y : ℝ => p.1 i * Real.cos ((i.val+1:ℝ)*y) +
      p.2 i * Real.sin ((i.val+1:ℝ)*y))
      ((n+1:ℝ)*mode (normalize n p i) (i.val+1) (Circle.exp x)) x := by
  have h := (hasDerivAt_id' x).const_mul (i.val+1:ℝ)
  convert (h.cos.const_mul (p.1 i)).add (h.sin.const_mul (p.2 i)) using 1
  rw [mode_angle, Nat.cast_add, Nat.cast_one]
  change (n+1:ℝ) * (ratio i * p.2 i * Real.cos _ - ratio i * p.1 i * Real.sin _) = _
  unfold ratio
  field_simp
  ring

theorem deriv_family (p : Input n) (x : ℝ) :
    deriv (family p) x = (n+1:ℝ) * D (normalize n p) (Circle.exp x) := by
  have h := (((hasDerivAt_id' x).const_mul (n+1:ℝ)).cos).add
    (HasDerivAt.fun_sum (u := Finset.univ) fun i _ => term_deriv p i x)
  unfold family
  rw [D, wave, mul_add, Finset.mul_sum, mode_angle,
    Nat.cast_add, Nat.cast_one, Complex.I_re, Complex.I_im]
  convert h.deriv using 1
  ring

theorem deriv_deriv_family (p : Input n) (x : ℝ) :
    deriv (deriv (family p)) x = (n+1:ℝ) * slope (D (normalize n p)) (Circle.exp x) := by
  rw [funext (deriv_family p)]
  simpa only [one_mul] using
    ((hasDerivAt_D_shift (normalize n p) 1 x).const_mul (n+1:ℝ)).deriv

theorem critical_set (p : Input n) :
    {z : Circle | ∃ t : ℝ, Circle.exp t = z ∧ deriv (family p) t = 0} =
      {z | D (normalize n p) z = 0} := by
  have h : (n+1:ℝ) ≠ 0 := by positivity
  ext z
  rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨t,rfl,ht⟩
    rw [deriv_family] at ht
    exact (mul_eq_zero.mp ht).resolve_left h
  · intro hz
    obtain ⟨t,rfl⟩ := Circle.exp_surjective z
    exact ⟨t,rfl,by rw [deriv_family,hz,mul_zero]⟩

theorem mem_domain_iff {p : Input n} : p ∈ domain n r ↔ normalize n p ∈ chamber n r := by
  have h : (n+1:ℝ) ≠ 0 := by positivity
  rw [domain, chamber, Set.mem_ofPred_eq, Set.mem_ofPred_eq, critical_set]
  simp only [deriv_family, deriv_deriv_family,
    ne_eq, mul_eq_zero, h, false_or]
  apply and_congr_right
  intro _
  constructor
  · intro h z
    obtain ⟨x,rfl⟩ := Circle.exp_surjective z
    exact h x
  · exact fun h x => h (Circle.exp x)

def domainHomeo (n r : ℕ) : ↥(domain n r) ≃ₜ ↥(chamber n r) :=
  (normalize n).subtype (fun _ => mem_domain_iff)

end Arnold2001_5
