module
public import Apery
public import TripleRect
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity

/-!
# An explicit sequence of primitive triples

The three moves below strictly reduce cost in each residue class. They
force every Apéry representative into two overlapping rectangles. The
union has exactly q points, so it is the entire cell.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9.Triple
open Finset

def q (m : ℕ) := 3*m^2 + 2*m
def a (m : ℕ) : Vec 2 := ![q m + 3*m, q m + 3*m + 1]
def K (m : ℕ) := 9*m^3 + 9*m^2 - 5*m

theorem primitive (m : ℕ) : Primitive (q m) (a m) := by
  have hg := Nat.gcd_dvd_right (q m) (univ.gcd (a m))
  have h0 := hg.trans (gcd_dvd (mem_univ (0 : Fin 2)))
  have h1 := hg.trans (gcd_dvd (mem_univ (1 : Fin 2)))
  apply Nat.dvd_one.mp
  simpa [a] using Nat.dvd_sub h1 h0

variable {m : ℕ}

theorem q_pos (hm : 0 < m) : 0 < q m := by unfold q; positivity

theorem comparable (hm : 0 < m) (i : Fin 2) : q m ≤ a m i ∧ a m i ≤ 2*q m := by
  have hl : 3*m+1 < q m := by unfold q; nlinarith [Nat.mul_le_mul_left m hm]
  fin_cases i <;> simp [a] <;> omega

theorem a_pos (hm : 0 < m) (i : Fin 2) : 0 < a m i :=
  (q_pos hm).trans_le (comparable hm i).1

private theorem strict_move {q k : ℕ} {a : Vec 2} {D : Finset (Vec 2)}
    (hc : Cell q a D) (hq : 0 < q) (hk : 0 < k) (x y : Vec 2)
    (he : cost a x = cost a y + q*k) {p : Vec 2} (hp : p ∈ D) : ¬ x ≤ p := by
  intro h
  have hu : p-x+x = p := by ext i; exact Nat.sub_add_cancel (h i)
  have he' : cost a p = cost a (p-x+y) + q*k := by
    rw [cost_add,add_assoc, ← he, ← cost_add, hu]
  have hmod : cost a p % q = cost a (p-x+y) % q := by
    rw [he', Nat.add_mul_mod_self_left]
  have := hc.minimal _ hp _ hmod
  have hpos := Nat.mul_pos hq hk
  omega

def shape (m : ℕ) : Finset (Vec 2) :=
  ((range (2*m+1) ×ˢ range (2*m)).image fun p => ![p.1,p.2]).filter
    fun x => x 0 < m+1 ∨ x 1 < m

theorem shape_mem (m : ℕ) (p : Vec 2) :
    p ∈ shape m ↔ p 0 < 2*m+1 ∧ p 1 < 2*m ∧ (p 0 < m+1 ∨ p 1 < m) := by
  rw [shape, mem_filter,mem_image]
  constructor
  · rintro ⟨⟨⟨u,v⟩,huv,rfl⟩,h⟩
    simp only [mem_product,mem_range] at huv
    exact ⟨huv.1,huv.2,h⟩
  · rintro ⟨h0,h1,h⟩
    refine ⟨⟨(p 0,p 1),mem_product.mpr ⟨mem_range.mpr h0,mem_range.mpr h1⟩,?_⟩,h⟩
    ext i
    fin_cases i <;> rfl

theorem shape_card (m : ℕ) : (shape m).card = q m := by
  have ht := (shape_data (a m) (by omega) (by omega) (shape_mem m)).1
  apply Nat.add_right_cancel (m := (m+1)*m)
  rw [ht]
  unfold q
  ring

theorem shape_cell (hm : 0 < m) : Cell (q m) (a m) (shape m) := by
  obtain ⟨D,hc⟩ := cell_exists (q_pos hm) (a_pos hm) (primitive m)
  suffices D ⊆ shape m by
    have eq := eq_of_subset_of_card_le this (by rw [shape_card, hc.card])
    rwa [← eq]
  intro p hp
  rw [shape_mem]
  refine ⟨?_,?_,?_⟩
  · by_contra! hlarge
    apply strict_move hc (q_pos hm) (k := m+2) (by omega) ![2*m+1,0] ![0,m] ?_ hp
    · intro i
      fin_cases i <;> simp [hlarge]
    · simp [cost,Fin.sum_univ_two,a,q]; ring
  · by_contra! hlarge
    apply strict_move hc (q_pos hm) (k := m+1) (by omega) ![0,2*m] ![m,0] ?_ hp
    · intro i
      fin_cases i <;> simp [hlarge]
    · simp [cost,Fin.sum_univ_two,a,q]; ring
  · by_contra! hlarge
    apply strict_move hc (q_pos hm) (k := 2*m+3) (by omega) ![m+1,m] ![0,0] ?_ hp
    · intro i
      fin_cases i <;> simp [hlarge.1,hlarge.2]
    · simp [cost,Fin.sum_univ_two,a,q]; ring

end Arnold1999_9.Triple
