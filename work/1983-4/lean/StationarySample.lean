module
public import StationaryData

/-!
# Sampling the affine checkerboard score by stationary equations

Every arrangement of distinct graphs with only ordinary finite crossings
has a choice of class map and a parameter vector off the walls. For
each such vector the stationary equations admit a real solution giving
the same crossing signs.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Stationary
open MvPolynomial Wiring

variable {n : ℕ}

/-- Find a stationary solution realizing the requested crossing signs. -/
theorem sample_exists (c : Fin n → Fin n) (x₀ : Fin (2*n) → ℝ)
    (h₀ : aeval x₀ (h c) ≠ 0) :
    ∃ x : Fin (2*n) → ℝ, aeval x (h c) ≠ 0 ∧
      (∀ e ∈ edges c, 0 < aeval x (p c e) * aeval x₀ (p c e)) ∧
      ∀ i, aeval x (pderiv i ((h c)^2)) = x i ^ (2*H c+1) := by
  obtain ⟨x, hx, hs, he⟩ := exists_polynomial_aeval
    (fun e : edges c => p c e.val) (h c)
    (fun _ hne e => p_ne hne e.property) (H c) (homogeneous_h c) x₀ h₀
  exact ⟨x, hx, fun e hem => hs ⟨e, hem⟩, he⟩

/-- Choose as a class name an arbitrary label having the required slope. -/
theorem representation (m b : Fin n → ℝ) (hd : Distinct m b) (ht : NoThree m b) :
    ∃ (c : Fin n → Fin n) (x : Fin (2*n) → ℝ),
      aeval x (h c) ≠ 0 ∧ slopes c x = m ∧ intercepts x = b := by
  let g : Set.range m → Fin n := fun y => y.property.choose
  let c : Fin n → Fin n := fun i => g (Set.rangeFactorization m i)
  have hg (i : Fin n) : m (c i) = m i :=
    (Set.rangeFactorization m i).property.choose_spec
  have hc : ∀ i j, m i = m j ↔ c i = c j := by
    intro i j
    constructor
    · intro he
      exact congrArg g (Subtype.ext he)
    · intro he
      exact (hg i).symm.trans ((congrArg m he).trans (hg j))
  have hm : slopes c (pack m b) = m := funext fun i => (slopes_pack _ _ _ i).trans (hg i)
  have hb : intercepts (pack m b) = b := funext (intercepts_pack m b)
  refine ⟨c, pack m b, ?_, hm, hb⟩
  rw [h_ne_iff, hm, hb]
  exact ⟨hd, ht, hc⟩

end Arnold1983_4.Stationary
