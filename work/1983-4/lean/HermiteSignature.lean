module
public import HermiteLift
public import Score
public import Mathlib.LinearAlgebra.QuadraticForm.Signature
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

@[expose] public section
noncomputable section
open Module LinearMap
open scoped Classical
namespace Arnold1983_4.Hermite
variable {A : Type*} [CommRing A] [Algebra ℝ A]

/-!
# Hermite's signature theorem for finite real algebras

The signature of the trace pairing weighted by w counts the signs of w
at distinct real algebra maps, even when the algebra is nonreduced.
-/

/-- The quadratic form of the weighted trace pairing. -/
def traceQ (w : A) : QuadraticForm ℝ A :=
  ((Algebra.traceForm ℝ A).compLeft (Algebra.lmul ℝ A w)).toQuadraticMap

theorem traceQ_apply (w x : A) :
    traceQ w x = Algebra.trace ℝ A (w * x ^ 2) := by
  change Algebra.trace ℝ A (w * x * x) = _
  rw [mul_assoc, sq]

theorem traceQ_neg (w : A) : traceQ (-w) = -traceQ w := by
  ext x
  simp [traceQ_apply]

/-- The integer signature of the trace form. -/
def signature (w : A) : ℤ := (sigPos (traceQ w) : ℤ) - sigNeg (traceQ w)


/-- On the kernel of f the map g is injective, with negative-definite image.
This bounds the dimension of the domain by rank-nullity. -/
theorem dim_bound {M X Y : Type*} [AddCommGroup M] [Module ℝ M] [FiniteDimensional ℝ M]
    [AddCommGroup X] [Module ℝ X] [FiniteDimensional ℝ X]
    [AddCommGroup Y] [Module ℝ Y] [FiniteDimensional ℝ Y]
    (Q : QuadraticForm ℝ M) (f : X →ₗ[ℝ] Y) (g : X →ₗ[ℝ] M)
    (h : ∀ x : X, x ≠ 0 → f x = 0 → Q (g x) < 0) :
    finrank ℝ X ≤ finrank ℝ Y + sigNeg Q := by
  let u := g.comp (ker f).subtype
  have hu : ∀ x, x ≠ 0 → Q (u x) < 0 := fun x hx =>
    h x.val (Submodule.coe_eq_zero.not.mpr hx) x.property
  have hinj : Function.Injective u := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    by_contra hne
    have hh := hu x hne
    rw [hx, map_zero] at hh
    exact lt_irrefl _ hh
  rw [← finrank_range_add_finrank_ker f, ← finrank_range_of_inj hinj]
  apply Nat.add_le_add (range f).finrank_le
  apply le_sigNeg_of_negDef
  intro y hy
  rw [QuadraticMap.restrict_apply, _root_.neg_apply, neg_pos]
  have hne := Submodule.coe_eq_zero.not.mpr hy
  obtain ⟨x, hx⟩ := y.property
  rw [← hx]
  exact hu x (fun hz => hne (hx.symm.trans (by rw [hz, map_zero])))


