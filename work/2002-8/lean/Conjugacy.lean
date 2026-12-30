module

public import Orbits

/-!
# Equal cycle lengths and rotations

The cycle partition here includes fixed points. In particular a permutation
with both fixed points and longer cycles cannot be conjugate to a rotation.
-/

@[expose] public section

namespace Arnold2002_8

open Equiv Equiv.Perm

/-- Addition of a fixed residue modulo n. -/
def addRotation {n : ℕ} (k : Fin n) : Perm (Fin n) :=
  letI := k.neZero
  Equiv.addRight k

theorem addRotation_apply {n : ℕ} (k i : Fin n) :
    (addRotation k i).val = (i.val + k.val) % n :=
  Fin.val_add _ _

private theorem rotation_pow {n : ℕ} (k i : Fin n) (t : ℕ) :
    ((addRotation k ^ t) i).val = (i.val + k.val * t) % n := by
  induction t with
  | zero => simp [Nat.mod_eq_of_lt i.isLt]
  | succ t ih =>
    rw [pow_succ', Perm.mul_apply, addRotation_apply, ih, Nat.mod_add_mod,
      Nat.mul_succ, Nat.add_assoc]

private theorem rotation_cycles {n : ℕ} (k i j : Fin n) :
    (addRotation k).SameCycle i j ↔ i.val % k.val.gcd n = j.val % k.val.gcd n := by
  constructor
  · intro hij
    obtain ⟨t, rfl⟩ := hij.exists_nat_pow_eq
    rw [rotation_pow]
    have hk : k.val.gcd n ∣ k.val * t := dvd_mul_of_dvd_left (Nat.gcd_dvd_left _ _) _
    exact (Nat.left_modEq_add_iff.mpr hk).trans
      ((Nat.mod_modEq _ n).symm.of_dvd (Nat.gcd_dvd_right _ _))
  · intro hij
    change i.val ≡ j.val [MOD k.val.gcd n] at hij
    obtain ⟨z, hi, hj⟩ := Nat.chineseRemainder' hij
    have he : z % n = j.val := Eq.trans hj (Nat.mod_eq_of_lt j.isLt)
    rcases le_total i.val z with h | h
    · obtain ⟨t, ht⟩ := (Nat.modEq_iff_exists_eq_add h).mp hi.symm
      refine ⟨(t : ℤ), ?_⟩
      rw [zpow_natCast, Fin.ext_iff, rotation_pow, ← ht, he]
    · obtain ⟨t, ht⟩ := (Nat.modEq_iff_exists_eq_add h).mp hi
      apply Equiv.Perm.SameCycle.symm
      refine ⟨(t : ℤ), ?_⟩
      rw [zpow_natCast, Fin.ext_iff, rotation_pow, ← he, Nat.mod_add_mod, ← ht,
        Nat.mod_eq_of_lt i.isLt]

