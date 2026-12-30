module

public import Model
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Fin.VecNotation

/-!
# Exact area and first moment of a two-dimensional L-shaped cell

Adding a 0 + a 1 to twice the cost replaces evaluation at the lower-left
corner of a unit box by twice the cost at its center. The integral
formulas from the manuscript then become finite sums of natural numbers.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset

private def pairVec (p : ℕ × ℕ) : Vec 2 := ![p.1,p.2]

private theorem pairVec_inj : Function.Injective pairVec :=
  fun _ _ h => Prod.ext (congrFun h 0) (congrFun h 1)

private def rect (X Y : ℕ) : Finset (Vec 2) :=
  (range X ×ˢ range Y).image pairVec

private theorem mem_rect {X Y : ℕ} {p : Vec 2} :
    p ∈ rect X Y ↔ p 0 < X ∧ p 1 < Y := by
  rw [rect,mem_image]
  constructor
  · rintro ⟨⟨i,j⟩,h,rfl⟩
    simpa [pairVec] using h
  · intro h
    exact ⟨(p 0,p 1),by simpa using h,
      funext (Fin.forall_fin_two.mpr ⟨rfl,rfl⟩)⟩

private theorem card_rect (X Y : ℕ) : (rect X Y).card = X*Y := by
  rw [rect,card_image_of_injective _ pairVec_inj,card_product,card_range,card_range]

private theorem sum_odds (n : ℕ) : ∑ i ∈ range n, (2*i+1) = n^2 := by
  induction n with
  | zero => simp
  | succ n h => rw [sum_range_succ,h]; ring

private def weight (a p : Vec 2) := 2 * cost a p + (a 0+a 1)

private theorem rect_weight (a : Vec 2) (X Y : ℕ) :
    ∑ p ∈ rect X Y, weight a p = X*Y*(a 0*X + a 1*Y) := by
  have h (i j : ℕ) : weight a (pairVec (i,j)) =
      a 0 * (2*i+1) + a 1 * (2*j+1) := by
    simp [weight,cost,pairVec,Fin.sum_univ_two]
    ring
  rw [rect, sum_image pairVec_inj.injOn, sum_product]
  simp_rw [h,sum_add_distrib,sum_const,card_range,smul_eq_mul,← Finset.mul_sum,sum_odds]
  ring

/-- Inclusion-exclusion for the two rectangles of side lengths (X,v)
and (u,Y), with overlap (u,v). -/
theorem shape_data (a : Vec 2) {D : Finset (Vec 2)} {X Y u v : ℕ}
    (hu : u ≤ X) (hv : v ≤ Y)
    (hs : ∀ p : Vec 2, p ∈ D ↔ p 0 < X ∧ p 1 < Y ∧ (p 0 < u ∨ p 1 < v)) :
    D.card + u*v = X*v + u*Y ∧
    2*(∑ p ∈ D, cost a p) + D.card*(a 0+a 1) + u*v*(a 0*u+a 1*v) =
      X*v*(a 0*X+a 1*v) + u*Y*(a 0*u+a 1*Y) := by
  have he : rect X v ∪ rect u Y = D := by
    ext p
    rw [mem_union,mem_rect,mem_rect,hs]
    omega
  have hi : rect X v ∩ rect u Y = rect u v := by
    ext p
    rw [mem_inter,mem_rect,mem_rect,mem_rect]
    omega
  constructor
  · have h := card_union_add_card_inter (rect X v) (rect u Y)
    rwa [he,hi,card_rect,card_rect,card_rect] at h
  · have h := sum_union_inter (s₁ := rect X v) (s₂ := rect u Y) (f := weight a)
    rw [he,hi,rect_weight,rect_weight,rect_weight] at h
    simpa only [weight,sum_add_distrib,← Finset.mul_sum, sum_const, smul_eq_mul, Nat.mul_add] using h

end Arnold1999_9