/-- Real places where a weight is negative. -/
abbrev Neg (w : A) := {χ : A →ₐ[ℝ] ℝ // χ w < 0}

/-- Real places where a weight is positive. -/
abbrev Pos (w : A) := {χ : A →ₐ[ℝ] ℝ // 0 < χ w}

variable [FiniteDimensional ℝ A]

namespace RealData
variable (D : RealData A) (w : A)

/-- Embed independent coordinates at the negative places using the lifted indicators. -/
def embed : (Neg w → ℝ) →ₗ[ℝ] A where
  toFun z := ∑ i : Neg w, z i • D.e i.val
  map_add' x y := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' r z := by simp only [Pi.smul_apply, smul_assoc, Finset.smul_sum, RingHom.id_apply]

theorem embed_evaluation (z : Neg w → ℝ) (j : Neg w) : j.val (D.embed w z) = z j := by
  change j.val (∑ i, z i • D.e i.val) = _
  rw [map_sum, Finset.sum_eq_single j]
  · rw [map_smul, D.indicator, ite_eq_left rfl, smul_eq_mul, mul_one]
  · intro i _ hi
    rw [map_smul, D.indicator, ite_eq_right (fun he => hi (Subtype.ext he.symm)), smul_zero]
  · simp

theorem embed_trace (z : Neg w → ℝ) (y : A) :
    Algebra.trace ℝ A (D.embed w z * y) = ∑ i, z i * (D.τ i.val * i.val y) := by
  change Algebra.trace ℝ A ((∑ i, z i • D.e i.val) * y) = _
  rw [Finset.sum_mul, map_sum]
  exact Finset.sum_congr rfl fun i _ => by
    rw [smul_mul_assoc, map_smul, smul_eq_mul, D.tr_e]


theorem twist_value (x : A) :
    traceQ w (D.h * x) + traceQ w x =
      ∑ χ, D.τ χ * (χ w * (χ x) ^ 2) := by
  rw [traceQ_apply, traceQ_apply, mul_pow, mul_left_comm w, D.tr_h]
  exact Finset.sum_congr rfl fun χ _ => by rw [map_mul, map_pow]

theorem cross_zero (x : A) (z : Neg w → ℝ) :
    Algebra.trace ℝ A (D.embed w z * (w * (D.h * x))) = 0 := by
  rw [D.embed_trace]
  exact Finset.sum_eq_zero fun i _ => by
    rw [map_mul, map_mul, D.twist, zero_mul, mul_zero, mul_zero, mul_zero]

theorem embed_value (z : Neg w → ℝ) :
    traceQ w (D.embed w z) = ∑ i, D.τ i.val * (i.val w * (z i) ^ 2) := by
  rw [traceQ_apply, sq, mul_left_comm w, D.embed_trace]
  exact Finset.sum_congr rfl fun i _ => by
    rw [map_mul, D.embed_evaluation]
    ring

theorem decomposition (x : A) (z : Neg w → ℝ) :
    traceQ w (D.h * x + D.embed w z) =
      traceQ w (D.h * x) + traceQ w (D.embed w z) := by
  rw [traceQ_apply, traceQ_apply, traceQ_apply]
  have ha : ∀ a b : A, w * (a + b) ^ 2 =
      w * a ^ 2 + w * b ^ 2 + b * (w * a) + b * (w * a) := by
    intros
    ring
  rw [ha, map_add, map_add, map_add, D.cross_zero, add_zero, add_zero]


theorem twist_neg {x : A} (hx : 0 < traceQ w x)
    (hvan : ∀ i : Pos w, i.val x = 0) : traceQ w (D.h * x) < 0 := by
  have h0 : traceQ w (D.h * x) + traceQ w x ≤ 0 := by
    rw [D.twist_value]
    apply Finset.sum_nonpos
    intro χ _
    apply mul_nonpos_of_nonneg_of_nonpos (D.pos χ).le
    rcases le_or_gt (χ w) 0 with hw | hw
    · exact mul_nonpos_of_nonpos_of_nonneg hw (sq_nonneg _)
    · have hχ : χ x = 0 := hvan ⟨χ, hw⟩
      simp [hχ]
  linarith

theorem embed_neg {z : Neg w → ℝ} (hz : z ≠ 0) :
    traceQ w (D.embed w z) < 0 := by
  rw [D.embed_value]
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hz
  exact Finset.sum_neg' (fun i _ => mul_nonpos_of_nonneg_of_nonpos (D.pos i.val).le
    (mul_nonpos_of_nonpos_of_nonneg i.property.le (sq_nonneg _)))
    ⟨j, Finset.mem_univ _, mul_neg_of_pos_of_neg (D.pos _)
      (mul_neg_of_neg_of_pos j.property (sq_pos_of_ne_zero hj))⟩

theorem sum_neg {V : Submodule ℝ A} (hV : ((traceQ w).restrict V).PosDef)
    {u : V × (Neg w → ℝ)} (hu : u ≠ 0) (hvan : ∀ i : Pos w, i.val u.1 = 0) :
    traceQ w (D.h * u.1.val + D.embed w u.2) < 0 := by
  by_cases hx : u.1 = 0
  · have hz : u.2 ≠ 0 := fun hz => hu (Prod.ext hx hz)
    simpa [hx] using D.embed_neg w hz
  · have ht := D.twist_neg w (show 0 < traceQ w u.1.val from hV u.1 hx) hvan
    by_cases hz : u.2 = 0
    · simpa [hz] using ht
    · rw [D.decomposition]
      exact add_neg ht (D.embed_neg w hz)


end RealData

/-- Pair positive directions with negative directions using the twist and
the real indicators. Only the positive real places obstruct the pairing. -/
theorem sigPos_bound (w : A) :
    sigPos (traceQ w) + Fintype.card (Neg w) ≤ Fintype.card (Pos w) + sigNeg (traceQ w) := by
  obtain ⟨V, hdim, hV⟩ := exists_finrank_eq_sigPos_and_posDef (traceQ w)
  obtain ⟨D⟩ := exists_data A
  let f : V × (Neg w → ℝ) →ₗ[ℝ] (Pos w → ℝ) := LinearMap.pi fun i =>
    i.val.toLinearMap.comp (V.subtype.comp (LinearMap.fst ℝ _ _))
  let g : V × (Neg w → ℝ) →ₗ[ℝ] A :=
    (((Algebra.lmul ℝ A) D.h).comp V.subtype).coprod (D.embed w)
  have hdim' := dim_bound (traceQ w) f g (fun u hu hfu =>
    D.sum_neg w hV hu (fun i => congrFun hfu i))
  rw [finrank_prod, hdim, finrank_pi, finrank_pi] at hdim'
  exact hdim'

theorem signature_card (w : A) :
    signature w = (Fintype.card (Pos w) : ℤ) - Fintype.card (Neg w) := by
  have hp := sigPos_bound w
  have hn := sigPos_bound (-w)
  rw [traceQ_neg, sigPos_neg, sigNeg_neg] at hn
  simp only [Neg, Pos, Fintype.card_subtype, map_neg, neg_lt_zero, neg_pos] at hp hn ⊢
  unfold signature
  omega


/-- Hermite's signature theorem, with every distinct real character counted once. -/
theorem signature_eq (w : A) : signature w = ∑ χ : A →ₐ[ℝ] ℝ, sgn (χ w) := by
  have split_sign (r : ℝ) :
      sgn r = (if 0 < r then 1 else 0) - (if r < 0 then 1 else 0) := by
    rcases lt_trichotomy r 0 with h | rfl | h
    · simp [sgn_neg h, h, h.not_gt]
    · simp
    · simp [sgn_pos h, h, h.not_gt]
  simp only [signature_card, Pos, Neg, Fintype.card_subtype, split_sign,
    Finset.sum_sub_distrib, Finset.sum_boole]

end Arnold1983_4.Hermite