theorem rotation_card {n : ℕ} (k i : Fin n) :
    Nat.card {j // (addRotation k).SameCycle i j} = n / Nat.gcd k.val n := by
  have hg := Nat.gcd_pos_of_pos_right k.val (show 0 < n from Nat.zero_lt_of_lt i.isLt)
  rw [orbit_card hg (rotation_cycles k), Nat.mod_eq_zero_of_dvd (Nat.gcd_dvd_right _ _)]
  simp

private theorem fixed_card {n : ℕ} {σ : Perm (Fin n)} {i : Fin n} (hi : σ i = i) :
    Nat.card {j // σ.SameCycle i j} = 1 := by
  apply Nat.card_eq_one_iff_exists.mpr
  exact ⟨⟨i, Equiv.Perm.SameCycle.rfl⟩, fun j => Subtype.ext (j.property.eq_of_left hi).symm⟩

private theorem moved_card {n : ℕ} {σ : Perm (Fin n)} {i : Fin n} (hi : σ i ≠ i) :
    Nat.card {j // σ.SameCycle i j} = (σ.cycleOf i).supportFinset.card := by
  have he : σ.SameCycle i = fun j => j ∈ (σ.cycleOf i).supportFinset :=
    funext fun _ => propext (mem_supportFinset_cycleOf_iff' hi).symm
  rw [he, Nat.card_eq_fintype_card, Fintype.card_coe]

/-- The partition records exactly the sizes of the orbits, including fixed
points. Mathlib's cycleType alone omits those points. -/
private theorem mem_parts {n d : ℕ} {σ : Perm (Fin n)} :
    d ∈ σ.partition.parts ↔ ∃ i, Nat.card {j // σ.SameCycle i j} = d := by
  rw [parts_partition, Multiset.mem_add, cycleType_def, Multiset.mem_map,
    Multiset.mem_replicate]
  constructor
  · rintro (⟨c, hc, rfl⟩ | ⟨h, rfl⟩)
    · change c ∈ σ.cycleFactorsFinset at hc
      obtain ⟨i, hi⟩ := (mem_cycleFactorsFinset_iff.mp hc).1.nonempty_supportFinset
      have he := cycle_is_cycleOf hi hc
      rw [he] at hc ⊢
      exact ⟨i, moved_card (mem_supportFinset_iff.mp (cycleOf_mem_cycleFactorsFinset_iff.mp hc))⟩
    · by_contra! hn
      have hall : σ.supportFinset = Finset.univ := by
        apply Finset.eq_univ_iff_forall.mpr
        intro i
        exact mem_supportFinset_iff.mpr fun hi => hn i (fixed_card hi)
      simp [hall] at h
  · rintro ⟨i, rfl⟩
    by_cases hi : σ i = i
    · have hlt := Finset.card_lt_univ_of_notMem (notMem_supportFinset_iff.mpr hi)
      exact Or.inr ⟨Nat.ne_zero_of_lt (Nat.sub_pos_of_lt hlt), fixed_card hi⟩
    · exact Or.inl ⟨σ.cycleOf i, cycleOf_mem_cycleFactorsFinset_iff.mpr
        (mem_supportFinset_iff.mpr hi), (moved_card hi).symm⟩

private theorem constant_parts {n d : ℕ} {σ : Perm (Fin n)}
    (hu : ∀ i, Nat.card {j // σ.SameCycle i j} = d) :
    σ.partition.parts = Multiset.replicate σ.partition.parts.card d ∧
      σ.partition.parts.card * d = n := by
  have hp : σ.partition.parts = Multiset.replicate σ.partition.parts.card d := by
    apply Multiset.eq_replicate.mpr
    refine ⟨rfl, fun l hl => ?_⟩
    obtain ⟨i, he⟩ := mem_parts.mp hl
    exact he.symm.trans (hu i)
  have hs := σ.partition.parts_sum
  rw [hp, Multiset.sum_replicate, nsmul_eq_mul, Nat.cast_id] at hs
  exact ⟨hp, hs.trans (Fintype.card_fin n)⟩

/-- A permutation on n positions is conjugate to addition of a residue
exactly when all its orbits have the same size. For h orbits, adding h
modulo n gives the required cycle partition. -/
theorem uniform_iff_rotation {n : ℕ} (hn : 0 < n) (σ : Perm (Fin n)) :
    UniformCycles σ ↔ ∃ k : Fin n, IsConj σ (addRotation k) := by
  constructor
  · intro hu
    let i : Fin n := ⟨0, hn⟩
    let d := Nat.card {j // σ.SameCycle i j}
    let h := σ.partition.parts.card
    obtain ⟨hp, hs⟩ := constant_parts (σ := σ) (d := d) (fun j => hu j i)
    have hh : 0 < h := Nat.pos_of_ne_zero fun he => by
      change h * d = n at hs
      rw [he, Nat.zero_mul] at hs
      exact hn.ne hs
    have hd : 0 < d := Nat.pos_of_ne_zero fun he => by
      rw [he, Nat.mul_zero] at hs
      exact hn.ne hs
    let k : Fin n := ⟨h % n, Nat.mod_lt h hn⟩
    have hg : k.val.gcd n = h := by
      change (h % n).gcd n = h
      rw [← Nat.gcd_rec, Nat.gcd_comm, Nat.gcd_eq_left (show h ∣ n from ⟨d, hs.symm⟩)]
    have hk (j : Fin n) : Nat.card {l // (addRotation k).SameCycle j l} = d := by
      rw [rotation_card, hg, ← hs, Nat.mul_div_cancel_left _ hh]
    obtain ⟨hp', hs'⟩ := constant_parts hk
    refine ⟨k, partition_eq_of_isConj.mpr ?_⟩
    rw [Nat.Partition.ext_iff, hp, hp', Nat.eq_of_mul_eq_mul_right hd (hs.trans hs'.symm)]
  · rintro ⟨k, hk⟩ i j
    have he := partition_eq_of_isConj.mp hk
    have horb (l : Fin n) : Nat.card {p // σ.SameCycle l p} = n / k.val.gcd n := by
      have hm : Nat.card {p // σ.SameCycle l p} ∈ σ.partition.parts := mem_parts.mpr ⟨l, rfl⟩
      rw [he] at hm
      obtain ⟨x, hx⟩ := mem_parts.mp hm
      exact hx.symm.trans (rotation_card k x)
    exact (horb i).trans (horb j).symm

end Arnold2002_8
