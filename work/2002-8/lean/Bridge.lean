module

public import Orbits
public import Distribution
public import Counts

/-!
# From the actual permutation to counting gcds

The two maps below preserve the ordered sample, including multiplicities.
The event being tested is allowed to depend on the total size.
-/

@[expose] public section

namespace Arnold2002_8
open Finset

theorem mem_compositions {n a b c : ℕ} :
    (a,b,c) ∈ compositions n ↔ 0 < a ∧ 0 < b ∧ 0 < c ∧ a+b+c = n := by
  simp only [compositions, mem_filter, mem_product, mem_range]
  omega

def coordinates (t : ℕ × ℕ × ℕ) : ℕ × ℕ := (t.2.1 + t.2.2, t.1 + t.2.1)

def lengths (n : ℕ) (p : ℕ × ℕ) : ℕ × ℕ × ℕ := (n - p.1, p.1 + p.2 - n, n - p.2)

theorem event_card (n : ℕ) (P : ℕ × ℕ × ℕ → Prop) (Q : ℕ × ℕ → Prop)
    [DecidablePred P] [DecidablePred Q]
    (corr : ∀ a b c, 0 < a → 0 < b → 0 < c → a+b+c = n →
      (P (a,b,c) ↔ Q (b+c,a+b))) :
    ((compositions n).filter P).card = ((pairs n).filter Q).card := by
  refine card_nbij' coordinates (lengths n) ?_ ?_ ?_ ?_
  · rintro ⟨a,b,c⟩ h
    obtain ⟨ht, hp⟩ := mem_filter.mp h
    obtain ⟨ha,hb,hc,he⟩ := mem_compositions.mp ht
    exact mem_filter.mpr ⟨mem_pairs.mpr (by dsimp [coordinates]; omega),
      (corr a b c ha hb hc he).mp hp⟩
  · rintro ⟨u,v⟩ h
    obtain ⟨ht, hq⟩ := mem_filter.mp h
    obtain ⟨hu,hv,hs⟩ := mem_pairs.mp ht
    dsimp at hu hv hs
    refine mem_filter.mpr ⟨mem_compositions.mpr (by dsimp; omega), ?_⟩
    apply (corr (n-u) (u+v-n) (n-v) (by omega) (by omega) (by omega) (by omega)).mpr
    rwa [show u+v-n+(n-v) = u by omega, show n-u+(u+v-n) = v by omega]
  · rintro ⟨a,b,c⟩ h
    obtain ⟨ha,hb,hc,he⟩ := mem_compositions.mp (mem_filter.mp h).1
    simp only [lengths, coordinates, Prod.mk.injEq]
    omega
  · rintro ⟨u,v⟩ h
    obtain ⟨hu,hv,hs⟩ := mem_pairs.mp (mem_filter.mp h).1
    dsimp at hu hv hs
    simp only [coordinates, lengths, Prod.mk.injEq]
    omega

theorem card_compositions_eq (n : ℕ) : (compositions n).card = (pairs n).card := by
  simpa using event_card n (fun _ => True) (fun _ => True) (by intros; rfl)

theorem compositions_card (n : ℕ) : 2 * (compositions n).card = (n-1) * (n-2) := by
  rw [card_compositions_eq, pairs_card]

open scoped Classical

theorem transitive_eq (n : ℕ) : transitiveProb n = mass n 1 := by
  unfold transitiveProb proportion mass
  rw [card_compositions_eq, event_card n _ (fun p => Nat.gcd p.1 p.2 = 1)]
  intro a b c ha hb hc _
  exact transitive_iff ha hb hc

theorem cyclic_eq (n : ℕ) :
    cyclicProb n = ∑' h : ℕ, if h ∣ n then mass n h else 0 := by
  rw [sum_mass_filter n (fun h => h ∣ n)]
  unfold cyclicProb proportion
  rw [card_compositions_eq, event_card n _ (fun p => Nat.gcd p.1 p.2 ∣ n)]
  rintro a b c ha hb hc rfl
  exact uniform_iff ha hb hc

/-- Count distinct orbits, including singletons. -/
noncomputable def numberOfCycles {m : ℕ} (σ : Equiv.Perm (Fin m)) : ℕ :=
  Nat.card (Set.range fun i => {j : Fin m | σ.SameCycle i j})

theorem cycle_count {a b c : ℕ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    numberOfCycles (reversal a b c) = Nat.gcd (b+c) (a+b) := by
  let h := Nat.gcd (b+c) (a+b)
  have hh : 0 < h := Nat.gcd_pos_of_pos_left _ (by omega)
  have hle : h ≤ b+c := Nat.gcd_le_left _ (by omega)
  let classOf := fun r : Fin h => {j : Fin (a+b+c) | j.val % h = r.val}
  have hinj : Function.Injective classOf := by
    intro r s he
    let i : Fin (a+b+c) := ⟨r.val, by omega⟩
    have hr : i ∈ classOf r := Nat.mod_eq_of_lt r.isLt
    have hs : i ∈ classOf s := he ▸ hr
    exact Fin.ext ((Nat.mod_eq_of_lt r.isLt).symm.trans hs)
  have e : (Set.range fun i => {j | (reversal a b c).SameCycle i j}) =
      Set.range classOf := by
    ext S
    constructor
    · rintro ⟨i,rfl⟩
      refine ⟨⟨i.val % h, Nat.mod_lt _ hh⟩, ?_⟩
      ext j
      exact eq_comm.trans (sameCycle_iff ha hb hc i j).symm
    · rintro ⟨r,rfl⟩
      let i : Fin (a+b+c) := ⟨r.val, by omega⟩
      refine ⟨i, ?_⟩
      ext j
      rw [Set.mem_ofPred, sameCycle_iff ha hb hc]
      change r.val % h = j.val % h ↔ j.val % h = r.val
      rw [Nat.mod_eq_of_lt r.isLt, eq_comm]
  unfold numberOfCycles
  rw [e, Nat.card_range_of_injective hinj, Nat.card_fin]

theorem cycle_distribution (n h : ℕ) :
    proportion n (fun σ => numberOfCycles σ = h) = mass n h := by
  unfold proportion mass
  rw [card_compositions_eq, @event_card n _ (fun p => Nat.gcd p.1 p.2 = h) (fun _ => Classical.propDecidable _) _]
  intro a b c ha hb hc _
  change numberOfCycles (reversal a b c) = h ↔ Nat.gcd (b+c) (a+b) = h
  rw [cycle_count ha hb hc]

theorem prime_eq (p : ℕ) (hp : p.Prime) : cyclicProb p = transitiveProb p := by
  rw [cyclic_eq, sum_mass_filter p (fun h => h ∣ p), transitive_eq, mass]
  have e : ((pairs p).filter fun q => Nat.gcd q.1 q.2 ∣ p) =
      (pairs p).filter fun q => Nat.gcd q.1 q.2 = 1 := by
    apply filter_congr
    intro q hq
    exact ⟨fun hd => (hp.eq_one_or_self_of_dvd _ hd).resolve_right (gcd_range hq).2.ne,
      fun he => by rw [he]; exact one_dvd _⟩
  rw [e]

end Arnold2002_8
