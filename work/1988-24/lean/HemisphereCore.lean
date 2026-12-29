module

public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Data.ZMod.Basic

/-! Augmented simplicial chains modulo two on lists of vertices.
The empty list is the face of a point. We allow repeated vertices. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24

abbrev Chain (V : Type) := List V →₀ ZMod 2

variable {V : Type}

def faces (l : List V) : Chain V :=
  ∑ i ∈ Finset.range l.length, Finsupp.single (l.eraseIdx i) 1

def boundary : Chain V →ₗ[ZMod 2] Chain V :=
  Finsupp.linearCombination _ faces

def antipode [Neg V] : Chain V →ₗ[ZMod 2] Chain V :=
  Finsupp.linearCombination _ (fun l => Finsupp.single (l.map Neg.neg) 1)

def prepend (x : V) : Chain V →ₗ[ZMod 2] Chain V :=
  Finsupp.linearCombination _ (fun l => Finsupp.single (x :: l) 1)

@[simp] theorem boundary_point (l : List V) :
    boundary (Finsupp.single l 1) = faces l := by
  simp [boundary, Finsupp.linearCombination_single]

@[simp] theorem antipode_point [Neg V] (l : List V) :
    antipode (Finsupp.single l 1) = Finsupp.single (l.map Neg.neg) 1 := by
  simp [antipode, Finsupp.linearCombination_single]

@[simp] theorem prepend_point (x : V) (l : List V) :
    prepend x (Finsupp.single l 1) = Finsupp.single (x :: l) 1 := by
  simp [prepend, Finsupp.linearCombination_single]

theorem faces_cons (x : V) (l : List V) :
    faces (x :: l) = Finsupp.single l 1 + prepend x (faces l) := by
  simp [faces, Finset.sum_range_succ', map_sum, add_comm]

theorem faces_nil : faces ([] : List V) = 0 := by simp [faces]

theorem chain_induction {P : Chain V → Prop} (c : Chain V) (h0 : P 0)
    (hadd : ∀ c d, P c → P d → P (c + d))
    (hpt : ∀ l, P (Finsupp.single l 1)) : P c := by
  refine Finsupp.induction_linear c h0 hadd ?_
  intro l a
  fin_cases a
  · change P (Finsupp.single l 0)
    rw [Finsupp.single_zero]
    exact h0
  · exact hpt l

theorem boundary_prepend (x : V) (c : Chain V) :
    boundary (prepend x c) = c + prepend x (boundary c) := by
  induction c using chain_induction with
  | h0 => simp
  | hadd c d hc hd => simp only [map_add, hc, hd]; ac_rfl
  | hpt l => simp [faces_cons]

theorem chain_double (c : Chain V) : c + c = 0 := by
  ext l
  simp only [add_apply, zero_apply]
  exact (show ∀ a : ZMod 2, a + a = 0 by decide) _

theorem faces_faces (l : List V) : boundary (faces l) = 0 := by
  induction l with
  | nil => simp [faces_nil]
  | cons x l ih => simp [faces_cons, boundary_prepend, ih, chain_double]

theorem antipode_prepend [Neg V] (x : V) (c : Chain V) :
    antipode (prepend x c) = prepend (-x) (antipode c) := by
  induction c using chain_induction with
  | h0 => simp
  | hadd c d hc hd => simp [hc, hd]
  | hpt l => simp

theorem faces_neg [Neg V] (l : List V) :
    faces (l.map Neg.neg) = antipode (faces l) := by
  induction l with
  | nil => simp [faces_nil]
  | cons x l ih => simp [faces_cons, ih, antipode_prepend]

theorem boundary_antipode [Neg V] (c : Chain V) :
    boundary (antipode c) = antipode (boundary c) := by
  induction c using chain_induction with
  | h0 => simp
  | hadd c d hc hd => simp [hc, hd]
  | hpt l => simp [faces_neg]

@[simp] theorem antipode_twice [InvolutiveNeg V] (c : Chain V) :
    antipode (antipode c) = c := by
  induction c using chain_induction with
  | h0 => simp
  | hadd c d hc hd => simp [hc, hd]
  | hpt l => simp

end Arnold1988_24
