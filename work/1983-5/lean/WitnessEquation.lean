module
public import WitnessPoints

/-!
# A single integer polynomial for the threshold problem

Its variables are the coefficients, the k maximum candidates, the
additional list of m regular points, k Gram matrices and one auxiliary
scalar. The optional regular list has length zero in the unrestricted
mode and (d−1)^n in the all-real mode.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial
open scoped Matrix

namespace Encoding

abbrev Slots (n d k m : ℕ) := Exponent n d ⊕
  (Fin k × Fin n) ⊕ (Fin m × Fin n) ⊕ (Fin k × Fin n × Fin n)

variable {n d k m : ℕ} {R : Type}

def coefficients (r : Slots n d k m → R) (e : Exponent n d) : R := r (.inl e)
def candidates (r : Slots n d k m → R) (i : Fin k) (j : Fin n) : R := r (.inr (.inl (i,j)))
def regulars (r : Slots n d k m → R) (i : Fin m) (j : Fin n) : R := r (.inr (.inr (.inl (i,j))))
def factors (r : Slots n d k m → R) (i : Fin k) : Square n R :=
  Matrix.of fun j l => r (.inr (.inr (.inr (i,j,l))))

def pack (a : Exponent n d → R) (x : Fin k → Fin n → R) (y : Fin m → Fin n → R)
    (L : Fin k → Square n R) : Slots n d k m → R :=
  Sum.elim a (Sum.elim (Function.uncurry x) (Sum.elim (Function.uncurry y)
    (fun t => L t.1 t.2.1 t.2.2)))

def trial (n d k m : ℕ) : Expr (Slots n d k m ⊕ Unit) :=
  squash (guardProduct (coefficients X) (candidates X) (regulars X))
    (residual (coefficients X) (candidates X) (regulars X) (factors X))

theorem read_coefficients (r : Slots n d k m → ℝ) :
    read r (coefficients X) = coefficients r := by
  funext e
  exact aeval_X _ _

theorem read_candidates (r : Slots n d k m → ℝ) (i : Fin k) :
    read r (candidates X i) = candidates r i := by
  funext j
  exact aeval_X _ _

theorem read_regulars (r : Slots n d k m → ℝ) (i : Fin m) :
    read r (regulars X i) = regulars r i := by
  funext j
  exact aeval_X _ _

theorem read_factors (r : Slots n d k m → ℝ) (i : Fin k) :
    readMatrix r (factors X i) = factors r i := by
  apply Matrix.ext
  intro j l
  exact aeval_X _ _

def valid (f : MvPolynomial (Fin n) ℝ) (d : ℕ)
    (x : Fin k → Fin n → ℝ) (y : Fin m → Fin n → ℝ) (L : Fin k → Square n ℝ) : Prop :=
  (f.totalDegree = d ∧ Function.Injective x ∧ (∀ i, (-hessAt f (x i)).det ≠ 0) ∧
    Function.Injective y ∧ ∀ j, nonsingular f (y j)) ∧
  (∀ i, critical f (x i)) ∧ (∀ i, -hessAt f (x i) = (L i)ᵀ * L i) ∧
    (∀ j, critical f (y j))

theorem trial_iff (r : Slots n d k m → ℝ) :
    (∃ z : Unit → ℝ, aeval (Sum.elim r z) (trial n d k m) = 0) ↔
      valid (polynomial (coefficients r)) d (candidates r) (regulars r) (factors r) := by
  rw [trial, squash_iff _ _ _ (residual_nonneg ..), guardProduct_ne, residual_zero]
  simp only [read_coefficients, read_candidates, read_regulars, read_factors, valid]

theorem has_trial_iff :
    (∃ w : Slots n d k m ⊕ Unit → ℝ, aeval w (trial n d k m) = 0) ↔
      ∃ r : Slots n d k m → ℝ,
        valid (polynomial (coefficients r)) d (candidates r) (regulars r) (factors r) := by
  constructor
  · rintro ⟨w, hw⟩
    refine ⟨w ∘ Sum.inl, (trial_iff _).mp ⟨w ∘ Sum.inr, ?_⟩⟩
    have he : Sum.elim (w ∘ Sum.inl) (w ∘ Sum.inr) = w := by
      funext s
      cases s <;> rfl
    rwa [he]
  · rintro ⟨r, hr⟩
    obtain ⟨z, hz⟩ := (trial_iff r).mpr hr
    exact ⟨Sum.elim r z, hz⟩

theorem trial_spec (n d k m : ℕ) :
    (∃ w : Slots n d k m ⊕ Unit → ℝ, aeval w (trial n d k m) = 0) ↔
      ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧
        (∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧
          ∀ i, critical f (x i) ∧ (-hessAt f (x i)).PosDef) ∧
        ∃ y : Fin m → Fin n → ℝ, Function.Injective y ∧
          ∀ i, critical f (y i) ∧ nonsingular f (y i) := by
  rw [has_trial_iff]
  constructor
  · rintro ⟨r, ⟨hd, hx, hdet, hy, hn⟩, hcx, hgram, hcy⟩
    exact ⟨polynomial (coefficients r), hd,
      ⟨candidates r, hx, fun i => ⟨hcx i,
        (gram_iff _).mpr ⟨hdet i, factors r i, hgram i⟩⟩⟩,
      ⟨regulars r, hy, fun j => ⟨hcy j, hn j⟩⟩⟩
  · rintro ⟨f, hd, ⟨x, hx, hp⟩, ⟨y, hy, hreg⟩⟩
    obtain ⟨a, rfl⟩ := exists_array f hd.le
    have h := fun i => (gram_iff _).mp (hp i).2
    choose L hL using (fun i => (h i).2)
    exact ⟨pack a x y L, ⟨hd, hx, fun i => (h i).1, hy, fun j => (hreg j).2⟩,
      fun i => (hp i).1, hL, fun j => (hreg j).1⟩

theorem trial_nonneg (r : Slots n d k m ⊕ Unit → ℝ) : 0 ≤ aeval r (trial n d k m) := by
  rw [trial, squash, map_add, map_pow, aeval_rename]
  exact add_nonneg (sq_nonneg _) (residual_nonneg ..)

end Encoding

open Encoding

abbrev WitnessVars (n d k : ℕ) (full : Bool) :=
  Slots n d k (if full then (d-1)^n else 0) ⊕ Unit

/-- The single sum of squares for a threshold, including the inverse variable. -/
def witnessEquation (n d k : ℕ) (full : Bool) : MvPolynomial (WitnessVars n d k full) ℤ :=
  trial n d k (if full then (d-1)^n else 0)

theorem witnessEquation_nonneg {n d k : ℕ} {full : Bool}
    (r : WitnessVars n d k full → ℝ) :
    0 ≤ aeval r (witnessEquation n d k full) := trial_nonneg _

theorem witnessEquation_iff (n d k : ℕ) (full : Bool) :
    (∃ r : WitnessVars n d k full → ℝ, aeval r (witnessEquation n d k full) = 0) ↔
      witnessTarget n d k full := by
  rw [witnessEquation, trial_spec, witnessTarget]
  refine exists_congr fun f => and_congr_right fun _ => and_congr_right fun _ => ?_
  cases full
  · exact ⟨fun _ h => by contradiction, fun _ =>
      ⟨Fin.elim0, fun i => Fin.elim0 i, fun i => Fin.elim0 i⟩⟩
  · exact ⟨fun h _ => h, fun h => h rfl⟩

end Arnold1983_5
