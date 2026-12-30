module
public import PlaneFiveModel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Soundness of the integer bounds on a unit square -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Five

def Valid (u v : ℝ) (p : Model) (x : ℝ) : Prop :=
  |x - ((p.a : ℝ) + p.b*u + p.c*v)| ≤ p.e

variable {u v x y : ℝ} {p q : Model}

theorem const_valid (u v : ℝ) (k : ℤ) : Valid u v (Model.const k) k := by
  simp [Valid,Model.const]

theorem Valid.add (hp : Valid u v p x) (hq : Valid u v q y) :
    Valid u v (p.add q) (x+y) := by
  unfold Valid at *
  simp only [Model.add,Int.cast_add]
  rw [show x + y - ((p.a + q.a : ℝ) + (p.b + q.b : ℝ)*u + (p.c + q.c : ℝ)*v) =
    x - (p.a + p.b*u + p.c*v) + (y - (q.a + q.b*u + q.c*v)) by ring]
  exact (abs_add_le _ _).trans (add_le_add hp hq)

theorem Valid.sub (hp : Valid u v p x) (hq : Valid u v q y) :
    Valid u v (p.sub q) (x-y) := by
  unfold Valid at *
  simp only [Model.sub,Int.cast_add,Int.cast_sub]
  rw [show x - y - ((p.a - q.a : ℝ) + (p.b - q.b : ℝ)*u + (p.c - q.c : ℝ)*v) =
    x - (p.a + p.b*u + p.c*v) - (y - (q.a + q.b*u + q.c*v)) by ring]
  exact (abs_sub _ _).trans (add_le_add hp hq)

theorem Valid.delta (hp : Valid u v p x) (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
    |x - (p.a : ℝ)| ≤ (p.delta : ℝ) := by
  have hu' := mul_le_mul_of_nonneg_left hu (abs_nonneg (p.b : ℝ))
  have hv' := mul_le_mul_of_nonneg_left hv (abs_nonneg (p.c : ℝ))
  rw [mul_one,← abs_mul] at hu' hv'
  unfold Valid at hp
  simp only [Model.delta,Int.cast_add,Int.cast_abs]
  rw [show x - p.a = (p.b*u + p.c*v) + (x - (p.a + p.b*u + p.c*v)) by ring]
  exact (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add hu' hv')) hp)

theorem Valid.bound (hp : Valid u v p x) (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
    |x| ≤ (p.bound : ℝ) := by
  simp only [Model.bound,Int.cast_add,Int.cast_abs]
  calc
    _ = |(p.a : ℝ) + (x - p.a)| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add le_rfl (hp.delta hu hv))

theorem Valid.mul (hp : Valid u v p x) (hq : Valid u v q y) (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
    Valid u v (p.mul q) (x*y) := by
  have hx := hp.delta hu hv
  have hy := hq.delta hu hv
  unfold Valid at *
  simp only [Model.mul,Int.cast_mul,Int.cast_add,Int.cast_abs]
  rw [show x * y - ((p.a * q.a : ℝ) + (p.a * q.b + p.b * q.a : ℝ)*u +
        (p.a * q.c + p.c * q.a : ℝ)*v) =
      p.a * (y - (q.a + q.b*u + q.c*v)) +
      q.a * (x - (p.a + p.b*u + p.c*v)) +
      (x - p.a) * (y - q.a) by ring]
  refine (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans
    (add_le_add ?_ ?_)) ?_)
  · rw [abs_mul]
    exact mul_le_mul_of_nonneg_left hq (abs_nonneg _)
  · rw [abs_mul]
    exact mul_le_mul_of_nonneg_left hp (abs_nonneg _)
  · rw [abs_mul]
    exact mul_le_mul hx hy (abs_nonneg _) ((abs_nonneg _).trans hx)

theorem Valid.pow (hp : Valid u v p x) (hu : |u| ≤ 1) (hv : |v| ≤ 1) (n : ℕ) :
    Valid u v (p.pow n) (x^n) := by
  induction n with
  | zero => simpa only [pow_zero,Model.pow,Int.cast_one] using const_valid u v 1
  | succ n ih =>
    rw [Model.pow,pow_succ]
    exact ih.mul hp hu hv

