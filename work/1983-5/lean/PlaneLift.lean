module
public import PlaneSeparate

/-! # From finite local models to an extremizing polynomial -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Topology MvPolynomial

variable {S : Finset Vertex} {H : Vertex → ℚ} {c : Vertex → ℝ} {d : ℕ}

theorem patch_degree (t : ℝ)
    (hs : ∀ w ∈ S, 0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ (d:ℤ)) :
    (patch S H c t).totalDegree ≤ d := by
  apply (totalDegree_finsetSum _ _).trans
  apply Finset.sup_le
  intro w hw
  obtain ⟨h₁,h₂,h₃⟩ := hs w hw
  refine (totalDegree_mul _ _).trans ?_
  rw [totalDegree_C,zero_add,term]
  apply (totalDegree_mul _ _).trans
  apply (Nat.add_le_add (totalDegree_mul _ _) (totalDegree_pow _ _)).trans
  rw [totalDegree_C, zero_add]
  refine (Nat.add_le_add_right (totalDegree_pow _ _) _).trans ?_
  simp only [totalDegree_X,Nat.mul_one]
  omega

theorem target_lt {r : ℕ} (hd : 4 ≤ d) (hr : r < d) : target r < target d := by
  have h : (r-1)^2 ≤ (d-2)^2 := Nat.pow_le_pow_left (by omega) 2
  have h2 : (d-1)^2 = (d-2)^2 + 2*(d-2)+1 := by
    rw [show d-1 = d-2+1 by omega]
    ring
  unfold target
  split_ifs <;> omega

theorem patch_witness (hd : 4 ≤ d)
    (hs : ∀ w ∈ S, 0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ (d:ℤ))
    (hm : Atlas S H c True (target d)) (hr : Atlas S H c False ((d-1)^2)) :
    witnessTarget 2 d (target d) true := by
  have hs' : ∀ w ∈ S, 0 ≤ w.1 ∧ 0 ≤ w.2 := fun w hw => ⟨(hs w hw).1,(hs w hw).2.1⟩
  obtain ⟨t,⟨x,hx,hp⟩,y,hy,hq⟩ := ((hm.lift hs').and (hr.lift hs')).exists
  have hmax (i) := maximum_iff.mp ⟨(hp i).2.2 trivial,(hp i).2.1⟩
  refine ⟨patch S H c t,?_,⟨x,hx,hmax⟩,fun _ => ⟨y,hy,fun i => ⟨(hq i).1,(hq i).2.1⟩⟩⟩
  refine le_antisymm (patch_degree _ hs) (le_of_not_gt ?_)
  intro hlt
  have h := strict_bound (f := patch S H c t) rfl hx
    (fun i => strict_of_pos (hmax i).1 (hmax i).2)
  exact (target_lt hd hlt).not_ge h

theorem Mesh.witness (hd : 4 ≤ d)
    (hs : ∀ w ∈ S, 0 ≤ w.1 ∧ 0 ≤ w.2 ∧ w.1+w.2 ≤ (d:ℤ))
    (h : Mesh S c (target d) ((d-1)^2)) : witnessTarget 2 d (target d) true := by
  obtain ⟨_,hm,hr⟩ := h
  exact patch_witness hd hs hm hr

end Arnold1983_5.Plane
