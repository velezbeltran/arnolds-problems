module

public import Small
public import Apery
public import Triple
public import Conductor
public import Mathlib.Algebra.Order.Archimedean.Real.Basic

/-!
# A uniform bound for comparable triples

The exact finite estimate loses at most the sum of generators minus
one, divided by 18 times the conductor. For comparable triples this
error tends uniformly to zero as the least generator grows.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9

theorem triple_finite {q K W : ℕ} {a : Vec 2} {D : Finset (Vec 2)}
    (hq : 0 < q) (ha : ∀ i, 0 < a i) (hc : Cell q a D)
    (hm : MaxCost a D W) (hK : IsConductor q a K) :
    8*K ≤ 18*represented q a K + (a 0 + a 1 + q - 1) := by
  obtain ⟨L,hL,hw,he⟩ := conductor_data hq hc hm
  obtain rfl := hL.unique hK
  have hb := triple_bound hq ha hc hm
  have hr := half_bound hL
  have ht : q - 1 + 1 = q := by omega
  have hl : L - represented q a L + represented q a L = L := by omega
  have hu : a 0 + a 1 + q - 1 = a 0 + a 1 + (q-1) := by omega
  rw [hu]
  apply Nat.le_of_mul_le_mul_left _ hq
  linarith only [hb, he, congrArg (q * ·) ht, congrArg (q * ·) hw, congrArg (q * ·) hl]

theorem triple_large {C : ℕ} (hC : 1 ≤ C) {ε : ℝ} (hε : 0 < ε) :
    ∃ M : ℕ, ∀ (q : ℕ) (a : Vec 2) (K : ℕ), M ≤ q → (∀ i, q ≤ a i) →
      (∀ i, a i ≤ C*q) → Primitive q a → IsConductor q a K →
      (4:ℝ)/9 - ε ≤ (represented q a K : ℝ) / K := by
  obtain ⟨L,hL⟩ := exists_nat_gt ((3 * (C : ℝ))/(18*ε))
  rw [div_lt_iff₀ (by positivity)] at hL
  refine ⟨(L+1)^2+1,?_⟩
  intro q a K hqL hlo hhi hg hK
  have hq : 0 < q := by omega
  have ha : ∀ i, 0 < a i := fun i => hq.trans_le (hlo i)
  obtain ⟨D,hc⟩ := cell_exists hq ha hg
  have hD : D.Nonempty := Finset.card_pos.mp (hc.card.symm ▸ hq)
  obtain ⟨p,hp,hmax⟩ := Finset.exists_max_image D (cost a) hD
  have hm : MaxCost a D (cost a p) := ⟨hmax,p,hp,rfl⟩
  have hfin := triple_finite hq ha hc hm hK
  have hfin' : 8*K ≤ 18*represented q a K + 3*C*q := by
    have h1 := Nat.mul_le_mul_right q hC
    rw [one_mul] at h1
    have := hhi 0
    have := hhi 1
    rw [mul_assoc]
    omega
  obtain ⟨k,hk,hw,_⟩ := conductor_data hq hc hm
  rw [hk.unique hK] at hw
  obtain ⟨i,hi⟩ := cheap_axis hc hm (C := L+1) hqL
  have hw' := (Nat.mul_le_mul_left _ (hlo i)).trans hi
  rw [Nat.add_mul,one_mul] at hw'
  have hKpos : 0 < (K : ℝ) := by exact_mod_cast (show 0 < K by omega)
  have hKbig : (L : ℝ)*q ≤ K := by exact_mod_cast (show L*q ≤ K by omega)
  have he : 8*(K : ℝ) ≤ 18*represented q a K + 3*(C : ℝ)*q := by exact_mod_cast hfin'
  apply (le_div_iff₀ hKpos).mpr
  linarith only [he, mul_le_mul_of_nonneg_right hL.le (Nat.cast_nonneg q),
    mul_le_mul_of_nonneg_left hKbig hε.le]

end Arnold1999_9
