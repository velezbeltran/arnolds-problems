module
public import PlaneHeightStrip
public import PlaneHeightFaces
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # The distinguished triangle at each lattice point -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights
open Filter


def Patch (d : ℕ) (T : Set Vertex) : Prop := T ⊆ support d ∧ lifted d T

variable {d : ℕ} {T : Set Vertex} {p q r : Vertex}

theorem via_hex (hp : center p) (h : Cuts (hex p) skew T)
    {U : Set Vertex} (hb : U ⊆ base d) (ht : U ⊆ hex p) (he : U=T) : Patch d U := by
  subst T
  exact ⟨fun _ hw => (hb hw).1, from_base hb
    ((grid_hex p hp).restrict (Set.subset_univ _)) ht h⟩

theorem via_grid (h : Cuts Set.univ grid (triSet p q r))
    (hb : triSet p q r ⊆ base d)
    (hne : ((q.1:ℚ)-p.1) * (r.2-p.2:ℚ) - ((q.2:ℚ)-p.2) * (r.1-p.1:ℚ) ≠ 0) :
    Patch d (triSet p q r) := by
  exact ⟨fun _ hw => (hb hw).1, from_base hb (h.restrict (Set.subset_univ _))
    (Set.Subset.refl _) (interp p q r skew hne)⟩

theorem via_strip (h : Cuts (strip d) (mesh d) (triSet p q r))
    (hb : triSet p q r ⊆ strip d)
    (hne : ((q.1:ℚ)-p.1) * (r.2-p.2:ℚ) - ((q.2:ℚ)-p.2) * (r.1-p.1:ℚ) ≠ 0) :
    Patch d (triSet p q r) := by
  exact ⟨fun _ hw => (hb hw).1, from_strip hb h (interp p q r skew hne)⟩

local macro "cell_arith" : tactic =>
  `(tactic| ((try simp only [base,strip,hex,triSet,Set.mem_ofPred_eq, mem_support,center,
             Prod.ext_iff, east,north,diag,both,Prod.fst_add,Prod.snd_add,Prod.fst_sub,
             Prod.snd_sub,Prod.fst_neg,Prod.snd_neg, and_true,true_and,true_or,or_true]) <;>
             first | trivial | omega))

local macro "cell_subset" : tactic =>
  `(tactic| (intro w hw
             simp only [triSet,Set.mem_ofPred_eq] at hw
             rcases hw with h | h | h <;> rw [h] <;> cell_arith))

local macro "cell_det" : tactic =>
  `(tactic| norm_num [east,north,diag,both] <;> ring_nf <;> norm_num)

local macro "cell_hex" a:term:max f:term:max : tactic =>
  `(tactic| (have hc : center $a := by cell_arith
             refine via_hex hc ($f hc (by cell_arith)) ?_ ?_ ?_
             · cell_subset
             · cell_subset
             · apply Set.ext
               intro w
               cell_arith))

theorem peak (he : d%2=0) (p : Vertex) (hx : 0 < p.1) (hy : 0 < p.2)
    (hp : p.1+p.2 < (d:ℤ)) : Patch d (triSet p (first d p) (second d p)) := by
  unfold first second offsets
  split
  · next hr =>
    split
    · next h => exact via_strip (strip_odd he p hr (by omega) h) (by cell_subset) (by cell_det)
    · split
      · next h => exact via_strip (strip_end he p hr h) (by cell_subset) (by cell_det)
      · exact via_strip (strip_even he p hr (by omega) (by omega)) (by cell_subset) (by cell_det)
  · split
    · split
      · exact via_grid (grid_outer p (by cell_arith) (by cell_arith) (by cell_arith))
          (by cell_subset) (by cell_det)
      · split
        · cell_hex (p+east) hex_UWN
        · cell_hex (p+east) hex_WSU
    · split
      · split
        · cell_hex (p+north) hex_SWD
        · cell_hex (p+north) hex_DSE
      · split
        · cell_hex p hex_PND
        · cell_hex p hex_PEU

theorem saddle (he : d%2=0) (p : Vertex) (hx : 0 < p.1) (hy : 0 < p.2)
    (hp : p ∈ support d) : Patch d (triSet p (sfirst d p) (ssecond d p)) := by
  have hs := (mem_support _ _).mp hp
  unfold sfirst ssecond saddleOffsets
  split
  · next hr =>
    simp only [← sub_eq_add_neg]
    exact via_strip (strip_top he p hr (by omega) (by omega)) (by cell_subset) (by cell_det)
  · split
    · split
      · simp only [← sub_eq_add_neg]
        exact via_grid (grid_inner p (by cell_arith) (by cell_arith) (by cell_arith))
          (by cell_subset) (by cell_det)
      · split
        · cell_hex (p-east) hex_END
        · cell_hex (p-east) hex_PSE
    · split
      · split
        · simp only [← sub_eq_add_neg]
          exact via_grid (grid_inner p (by cell_arith) (by cell_arith) (by cell_arith))
            (by cell_subset) (by cell_det)
        · split
          · cell_hex (p-north) hex_PWN
          · cell_hex (p-north) hex_NEU
      · split
        · cell_hex p hex_PWD
        · cell_hex p hex_PSU

end Arnold1983_5.Plane.Heights
