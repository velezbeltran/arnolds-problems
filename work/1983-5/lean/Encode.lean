module
public import EncodeProblem
public import RealTerms
public import Mathlib.Data.Fintype.Prod

/-!
# Encoding Arnold 1983-5 as a closed sentence over the reals

Each atomic test is the sign or the vanishing of an integer polynomial.
All point, radius and coefficient variables are bound by tuple quantifiers.
The resulting closed formula is independent of the decision procedure.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Topology Filter

namespace Encoding

variable {α β ι : Type} {n d k : ℕ}

def implies (s t : Sentence α) : Sentence α := .neg (.and s (.neg t))
def equiv (s t : Sentence α) : Sentence α := .and (implies s t) (implies t s)
def each [Fintype β] (s : Sentence (α ⊕ β)) : Sentence α := .neg (.ex (.neg s))
def someIndex [Fintype ι] (s : ι → Sentence α) : Sentence α :=
  .neg (.all fun i => .neg (s i))

theorem implies_iff (s t : Sentence α) (r : α → ℝ) :
    (implies s t).eval r ↔ (s.eval r → t.eval r) := by
  simp [implies]

theorem equiv_iff (s t : Sentence α) (r : α → ℝ) :
    (equiv s t).eval r ↔ (s.eval r ↔ t.eval r) := by
  simp only [equiv, Sentence.eval, implies_iff, iff_iff_implies_and_implies]

theorem each_iff [Fintype β] (s : Sentence (α ⊕ β)) (r : α → ℝ) :
    (each s).eval r ↔ ∀ x : β → ℝ, s.eval (Sum.elim r x) := by
  simp [each]

theorem someIndex_iff [Fintype ι] (s : ι → Sentence α) (r : α → ℝ) :
    (someIndex s).eval r ↔ ∃ i, (s i).eval r := by
  simp [someIndex]

/-- Carry parameters through a new quantifier. -/
def lift (v : ι → Expr α) : ι → Expr (α ⊕ β) := fun i => rename Sum.inl (v i)

def vars : β → Expr (α ⊕ β) := fun i => X (Sum.inr i)

theorem read_lift (r : α → ℝ) (s : β → ℝ) (v : ι → Expr α) :
    read (Sum.elim r s) (lift v) = read r v := by
  funext i
  rw [read, lift, aeval_rename]
  rfl

theorem read_vars (r : α → ℝ) (s : β → ℝ) :
    read (Sum.elim r s) vars = s := by
  funext i
  rw [read, vars, aeval_X]
  rfl

/-- Nonzero top homogeneous part. The zero polynomial has total degree zero in Lean. -/
def exactDeg (a : Exponent n d → Expr α) : Sentence α :=
  if d = 0 then .zero 0 else
  someIndex fun m : Exponent n d =>
    if m.val.degree = d then .neg (.zero (a m)) else .pos 0

theorem exactDeg_iff (a : Exponent n d → Expr α) (r : α → ℝ) :
    (exactDeg a).eval r ↔ (polynomial (read r a)).totalDegree = d := by
  rw [exact_degree]
  by_cases hd : d = 0
  · simp [exactDeg, hd]
  · simp only [exactDeg, hd, ite_false, someIndex_iff, false_or]
    refine exists_congr fun m => ?_
    by_cases he : m.val.degree = d <;> simp [he, read]

def eqPoint (x y : Fin n → Expr α) : Sentence α := .all fun i => .zero (x i - y i)

theorem eqPoint_iff (x y : Fin n → Expr α) (r : α → ℝ) :
    (eqPoint x y).eval r ↔ read r x = read r y := by
  rw [funext_iff]
  simp only [eqPoint, Sentence.eval, map_sub, sub_eq_zero, read]

def distinct (x : Fin k → Fin n → Expr α) : Sentence α :=
  .all fun i => .all fun j => if i = j then .zero 0 else .neg (eqPoint (x i) (x j))

theorem distinct_iff (x : Fin k → Fin n → Expr α) (r : α → ℝ) :
    (distinct x).eval r ↔ Function.Injective (fun i => read r (x i)) := by
  simp only [distinct, Sentence.eval]
  constructor
  · intro h i j he
    by_contra hne
    have hi := h i j
    simp only [hne, ite_false, Sentence.eval, eqPoint_iff] at hi
    exact hi he
  · intro h i j
    by_cases he : i = j
    · simp [he]
    · simp only [he, ite_false, Sentence.eval, eqPoint_iff]
      exact fun hxy => he (h hxy)

def nearby (x y : Fin n → Expr α) (ρ : Unit → Expr α) : Sentence α :=
  .all fun i => .and (.pos ((y i - x i) - (-ρ ()))) (.pos (ρ () - (y i - x i)))

theorem nearby_iff (x y : Fin n → Expr α) (ρ : Unit → Expr α) (r : α → ℝ) :
    (nearby x y ρ).eval r ↔
      ∀ i, -read r ρ () < read r y i - read r x i ∧ read r y i - read r x i < read r ρ () := by
  simp only [nearby, Sentence.eval, map_sub, map_neg, sub_pos, read]

