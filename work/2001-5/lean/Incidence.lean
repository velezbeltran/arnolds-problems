module
public import Family

/-! # Marking one degenerate critical point -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open Complex
variable {n r : ℕ}

/-- The marked singular set keeps a chosen degenerate critical point. -/
def incidence (n : ℕ) : Set (Input n × Circle) :=
  {p | ∃ t : ℝ, Circle.exp t = p.2 ∧ deriv (family p.1) t = 0 ∧
    deriv (deriv (family p.1)) t = 0}

/-- The unmarked non-Morse discriminant in the original real coefficients. -/
def discriminant (n : ℕ) : Set (Input n) :=
  {p | ∃ t : ℝ, deriv (family p) t = 0 ∧ deriv (deriv (family p)) t = 0}

def padFirst (b : Coeff n) : Coeff (n+1) := Fin.cons (0 : ℂ) b

private theorem split_first (a : Coeff (n+1)) (z : Circle) :
    D a z = (a 0 * z).re + D (padFirst (Fin.tail a)) z ∧
    slope (D a) z = -(a 0 * z).im + slope (D (padFirst (Fin.tail a))) z := by
  constructor
  · simp [D,wave,mode,Fin.sum_univ_succ,padFirst,Fin.tail,add_assoc]
    ring
  · simp [slope_D,mode,Fin.sum_univ_succ,padFirst,Fin.tail]
    ring

def incidenceHead (z : Circle) (b : Coeff n) : ℂ :=
  ((-(D (padFirst b) z):ℝ) + (slope (D (padFirst b)) z:ℂ)*I) / (z:ℂ)

theorem mem_incidence (p : Input n) (z : Circle) :
    (p,z) ∈ incidence n ↔ D (normalize n p) z = 0 ∧ slope (D (normalize n p)) z = 0 := by
  have h : (n+1:ℝ) ≠ 0 := by positivity
  simp only [incidence,mem_ofPred_eq,deriv_family,deriv_deriv_family,mul_eq_zero,h,false_or]
  constructor
  · rintro ⟨t,rfl,h'⟩
    exact h'
  · intro h'
    obtain ⟨t,rfl⟩ := Circle.exp_surjective z
    exact ⟨t,rfl,h'⟩

private theorem head_eq (a : Coeff (n+1)) (z : Circle) :
    D a z = 0 ∧ slope (D a) z = 0 ↔ a 0 = incidenceHead z (Fin.tail a) := by
  rw [(split_first a z).1,(split_first a z).2,incidenceHead,eq_div_iff z.coe_ne_zero,
    Complex.ext_iff]
  simp only [add_re, ofReal_re, ofReal_neg, neg_re, mul_re, ofReal_im, I_re, I_im,
    add_im, mul_im, neg_im]
  constructor <;> rintro ⟨h,h'⟩ <;> constructor <;> linarith

def completeCoeff (n : ℕ) (p : Circle × Coeff n) : Coeff (n+1) :=
  Fin.cons (incidenceHead p.1 p.2) p.2

private theorem continuous_completeCoeff : Continuous (completeCoeff n) := by
  have hp : Continuous (fun p : Circle × Coeff n => (padFirst p.2,p.1)) := by
    refine Continuous.prodMk (continuous_pi ?_) continuous_fst
    intro i
    refine Fin.cases ?_ (fun j => ?_) i <;> simp [padFirst] <;> fun_prop
  have hD := continuous_D.comp hp
  have hs := continuous_slope_D.comp hp
  simp only [Function.comp_def] at hD hs
  apply continuous_pi
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · simp only [completeCoeff, Fin.cons_zero, incidenceHead]
    apply Continuous.div
    · fun_prop
    · fun_prop
    · exact fun p => p.1.coe_ne_zero
  · simp only [completeCoeff, Fin.cons_succ]
    fun_prop

/-- Choose the marked point and all normalized coefficients except the
first. Solving two independent real equations determines that last coefficient. -/
def incidenceChart (n : ℕ) (p : Circle × Coeff n) : Input (n+1) :=
  (normalize (n+1)).symm (completeCoeff n p)

theorem continuous_incidenceChart : Continuous (incidenceChart n) :=
  (normalize (n+1)).symm.continuous.comp continuous_completeCoeff

theorem incidenceChart_mem (q : Circle × Coeff n) :
    (incidenceChart n q,q.1) ∈ incidence (n+1) := by
  rw [mem_incidence,head_eq,incidenceChart,Homeomorph.apply_symm_apply,completeCoeff,
    Fin.cons_zero,Fin.tail_cons]

theorem incidenceChart_eq (p : Input (n+1)) (z : Circle) (h : (p,z) ∈ incidence (n+1)) :
    incidenceChart n (z,Fin.tail (normalize (n+1) p)) = p := by
  rw [mem_incidence,head_eq] at h
  simp only [incidenceChart,completeCoeff,← h,Fin.cons_self_tail,Homeomorph.symm_apply_apply]

def incidenceHomeo (n : ℕ) : Circle × Coeff n ≃ₜ ↥(incidence (n+1)) where
  toFun p := ⟨(incidenceChart n p,p.1),incidenceChart_mem _⟩
  invFun p := (p.val.2, Fin.tail (normalize (n+1) p.val.1))
  left_inv p := by
    simp only [incidenceChart,Homeomorph.apply_symm_apply,completeCoeff,Fin.tail_cons]
  right_inv := by
    rintro ⟨⟨p,z⟩,h⟩
    exact Subtype.ext (Prod.ext (incidenceChart_eq p z h) rfl)
  continuous_toFun := (continuous_incidenceChart.prodMk continuous_fst).subtype_mk _
  continuous_invFun := by
    refine Continuous.prodMk (by fun_prop) (continuous_pi ?_)
    intro i
    simp only [Fin.tail]
    fun_prop

theorem discriminant_projection (n : ℕ) :
    discriminant n = Prod.fst '' incidence n := by
  ext p
  constructor
  · rintro ⟨t,ht⟩
    exact ⟨(p,Circle.exp t),⟨t,rfl,ht⟩,rfl⟩
  · rintro ⟨⟨p',z⟩,⟨t,_,ht⟩,rfl⟩
    exact ⟨t,ht⟩

theorem discriminant_range (n : ℕ) :
    discriminant (n+1) = range (incidenceChart n) := by
  rw [discriminant_projection]
  ext p
  constructor
  · rintro ⟨⟨q,z⟩,h,rfl⟩
    exact ⟨_,incidenceChart_eq q z h⟩
  · rintro ⟨q,rfl⟩
    exact ⟨_,incidenceChart_mem q,rfl⟩

theorem discriminant_pathConnected (n : ℕ) : IsPathConnected (discriminant (n+1)) := by
  rw [discriminant_range]
  exact isPathConnected_range continuous_incidenceChart

theorem incidence_closed (n : ℕ) : IsClosed (incidence n) := by
  have he : incidence n =
      {p : Input n × Circle | D (normalize n p.1) p.2 = 0} ∩
      {p | slope (D (normalize n p.1)) p.2 = 0} := by
    ext ⟨q,z⟩
    exact mem_incidence q z
  rw [he]
  have h : Continuous (fun p : Input n × Circle => (normalize n p.1,p.2)) := by fun_prop
  exact (isClosed_eq (continuous_D.comp h) continuous_const).inter
    (isClosed_eq (continuous_slope_D.comp h) continuous_const)

theorem discriminant_closed (n : ℕ) : IsClosed (discriminant n) := by
  rw [discriminant_projection]
  exact isClosedMap_fst_of_compactSpace _ (incidence_closed n)

end Arnold2001_5
