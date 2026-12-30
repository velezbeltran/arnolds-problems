module
public import PlaneTailBuild
public import PlaneOddThreeSeeds

/-! # The shifted tail in degrees congruent to three modulo four -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Wedge

private lemma Tail.lower {d : ℕ} (hd : 7 ≤ d) (he : d%4=3) : Tail.Lower d := by
  intro a b ha hb
  obtain ⟨H,hp,hk⟩ := OddFan3.seeds hd he hb ha
  have hn : OddFan.E d ≠ OddFan.Q d 2 := by
    simp only [OddFan.E,OddFan.Q,ne_eq,Prod.mk.injEq]
    omega
  have hq : pShift d = OddFan.Q d 2 := by
    norm_num [OddFan.Q,pShift]
    omega
  refine ⟨OddFan3.color d b a,Mesh.of_seeds hp hk,?_,?_,?_⟩
  · simp [OddFan3.color,OddFan.palette,hn]
  · simp [OddFan3.color,OddFan.palette,hq]
  · have hs : EvenV (0,(d:ℤ)-3) ∧ Tiles.boundary d (0,(d:ℤ)-3) := by
      norm_num [EvenV,Tiles.boundary]
      omega
    have hx : ((0,(d:ℤ)-3) : Vertex) ≠ OddFan.E d := by
      simp only [OddFan.E,ne_eq,Prod.mk.injEq]
      omega
    simp [OddFan3.color,OddFan.palette,hx,OddFan.Q,Tiles.color,hs]

theorem tail_mesh {d : ℕ} (hd : 7 ≤ d) (he : d%4=3) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∃ A f, Mesh A f ((d-1)*(d-3)/2-3 + (d-7)) ((d-1)*(d-3)-5 + 2*(d-7)) ∧
      (2,(d:ℤ)-4) ∈ A ∧ (0,(d:ℤ)-3) ∈ A ∧ (7,(d:ℤ)-7) ∈ A ∧
      (∀ w ∈ A, let X := w.1-2; let Y := w.1+w.2-((d:ℤ)-2);
        2*Y ≤ X ∧ 5*Y ≤ 2*X ∧
        (2*Y = X → X = 0 ∨ X = -2) ∧ (5*Y = 2*X → X = 0 ∨ X = 5)) ∧
      (∀ w ∈ A, 0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ (d:ℤ)) ∧
      f (7,(d:ℤ)-7) = a ∧ f (2,(d:ℤ)-4) = b ∧ f (0,(d:ℤ)-3) = -1 := by
  have h := Tail.build (j := 3) hd (by omega) (Tail.lower hd he) le_rfl hd ha hb
  have hr : r d 3 = (7,(d:ℤ)-7) := by
    simp only [r,Prod.mk.injEq]
    omega
  unfold Tail.Built at h
  rw [hr] at h
  exact h

end Arnold1983_5.Plane
