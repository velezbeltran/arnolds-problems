module
public import Pair
public import Endpoint
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! # Both limiting endpoints as explicit families of ordered triples

The lower family approaches four ninths. In the upper family the third
entry repeats the first, preserving the semigroup of a consecutive pair.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9.Triple
open Filter Topology

def family (m : ℕ) : Vec 3 := Fin.cons (q m) (a m)

variable {m : ℕ}

theorem family_valid (hm : 0 < m) : Valid (family m) :=
  valid_cons.mpr ⟨q_pos hm,a_pos hm,primitive m⟩

theorem family_range (hm : 0 < m) (i : Fin 3) : q m ≤ family m i ∧ family m i ≤ 2*q m := by
  refine Fin.cases ?_ (fun j => ?_) i
  · simp [family]
    omega
  · simpa [family] using comparable hm j

theorem family_conductor (hm : 0 < m) : TupleConductor (family m) (K m) :=
  tupleConductor_cons.mpr (conductor hm)

theorem family_pos (hm : 0 < m) : 0 < Arnold1999_9.conductor (family m) := by
  rw [(family_conductor hm).conductor_eq]
  exact K_pos hm

theorem family_fraction (hm : 0 < m) :
    fraction (family m) = (represented (q m) (a m) (K m) : ℝ) / K m := by
  rw [(family_conductor hm).fraction_eq, family, count_cons]

theorem family_estimate (hm : 0 < m) :
    0 < (4 / 9 : ℝ) - fraction (family m) ∧
    (4 / 9 : ℝ) - fraction (family m) ≤ 1 / (m : ℝ) := by
  rw [family_fraction hm]
  exact estimate hm

theorem family_limit : Tendsto (fun m => fraction (family m)) atTop (𝓝 (4 / 9 : ℝ)) :=
  endpoint.congr' ((eventually_gt_atTop 0).mono fun _ hm => (family_fraction hm).symm)

/-- Repeated generators are permitted among the original tuples. -/
def upper (m : ℕ) : Vec 3 := ![m,m+1,m]

theorem upper_range (hm : 2 ≤ m) (i : Fin 3) :
    m ≤ upper m i ∧ upper m i ≤ 2*m := by
  fin_cases i <;> simp [upper] <;> omega

private theorem consecutive_gcd {n : ℕ} (b : Vec n) (i j : Fin n) (h : b j = b i + 1) :
    Finset.univ.gcd b = 1 := by
  have hd : Finset.univ.gcd b ∣ b j - b i :=
    Nat.dvd_sub (Finset.gcd_dvd (Finset.mem_univ _)) (Finset.gcd_dvd (Finset.mem_univ _))
  simpa [h] using hd

theorem upper_valid (hm : 2 ≤ m) : Valid (upper m) :=
  ⟨fun i => lt_of_lt_of_le (by omega : 0 < m) (upper_range hm i).1,
    consecutive_gcd _ 0 1 rfl⟩

theorem upper_pos (hm : 2 ≤ m) : 0 < Arnold1999_9.conductor (upper m) := by
  apply Nat.pos_of_ne_zero
  rw [ne_eq, conductor_eq_zero_iff (upper_valid hm)]
  rintro ⟨i,hi⟩
  have := (upper_range hm i).1
  omega

private theorem upper_rep (m r : ℕ) :
    Represents (upper m) r ↔ Rep m ![m+1] r := by
  constructor
  · rintro ⟨x,rfl⟩
    refine ⟨![x 1],x 0 + x 2,?_⟩
    simp [cost,upper,Fin.sum_univ_succ]
    ring
  · rintro ⟨x,k,rfl⟩
    refine ⟨![k,x 0,0],?_⟩
    simp [cost,upper,Fin.sum_univ_succ,add_comm]

theorem upper_fraction (hm : 2 ≤ m) : fraction (upper m) = 1 / 2 := by
  let b : Vec 2 := ![m,m+1]
  have hb : Valid b := by
    refine ⟨fun i => ?_,consecutive_gcd _ 0 1 rfl⟩
    fin_cases i <;> simp [b]
    omega
  have h (r : ℕ) : Represents b r ↔ Rep m ![m+1] r :=
    represents_cons (a := ![m+1])
  have hk : TupleConductor b (Arnold1999_9.conductor (upper m)) :=
    (tupleConductor_iff h).mpr
      ((tupleConductor_iff (upper_rep m)).mp (valid_conductor (upper_valid hm)))
  have hp := pair_fraction hb (hk.conductor_eq.symm ▸ upper_pos hm)
  rw [hk.fraction_eq, count_eq_represented h] at hp
  rw [fraction, count_eq_represented (upper_rep m)]
  exact hp

theorem upper_limit : Tendsto (fun m => fraction (upper m)) atTop (𝓝 (1 / 2 : ℝ)) :=
  tendsto_const_nhds.congr' ((eventually_ge_atTop 2).mono fun _ hm => (upper_fraction hm).symm)

end Arnold1999_9.Triple
