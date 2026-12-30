module
public import Model
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Positive factors with prescribed top harmonic

The lower nonconstant coefficients are free. The constant term ranges
over an open ray whose endpoint varies continuously with those coefficients
and the top phase. Its distance to the endpoint gives the last coordinate.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
variable {k : ℕ}

def Positive (k : ℕ) : Set (Circle × Aux k) := {p | ∀ z, 0 < weight p.1 p.2 z}

def weightMin (c : Circle) (a : Coeff k) : ℝ :=
  sInf (weight c (0,a) '' Set.univ)

theorem positive_iff {p : Circle × Aux k} :
    p ∈ Positive k ↔ 0 < p.2.1 + weightMin p.1 p.2.2 := by
  have hw : Continuous (weight p.1 (0, p.2.2)) := by
    unfold weight wave mode; fun_prop
  have he (z : Circle) : weight p.1 p.2 z = p.2.1 + weight p.1 (0,p.2.2) z := by
    simp only [weight, zero_add, add_assoc]
  constructor
  · intro hp
    obtain ⟨z,_,hz⟩ := isCompact_univ.exists_sInf_image_eq Set.univ_nonempty hw.continuousOn
    rw [weightMin, hz, ← he]
    exact hp z
  · intro h z
    rw [he]
    exact h.trans_le (add_le_add_right (csInf_le (isCompact_univ.image hw).bddBelow
      (Set.mem_image_of_mem _ (Set.mem_univ z))) _)

theorem continuous_weightFree :
    Continuous (fun p : Circle × Aux k => weightMin p.1 p.2.2) := by
  apply isCompact_univ.continuous_sInf (f := fun p : Circle × Aux k => weight p.1 (0,p.2.2))
  change Continuous (fun p : (Circle × Aux k) × Circle => weight p.1.1 (0,p.1.2.2) p.2)
  unfold weight wave mode
  fun_prop

theorem continuous_weightTotal :
    Continuous (fun p : Circle × Aux k => p.2.1 + weightMin p.1 p.2.2) := by
  have h : Continuous (fun p : Circle × Aux k => p.2.1) := by fun_prop
  exact h.add (continuous_weightFree (k := k))

theorem isOpen_positive (k : ℕ) : IsOpen (Positive k) := by
  have he : Positive k = {p : Circle × Aux k | 0 < p.2.1 + weightMin p.1 p.2.2} :=
    Set.ext fun _ => positive_iff
  rw [he]
  exact isOpen_lt continuous_const (continuous_weightTotal (k := k))

def positiveHomeo (k : ℕ) : ↥(Positive k) ≃ₜ Circle × Aux k where
  toFun p := (p.val.1, Real.log (p.val.2.1 + weightMin p.val.1 p.val.2.2), p.val.2.2)
  invFun p := ⟨(p.1, Real.exp p.2.1 - weightMin p.1 p.2.2, p.2.2),
    positive_iff.mpr (by simpa only [sub_add_cancel] using Real.exp_pos p.2.1)⟩
  left_inv p := by
    apply Subtype.ext
    simp only [Real.exp_log (positive_iff.mp p.property), add_sub_cancel_right]
  right_inv p := by
    simp only [sub_add_cancel, Real.log_exp]
  continuous_toFun := by
    have h : Continuous (fun p : Positive k => Real.log (p.val.2.1 +
        weightMin p.val.1 p.val.2.2)) := by
      apply Continuous.log
      · exact (continuous_weightTotal (k := k)).comp continuous_subtypeVal
      · intro p
        exact (positive_iff.mp p.property).ne'
    exact Continuous.prodMk (by fun_prop) (Continuous.prodMk h (by fun_prop))
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact Continuous.prodMk (by fun_prop) (Continuous.prodMk
      (Continuous.sub (by fun_prop) (continuous_weightFree (k := k))) (by fun_prop))

end Arnold2001_5