/-- A strictly positive radius and all competing points in the resulting box. -/
def strictAt (a : Exponent n d → Expr α) (x : Fin n → Expr α) : Sentence α :=
  .ex (β := Unit) (.and (.pos (vars ())) (each (β := Fin n)
    (implies (nearby (lift (lift x)) vars (lift vars))
      (implies (.neg (eqPoint vars (lift (lift x))))
        (.pos (value (lift (lift a)) (lift (lift x)) - value (lift (lift a)) vars))))))

theorem strict_iff (a : Exponent n d → Expr α) (x : Fin n → Expr α) (r : α → ℝ) :
    (strictAt a x).eval r ↔
      ∀ᶠ y in 𝓝 (read r x), y ≠ read r x →
        eval y (polynomial (read r a)) < eval (read r x) (polynomial (read r a)) := by
  rw [strictAt_iff]
  simp only [strictAt, Sentence.eval, each_iff, implies_iff, nearby_iff, eqPoint_iff, map_sub,
    value_eval, sub_pos, read_vars, read_lift]
  constructor
  · rintro ⟨ρ, hr, h⟩
    exact ⟨ρ (), by simpa [vars] using hr, h⟩
  · rintro ⟨ρ, hr, h⟩
    exact ⟨fun _ => ρ, by simpa [vars] using hr, h⟩

def stationary (a : Exponent n d → Expr α) (x : Fin n → Expr α) : Sentence α :=
  .all fun i => .zero (gradient a x i)

theorem stationary_iff (a : Exponent n d → Expr α) (x : Fin n → Expr α) (r : α → ℝ) :
    (stationary a x).eval r ↔ critical (polynomial (read r a)) (read r x) := by
  simp only [stationary, Sentence.eval, gradient_eval, critical]

/-- A block of k points, each with n real coordinates. -/
def points : Fin k → Fin n → Expr (α ⊕ (Fin k × Fin n)) :=
  fun i j => vars (i,j)

theorem read_points (r : α → ℝ) (z : Fin k × Fin n → ℝ) (i : Fin k) :
    read (Sum.elim r z) (points i) = Function.curry z i := by
  funext j
  simp [read, points, vars]

theorem ex_points_iff (P : (Fin k → Fin n → ℝ) → Prop) :
    (∃ z : Fin k × Fin n → ℝ, P (Function.curry z)) ↔ ∃ x, P x := by
  constructor
  · rintro ⟨z, h⟩
    exact ⟨_, h⟩
  · rintro ⟨x, h⟩
    exact ⟨Function.uncurry x, h⟩

def realCritical (a : Exponent n d → Expr α) : Sentence α :=
  .ex (β := Fin ((d-1)^n) × Fin n) (.and (distinct points) (each (β := Fin n)
    (equiv (stationary (lift (lift a)) vars)
      (someIndex fun i => eqPoint vars (lift (points i))))))

theorem realCritical_iff (a : Exponent n d → Expr α) (r : α → ℝ) :
    (realCritical a).eval r ↔ allReal d (polynomial (read r a)) := by
  simp only [realCritical, Sentence.eval, distinct_iff, each_iff, equiv_iff, stationary_iff,
    someIndex_iff, eqPoint_iff, read_vars, read_lift, read_points]
  exact ex_points_iff (fun x : Fin ((d-1)^n) → Fin n → ℝ =>
    Function.Injective x ∧ ∀ y, critical (polynomial (read r a)) y ↔ ∃ i, y = x i)

def maxima (k : ℕ) (a : Exponent n d → Expr α) : Sentence α :=
  .ex (β := Fin k × Fin n)
    (.and (distinct points) (.all fun i => strictAt (lift a) (points i)))

theorem maxima_iff (a : Exponent n d → Expr α) (r : α → ℝ) :
    (maxima k a).eval r ↔ ∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧
      ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i →
        eval y (polynomial (read r a)) < eval (x i) (polynomial (read r a)) := by
  simp only [maxima, Sentence.eval, distinct_iff, strict_iff, read_lift, read_points]
  exact ex_points_iff (fun x : Fin k → Fin n → ℝ =>
    Function.Injective x ∧ ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i →
      eval y (polynomial (read r a)) < eval (x i) (polynomial (read r a)))

def condition (full : Bool) (a : Exponent n d → Expr α) : Sentence α :=
  if full then realCritical a else .zero 0

theorem condition_iff (full : Bool) (a : Exponent n d → Expr α) (r : α → ℝ) :
    (condition full a).eval r ↔ (full = true → allReal d (polynomial (read r a))) := by
  cases full <;> simp [condition, realCritical_iff]

end Encoding

open Encoding

/-- Closed sentence asking for at least k distinct strict local maximum points. -/
def encode (n d k : ℕ) (full : Bool) : Sentence Empty :=
  .ex (β := Exponent n d)
    (.and (exactDeg vars) (.and (condition full vars) (maxima k vars)))

theorem encode_iff (n d k : ℕ) (full : Bool) :
    (encode n d k full).eval Empty.elim ↔ feasible n d k full := by
  simp only [encode, Sentence.eval, exactDeg_iff, condition_iff, maxima_iff, read_vars]
  constructor
  · rintro ⟨a, hd, hreal, hmax⟩
    exact ⟨polynomial a, hd, hreal, hmax⟩
  · rintro ⟨f, hd, hreal, hmax⟩
    obtain ⟨a, rfl⟩ := exists_array f hd.le
    exact ⟨a, hd, hreal, hmax⟩

end Arnold1983_5
