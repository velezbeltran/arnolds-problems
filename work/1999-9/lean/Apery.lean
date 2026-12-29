module

public import Model
import Mathlib.NumberTheory.FrobeniusNumber
import Mathlib.Data.DFinsupp.WellFounded
import Mathlib.Order.Prod.Lex.Basic

/-!
# Canonical Apéry representatives

Joint coprimality ensures that every residue occurs. Lexicographic
tie-breaking after cost gives a translation-compatible choice, even
when the generators are redundant or repeated.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
variable {d q : ℕ} {a : Vec d}

private theorem closure_rep {m : ℕ} (h : m ∈ AddSubmonoid.closure (insert q (Set.range a))) :
    Rep q a m := by
  induction h using AddSubmonoid.closure_induction with
  | mem m hm =>
    rcases Set.mem_insert_iff.mp hm with rfl | ⟨i,rfl⟩
    · exact ⟨0,1,by simp⟩
    · exact ⟨fun j => if j = i then 1 else 0,0,by simp [cost, mul_ite]⟩
  | zero => exact ⟨0,0,by simp⟩
  | add m n _ _ hm hn =>
    obtain ⟨x,k,rfl⟩ := hm
    obtain ⟨y,l,rfl⟩ := hn
    exact ⟨x+y,k+l,by rw [cost_add, Nat.mul_add]; omega⟩

theorem residue_exists (hq : 0 < q) (hg : Primitive q a) (r : Fin q) :
    ∃ x : Vec d, cost a x % q = r.val := by
  let s := insert q (Set.range a)
  have hs : Nat.setGcd s = 1 := by
    apply Nat.dvd_one.mp
    rw [← (show Nat.gcd q (Finset.univ.gcd a) = 1 from hg)]
    exact Nat.dvd_gcd (Nat.setGcd_dvd_of_mem (Set.mem_insert q _))
      (Finset.dvd_gcd fun i _ => Nat.setGcd_dvd_of_mem (Set.mem_insert_of_mem _ ⟨i,rfl⟩))
  obtain ⟨n,hn⟩ := Nat.exists_mem_closure_of_ge s
  have hle : n ≤ r.val + q*n := le_trans (Nat.le_mul_of_pos_left n hq) (Nat.le_add_left _ _)
  obtain ⟨x,k,hx⟩ := closure_rep (hn _ hle (by rw [hs]; exact one_dvd _))
  refine ⟨x,?_⟩
  simpa only [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt r.isLt] using
    congrArg (· % q) hx

private def key (a x : Vec d) : ℕ ×ₗ Lex (Vec d) := toLex (cost a x,toLex x)

private theorem key_inj (a : Vec d) : Function.Injective (key a) := by
  intro x y h
  exact congrArg (fun k : ℕ ×ₗ Lex (Vec d) => ofLex (ofLex k).2) h

private theorem key_add {x y : Vec d} (z : Vec d) (h : key a x < key a y) :
    key a (x+z) < key a (y+z) := by
  rw [key,key,Prod.Lex.toLex_lt_toLex] at h ⊢
  simp only [cost_add] at *
  rcases h with h|⟨e,i,hj,hi⟩
  · exact Or.inl (Nat.add_lt_add_right h _)
  · refine Or.inr ⟨congrArg (· + cost a z) e, i, ?_, Nat.add_lt_add_right hi _⟩
    intro j hj'
    exact congrArg (· + z j) (hj j hj')

private theorem winner (hq : 0 < q) (hg : Primitive q a) (r : Fin q) :
    ∃ x : Vec d, cost a x % q = r.val ∧ ∀ y, cost a y % q = r.val → key a x ≤ key a y := by
  have wf := InvImage.wf (key a) wellFounded_lt
  obtain ⟨x,hx,h⟩ := wf.has_min {x | cost a x % q = r.val} (residue_exists hq hg r)
  exact ⟨x,hx,fun y hy => le_of_not_gt (h y hy)⟩

theorem cell_exists (hq : 0 < q) (_ha : ∀ i, 0 < a i) (hg : Primitive q a) :
    ∃ D, Cell q a D := by
  choose f hf hm using winner hq hg
  have hinj : Function.Injective f := by
    intro i j h
    exact Fin.ext ((hf i).symm.trans ((congrArg (fun x => cost a x % q) h).trans (hf j)))
  let D := Finset.univ.image f
  refine ⟨D,?_,?_,?_,?_,?_⟩
  · intro x hx y hy
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hx
    let j : Fin q := ⟨cost a y % q,Nat.mod_lt _ hq⟩
    have eq : f j = y := by
      apply key_inj a
      apply le_antisymm (hm j y rfl)
      by_contra! h
      let z := f i - y
      have e : y + z = f i := funext fun k => Nat.add_sub_of_le (hy k)
      have hj : cost a (f j + z) % q = i.val := by
        rw [← hf i, ← e, cost_add, cost_add]
        exact Nat.ModEq.add_right _ (show cost a (f j) ≡ cost a y [MOD q] from hf j)
      have hlt := key_add z h
      rw [e] at hlt
      exact hlt.not_ge (hm i _ hj)
    exact Finset.mem_image.mpr ⟨j,Finset.mem_univ _,eq⟩
  · intro r hr
    let i : Fin q := ⟨r,hr⟩
    exact ⟨f i, Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩,hf i⟩
  · intro x hx y hy h
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hy
    rw [hf,hf] at h
    exact congrArg f (Fin.ext h)
  · intro x hx y he
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hx
    exact Prod.Lex.monotone_fst_ofLex (hm i y (he.symm.trans (hf i)))
  · simp only [D, Finset.card_image_of_injective _ hinj, Finset.card_univ,Fintype.card_fin]

end Arnold1999_9
