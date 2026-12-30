module
public import PlaneHeightOddLift
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Compatibility on the inner triangle of degree d−2 -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan
open Filter Heights


theorem low_expose {d : ℕ} {p q r : Vertex} {k : ℤ} (hd : 5 ≤ d)
    (hk : (k+(d:ℤ)-1)%4=0) (ht : triSet p q r ⊆ low d ∩ block d k)
    (h : Patch (d-1) (triSet p q r)) : Exposes d p q r := by
  refine refine_block (U := low d) (fun _ hw => hw.1) (ridge_low d) (coarse_low d hk) ht ?_
  filter_upwards [h.2] with x hx
  obtain ⟨z,hz⟩ := hx.exists
  obtain ⟨a,b,c,hz⟩ := hz
  refine ⟨a,b,c,fun w hw => ?_⟩
  have hm := (mem_S d w).mp hw.1.1
  have hl := hw.1.2
  have hw' : w ∈ support (d-1) := (mem_support _ _).mpr (by omega)
  have h₁ : w.1+w.2 ≠ ((d-1:ℕ):ℤ) := by omega
  have h₂ : w.1+w.2 ≠ (d:ℤ)-1 := by omega
  have h₃ : w.1+w.2 ≠ (d:ℤ) := by omega
  simpa only [height, layer, mesh, fine, ite_eq_right h₁, ite_eq_right h₂,
    ite_eq_right h₃, mul_zero, zero_add] using hz w hw'

theorem low_block {d : ℕ} {p : Vertex} {k : ℤ}
    (hx : 0 ≤ p.1) (hy : 0 ≤ p.2) (hl : p.1+p.2 ≤ (d:ℤ)-2)
    (hk : k ≤ (d:ℤ)-2-p.2 ∧ (d:ℤ)-2-p.2 ≤ k+4) :
    p ∈ low d ∩ block d k :=
  ⟨⟨(mem_S _ _).mpr ⟨hx,hy,Or.inl hl⟩,hl⟩,Or.inr (by rwa [J,ite_eq_right (by omega)])⟩

local macro "inner_block" : tactic =>
  `(tactic| (intro w hw
             simp only [triSet,Set.mem_ofPred_eq] at hw
             rcases hw with h|h|h <;> rw [h] <;> apply low_block <;>
               (try simp only [east,north,diag,both,Prod.fst_add,Prod.snd_add,Prod.fst_neg,Prod.snd_neg]) <;>
               omega))

theorem low_peak {d : ℕ} (hd : 5 ≤ d) (he : d%2=1) (p : Vertex)
    (hx : 0 < p.1) (hy : 0 < p.2) (hp : p.1+p.2 < (d:ℤ)-2) :
    Exposes d p (first (d-1) p) (second (d-1) p) := by
  have h := peak (d:=d-1) (by omega) p hx hy (by omega)
  refine low_expose (k:=4*(((d:ℤ)-3-p.2+d-1)/4)-d+1) hd (by omega) ?_ h
  unfold first second offsets
  split
  · omega
  · split
    · split
      · inner_block
      · split <;> inner_block
    · split <;> split <;> inner_block

theorem low_saddle {d : ℕ} (hd : 5 ≤ d) (he : d%2=1) (p : Vertex)
    (hx : 0 < p.1) (hy : 0 < p.2) (hp : p.1+p.2 ≤ (d:ℤ)-2) :
    Exposes d p (sfirst (d-1) p) (ssecond (d-1) p) := by
  have h := saddle (d:=d-1) (by omega) p hx hy ((mem_support _ _).mpr (by omega))
  refine low_expose (k:=4*(((d:ℤ)-2-p.2+d-1)/4)-d+1) hd (by omega) ?_ h
  unfold sfirst ssecond saddleOffsets
  split
  · omega
  · split
    · split
      · inner_block
      · split <;> inner_block
    · split
      · split
        · inner_block
        · split <;> inner_block
      · split <;> inner_block

end Arnold1983_5.Plane.OddFan
