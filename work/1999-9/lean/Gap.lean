module
public import Balance
public import Canonical
public import Mathlib.Tactic.FieldSimp

/-!
# A uniform gap from the proposed fraction

The constants are chosen for simplicity. The dimension here is the
number of generators *other* than the least one.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
variable {d q K : ℕ}

def threshold (d : ℕ) : ℕ := (scale d)^d + (2*gapDen d*d+1)^d + 2

def gap (d : ℕ) : ℝ := 1 / (2 * (gapDen d : ℝ) * (d+1))

theorem gap_pos (hd : 2 ≤ d) : 0 < gap d := by
  have := gapDen_pos hd
  unfold gap
  positivity

/-- Turn the deficit estimate into an integer inequality for the number
of represented integers. The term involving q² absorbs the boundary error. -/
private theorem gap_arithmetic {W S E G N : ℕ} (hq : 0 < q)
    (hw : K+q=W+1) (hn : 2*N ≤ K) (hg : 2*q*(K-N)+q*(q-1)=2*S)
    (hf : E+(d+1)*S=d*q*W) (hl : q*W ≤ G*E) (hK : 2*G*d*q ≤ K) :
    (2*G+1)*K ≤ 2*G*(d+1)*N := by
  have hs : 2*q*K ≤ 2*S+2*q*N := by
    linarith only [hg, congrArg (2*q * ·) (Nat.sub_add_cancel (show N ≤ K by omega)),
      Nat.zero_le (q*(q-1))]
  have he : 2*E+2*q*K ≤ 2*(d+1)*q*N + 2*d*q*q := by
    linarith only [hf, Nat.mul_le_mul_left (d+1) hs,
      Nat.mul_le_mul_left (d*q) (show W ≤ K+q by omega)]
  apply Nat.le_of_mul_le_mul_left _ hq
  have hke := (Nat.mul_le_mul_left q (show K ≤ W by omega)).trans hl
  linarith only [Nat.mul_le_mul_left G he, hke, Nat.mul_le_mul_left q hK]

theorem finite_gap {a : Vec d} (hd : 2 ≤ d) (hmin : threshold d ≤ q)
    (ha : ∀ i, q ≤ a i) (hp : Primitive q a) (hk : IsConductor q a K) :
    (2*gapDen d+1)*K ≤ 2*gapDen d*(d+1)*represented q a K := by
  unfold threshold at hmin
  have hq : 0 < q := by omega
  have ha' : ∀ i, 0 < a i := fun i => hq.trans_le (ha i)
  obtain ⟨D,hc⟩ := cell_exists hq ha' hp
  obtain ⟨W,hm⟩ := hc.maxCost_exists hq
  obtain ⟨L,hL,hw,hg⟩ := conductor_data hq hc hm
  rw [hL.unique hk] at hw hg
  obtain ⟨i,hi⟩ := cheap_axis hc hm (C := 2*gapDen d*d+1) (by omega)
  have hu := (Nat.mul_le_mul_left _ (ha i)).trans hi
  rw [Nat.add_mul, one_mul] at hu
  obtain ⟨v,hv⟩ := blocker_exists hc hm hd ha' (by omega) (by omega)
  have := scale_ge hd
  exact gap_arithmetic hq hw (half_bound hk) hg (fiber_identity hc hm)
    (loss hc hm hv (by omega)) (by omega)

theorem positive_conductor {b : Vec (d+1)} (hb : Valid b) (hmin : ∀ i, 2 ≤ b i) :
    0 < conductor b := by
  apply Nat.pos_of_ne_zero
  rw [ne_eq, conductor_eq_zero_iff hb]
  rintro ⟨i,hi⟩
  have := hmin i
  omega

theorem fraction_upper {b : Vec (d+1)} (hb : Valid b) (hk : 0 < conductor b) :
    fraction b ≤ 1 / 2 := by
  obtain ⟨q,a,_,_,_,_,_,_,hK,hr⟩ := split_tuple hb
  have hkr : (0 : ℝ) < conductor b := by exact_mod_cast hk
  rw [fraction, hr, div_le_div_iff₀ hkr (by norm_num), mul_comm, one_mul]
  exact_mod_cast half_bound ((hK _).mp (valid_conductor hb))

theorem uniform_gap {b : Vec (d+1)} (hd : 2 ≤ d) (hb : Valid b)
    (hmin : ∀ i, threshold d ≤ b i) :
    1 / ((d:ℝ)+1) + gap d ≤ fraction b ∧ fraction b ≤ 1/2 := by
  have hk := positive_conductor hb (fun i => le_trans (by unfold threshold; omega) (hmin i))
  refine ⟨?_, fraction_upper hb hk⟩
  obtain ⟨q,a,_,ha,hp,⟨j,hj⟩,_,_,hK,hr⟩ := split_tuple hb
  have hf := finite_gap hd (show threshold d ≤ q by rw [← hj]; exact hmin j)
    ha hp ((hK _).mp (valid_conductor hb))
  have hG : (0 : ℝ) < gapDen d := by exact_mod_cast gapDen_pos hd
  have hkr : (0 : ℝ) < conductor b := by exact_mod_cast hk
  rw [fraction, hr, show 1 / ((d:ℝ)+1) + gap d =
      (2*(gapDen d:ℝ)+1)/(2*gapDen d*(d+1)) by unfold gap; field_simp]
  rw [div_le_div_iff₀ (by positivity) hkr, mul_comm (↑(represented _ _ _):ℝ)]
  exact_mod_cast hf

end Arnold1999_9
