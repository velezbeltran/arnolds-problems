module
public import PlaneSectorGlue
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Three sectors at the corner of the odd-degree fan -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Heights


open Sectors

private theorem sector_cut {U S : Finset Vertex} {J : Vertex → ℤ} (a b c : ℤ)
    (h : ∀ w ∈ U, line a b c w ≤ J w ∧ (line a b c w = J w ↔ w ∈ S)) :
    Cuts (↑U) (fun w => J w) (↑S) := by
  refine ⟨a,b,c,fun w hw => ?_⟩
  rw [show (c:ℚ)+a*w.1+b*w.2 = (line a b c w : ℚ) by simp [line]]
  simpa only [Int.cast_le,Int.cast_inj,Finset.mem_coe] using h w hw

/-- In coordinates X=x−2, Y=x+y−(d−2), the supporting planes are
zero, 5Y−2X and 8Y−4X. They agree in pairs on the three shared rays. -/
theorem sectors {d : ℕ} {A B C : Finset Vertex} {f g k : Vertex → ℝ} {m n : ℕ}
    (ha : Mesh A f m n) (hb : Mesh B g 2 4) (hc : Mesh C k 3 5)
    (ao : (2,(d:ℤ)-4) ∈ A) (ax : (0,(d:ℤ)-3) ∈ A) (ay : (7,(d:ℤ)-7) ∈ A)
    (la : ∀ w ∈ A, let X := w.1-2; let Y := w.1+w.2-((d:ℤ)-2);
      2*Y ≤ X ∧ 5*Y ≤ 2*X ∧
      (2*Y = X → X = 0 ∨ X = -2) ∧ (5*Y = 2*X → X = 0 ∨ X = 5))
    (b : B = {(2,(d:ℤ)-4),(4,(d:ℤ)-5),(5,(d:ℤ)-5),(6,(d:ℤ)-6),(7,(d:ℤ)-7)})
    (c : C = {(0,(d:ℤ)-3),(0,(d:ℤ)-2),(1,(d:ℤ)-3),(2,(d:ℤ)-4),(5,(d:ℤ)-5),(3,(d:ℤ)-4)})
    (ho : f (2,(d:ℤ)-4) = g (2,(d:ℤ)-4)) (ho' : f (2,(d:ℤ)-4) = k (2,(d:ℤ)-4))
    (hx : f (0,(d:ℤ)-3) = k (0,(d:ℤ)-3)) (hy : f (7,(d:ℤ)-7) = g (7,(d:ℤ)-7))
    (hz : g (5,(d:ℤ)-5) = k (5,(d:ℤ)-5)) :
    ∃ u, Mesh (A ∪ B ∪ C) u (m+2+3) (n+4+5) ∧
      u (0,(d:ℤ)-2) = k (0,(d:ℤ)-2) ∧ u (5,(d:ℤ)-5) = k (5,(d:ℤ)-5) := by
  let o : Vertex := (2,(d:ℤ)-4)
  let x : Vertex := (0,(d:ℤ)-3)
  let y : Vertex := (7,(d:ℤ)-7)
  let z : Vertex := (5,(d:ℤ)-5)
  let L := line 3 5 (14-5*(d:ℤ))
  let M := line 4 8 (24-8*(d:ℤ))
  let J (w : Vertex) := max 0 (max (L w) (M w))
  have boundsA (w : Vertex) (hw : w ∈ A) :
      L w ≤ 0 ∧ M w ≤ 0 ∧ (L w=0 → w=o ∨ w=y) ∧ (M w=0 → w=o ∨ w=x) := by
    have h := la w hw
    dsimp at h
    simp only [L,M,x,y,o,line,Prod.ext_iff]
    omega
  have boundsB (w : Vertex) (hw : w ∈ B) :
      0 ≤ L w ∧ M w ≤ L w ∧ (L w=0 → w=o ∨ w=y) ∧ (M w=L w → w=o ∨ w=z) := by
    simp only [b,Finset.mem_insert,Finset.mem_singleton,Prod.ext_iff] at hw
    simp only [L,M,y,z,o,line,Prod.ext_iff]
    omega
  have boundsC (w : Vertex) (hw : w ∈ C) :
      0 ≤ M w ∧ L w ≤ M w ∧ (M w=0 → w=o ∨ w=x) ∧ (L w=M w → w=o ∨ w=z) := by
    simp only [c,Finset.mem_insert,Finset.mem_singleton,Prod.ext_iff] at hw
    simp only [L,M,x,z,o,line,Prod.ext_iff]
    omega
  have ab : contacts A B o y :=
    fun w h h' => (boundsA w h).2.2.1 ((boundsA w h).1.antisymm (boundsB w h').1)
  have ac : contacts A C o x :=
    fun w h h' => (boundsA w h).2.2.2 ((boundsA w h).2.1.antisymm (boundsC w h').1)
  have bc : contacts B C o z :=
    fun w h h' => (boundsB w h).2.2.2 ((boundsB w h).2.1.antisymm (boundsC w h').2.1)
  have bo : o ∈ B := by simp [b,o]
  have by' : y ∈ B := by simp [b,y]
  have bz : z ∈ B := by simp [b,z]
  have co : o ∈ C := by simp [c,o]
  have cx : x ∈ C := by simp [c,x]
  have cz : z ∈ C := by simp [c,z]
  have ca : Cuts (↑(A ∪ B ∪ C)) (fun w => (J w:ℚ)) (↑A) := by
    apply sector_cut 0 0 0
    intro w hw
    simp only [line,zero_mul,add_zero]
    refine ⟨le_max_left _ _,?_⟩
    constructor
    · intro h
      simp only [Finset.mem_union] at hw
      rcases hw with (h'|h')|h'
      · exact h'
      · have h₁ := boundsB w h'
        unfold J at h
        rcases h₁.2.2.1 (by omega) with rfl|rfl
        · exact ao
        · exact ay
      · have h₁ := boundsC w h'
        unfold J at h
        rcases h₁.2.2.1 (by omega) with rfl|rfl
        · exact ao
        · exact ax
    · intro h
      have h' := boundsA w h
      unfold J
      omega
  have cb : Cuts (↑(A ∪ B ∪ C)) (fun w => (J w:ℚ)) (↑B) := by
    apply sector_cut 3 5 (14-5*(d:ℤ))
    intro w hw
    change L w ≤ J w ∧ (L w=J w ↔ w ∈ B)
    unfold J
    refine ⟨by omega,?_⟩
    constructor
    · intro h
      simp only [Finset.mem_union] at hw
      rcases hw with (h'|h')|h'
      · have h₁ := boundsA w h'
        rcases h₁.2.2.1 (by omega) with rfl|rfl
        · exact bo
        · exact by'
      · exact h'
      · have h₁ := boundsC w h'
        rcases h₁.2.2.2 (by omega) with rfl|rfl
        · exact bo
        · exact bz
    · intro h
      have h' := boundsB w h
      omega
  have cc : Cuts (↑(A ∪ B ∪ C)) (fun w => (J w:ℚ)) (↑C) := by
    apply sector_cut 4 8 (24-8*(d:ℤ))
    intro w hw
    change M w ≤ J w ∧ (M w=J w ↔ w ∈ C)
    unfold J
    refine ⟨by omega,?_⟩
    constructor
    · intro h
      simp only [Finset.mem_union] at hw
      rcases hw with (h'|h')|h'
      · have h₁ := boundsA w h'
        rcases h₁.2.2.2 (by omega) with rfl|rfl
        · exact co
        · exact cx
      · have h₁ := boundsB w h'
        rcases h₁.2.2.2 (by omega) with rfl|rfl
        · exact co
        · exact cz
      · exact h'
    · intro h
      have h' := boundsC w h
      omega
  have ra : regular o x y := by norm_num [regular,o,x,y]
  have rb : regular o y z := by norm_num [regular,o,y,z]
  have rc : regular o x z := by norm_num [regular,o,x,z]
  obtain ⟨u,hu,hk⟩ := assemble ha hb hc ab ac bc ra rb rc ho ho' hx hy hz ca cb cc
  exact ⟨u,hu,hk _ (by simp [c]),hk _ cz⟩

end Arnold1983_5.Plane
