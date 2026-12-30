module
public import PlaneGlue
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Combining three collections of faces meeting in pairs -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Heights


namespace Sectors

variable {U A B C : Finset Vertex} {H : Vertex → ℚ} {c : Vertex → ℝ}
    {m n l : ℕ} {p : Prop}

theorem separate (h : (A ∩ B).card ≤ 2) {x y : Mark U H c p}
    (hx : x.vertices ⊆ A) (hy : y.vertices ⊆ B) : x.vertices ≠ y.vertices := by
  intro e
  have sub : x.vertices ⊆ A ∩ B := Finset.subset_inter hx (e.symm ▸ hy)
  exact Nat.not_succ_le_self 2 (x.size.trans ((Finset.card_le_card sub).trans h))

theorem merge (a : OnSide U H c p m A) (b : OnSide U H c p n B)
    (e : OnSide U H c p l C)
    (ab : (A ∩ B).card ≤ 2) (ac : (A ∩ C).card ≤ 2) (bc : (B ∩ C).card ≤ 2) :
    Atlas U H c p (m+n+l) := by
  obtain ⟨f,sf,hf⟩ := a
  obtain ⟨g,sg,hg⟩ := b
  obtain ⟨j,sj,hj⟩ := e
  let w : (Fin m ⊕ Fin n) ⊕ Fin l → Mark U H c p := Sum.elim (Sum.elim f g) j
  have inj : ∀ a b, (w a).vertices = (w b).vertices → (w a).x = (w b).x → a = b := by
    rintro ((a|a)|a) ((b|b)|b) hv hx
    · exact congrArg Sum.inl (congrArg Sum.inl (hf a b hv hx))
    · exact (separate ab (sf a) (sg b) hv).elim
    · exact (separate ac (sf a) (sj b) hv).elim
    · exact (separate ab (sf b) (sg a) hv.symm).elim
    · exact congrArg Sum.inl (congrArg Sum.inr (hg a b hv hx))
    · exact (separate bc (sg a) (sj b) hv).elim
    · exact (separate ac (sf b) (sj a) hv.symm).elim
    · exact (separate bc (sg b) (sj a) hv.symm).elim
    · exact congrArg Sum.inr (hj a b hv hx)
  let s : ((Fin m ⊕ Fin n) ⊕ Fin l) ≃ Fin (m+n+l) :=
    (Equiv.sumCongr finSumFinEquiv (Equiv.refl _)).trans finSumFinEquiv
  exact ⟨w ∘ s.symm,fun a b hv hx => s.symm.injective (inj _ _ hv hx)⟩

def contacts (A B : Finset Vertex) (o x : Vertex) :=
  ∀ w ∈ A, w ∈ B → w=o ∨ w=x

variable {o x y z : Vertex}

theorem contacts.card (h : contacts A B o x) : (A ∩ B).card ≤ 2 := by
  have sub : A ∩ B ⊆ ({o,x} : Finset Vertex) := by
    intro w hw
    obtain ⟨ha,hb⟩ := Finset.mem_inter.mp hw
    simpa only [Finset.mem_insert,Finset.mem_singleton] using h w ha hb
  exact (Finset.card_le_card sub).trans Finset.card_le_two

