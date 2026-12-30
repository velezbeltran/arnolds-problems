module
public import MomentSigns
public import Mathlib.Data.Nat.Size
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Bounds.Basic

/-!
# Exact extraction with one exponent for all parallel patterns

Encode the directions by any map from the n line labels to n possible
direction labels. Patterns and scores may be repeated. We bound the size
of the disjoint union of all sample sets. Its greatest score can then be
computed from the tables with an exponent fixed in advance.
-/

@[expose] public section
namespace Arnold1983_4

def momentUpper (n : ℕ) : ℕ := 1 + n * n

def momentDegree (n : ℕ) : ℕ := 2 * (n.choose 2 + 2 * n.choose 3) + 1

def momentBits (n : ℕ) : ℕ := n * n.size + 1 + 2 * n * (momentDegree n).size

def momentPower (n : ℕ) : ℕ := momentUpper n * (2 * momentBits n)

theorem momentPower_pos (n : ℕ) : 0 < momentPower n := by
  apply Nat.mul_pos
  · unfold momentUpper
    omega
  · unfold momentBits
    omega

theorem moment_pattern_count (n : ℕ) :
    Fintype.card (Fin n → Fin n) ≤ 2 ^ (n * n.size) := by
  rw [Fintype.card_fun, Fintype.card_fin, Nat.mul_comm, pow_mul]
  exact Nat.pow_le_pow_left (Nat.lt_size_self _).le _

variable {n : ℕ}

private theorem sample_rank_le (H : ℕ) (hH : H ≤ n.choose 2 + 2 * n.choose 3) :
    (2 * H + 1) ^ (2 * n) ≤ 2 ^ (2 * n * (momentDegree n).size) := by
  have hD : 2 * H + 1 ≤ momentDegree n := by unfold momentDegree; omega
  rw [Nat.mul_comm (2*n) _, pow_mul 2]
  exact Nat.pow_le_pow_left (hD.trans (Nat.lt_size_self _).le) _

variable {A : (Fin n → Fin n) → Type*} {samples : ∀ p, Finset (A p)}
    {H : (Fin n → Fin n) → ℕ}

theorem moment_sample_count (hH : ∀ p, H p ≤ n.choose 2 + 2 * n.choose 3)
    (hsize : ∀ p, (samples p).card ≤ (2 * H p + 1) ^ (2 * n)) :
    (∑ p, (samples p).card) < 2 ^ momentBits n := by
  let a := 2 * n * (momentDegree n).size
  have h : ∀ p, (samples p).card ≤ 2 ^ a :=
    fun p => (hsize p).trans (sample_rank_le (H p) (hH p))
  calc
    _ ≤ ∑ _p : Fin n → Fin n, 2 ^ a := Finset.sum_le_sum fun p _ => h p
    _ = Fintype.card (Fin n → Fin n) * 2 ^ a := by simp
    _ ≤ 2 ^ (n * n.size) * 2 ^ a := Nat.mul_le_mul_right _ (moment_pattern_count n)
    _ = 2 ^ (n * n.size + a) := (pow_add _ _ _).symm
    _ < 2 ^ momentBits n := Nat.pow_lt_pow_right (by decide)
      (by unfold momentBits; dsimp [a]; omega)

variable {E : Type*} {c : ℤ}

theorem momentScore_le {t : Finset E} {σ : E → ℤ} (hc : c.natAbs ≤ 1)
    (he : t.card ≤ n * n) (hs : ∀ e ∈ t, σ e = 1 ∨ σ e = -1) :
    momentScore c t σ ≤ momentUpper n := by
  have h : (∑ e ∈ t, σ e).natAbs ≤ t.card := by
    apply (Int.natAbs_sum_le t σ).trans
    have h' : (∑ e ∈ t, (σ e).natAbs) = ∑ _e ∈ t, (1 : ℕ) := by
      refine Finset.sum_congr rfl ?_
      intro e he'
      rcases hs e he' with h|h <;> simp [h]
    simp [h']
  exact (Int.natAbs_add_le _ _).trans (Nat.add_le_add hc (h.trans he))

variable [DecidableEq E] {edges : (Fin n → Fin n) → Finset E}
    {signs : ∀ p, A p → E → ℤ} {tables : (Fin n → Fin n) → Finset E → ℤ}

def momentAnswer (n : ℕ) (c : ℤ) (edges : (Fin n → Fin n) → Finset E)
    (tables : (Fin n → Fin n) → Finset E → ℤ) : ℕ :=
  momentCount (momentUpper n) (momentPower n)
    (∑ p, momentExpression c (edges p) (momentPower n) (tables p)).toNat

/-- If each good sample gives an admissible score and every admissible score is
dominated by some good sample, the formula computes the greatest admissible score.
The set S may be specified by arbitrary real parameters. Its maximum is a conclusion. -/
theorem momentAnswer_isGreatest {S : Set ℕ}
    (hc : c.natAbs ≤ 1) (he : ∀ p, (edges p).card ≤ n * n)
    (hs : ∀ p, ∀ x ∈ samples p, ∀ e ∈ edges p, signs p x e = 1 ∨ signs p x e = -1)
    (ht : ∀ p, ∀ J ∈ (edges p).powerset,
      tables p J = ∑ x ∈ samples p, ∏ e ∈ J, signs p x e)
    (hH : ∀ p, H p ≤ n.choose 2 + 2 * n.choose 3)
    (hsize : ∀ p, (samples p).card ≤ (2 * H p + 1) ^ (2 * n))
    (hne : S.Nonempty)
    (hlegal : ∀ p, ∀ x ∈ samples p, momentScore c (edges p) (signs p x) ∈ S)
    (hcover : ∀ s ∈ S, ∃ p, ∃ x ∈ samples p, s ≤ momentScore c (edges p) (signs p x)) :
    IsGreatest S (momentAnswer n c edges tables) := by
  let all := Finset.univ.sigma samples
  let score := fun y : Sigma A => momentScore c (edges y.1) (signs y.1 y.2)
  have mem (p) (x : A p) (hx : x ∈ samples p) : (⟨p, x⟩ : Sigma A) ∈ all :=
    Finset.mem_sigma.mpr ⟨Finset.mem_univ _, hx⟩
  have hnonempty : all.Nonempty := by
    obtain ⟨s, hs⟩ := hne
    obtain ⟨p, x, hx, _⟩ := hcover s hs
    exact ⟨_, mem p x hx⟩
  obtain ⟨⟨p, x⟩, hx, hmax⟩ := Finset.exists_max_image all score hnonempty
  have hx' : x ∈ samples p := (Finset.mem_sigma.mp hx).2
  have hanswer : momentAnswer n c edges tables = score ⟨p, x⟩ := by
    exact momentFamily_eq_max (parts := Finset.univ)
      (fun i _ => hs i) (fun i _ => ht i)
      ⟨p, Finset.mem_univ _, x, hx', rfl⟩
      (fun i _ y hy => hmax _ (mem i y hy))
      (momentScore_le hc (he p) (hs p x hx')) (by unfold momentUpper; omega)
      (moment_sample_count hH hsize)
  rw [hanswer]
  refine ⟨hlegal p x hx', ?_⟩
  intro s hs
  obtain ⟨i, y, hy, h⟩ := hcover s hs
  exact h.trans (hmax _ (mem i y hy))

end Arnold1983_4
