module
public import Moment
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

/-!
# The sign-monomial expansion of the moment

All variables have square one. A monomial is indexed by the variables
with odd exponent. Multiplication by a variable toggles its index.
The recurrence uses only integer arithmetic and finite sets.
-/

@[expose] public section
namespace Arnold1983_4

variable {E : Type*} [DecidableEq E]

def momentToggle (e : E) (J : Finset E) : Finset E :=
  if e ∈ J then J.erase e else insert e J

private theorem toggle_twice (e : E) (J : Finset E) :
    momentToggle e (momentToggle e J) = J := by
  by_cases h : e ∈ J <;> simp [momentToggle, h]

private theorem toggle_mem {t : Finset E} {e : E} (he : e ∈ t)
    {J : Finset E} (hJ : J ∈ t.powerset) : momentToggle e J ∈ t.powerset := by
  rw [Finset.mem_powerset] at *
  unfold momentToggle
  split
  · exact (Finset.erase_subset _ _).trans hJ
  · exact Finset.insert_subset_iff.mpr ⟨he, hJ⟩

private theorem prod_toggle (σ : E → ℤ) {e : E} (he : σ e = 1 ∨ σ e = -1) (J : Finset E) :
    (∏ j ∈ momentToggle e J, σ j) = σ e * ∏ j ∈ J, σ j := by
  unfold momentToggle
  split
  next h =>
    have hs : σ e * σ e = 1 := by rcases he with h|h <;> simp [h]
    rw [← Finset.mul_prod_erase J σ h, ← mul_assoc, hs, one_mul]
  next h => exact Finset.prod_insert h

/-- Coefficients modulo the relations Y_e² = 1. -/
def momentCoeff (c : ℤ) (t : Finset E) : ℕ → Finset E → ℤ
  | 0, J => if J = ∅ then 1 else 0
  | q + 1, J => c * momentCoeff c t q J + ∑ e ∈ t, momentCoeff c t q (momentToggle e J)

/-- Evaluate the coefficient array against an integer table indexed by subsets. -/
def momentExpression (c : ℤ) (t : Finset E) (q : ℕ) (table : Finset E → ℤ) : ℤ :=
  ∑ J ∈ t.powerset, momentCoeff c t q J * table J

variable {t : Finset E}

private theorem toggle_sum (σ : E → ℤ) {e : E} (he : e ∈ t)
    (hs : σ e = 1 ∨ σ e = -1) (a : Finset E → ℤ) :
    (∑ J ∈ t.powerset, a (momentToggle e J) * ∏ j ∈ J, σ j) =
      σ e * ∑ J ∈ t.powerset, a J * ∏ j ∈ J, σ j := by
  rw [Finset.mul_sum]
  refine Finset.sum_bij' (fun J _ => momentToggle e J) (fun J _ => momentToggle e J)
    (fun _ h => toggle_mem he h) (fun _ h => toggle_mem he h)
    (fun J _ => toggle_twice e J) (fun J _ => toggle_twice e J) ?_
  intro J _
  rw [prod_toggle σ hs]
  rcases hs with h|h <;> simp [h]