theorem extend {α : Type} {f g k : Vertex → α}
    (ab : contacts A B o y) (ac : contacts A C o x) (bc : contacts B C o z)
    (ho : f o=g o) (ho' : f o=k o) (hx : f x=k x) (hy : f y=g y) (hz : g z=k z) :
    ∃ u : Vertex → α, (∀ w ∈ A, u w = f w) ∧ (∀ w ∈ B, u w = g w) ∧
      ∀ w ∈ C, u w = k w := by
  let u (w : Vertex) := if w ∈ A then f w else if w ∈ B then g w else k w
  refine ⟨u,fun w hw => ite_eq_left hw,?_,?_⟩
  · intro w hw
    by_cases ha : w ∈ A
    · rw [show u w = f w from ite_eq_left ha]
      rcases ab w ha hw with rfl|rfl
      · exact ho
      · exact hy
    simp [u,ha,hw]
  · intro w hw
    by_cases ha : w ∈ A
    · rw [show u w = f w from ite_eq_left ha]
      rcases ac w ha hw with rfl|rfl
      · exact ho'
      · exact hx
    by_cases hb : w ∈ B
    · rw [show u w = g w by simp [u,ha,hb]]
      rcases bc w hb hw with rfl|rfl
      · exact ho.symm.trans ho'
      · exact hz
    simp [u,ha,hb]

def regular (o x y : Vertex) : Prop :=
  ((x.1:ℚ)-o.1) * (y.2-o.2:ℚ) - ((x.2:ℚ)-o.2) * (y.1-o.1:ℚ) ≠ 0

theorem normalize (H : Height) (h : regular o x y) :
    ∃ a b e : ℚ, ∀ w ∈ triSet o x y, H w + a + b*w.1 + e*w.2 = 0 := by
  obtain ⟨b,e,a,hm⟩ := interp o x y H h
  refine ⟨-a,-b,-e,fun w hw => ?_⟩
  have he := (hm w hw).2.mpr hw
  linarith

theorem adjust (F G K : Height)
    (ab : contacts A B o y) (ac : contacts A C o x) (bc : contacts B C o z)
    (ra : regular o x y) (rb : regular o y z) (rc : regular o x z) :
    ∃ u : Height,
      (∃ a b e : ℚ, ∀ w ∈ A, u w=F w+a+b*w.1+e*w.2) ∧
      (∃ a b e : ℚ, ∀ w ∈ B, u w=G w+a+b*w.1+e*w.2) ∧
      (∃ a b e : ℚ, ∀ w ∈ C, u w=K w+a+b*w.1+e*w.2) := by
  obtain ⟨a,b,e,ha⟩ := normalize F ra
  obtain ⟨c,d,h,hb⟩ := normalize G rb
  obtain ⟨i,j,l,hc⟩ := normalize K rc
  obtain ⟨u,hu,hv,hw⟩ := extend
    (f:=fun w => F w+a+b*w.1+e*w.2) (g:=fun w => G w+c+d*w.1+h*w.2)
    (k:=fun w => K w+i+j*w.1+l*w.2) ab ac bc
    ((ha o (Or.inl rfl)).trans (hb o (Or.inl rfl)).symm)
    ((ha o (Or.inl rfl)).trans (hc o (Or.inl rfl)).symm)
    ((ha x (Or.inr (Or.inl rfl))).trans (hc x (Or.inr (Or.inl rfl))).symm)
    ((ha y (Or.inr (Or.inr rfl))).trans (hb y (Or.inr (Or.inl rfl))).symm)
    ((hb z (Or.inr (Or.inr rfl))).trans (hc z (Or.inr (Or.inr rfl))).symm)
  exact ⟨u,⟨a,b,e,hu⟩,⟨c,d,h,hv⟩,⟨i,j,l,hw⟩⟩

theorem assemble {f g k : Vertex → ℝ} {m' n' l' : ℕ}
    (ha : Mesh A f m m') (hb : Mesh B g n n') (hc : Mesh C k l l')
    (ab : contacts A B o y) (ac : contacts A C o x) (bc : contacts B C o z)
    (ra : regular o x y) (rb : regular o y z) (rc : regular o x z)
    (ho : f o=g o) (ho' : f o=k o) (hx : f x=k x) (hy : f y=g y) (hz : g z=k z)
    (ca : Cuts (↑(A ∪ B ∪ C)) H (↑A)) (cb : Cuts (↑(A ∪ B ∪ C)) H (↑B))
    (cc : Cuts (↑(A ∪ B ∪ C)) H (↑C)) :
    ∃ u, Mesh (A ∪ B ∪ C) u (m+n+l) (m'+n'+l') ∧ ∀ w ∈ C, u w=k w := by
  obtain ⟨F,f₁,f₂⟩ := ha
  obtain ⟨G,g₁,g₂⟩ := hb
  obtain ⟨K,k₁,k₂⟩ := hc
  obtain ⟨u,ua,ub,uc⟩ := extend ab ac bc ho ho' hx hy hz
  obtain ⟨v,va,vb,vc⟩ := adjust F G K ab ac bc ra rb rc
  have sa : A ⊆ A ∪ B ∪ C :=
    Finset.Subset.trans (Finset.subset_union_left) Finset.subset_union_left
  have sb : B ⊆ A ∪ B ∪ C :=
    Finset.Subset.trans (Finset.subset_union_right) Finset.subset_union_left
  have sc : C ⊆ A ∪ B ∪ C := Finset.subset_union_right
  have m₁ := ((f₁.refine sa ca ua va).and (g₁.refine sb cb ub vb)).and
    (k₁.refine sc cc uc vc)
  have m₂ := ((f₂.refine sa ca ua va).and (g₂.refine sb cb ub vb)).and
    (k₂.refine sc cc uc vc)
  obtain ⟨_,⟨⟨a,b⟩,c⟩,⟨d,e⟩,h⟩ := (m₁.and m₂).exists
  exact ⟨u,⟨_,merge a b c ab.card ac.card bc.card,merge d e h ab.card ac.card bc.card⟩,uc⟩

end Sectors
end Arnold1983_5.Plane
