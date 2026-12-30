module
public import PlaneOddThreeBase
public import PlaneWedgeShift
public import PlaneGlue

/-! # Supporting lines for the shifted sequence of angular pairs

Measure coordinates from the point (2,d−4). The ray through the top
vertex of abscissa 2j+1 gives the inequality (2j−1)Y ≤ 2X. It rotates
at each step about this common base point.
-/
@[expose] public section
namespace Arnold1983_5.Plane.Tail
open Wedge
variable {d j : ℕ} {w : Vertex}

def X (w : Vertex) : ℤ := w.1-2
def Y (d : ℕ) (w : Vertex) : ℤ := w.1+w.2-((d:ℤ)-2)

def Region (d j : ℕ) (w : Vertex) : Prop :=
  2*Y d w ≤ X w ∧ (2*(j:ℤ)-1)*Y d w ≤ 2*X w ∧
    (2*Y d w = X w → X w = 0 ∨ X w = -2) ∧
    ((2*(j:ℤ)-1)*Y d w = 2*X w → X w = 0 ∨ X w = 2*(j:ℤ)-1)

def Bounds (d : ℕ) (w : Vertex) : Prop :=
  0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ (d:ℤ)

private lemma negative (hj : 3 ≤ j) (hy : Y d w < 0) (hu : 2*Y d w ≤ X w) :
    (2*(j:ℤ)-1)*Y d w < 2*X w := by
  have hm := mul_lt_mul_of_neg_right (show 4 < 2*(j:ℤ)-1 by omega) hy
  linarith

lemma relax (hj : 3 ≤ j) (h : Region d (j+1) w) : Region d j w := by
  obtain ⟨hx,hy,hx',_⟩ := h
  refine ⟨hx,?_,hx',?_⟩
  all_goals
    rcases lt_trichotomy (Y d w) 0 with h|h|h
    · have := negative hj h hx
      omega
    · rw [h,mul_zero] at hx ⊢
      omega
    · push_cast at hy
      have : (2*(j:ℤ)-1)*Y d w < 2*X w := by linarith
      omega

lemma pair_region (d : ℕ) (hj : 3 ≤ j) (hw : w ∈ pairShift d j) : Region d j w := by
  simp only [pairShift, Finset.mem_insert, Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl
  all_goals simp only [Region,X,Y,pShift,qShift,r,s]; push_cast; ring_nf; norm_num
  all_goals omega

lemma pair_bounds (hj : 3 ≤ j) (h : 2*j+3 ≤ d) (hw : w ∈ pairShift d j) : Bounds d w := by
  simp only [pairShift, Finset.mem_insert, Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl <;> simp only [Bounds,pShift,qShift,r,s] <;> omega


def cut (d j : ℕ) : Vertex → ℤ :=
  line (2*(j:ℤ)-1) (2*(j:ℤ)+1) (4-(2*(j:ℤ)+1)*((d:ℤ)-2))

private lemma cut_eq (d j : ℕ) (w : Vertex) :
    cut d j w = (2*((j+1:ℕ):ℤ)-1)*Y d w - 2*X w := by
  unfold cut line X Y
  push_cast
  ring

lemma below (hj : 3 ≤ j) (hw : Region d (j+1) w) :
    cut d j w ≤ 0 ∧ (cut d j w = 0 → w = pShift d ∨ w = r d (j+1)) := by
  rw [cut_eq]
  refine ⟨sub_nonpos.mpr hw.2.1,?_⟩
  intro h
  have he := sub_eq_zero.mp h
  have hp : 0 < 2*((j+1:ℕ):ℤ)-1 := by omega
  rcases hw.2.2.2 he with hx|hx
  · rw [hx,mul_zero] at he
    have hy := (mul_eq_zero.mp he).resolve_left hp.ne'
    left
    simp only [X,Y,pShift,Prod.ext_iff] at hx hy ⊢
    omega
  · have hy : Y d w = 2 := by
      rw [hx,mul_comm 2 (2*((j+1:ℕ):ℤ)-1)] at he
      exact mul_left_cancel₀ hp.ne' he
    right
    simp only [X,Y,r,Prod.ext_iff] at hx hy ⊢
    omega

lemma above (hw : w ∈ pairShift d j) :
    0 ≤ cut d j w ∧ (cut d j w = 0 → w = pShift d ∨ w = r d (j+1)) := by
  simp only [pairShift,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl
  all_goals rw [cut_eq]
  all_goals simp only [X,Y,pShift,qShift,r,s]; push_cast; ring_nf; norm_num


lemma lower_region (hj : 3 ≤ j) (he : d = 2*j+1) (hw : w ∈ OddFan3.S d) :
    Region d j w := by
  obtain ⟨hx,_,h⟩ := (OddFan3.mem_S d w).mp hw
  rcases h with hy|⟨hy,hz⟩|⟨hy,hz⟩|rfl
  · have ht : Y d w < 0 := by unfold Y; omega
    have hs : 2*Y d w ≤ X w := by unfold X; omega
    have hn := negative hj ht hs
    refine ⟨hs,hn.le,?_,fun h => (hn.ne h).elim⟩
    unfold X Y
    omega
  · have ht : Y d w = 0 := by unfold Y; omega
    unfold Region
    rw [ht,mul_zero,mul_zero]
    unfold X
    omega
  · have ht : Y d w = 1 := by unfold Y; omega
    unfold Region
    rw [ht,mul_one,mul_one]
    unfold X
    omega
  · have ht : Y d (OddFan.E d) = 2 := by unfold Y OddFan.E; dsimp; omega
    unfold Region
    rw [ht]
    simp only [X,OddFan.E]
    omega

lemma lower_bounds (hw : w ∈ OddFan3.S d) : Bounds d w := by
  obtain ⟨hx,hy,h⟩ := (OddFan3.mem_S d w).mp hw
  refine ⟨hx,hy,?_⟩
  simp only [OddFan.E,Prod.ext_iff] at h
  omega

end Arnold1983_5.Plane.Tail
