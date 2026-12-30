module
public import StationaryPolynomial
public import Bracket
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Homogeneous wall polynomials for affine lines

A class map c records the parallel classes. There are 2n coordinate slots,
one slope slot per possible class name and one intercept slot per line.
The polynomial h guards against coincident lines, accidental extra
parallelisms and finite triple points. A pair of parallel lines already
precludes a finite triple point on that pair, so only triples from three
different classes require determinant factors.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4.Stationary
open MvPolynomial Wiring
variable {n : ℕ}

abbrev Poly (n : ℕ) := MvPolynomial (Fin (2*n)) ℤ

def slopeIdx (i : Fin n) : Fin (2*n) :=
  Fin.cast (two_mul n).symm (Fin.castAdd n i)

def interceptIdx (i : Fin n) : Fin (2*n) :=
  Fin.cast (two_mul n).symm (Fin.natAdd n i)

def slopes (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) (i : Fin n) := x (slopeIdx (c i))
def intercepts (x : Fin (2*n) → ℝ) (i : Fin n) := x (interceptIdx i)

def pairs (n : ℕ) := Finset.univ.filter (fun e : Fin n × Fin n => e.1 < e.2)
def edges (c : Fin n → Fin n) := (pairs n).filter fun e => c e.1 ≠ c e.2

def triples (c : Fin n → Fin n) :=
  Finset.univ.filter fun t : Fin n × Fin n × Fin n =>
    t.1 < t.2.1 ∧ t.2.1 < t.2.2 ∧
    c t.1 ≠ c t.2.1 ∧ c t.1 ≠ c t.2.2 ∧ c t.2.1 ≠ c t.2.2

def H (c : Fin n → Fin n) := (pairs n).card + 2 * (triples c).card

def det (c : Fin n → Fin n) (i j k : Fin n) : Poly n :=
  (X (slopeIdx (c k)) - X (slopeIdx (c i))) * (X (interceptIdx i) - X (interceptIdx j)) +
  (X (interceptIdx k) - X (interceptIdx i)) * (X (slopeIdx (c j)) - X (slopeIdx (c i)))

def h (c : Fin n → Fin n) : Poly n :=
  (∏ e ∈ pairs n, if c e.1 = c e.2 then X (interceptIdx e.2) - X (interceptIdx e.1)
    else X (slopeIdx (c e.2)) - X (slopeIdx (c e.1))) *
  ∏ t ∈ triples c, det c t.1 t.2.1 t.2.2

def p (c : Fin n → Fin n) (e : Fin n × Fin n) : Poly n :=
  -((X (slopeIdx (c e.2)) - X (slopeIdx (c e.1))) ^ (n-2)) *
    ∏ k ∈ Finset.univ.filter (fun k => k ≠ e.1 ∧ k ≠ e.2), det c e.1 e.2 k

/-- Store the class slopes and the intercepts in a single vector. -/
def pack (s b : Fin n → ℝ) (i : Fin (2*n)) : ℝ :=
  Fin.append s b (Fin.cast (two_mul n) i)

@[simp] theorem slopes_pack (c : Fin n → Fin n) (s b : Fin n → ℝ) (i : Fin n) :
    slopes c (pack s b) i = s (c i) := by
  simp [slopes, pack, slopeIdx]

@[simp] theorem intercepts_pack (s b : Fin n → ℝ) (i : Fin n) :
    intercepts (pack s b) i = b i := by
  change Fin.append s b (Fin.natAdd n i) = b i
  exact Fin.append_right _ _ _

@[simp] theorem mem_pairs {e : Fin n × Fin n} :
    e ∈ pairs n ↔ e.1 < e.2 := by simp [pairs]

@[simp] theorem mem_edges {c : Fin n → Fin n} {e : Fin n × Fin n} :
    e ∈ edges c ↔ e.1 < e.2 ∧ c e.1 ≠ c e.2 := by simp [edges]

@[simp] theorem mem_triples {c : Fin n → Fin n} {i j k : Fin n} :
    (i,j,k) ∈ triples c ↔ i < j ∧ j < k ∧
      c i ≠ c j ∧ c i ≠ c k ∧ c j ≠ c k := by simp [triples]

theorem aeval_det (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) (i j k : Fin n) :
    aeval x (det c i j k) = Generic.bracket (slopes c x) (intercepts x) i j k := by
  simp [det, Generic.bracket, slopes, intercepts]

theorem aeval_p (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) (e : Fin n × Fin n) :
    aeval x (p c e) =
      -((slopes c x e.2 - slopes c x e.1) ^ (n-2)) *
        ∏ k ∈ Finset.univ.filter (fun k => k ≠ e.1 ∧ k ≠ e.2),
          Generic.bracket (slopes c x) (intercepts x) e.1 e.2 k := by
  simp [p, aeval_det, slopes]

