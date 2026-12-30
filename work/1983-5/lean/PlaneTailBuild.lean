module
public import PlaneTailGeometry
public import PlanePairShift

/-! # Attaching the shifted pairs to the lower triangle

Starting with the top edge of the lower triangle, attach successive
five-point cells in descending order of j. The two common coefficients
are matched exactly. Each cell adds two maxima and four regular points.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Tail
open Wedge
variable {d j : ℕ} {a b : ℝ}

def Lower (d : ℕ) : Prop :=
  ∀ {a b : ℝ}, 0 < a → 0 < b →
    ∃ f, Mesh (OddFan3.S d) f ((d-1)*(d-3)/2-3) ((d-1)*(d-3)-5) ∧
      f (OddFan.E d) = a ∧ f (pShift d) = b ∧ f (0,(d:ℤ)-3) = -1

def Built (d j : ℕ) (a b : ℝ) : Prop :=
  ∃ A f, Mesh A f ((d-1)*(d-3)/2-3 + (d-(2*j+1))) ((d-1)*(d-3)-5 + 2*(d-(2*j+1))) ∧
    pShift d ∈ A ∧ (0,(d:ℤ)-3) ∈ A ∧ r d j ∈ A ∧
    (∀ w ∈ A, Region d j w) ∧ (∀ w ∈ A, Bounds d w) ∧
    f (r d j) = a ∧ f (pShift d) = b ∧ f (0,(d:ℤ)-3) = -1

private lemma start (hj : 3 ≤ j) (he : d = 2*j+1) (hl : Lower d)
    (ha : 0 < a) (hb : 0 < b) : Built d j a b := by
  obtain ⟨f,hf,heq,hp,hx⟩ := hl ha hb
  have hr : r d j = OddFan.E d := by
    simp only [r,OddFan.E,Prod.mk.injEq]
    omega
  have ht : d-(2*j+1) = 0 := by omega
  refine ⟨OddFan3.S d,f,by simpa [ht] using hf,?_,?_,?_,
    fun _ hw => lower_region hj he hw,fun _ hw => lower_bounds hw,by rw [hr,heq],hp,hx⟩
  · rw [OddFan3.mem_S]
    simp only [pShift]
    omega
  · rw [OddFan3.mem_S]
    dsimp
    omega
  · rw [OddFan3.mem_S,hr]
    simp [OddFan.E]


private lemma step (hd : 7 ≤ d) (ho : d%2=1) (hj : 3 ≤ j) (h : 2*j+3 ≤ d)
    (ha : 0 < a) (hb : 0 < b)
    (ih : ∀ x : ℝ, 0 < x → Built d (j+1) x b) : Built d j a b := by
  obtain ⟨c,hc,cp,cr,ct⟩ := pair_mesh_shift hd ho (by omega : 2 ≤ j) h ha hb
  obtain ⟨A,f,hf,hp,hx,ht,reg,bds,ft,fp,fx⟩ := ih _ ct
  have lt : (pShift d).1 < (r d (j+1)).1 := by
    simp only [pShift,r]
    omega
  have hp' : pShift d ∈ pairShift d j := by simp [pairShift]
  have hr' : r d j ∈ pairShift d j := by simp [pairShift]
  have ht' : r d (j+1) ∈ pairShift d j := by simp [pairShift]
  obtain ⟨g,hg,ga,gc⟩ :=
    Mesh.join lt (2*(j:ℤ)-1) (2*(j:ℤ)+1) (4-(2*(j:ℤ)+1)*((d:ℤ)-2))
      hf hc hp ht hp' ht' (fp.trans cp.symm) ft
      (fun w hw => below hj (reg w hw)) (fun _ hw => above hw)
  refine ⟨A ∪ pairShift d j,g,?_,Finset.mem_union_left _ hp,
    Finset.mem_union_left _ hx,Finset.mem_union_right _ hr',?_,?_,
    (gc _ hr').trans cr,(ga _ hp).trans fp,(ga _ hx).trans fx⟩
  · convert hg using 1 <;> omega
  · intro w hw
    rcases Finset.mem_union.mp hw with ha|hc
    · exact relax hj (reg w ha)
    · exact pair_region d hj hc
  · intro w hw
    rcases Finset.mem_union.mp hw with ha|hc
    · exact bds w ha
    · exact pair_bounds hj h hc


theorem build (hd : 7 ≤ d) (ho : d%2=1) (hl : Lower d)
    {j : ℕ} {a : ℝ} (hj : 3 ≤ j) (h : 2*j+1 ≤ d) (ha : 0 < a) (hb : 0 < b) :
    Built d j a b := by
  by_cases he : d = 2*j+1
  · exact start hj he hl ha hb
  · apply step hd ho hj (by omega) ha hb
    intro x hx
    exact build hd ho hl (by omega) (by omega) hx hb
termination_by d-j
decreasing_by omega

end Arnold1983_5.Plane.Tail
