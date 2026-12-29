module

public import Tuples
public import Conductor
public import Apery

/-!
# Canonical conductor and represented fraction

A valid tuple of positive length has a unique conductor. For such tuples
the zero-conductor exception is exactly the presence of a generator one.
The fraction is used for sampling only when this exception is absent.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open scoped Classical
variable {n d K L : ℕ} {b : Vec n}

/-- The previous-gap characterization agrees with the least threshold in
the definition of the conductor. -/
theorem tupleConductor_iff_isLeast :
    TupleConductor b K ↔ IsLeast {k : ℕ | ∀ r, k ≤ r → Represents b r} K := by
  constructor
  · intro h
    refine ⟨h.1, fun k hk => ?_⟩
    by_contra! hn
    exact h.2 (by omega) (hk _ (by omega))
  · intro h
    refine ⟨h.1, fun hp hr => ?_⟩
    have hle : K ≤ K-1 := by
      apply h.2
      intro r hr'
      rcases hr'.eq_or_lt with rfl | hlt
      · exact hr
      · exact h.1 r (by omega)
    omega

theorem TupleConductor.le (h : TupleConductor b K)
    (hl : ∀ r, L ≤ r → Represents b r) : K ≤ L :=
  (tupleConductor_iff_isLeast.mp h).2 hl

theorem TupleConductor.unique (hk : TupleConductor b K) (hl : TupleConductor b L) : K = L :=
  Nat.le_antisymm (hk.le hl.1) (hl.le hk.1)

theorem tupleConductor_zero_iff : TupleConductor b 0 ↔ ∃ i, b i = 1 := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := h.1 1 (Nat.zero_le _)
    unfold cost at hx
    obtain ⟨i, hi, hn⟩ := Finset.exists_ne_zero_of_sum_ne_zero (hx.trans_ne one_ne_zero)
    have hle : b i * x i ≤ 1 := by
      rw [← hx]
      exact Finset.single_le_sum (fun j _ => Nat.zero_le (b j * x j)) hi
    exact ⟨i, Nat.eq_one_of_mul_eq_one_right (Nat.le_antisymm hle (Nat.pos_of_ne_zero hn))⟩
  · rintro ⟨i, hi⟩
    refine ⟨fun r _ => ⟨fun j => if j = i then r else 0, ?_⟩, fun hp => by omega⟩
    simp [cost, mul_ite, hi]

theorem Cell.maxCost_exists {q : ℕ} {a : Vec d} {D : Finset (Vec d)}
    (hc : Cell q a D) (hq : 0 < q) : ∃ W, MaxCost a D W := by
  have hD : D.Nonempty := Finset.card_pos.mp (hc.card.symm ▸ hq)
  obtain ⟨p,hp,hmax⟩ := Finset.exists_max_image D (cost a) hD
  exact ⟨cost a p,hmax,p,hp,rfl⟩

theorem tuple_exists {b : Vec (d+1)} (hb : Valid b) : ∃ K, TupleConductor b K := by
  obtain ⟨q,a,hq,ha,hg,_,_,_,hK,_⟩ := split_tuple hb
  obtain ⟨D,hc⟩ := cell_exists hq (fun i => hq.trans_le (ha i)) hg
  obtain ⟨W,hm⟩ := hc.maxCost_exists hq
  obtain ⟨K,h,_⟩ := conductor_data hq hc hm
  exact ⟨K,(hK K).mpr h⟩

/-- Zero is the default outside the domain where the conductor exists. -/
def conductor (b : Vec n) : ℕ := if h : ∃ K, TupleConductor b K then h.choose else 0

def fraction (b : Vec n) : ℝ := (count b (conductor b) : ℝ) / conductor b

theorem TupleConductor.conductor_eq (h : TupleConductor b K) : conductor b = K := by
  have he : ∃ L, TupleConductor b L := ⟨K,h⟩
  rw [conductor, dite_eq_left he]
  exact he.choose_spec.unique h

theorem TupleConductor.fraction_eq (h : TupleConductor b K) :
    fraction b = (count b K : ℝ) / K := by
  rw [fraction, h.conductor_eq]

theorem valid_conductor {b : Vec (d+1)} (hb : Valid b) : TupleConductor b (conductor b) := by
  obtain ⟨K,h⟩ := tuple_exists hb
  rw [h.conductor_eq]
  exact h

theorem conductor_eq_zero_iff {b : Vec (d+1)} (hb : Valid b) :
    conductor b = 0 ↔ ∃ i, b i = 1 := by
  rw [← tupleConductor_zero_iff]
  exact ⟨fun h => h ▸ valid_conductor hb, TupleConductor.conductor_eq⟩

end Arnold1999_9
