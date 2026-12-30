module

public import HemisphereCore
public import Mathlib.Analysis.Normed.Module.Basic

/-! Barycentric subdivision on ordered simplices with coefficients modulo two. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
namespace Hemispheres

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

def center (l : List V) : V := (l.length : ℝ)⁻¹ • l.sum

/-- Cone the subdivided boundary to the barycenter. Starting at the
empty simplex makes the same recursion cover vertices. -/
def pieces (l : List V) : Chain V :=
  if l = [] then Finsupp.single [] 1 else
    prepend (center l) (∑ i : Fin l.length, pieces (l.eraseIdx i.val))
termination_by l.length
decreasing_by rw [List.length_eraseIdx, ite_eq_left i.isLt]
              exact Nat.sub_lt (Nat.zero_lt_of_lt i.isLt) Nat.one_pos

def refineChain : Chain V →ₗ[ZMod 2] Chain V :=
  Finsupp.linearCombination _ pieces

@[simp] theorem refine_point (l : List V) :
    refineChain (Finsupp.single l 1) = pieces l := by
  simp [refineChain, Finsupp.linearCombination_single]

@[simp] theorem pieces_nil : pieces ([] : List V) = Finsupp.single [] 1 := by
  rw [pieces, ite_eq_left rfl]

theorem pieces_eq {l : List V} (hl : l ≠ []) :
    pieces l = prepend (center l) (refineChain (faces l)) := by
  rw [pieces, ite_eq_right hl]
  simp only [faces, map_sum, refine_point, Fin.sum_univ_eq_sum_range
    (fun i => pieces (l.eraseIdx i))]

@[simp] theorem pieces_one (x : V) :
    pieces [x] = Finsupp.single [x] 1 := by
  rw [pieces_eq (by simp), faces_cons, faces_nil]
  simp [center]

theorem pieces_boundary (l : List V) :
    boundary (pieces l) = refineChain (faces l) := by
  by_cases h : l = []
  · simp [h, faces_nil]
  rw [pieces_eq h, boundary_prepend]
  have hfaces : boundary (refineChain (faces l)) = refineChain (boundary (faces l)) := by
    rw [faces]
    simp only [map_sum, refine_point, boundary_point]
    refine Finset.sum_congr rfl ?_
    intro i hi
    exact pieces_boundary (l.eraseIdx i)
  rw [hfaces, faces_faces]
  simp
termination_by l.length
decreasing_by
  have hlt := Finset.mem_range.mp hi
  rw [List.length_eraseIdx, ite_eq_left hlt]; omega

theorem refine_boundary (c : Chain V) :
    boundary (refineChain c) = refineChain (boundary c) := by
  induction c using chain_induction with
  | h0 => simp
  | hadd c d hc hd => simp [hc,hd]
  | hpt l => simp [pieces_boundary]

theorem pieces_neg (l : List V) :
    pieces (l.map Neg.neg) = antipode (pieces l) := by
  by_cases h : l = []
  · simp [h]
  have hm : l.map Neg.neg ≠ [] := by simpa using h
  have hcenter : center (l.map Neg.neg) = -center l := by
    simp only [center,List.length_map,← List.sum_neg,smul_neg]
  rw [pieces_eq hm, pieces_eq h, antipode_prepend, hcenter]
  congr 1
  simp only [faces, map_sum, refine_point, List.length_map, List.eraseIdx_map]
  refine Finset.sum_congr rfl ?_
  intro i hi
  exact pieces_neg (l.eraseIdx i)
termination_by l.length
decreasing_by
  have hlt := Finset.mem_range.mp hi
  rw [List.length_eraseIdx, ite_eq_left hlt]; omega

theorem refine_antipode (c : Chain V) :
    antipode (refineChain c) = refineChain (antipode c) := by
  induction c using chain_induction with
  | h0 => simp
  | hadd c d hc hd => simp [hc,hd]
  | hpt l => simp [pieces_neg]

section Support

variable {W : Type}

theorem lc_support {f : List W → Chain W} {c : Chain W} {a : List W}
    (ha : a ∈ (Finsupp.linearCombination (ZMod 2) f c).support) :
    ∃ b ∈ c.support, a ∈ (f b).support := by
  classical
  rw [Finsupp.linearCombination_apply] at ha
  obtain ⟨b,hb,ha⟩ := Finset.mem_biUnion.mp (Finsupp.support_sum ha)
  exact ⟨b,hb,Finsupp.support_smul ha⟩

theorem mem_pt {l z : List W} (hz : z ∈ (Finsupp.single l (1 : ZMod 2)).support) :
    z = l := by
  classical
  exact Finset.mem_singleton.mp (Finsupp.support_single_subset hz)

theorem prepend_support {x : W} {c : Chain W} {l : List W}
    (hl : l ∈ (prepend x c).support) :
    ∃ b ∈ c.support, l = x :: b := by
  unfold prepend at hl
  obtain ⟨b,hb,h⟩ := lc_support hl
  exact ⟨b,hb,mem_pt h⟩

theorem antipode_support [Neg W] {c : Chain W} {l : List W}
    (hl : l ∈ (antipode c).support) :
    ∃ b ∈ c.support, l = b.map Neg.neg := by
  unfold antipode at hl
  obtain ⟨b,hb,h⟩ := lc_support hl
  exact ⟨b,hb,mem_pt h⟩

theorem face_support {l b : List W} (hb : b ∈ (faces l).support) :
    ∃ i, i < l.length ∧ b = l.eraseIdx i := by
  rw [Finsupp.mem_support_iff, faces, sum_apply] at hb
  obtain ⟨i,hi,h⟩ := Finset.exists_ne_zero_of_sum_ne_zero hb
  exact ⟨i, Finset.mem_range.mp hi, mem_pt (Finsupp.mem_support_iff.mpr h)⟩

end Support

/-- Each simplex of the subdivision is coned from a simplex of a
subdivided proper face. Only this direction is needed for the mesh bound. -/
theorem pieces_support {l z : List V} (hl : l ≠ []) (hz : z ∈ (pieces l).support) :
    ∃ i, i < l.length ∧ ∃ b ∈ (pieces (l.eraseIdx i)).support, z = center l :: b := by
  rw [pieces_eq hl] at hz
  obtain ⟨b,hb,he⟩ := prepend_support hz
  unfold refineChain at hb
  obtain ⟨s,hs,h⟩ := lc_support hb
  obtain ⟨i,hi,rfl⟩ := face_support hs
  exact ⟨i,hi,b,h,he⟩

end Hemispheres
end Arnold1988_24
