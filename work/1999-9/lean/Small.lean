module
public import Fiber
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Finset.Prod
public import Mathlib.Tactic.Positivity

/-!
# Low-cost representatives and the cheapest coordinate

Divide every coordinate by a fixed integer C and round down. A down-set
contains every resulting point, with at most C^d preimages each.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9
open Finset

variable {d q W C : ℕ} {a x : Vec d} {D : Finset (Vec d)}

def low (a : Vec d) (D : Finset (Vec d)) (W C : ℕ) :=
  D.filter fun x => C * cost a x ≤ W

theorem low_card (hc : Cell q a D) (hm : MaxCost a D W) (hC : 0 < C) :
    q ≤ (low a D W C).card * C^d := by
  let g (x : Vec d) : Vec d × (Fin d → Fin C) :=
    (fun i => x i / C, fun i => ⟨x i % C,Nat.mod_lt _ hC⟩)
  have hg : Set.MapsTo g D (↑((low a D W C) ×ˢ (univ : Finset (Fin d → Fin C)))) := by
    intro x hx
    refine mem_product.mpr ⟨mem_filter.mpr ⟨hc.down _ hx _ (fun i => Nat.div_le_self _ _),?_⟩,
      mem_univ _⟩
    apply le_trans _ (hm.bound x hx)
    unfold cost
    rw [Finset.mul_sum]
    refine sum_le_sum fun i _ => ?_
    rw [mul_left_comm]
    exact Nat.mul_le_mul_left _ (Nat.mul_div_le _ _)
  have hi : Function.Injective g := by
    intro x y he
    funext i
    have hu := congrFun (congrArg Prod.fst he) i
    have hv := congrArg Fin.val (congrFun (congrArg Prod.snd he) i)
    change x i / C = y i / C at hu
    change x i % C = y i % C at hv
    rw [← Nat.mod_add_div (x i) C,hu,hv,Nat.mod_add_div]
  simpa [hc.card,Fintype.card_fun] using card_le_card_of_injOn g hg hi.injOn

theorem cost_coord (a x : Vec d) (i : Fin d) : a i * x i ≤ cost a x :=
  single_le_sum (f := fun j => a j * x j) (fun _ _ => Nat.zero_le _) (mem_univ i)

theorem cheap_axis (hc : Cell q a D) (hm : MaxCost a D W) (hq : C^d < q) :
    ∃ i, C * a i ≤ W := by
  by_contra! h
  have hb (x : Vec d) (hx : x ∈ D) (i : Fin d) : x i < C := by
    by_contra! hg
    apply (h i).not_ge
    rw [mul_comm]
    exact (Nat.mul_le_mul_left _ hg).trans ((cost_coord a x i).trans (hm.bound x hx))
  let f : D → (Fin d → Fin C) := fun x i => ⟨x.val i, hb _ x.property i⟩
  have hi : Function.Injective f := by
    intro x y hxy
    exact Subtype.ext (funext fun i => congrArg Fin.val (congrFun hxy i))
  have hcard := Fintype.card_le_of_injective f hi
  exact hq.not_ge (by simpa [hc.card,Fintype.card_fun] using hcard)

end Arnold1999_9