theorem homogeneous_det (c : Fin n → Fin n) (i j k : Fin n) :
    (det c i j k).IsHomogeneous 2 := by
  have h₁ (i j : Fin (2*n)) := (isHomogeneous_X ℤ i).sub (isHomogeneous_X ℤ j)
  exact ((h₁ _ _).mul (h₁ _ _)).add ((h₁ _ _).mul (h₁ _ _))

theorem homogeneous_h (c : Fin n → Fin n) :
    (h c).IsHomogeneous (H c) := by
  have hh (i j : Fin (2*n)) := (isHomogeneous_X ℤ i).sub (isHomogeneous_X ℤ j)
  have h₁ := IsHomogeneous.prod (pairs n)
    (fun e => if c e.1 = c e.2 then (X (interceptIdx e.2) - X (interceptIdx e.1) : Poly n)
      else X (slopeIdx (c e.2)) - X (slopeIdx (c e.1)))
    (fun _ => 1) (by intro e _; split <;> exact hh _ _)
  have h₂ := IsHomogeneous.prod (triples c) (fun t => det c t.1 t.2.1 t.2.2) (fun _ => 2)
    (fun _ _ => homogeneous_det _ _ _ _)
  simpa [h, H, Nat.mul_comm] using h₁.mul h₂

private theorem guard_iff (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) :
    aeval x (h c) ≠ 0 ↔
    (∀ i j, i < j →
      if c i = c j then intercepts x j ≠ intercepts x i else slopes c x j ≠ slopes c x i) ∧
    ∀ i j k, (i, j, k) ∈ triples c →
      Generic.bracket (slopes c x) (intercepts x) i j k ≠ 0 := by
  rw [h, map_mul, map_prod, map_prod, mul_ne_zero_iff, Finset.prod_ne_zero_iff,
    Finset.prod_ne_zero_iff]
  apply and_congr
  · constructor
    · intro hp i j hij
      have g := hp (i,j) (mem_pairs.mpr hij)
      by_cases hc : c i = c j <;>
        simpa [slopes, intercepts, hc, sub_ne_zero] using g
    · rintro hp ⟨i,j⟩ hij
      have g := hp i j (mem_pairs.mp hij)
      by_cases hc : c i = c j <;>
        simpa [slopes, intercepts, hc, sub_ne_zero] using g
  · constructor
    · intro hp i j k hmem
      simpa only [aeval_det] using hp (i,j,k) hmem
    · rintro hp ⟨i,j,k⟩ hmem
      rw [aeval_det]
      exact hp i j k hmem

private theorem pair_conditions (c : Fin n → Fin n) (x : Fin (2*n) → ℝ)
    (hp : ∀ i j, i < j →
      if c i = c j then intercepts x j ≠ intercepts x i else slopes c x j ≠ slopes c x i) :
    Distinct (slopes c x) (intercepts x) ∧
      ∀ i j, slopes c x i = slopes c x j ↔ c i = c j := by
  have he : ∀ i j, slopes c x i = slopes c x j ↔ c i = c j := by
    intro i j
    refine ⟨fun hs => ?_, fun hc => by simp [slopes, hc]⟩
    by_contra hn
    rcases lt_trichotomy i j with hl | hl | hl
    · have hq := hp i j hl
      rw [ite_eq_right hn] at hq
      exact hq hs.symm
    · exact hn (congrArg c hl)
    · have hq := hp j i hl
      rw [ite_eq_right (Ne.symm hn)] at hq
      exact hq hs
  refine ⟨?_, he⟩
  intro i j h₁ h₂
  have hc := (he i j).mp h₁
  rcases lt_trichotomy i j with hl | hl | hl
  · have hq := hp i j hl
    rw [ite_eq_left hc] at hq
    exact (hq h₂.symm).elim
  · exact hl
  · have hq := hp j i hl
    rw [ite_eq_left hc.symm] at hq
    exact (hq h₂).elim

