module
public import PlaneBridge
public import PlaneOddSaddle
public import PlaneGlue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Joining the bridge and the saddle along their common quadratic

The bridge heights are affine along its bottom three vertices. Adding the
fourth vertex at a sufficiently large height leaves the marked bridge
faces intact and exposes the four-point saddle face.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan3
open OddFan Filter
open Heights (Cuts)

def cap (d : ℕ) : Finset Vertex := insert (R d 0) (Bridge.support d)

private def extra (d : ℕ) : Finset Vertex := {R d 0,Q d 0,Q d 1,Q d 2}
private def lift (d : ℕ) (w : Vertex) : ℚ := if w = R d 0 then 1 else 0

private lemma outside (d : ℕ) : R d 0 ∉ Bridge.support d := by
  simp only [Bridge.support,Finset.mem_insert,Finset.mem_singleton,R,Q,P,Prod.ext_iff]
  omega

private lemma upper (d : ℕ) : Cuts (↑(cap d)) (lift d) (↑(Bridge.support d)) := by
  refine ⟨0,0,0,fun w hw => ?_⟩
  rcases Finset.mem_insert.mp hw with rfl|hm
  · norm_num [lift,outside]
  · have hne : w ≠ R d 0 := fun e => outside d (e ▸ hm)
    simp [lift,hne,hm]

private lemma lower (d : ℕ) : Cuts (↑(cap d)) (lift d) (↑(extra d)) := by
  refine ⟨-1,-1,(d:ℚ)-2,fun w hw => ?_⟩
  simp only [cap,Bridge.support,Finset.mem_coe,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl|rfl
  all_goals norm_num [lift,extra,R,Q,P]
  all_goals ring_nf
  all_goals norm_num

private lemma interpolates {d : ℕ} {H : Vertex → ℚ}
    (h : H (Q d 0) + H (Q d 2) = 2*H (Q d 1)) :
    Cuts (↑(extra d)) H (↑(extra d)) := by
  let v := H (Q d 0) - H (R d 0)
  let u := H (Q d 1) - H (Q d 0) + v
  let a := H (Q d 0) - v*((d:ℚ)-2)
  refine ⟨u,v,a,fun w hw => ?_⟩
  suffices he : a + u*w.1 + v*w.2 = H w from ⟨he.le,iff_of_true he hw⟩
  simp only [extra,Finset.mem_coe,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl
  all_goals
    simp only [a,u,v,Q,R,Int.cast_sub,Int.cast_ofNat,Int.cast_zero,Int.cast_one,
      Int.cast_natCast] at *
    linarith

private lemma append {d : ℕ} {H : Vertex → ℚ} {c : Vertex → ℝ}
    (h : OnSide (cap d) H c False 4 (Bridge.support d))
    (q : Cuts (↑(cap d)) H (↑(extra d)))
    (s : BasePoints (model (extra d) c) False 1) :
    Atlas (cap d) H c False 5 := by
  obtain ⟨f,sf,hf⟩ := h
  obtain ⟨x,_,hx⟩ := s
  have sub : extra d ⊆ cap d := by
    intro w hw
    simp only [cap,extra,Bridge.support,Finset.mem_insert,Finset.mem_singleton] at *
    tauto
  have size : 3 ≤ (extra d).card := by norm_num [extra,Q,R]
  let z : Mark (cap d) H c False :=
    ⟨extra d,x 0,sub,size,q,(hx 0).1,(hx 0).2.1,(hx 0).2.2⟩
  have sep (i : Fin 4) : (f i).vertices ≠ z.vertices := by
    intro he
    have hm : R d 0 ∈ (f i).vertices := by rw [he]; simp [z,extra]
    exact outside d (sf i hm)
  let g : Fin 4 ⊕ Fin 1 → Mark (cap d) H c False := Sum.elim f (fun _ => z)
  have hinj : ∀ i j, (g i).vertices = (g j).vertices → (g i).x = (g j).x → i = j := by
    rintro (i|i) (j|j) hv hx
    · exact congrArg Sum.inl (hf i j hv hx)
    · exact (sep i hv).elim
    · exact (sep j hv.symm).elim
    · exact congrArg Sum.inr (Subsingleton.elim _ _)
  let e : Fin (4+1) ≃ Fin 4 ⊕ Fin 1 := finSumFinEquiv.symm
  exact ⟨g ∘ e,fun i j hv hx => e.injective (hinj _ _ hv hx)⟩

theorem cap_mesh {d : ℕ} (hd : 7 ≤ d) (ho : d%2=1) {a : ℝ} (ha : 0 < a) :
    ∃ c, Mesh (cap d) c 3 5 ∧ c (Q d 0) = 1/((d:ℝ)-2) ∧
      c (Q d 2) = 1/(2*((d:ℝ)-2)) ∧ c (5,(d:ℤ)-5) = a ∧ c (R d 0) = -1 := by
  obtain ⟨g,⟨H,peaks,all,hH⟩,h0,h1,h2,h5⟩ := bridge_mesh hd ho ha
  let c (w : Vertex) := if w = R d 0 then (-1:ℝ) else g w
  have hc (w : Vertex) (hw : w ∈ Bridge.support d) : c w = g w :=
    ite_eq_right (fun e : w = R d 0 => outside d (e ▸ hw))
  have cR : c (R d 0) = -1 := by simp [c]
  have c0 := (hc (Q d 0) (by simp [Bridge.support])).trans h0
  have c1 := (hc (Q d 1) (by simp [Bridge.support])).trans h1
  have c2 := (hc (Q d 2) (by simp [Bridge.support])).trans h2
  have c5 := (hc (5,(d:ℤ)-5) (by simp [Bridge.support])).trans h5
  have hs : Bridge.support d ⊆ cap d := Finset.subset_insert _ _
  have ht : ∃ i j k : ℚ, ∀ w ∈ Bridge.support d, H w = H w + i + j*w.1 + k*w.2 :=
    ⟨0,0,0,by simp⟩
  have step := (peaks.refine hs (upper d) hc ht).and (all.refine hs (upper d) hc ht)
  have side := (lower d).refine (cap d).finite_toSet (Set.Subset.rfl) (interpolates hH)
  obtain ⟨t,⟨⟨f,_,hf⟩,hall⟩,q⟩ := (step.and side).exists
  exact ⟨c,⟨_,⟨f,hf⟩,append hall q (saddle hd ho cR c0 c1 c2)⟩,c0,c2,c5,cR⟩

end Arnold1983_5.Plane.OddFan3