theorem momentCoeff_eval (c : ℤ) (σ : E → ℤ)
    (hs : ∀ e ∈ t, σ e = 1 ∨ σ e = -1) (q : ℕ) :
    (∑ J ∈ t.powerset, momentCoeff c t q J * ∏ j ∈ J, σ j) =
      (c + ∑ e ∈ t, σ e) ^ q := by
  induction q with
  | zero => simp [momentCoeff, ite_mul]
  | succ q ih =>
    simp only [momentCoeff, add_mul, Finset.sum_add_distrib, mul_assoc, Finset.sum_mul]
    rw [← Finset.mul_sum, ih, Finset.sum_comm, pow_succ']
    have h : (∑ e ∈ t, ∑ J ∈ t.powerset,
        momentCoeff c t q (momentToggle e J) * ∏ j ∈ J, σ j) =
        (∑ e ∈ t, σ e) * (c + ∑ e ∈ t, σ e) ^ q := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl ?_
      intro e he
      rw [toggle_sum σ he (hs e he), ih]
    rw [h, add_mul]

variable {α : Type*} {s : Finset α} {σ : α → E → ℤ} {c : ℤ} {table : Finset E → ℤ}

/-- If the input table gives the sums of all sign products, the finite
coefficient formula gives the power sum on the sampled points. -/
theorem momentExpression_eq_sum (hs : ∀ x ∈ s, ∀ e ∈ t, σ x e = 1 ∨ σ x e = -1)
    (ht : ∀ J ∈ t.powerset, table J = ∑ x ∈ s, ∏ e ∈ J, σ x e) (c : ℤ) (q : ℕ) :
    momentExpression c t q table = ∑ x ∈ s, (c + ∑ e ∈ t, σ x e) ^ q := by
  unfold momentExpression
  calc
    _ = ∑ J ∈ t.powerset, ∑ x ∈ s, momentCoeff c t q J * ∏ e ∈ J, σ x e := by
      refine Finset.sum_congr rfl ?_
      intro J hJ
      rw [ht J hJ, Finset.mul_sum]
    _ = _ := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun x hx => momentCoeff_eval c _ (hs x hx) q

theorem cast_natAbs_even_pow (z : ℤ) (U b : ℕ) :
    ((z.natAbs ^ (U * (2 * b)) : ℕ) : ℤ) = z ^ (U * (2 * b)) := by
  rw [show U * (2 * b) = 2 * (U * b) by ring, pow_mul, pow_mul z, Nat.cast_pow,
    sq, Int.natAbs_mul_self, sq]


/-- Absolute checkerboard score obtained from an initial offset and a
finite collection of signed crossing contributions. -/
def momentScore (c : ℤ) (t : Finset E) (σ : E → ℤ) : ℕ :=
  (c + ∑ e ∈ t, σ e).natAbs

theorem momentExpression_eq_even (hs : ∀ x ∈ s, ∀ e ∈ t, σ x e = 1 ∨ σ x e = -1)
    (ht : ∀ J ∈ t.powerset, table J = ∑ x ∈ s, ∏ e ∈ J, σ x e) (c : ℤ) (U b : ℕ) :
    momentExpression c t (U * (2 * b)) table =
      ((∑ x ∈ s, momentScore c t (σ x) ^ (U * (2 * b)) : ℕ) : ℤ) := by
  rw [momentExpression_eq_sum hs ht, Nat.cast_sum]
  exact Finset.sum_congr rfl fun x _ => (cast_natAbs_even_pow _ U b).symm

variable {M U b : ℕ}

/-- Moment extraction for one table. The natural-number conversion
is exact because the signed sum is a sum of even powers. -/
theorem momentExpression_eq_max
    (hs : ∀ x ∈ s, ∀ e ∈ t, σ x e = 1 ∨ σ x e = -1)
    (ht : ∀ J ∈ t.powerset, table J = ∑ x ∈ s, ∏ e ∈ J, σ x e)
    (hatt : ∃ x ∈ s, momentScore c t (σ x) = M)
    (hmax : ∀ x ∈ s, momentScore c t (σ x) ≤ M)
    (hMU : M ≤ U) (hU : 0 < U) (hcard : s.card < 2 ^ b) :
    momentCount U (U * (2 * b)) (momentExpression c t (U * (2 * b)) table).toNat = M := by
  rw [momentExpression_eq_even hs ht, Int.toNat_natCast]
  exact momentCount_eq_max (score := fun x => momentScore c t (σ x)) hatt hmax hMU hU
    (hcard.trans_le (Nat.pow_le_pow_right (by decide) (show b ≤ 2 * b by omega)))

section Family
variable {ι : Type*} {A : ι → Type*} {parts : Finset ι}
    {samples : ∀ i, Finset (A i)} {edges : ι → Finset E}
    {signs : ∀ i, A i → E → ℤ} {tables : ι → Finset E → ℤ}

/-- The outer sum can range over parallel partitions. Each partition
may have a different edge set and a different space of sample points.
The hypotheses isolate the real sampling and trace-signature identities. -/
theorem momentFamily_eq_even
    (hs : ∀ i ∈ parts, ∀ x ∈ samples i, ∀ e ∈ edges i, signs i x e = 1 ∨ signs i x e = -1)
    (ht : ∀ i ∈ parts, ∀ J ∈ (edges i).powerset,
      tables i J = ∑ x ∈ samples i, ∏ e ∈ J, signs i x e) (c : ℤ) (U b : ℕ) :
    (∑ i ∈ parts, momentExpression c (edges i) (U * (2 * b)) (tables i)) =
      ((∑ p ∈ parts.sigma samples,
        momentScore c (edges p.1) (signs p.1 p.2) ^ (U * (2 * b)) : ℕ) : ℤ) := by
  rw [← Finset.sum_sigma' parts samples
    (fun i x => momentScore c (edges i) (signs i x) ^ (U * (2 * b))), Nat.cast_sum]
  exact Finset.sum_congr rfl fun i hi => momentExpression_eq_even (hs i hi) (ht i hi) c U b

/-- Exact output using only the tables of sign products, powers, and integer comparisons.
In particular the maximum need not be obtained in every parallel partition. -/
theorem momentFamily_eq_max
    (hs : ∀ i ∈ parts, ∀ x ∈ samples i, ∀ e ∈ edges i, signs i x e = 1 ∨ signs i x e = -1)
    (ht : ∀ i ∈ parts, ∀ J ∈ (edges i).powerset,
      tables i J = ∑ x ∈ samples i, ∏ e ∈ J, signs i x e)
    (hatt : ∃ i ∈ parts, ∃ x ∈ samples i, momentScore c (edges i) (signs i x) = M)
    (hmax : ∀ i ∈ parts, ∀ x ∈ samples i, momentScore c (edges i) (signs i x) ≤ M)
    (hMU : M ≤ U) (hU : 0 < U) (hcard : (∑ i ∈ parts, (samples i).card) < 2 ^ b) :
    momentCount U (U * (2 * b))
      (∑ i ∈ parts, momentExpression c (edges i) (U * (2 * b)) (tables i)).toNat = M := by
  rw [momentFamily_eq_even hs ht, Int.toNat_natCast]
  apply momentCount_eq_max (s := parts.sigma samples)
    (score := fun p => momentScore c (edges p.1) (signs p.1 p.2)) _ _ hMU hU
  · rw [Finset.card_sigma]
    exact hcard.trans_le (Nat.pow_le_pow_right (by decide) (show b ≤ 2 * b by omega))
  · obtain ⟨i, hi, x, hx, h⟩ := hatt
    exact ⟨⟨i, x⟩, Finset.mem_sigma.mpr ⟨hi, hx⟩, h⟩
  · intro p hp
    obtain ⟨hi, hx⟩ := Finset.mem_sigma.mp hp
    exact hmax _ hi _ hx

end Family

/-- Only m+1 coefficients per degree are needed when there are m edges.
This is the update by subset size used in the small exact computations. -/
def momentCoeffByCard (c : ℤ) (m : ℕ) : ℕ → ℕ → ℤ
  | 0, j => if j = 0 then 1 else 0
  | q + 1, j => c * momentCoeffByCard c m q j
      + (j : ℤ) * momentCoeffByCard c m q (j - 1)
      + ((m - j : ℕ) : ℤ) * momentCoeffByCard c m q (j + 1)

theorem momentCoeff_eq_byCard (c : ℤ) (t : Finset E) (q : ℕ)
    {J : Finset E} (hJ : J ⊆ t) :
    momentCoeff c t q J = momentCoeffByCard c t.card q J.card := by
  induction q generalizing J with
  | zero => simp [momentCoeff, momentCoeffByCard]
  | succ q ih =>
    have hin : (∑ e ∈ J, momentCoeff c t q (momentToggle e J)) =
        (J.card : ℤ) * momentCoeffByCard c t.card q (J.card - 1) := by
      rw [← nsmul_eq_mul, ← Finset.sum_const]
      refine Finset.sum_congr rfl ?_
      intro e he
      rw [momentToggle, ite_eq_left he, ih ((Finset.erase_subset _ _).trans hJ),
        Finset.card_erase_of_mem he]
    have hout : (∑ e ∈ t \ J, momentCoeff c t q (momentToggle e J)) =
        ((t.card - J.card : ℕ) : ℤ) * momentCoeffByCard c t.card q (J.card + 1) := by
      rw [← Finset.card_sdiff_of_subset hJ, ← nsmul_eq_mul, ← Finset.sum_const]
      refine Finset.sum_congr rfl ?_
      intro e he
      obtain ⟨he, h⟩ := Finset.mem_sdiff.mp he
      rw [momentToggle, ite_eq_right h, ih (Finset.insert_subset_iff.mpr ⟨he, hJ⟩),
        Finset.card_insert_of_notMem h]
    rw [momentCoeff, ih hJ, ← Finset.sum_sdiff hJ, hin, hout, momentCoeffByCard,
      add_comm _ ((J.card : ℤ) * _), add_assoc]

theorem momentExpression_byCard (c : ℤ) (t : Finset E) (q : ℕ)
    (table : Finset E → ℤ) :
    momentExpression c t q table =
      ∑ J ∈ t.powerset, momentCoeffByCard c t.card q J.card * table J :=
  Finset.sum_congr rfl fun _ hJ =>
    congrArg (· * _) (momentCoeff_eq_byCard c t q (Finset.mem_powerset.mp hJ))

end Arnold1983_4