namespace Box

variable {g h A B C : Model} {g' h' A' B' C' : ℝ} {peak : Bool}

private theorem err_valid (hu : |u| ≤ 1) (hv : |v| ≤ 1)
    (hg : Valid u v g g') (hh : Valid u v h h') (a b c d r s : ℤ) :
    |(c:ℝ)*g' - b*h' - d*r*u| ≤ (errorX g h b c d r).bound ∧
    |(a:ℝ)*h' - b*g' - d*s*v| ≤ (errorY g h a b d s).bound := by
  have p₁ := (const_valid u v c).mul hg hu hv
  have p₂ := (const_valid u v b).mul hh hu hv
  have p₃ := (const_valid u v a).mul hh hu hv
  have p₄ := (const_valid u v b).mul hg hu hv
  constructor
  · exact (((p₁.sub p₂).sub (q := ⟨0,d*r,0,0⟩) (by simp [Valid])).bound hu hv)
  · exact (((p₃.sub p₄).sub (q := ⟨0,0,d*s,0⟩) (by simp [Valid])).bound hu hv)

theorem tests_sound (z : Box) (hc : z.tests g h A B C peak = true)
    (hu : |u| ≤ 1) (hv : |v| ≤ 1) (hg : Valid u v g g') (hh : Valid u v h h')
    (hA : Valid u v A A') (hB : Valid u v B B') (hC : Valid u v C C') :
    let d : ℝ := A.a*C.a-B.a*B.a
    0 < (z.r:ℝ) ∧ 0 < (z.s:ℝ) ∧ d ≠ 0 ∧
    4 * |(C.a:ℝ)*g' - B.a*h' - d*z.r*u| < |d| * z.r ∧
    4 * |(A.a:ℝ)*h' - B.a*g' - d*z.s*v| < |d| * z.s ∧
    A'*C'-B'*B' ≠ 0 ∧
    (peak = true → A' < 0 ∧ 0 < A'*C'-B'*B') := by
  let d := det A B C
  have hd : (d.a:ℝ) = (A.a:ℝ)*C.a-B.a*B.a := by simp [d,det,Model.sub,Model.mul]
  dsimp only
  rw [← hd]
  simp only [tests,decide_eq_true_eq] at hc
  obtain ⟨hr,hs,h₁,h₂,h₃,h₄⟩ := hc
  have ht : Valid u v d (A'*C'-B'*B') := (hA.mul hC hu hv).sub (hB.mul hB hu hv)
  have hl : |A'*C'-B'*B' - d.a| < |(d.a:ℝ)| := (ht.delta hu hv).trans_lt (by exact_mod_cast h₃)
  obtain ⟨e₁,e₂⟩ := err_valid hu hv hg hh A.a B.a C.a d.a z.r z.s
  refine ⟨by exact_mod_cast hr,by exact_mod_cast hs,
    abs_pos.mp ((abs_nonneg _).trans_lt hl),?_,?_,?_,?_⟩
  · exact (mul_le_mul_of_nonneg_left e₁ (by norm_num : (0:ℝ) ≤ 4)).trans_lt
      (by exact_mod_cast h₁)
  · exact (mul_le_mul_of_nonneg_left e₂ (by norm_num : (0:ℝ) ≤ 4)).trans_lt
      (by exact_mod_cast h₂)
  · intro hz
    rw [hz,zero_sub,abs_neg] at hl
    exact lt_irrefl _ hl
  · intro hpeak
    have hn : (A.a:ℝ) + A.delta < 0 := by exact_mod_cast (h₄ hpeak).1
    have hp : 0 < (d.a:ℝ) := by exact_mod_cast (h₄ hpeak).2
    rw [abs_of_pos hp] at hl
    constructor
    · linarith only [hn,(abs_le.mp (hA.delta hu hv)).2]
    · linarith only [(abs_lt.mp hl).1]

end Box
end Arnold1983_5.Plane.Five
