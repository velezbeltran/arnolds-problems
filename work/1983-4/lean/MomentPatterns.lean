module
public import StationaryData
public import MomentSize
import Mathlib.Data.Fintype.Prod

/-!
# Uniform bounds on the wall degree and the number of crossings

Encoding an increasing tuple by its underlying set gives an injection
into the subsets of the right size. No surjectivity is needed.
-/

@[expose] public section
namespace Arnold1983_4.Stationary
variable {n : ℕ}

theorem edges_card_le (c : Fin n → Fin n) : (edges c).card ≤ n * n := by
  simpa only [Fintype.card_prod, Fintype.card_fin] using Finset.card_le_univ (edges c)

theorem pairs_card_le (n : ℕ) : (pairs n).card ≤ n.choose 2 := by
  have hc : (Finset.univ.powersetCard 2 : Finset (Finset (Fin n))).card = n.choose 2 := by
    simp
  rw [← hc]
  refine Finset.card_le_card_of_injOn (fun e => {e.1, e.2}) ?_ ?_
  · rintro ⟨i, j⟩ hij
    have h : i < j := mem_pairs.mp hij
    simp [Finset.mem_powersetCard, h.ne]
  · rintro ⟨i, j⟩ hij ⟨i', j'⟩ hij' he
    have h : i < j := mem_pairs.mp hij
    have h' : i' < j' := mem_pairs.mp hij'
    have f (a : Fin n) : a = i ∨ a = j ↔ a = i' ∨ a = j' := by
      simpa using Finset.ext_iff.mp he a
    have f₁ := f i
    have f₂ := f j
    simp
    omega

theorem triples_card_le (c : Fin n → Fin n) : (triples c).card ≤ n.choose 3 := by
  have hc : (Finset.univ.powersetCard 3 : Finset (Finset (Fin n))).card = n.choose 3 := by
    simp
  rw [← hc]
  refine Finset.card_le_card_of_injOn (fun t => {t.1, t.2.1, t.2.2}) ?_ ?_
  · rintro ⟨i,j,k⟩ ht
    obtain ⟨h₁,h₂,_⟩ := mem_triples.mp ht
    simp [Finset.mem_powersetCard, h₁.ne, h₂.ne, (h₁.trans h₂).ne]
  · rintro ⟨i,j,k⟩ ht ⟨i',j',k'⟩ ht' he
    obtain ⟨h₁,h₂,_⟩ := mem_triples.mp ht
    obtain ⟨h₁',h₂',_⟩ := mem_triples.mp ht'
    have f (a : Fin n) : a = i ∨ a = j ∨ a = k ↔ a = i' ∨ a = j' ∨ a = k' := by
      simpa using Finset.ext_iff.mp he a
    have f₁ := f i
    have f₂ := f j
    have f₃ := f k
    simp
    omega

theorem H_le (c : Fin n → Fin n) : H c ≤ n.choose 2 + 2 * n.choose 3 :=
  Nat.add_le_add (pairs_card_le n) (Nat.mul_le_mul_left 2 (triples_card_le c))

end Arnold1983_4.Stationary