private theorem no_three_of_guard
    {m b : Fin n → ℝ} {c : Fin n → Fin n}
    (hd : Distinct m b) (he : ∀ i j, m i = m j ↔ c i = c j)
    (ht : ∀ i j k, (i, j, k) ∈ triples c → Generic.bracket m b i j k ≠ 0) :
    NoThree m b := by
  intro i j k hm hk
  let x := crossX m b i j
  have hij : height m b i x = height m b j x := cross_eq hm
  have distinct : ∀ u v, u ≠ v → height m b u x = height m b v x → c u ≠ c v := by
    intro u v huv hxy hcu
    have hsu := (he u v).mpr hcu
    apply huv (hd _ _ hsu _)
    unfold height at hxy
    rwa [hsu, add_right_inj] at hxy
  have ordered : ∀ a b' d, a < b' → b' < d →
      height m b a x = height m b b' x → height m b a x = height m b d x → False := by
    intro a b' d hab hbd eab ead
    have hmem : (a,b',d) ∈ triples c :=
      mem_triples.mpr ⟨hab, hbd, distinct _ _ hab.ne eab,
        distinct _ _ (hab.trans hbd).ne ead, distinct _ _ hbd.ne (eab.symm.trans ead)⟩
    exact ht a b' d hmem (Generic.bracket_of_tie eab ead.symm)
  have insert_third : ∀ a b' d, a < b' → d ≠ a → d ≠ b' →
      height m b a x = height m b b' x → height m b d x = height m b a x → False := by
    intro a b' d hab hda hdb eab eda
    rcases lt_or_gt_of_ne hda with h₁ | h₁
    · exact ordered d a b' h₁ hab eda (eda.trans eab)
    rcases lt_or_gt_of_ne hdb with h₂ | h₂
    · exact ordered a d b' h₁ h₂ eda.symm eab
    · exact ordered a b' d hab h₂ eab eda.symm
  by_contra hn
  obtain ⟨hki, hkj⟩ := not_or.mp hn
  rcases lt_or_gt_of_ne (show i ≠ j from fun h => hm.ne (congrArg m h)) with hl | hl
  · exact insert_third _ _ _ hl hki hkj hij hk
  · exact insert_third _ _ _ hl hkj hki hij.symm (hk.trans hij)

private theorem ordered_bracket_ne {m b : Fin n → ℝ} (ht : NoThree m b)
    {i j k : Fin n} (hm : m i < m j) (hki : k ≠ i) (hkj : k ≠ j) :
    Generic.bracket m b i j k ≠ 0 := by
  intro hzero
  apply (not_or.mpr ⟨hki, hkj⟩) (ht i j k hm _)
  have hne : m j - m i ≠ 0 := sub_ne_zero.mpr hm.ne.symm
  unfold Generic.bracket at hzero
  unfold height crossX
  field_simp
  linarith

theorem bracket_nonzero {m b : Fin n → ℝ} (ht : NoThree m b)
    {i j k : Fin n} (hm : m i ≠ m j) (hki : k ≠ i) (hkj : k ≠ j) :
    Generic.bracket m b i j k ≠ 0 := by
  rcases lt_or_gt_of_ne hm with hl | hl
  · exact ordered_bracket_ne ht hl hki hkj
  · have he : Generic.bracket m b i j k = - Generic.bracket m b j i k := by
      unfold Generic.bracket
      ring
    rw [he]
    exact neg_ne_zero.mpr (ordered_bracket_ne ht hl hkj hki)

/-- The wall polynomial tests exactly the required geometry, including
arbitrary prescribed parallel classes and excluding coincident lines. -/
theorem h_ne_iff (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) :
    aeval x (h c) ≠ 0 ↔
      Distinct (slopes c x) (intercepts x) ∧ NoThree (slopes c x) (intercepts x) ∧
      ∀ i j, slopes c x i = slopes c x j ↔ c i = c j := by
  rw [guard_iff]
  constructor
  · rintro ⟨hp, ht⟩
    obtain ⟨hd, he⟩ := pair_conditions c x hp
    exact ⟨hd, no_three_of_guard hd he ht, he⟩
  · rintro ⟨hd, ht, he⟩
    constructor
    · intro i j hij
      split
      · intro hb
        exact hij.ne (hd _ _ ((he i j).mpr (by assumption)) hb.symm)
      · intro hs
        exact (by assumption : c i ≠ c j) ((he _ _).mp hs.symm)
    · intro i j k hmem
      obtain ⟨hij, hjk, hc, _⟩ := mem_triples.mp hmem
      exact bracket_nonzero ht (fun h => hc ((he i j).mp h)) (hij.trans hjk).ne.symm hjk.ne.symm

theorem p_ne {c : Fin n → Fin n} {x : Fin (2*n) → ℝ}
    (hx : aeval x (h c) ≠ 0) {e : Fin n × Fin n} (he : e ∈ edges c) :
    aeval x (p c e) ≠ 0 := by
  obtain ⟨_, ht, heq⟩ := (h_ne_iff c x).mp hx
  have hm : slopes c x e.1 ≠ slopes c x e.2 :=
    fun h => (mem_edges.mp he).2 ((heq _ _).mp h)
  rw [aeval_p]
  refine mul_ne_zero (neg_ne_zero.mpr (pow_ne_zero _ (sub_ne_zero.mpr hm.symm)))
    (Finset.prod_ne_zero_iff.mpr ?_)
  intro k hk
  exact bracket_nonzero ht hm (Finset.mem_filter.mp hk).2.1 (Finset.mem_filter.mp hk).2.2


end Arnold1983_4.Stationary
