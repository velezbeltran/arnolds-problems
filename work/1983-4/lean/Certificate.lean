module
public import Attainment
public import StationaryMatrix
public import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas

/-!
# Arnold 1983-4

An exact formula using integers only. There is no test for the existence
of an arrangement or of a real root in the definition of the answer.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4

/-- The finite matrix formula. The order of the matrices can grow very rapidly. -/
def formula (n : ℕ) : ℕ :=
  momentAnswer n (initialSign n) Stationary.edges
    (fun c J => Hermite.integerVariations (Stationary.matrix c J))

/-- The greatest difference between the two numbers of regions for n distinct lines. -/
theorem arnold_1983_4 (n : ℕ) : IsGreatest (possible n) (formula n) := by
  have ht : Stationary.tables (n := n) =
      fun c J => Hermite.integerVariations (Stationary.matrix c J) :=
    funext fun c => funext fun J => Stationary.tables_matrix c J
  unfold formula
  rw [← ht]
  exact Stationary.greatest_from_tables n

theorem upper_bound {n : ℕ} {L : Fin n → Set Plane} {paint : Plane → Bool}
    (h : Arrangement L) (hc : Checkerboard L paint) : imbalance L paint ≤ formula n :=
  (arnold_1983_4 n).2 ⟨L,paint,h,hc,rfl⟩

theorem attained (n : ℕ) :
    ∃ (L : Fin n → Set Plane) (paint : Plane → Bool),
      Arrangement L ∧ Checkerboard L paint ∧ imbalance L paint = formula n :=
  (arnold_1983_4 n).1

open Stationary in
/-- The signed integer expression P(n), before taking the integer root. -/
def powerSum (n : ℕ) : ℤ :=
  ∑ c : Fin n → Fin n, momentExpression (initialSign n) (edges c) (momentPower n)
    (fun J => Hermite.integerVariations (matrix c J))

open Stationary in
theorem powerSum_eq (n : ℕ) :
    powerSum n = ((∑ y ∈ Finset.univ.sigma (samples (n := n)),
      score y.1 y.2 ^ momentPower n : ℕ) : ℤ) := by
  unfold powerSum
  apply momentFamily_eq_even (samples := samples) (signs := signs)
  · exact fun _ _ _ hx _ he => sgn_unit (p_ne (mem_samples.mp hx).1 he)
  · intro c _ J _
    rw [← tables_matrix]
    exact tables_eq c J

theorem powerSum_nonneg (n : ℕ) : 0 ≤ powerSum n := by
  rw [powerSum_eq]
  exact Int.natCast_nonneg _

open Stationary in
/-- The positive-degree integer root of P(n) gives exactly the threshold count. -/
theorem integer_root (n : ℕ) :
    Nat.nthRoot (momentPower n) (powerSum n).toNat = formula n := by
  let all := Finset.univ.sigma (samples (n := n))
  let value := fun y : (_ : Fin n → Fin n) × (Fin (2*n) → ℝ) => score y.1 y.2
  have hg := arnold_1983_4 n
  have hb : ∀ y ∈ all, value y ≤ formula n := by
    intro y hy
    exact hg.2 (legal y.1 y.2 (Finset.mem_sigma.mp hy).2)
  obtain ⟨c,x,hx,hlo⟩ := cover _ hg.1
  have hmem : (⟨c,x⟩ : (_ : Fin n → Fin n) × (Fin (2*n) → ℝ)) ∈ all :=
    Finset.mem_sigma.mpr ⟨Finset.mem_univ c,hx⟩
  have hu : formula n ≤ momentUpper n := by
    refine hlo.trans (momentScore_le ?_ (edges_card_le c) ?_)
    · unfold initialSign
      split <;> decide
    · exact fun _ he => sgn_unit (p_ne (mem_samples.mp hx).1 he)
  have hcard : all.card < 2 ^ (2 * momentBits n) := by
    unfold all
    rw [Finset.card_sigma]
    exact (moment_sample_count H_le samples_card_le).trans_le
      (Nat.pow_le_pow_right (by decide) (show momentBits n ≤ 2 * momentBits n by omega))
  have ha : ∃ y ∈ all, value y = formula n :=
    ⟨_,hmem,le_antisymm (hb _ hmem) hlo⟩
  have h := moment_bounds ha hb hu (by unfold momentUpper; omega) hcard
  rw [powerSum_eq,Int.toNat_natCast]
  exact Nat.nthRoot_eq_of_le_of_lt h.1 h.2

/-- The exact maximum in the integer-root notation of the manuscript. -/
theorem arnold_integer_root (n : ℕ) :
    IsGreatest (possible n) (Nat.nthRoot (momentPower n) (powerSum n).toNat) := by
  rw [integer_root]
  exact arnold_1983_4 n

end Arnold1983_4
