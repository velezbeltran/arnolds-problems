module

public import Parity
public import HemisphereCore

/-!
# Parity of labeled hemispheres

Evaluate a cochain on a hemisphere plus its antipode. The result is one
for an odd labeling and zero for an even one. It is unchanged when the old
and new labels on each simplex use consistent signs per axis.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24.ModTwo
open List

variable {V : Type} {n : ℕ}
def pair (f : Co V) : Chain V →ₗ[Bit] Bit := Finsupp.linearCombination Bit f

@[simp] theorem pair_point (f : Co V) (l : List V) : pair f (Finsupp.single l 1) = f l := by
  simp [pair]

theorem pair_congr (c : Chain V) {f g : Co V} (h : ∀ l ∈ c.support, f l = g l) :
    pair f c = pair g c := by
  simp only [pair,Finsupp.linearCombination_apply,Finsupp.sum]
  exact Finset.sum_congr rfl fun l hl => by rw [h l hl]

theorem pair_zero (c : Chain V) : pair (fun _ => 0) c = 0 := by
  simp [pair,Finsupp.linearCombination_apply]

theorem pair_plus (c : Chain V) (f g : Co V) :
    pair (fun l => f l + g l) c = pair f c + pair g c := by
  simp only [pair,Finsupp.linearCombination_apply,Finsupp.sum,smul_add,Finset.sum_add_distrib]

theorem stokes (c : Chain V) (f : Co V) : pair f (boundary c) = pair (cob f) c := by
  induction c using chain_induction with
  | h0 => simp
  | hadd _ _ ih ik => simp only [map_add, ih, ik]
  | hpt l => simp [faces,cob]

variable [InvolutiveNeg V]

def whole (c : Chain V) := c + antipode c

theorem whole_eval (c : Chain V) (f : Co V) :
    pair f (whole c) = pair (fun l => f l + f (l.map Neg.neg)) c := by
  induction c using chain_induction with
  | h0 => simp [whole]
  | hadd u v ih ik =>
    rw [show whole (u + v) = whole u + whole v by unfold whole; rw [map_add]; ac_rfl,
      map_add, ih, ik, map_add]
  | hpt l => simp [whole]

theorem whole_cycle (c : Chain V) (h : antipode (boundary c) = boundary c) :
    boundary (whole c) = 0 := by
  rw [whole, map_add, boundary_antipode, h, chain_double]

def marked (d : ℕ) : Co (Label n) := fun s => mark s * test d s

def degree (d : ℕ) (c : Chain V) (a : V → Label n) : Bit :=
  pair (fun l => marked d (l.map a)) (whole c)

theorem degree_even (c : Chain V) (a : V → Label n) (d : ℕ)
    (h : ∀ x, a (-x) = a x) : degree d c a = 0 := by
  unfold degree
  rw [whole_eval]
  refine (pair_congr c (g := fun _ => 0) ?_).trans (pair_zero c)
  intro l _
  simp only [map_map, show a ∘ Neg.neg = a from funext h, CharTwo.add_self_eq_zero]

theorem degree_odd (H : ℕ → Chain V) (x : V) (a : V → Label n)
    (h0 : H 0 = Finsupp.single [x] 1)
    (hb : ∀ i, i+1 < n → boundary (H (i+1)) = whole (H i))
    (hg : ∀ i, i < n → ∀ l ∈ (H i).support,
      Good (l.map a) ∧ ∀ y ∈ l, a (-y) = turn (a y))
    (i : ℕ) (hi : i < n) : degree i (H i) a = 1 := by
  have step (j : ℕ) (hj : j < n) :
      degree j (H j) a = pair (fun l => test j (l.map a)) (H j) := by
    rw [degree, whole_eval]
    refine pair_congr _ fun l hl => ?_
    obtain ⟨hgood,hneg⟩ := hg j hj l hl
    have eq : (l.map Neg.neg).map a = (l.map a).map turn := by
      rw [map_map,map_map]
      exact map_congr_left hneg
    rw [eq]
    exact test_mark j hgood
  induction i with
  | zero => rw [step 0 hi, h0,pair_point]; simp [test,cob_cons]
  | succ i ih =>
    rw [step _ hi, ← ih (by omega), degree, ← hb i hi, stokes]
    exact pair_congr _ fun l _ => by rw [test,cob_map]; rfl

theorem degree_same (c : Chain V) (a b : V → Label n) (d : ℕ)
    (hc : boundary (whole c) = 0)
    (hg : ∀ l ∈ (whole c).support, l.length = n ∧ Good (l.map a ++ l.map b)) :
    degree d c a = degree d c b := by
  let f : Co (Label n) := marked d
  have he : pair (fun l => f (l.map a) + f (l.map b)) (whole c) = 0 := by
    have h1 : ∀ l ∈ (whole c).support, prism a b (cob f) l = 0 := by
      intro l hl
      obtain ⟨hlen,hgood⟩ := hg l hl
      rw [← prism_zero a b l]
      exact prism_congr a b l fun s hs hsub =>
        test_vanish (d+1) (hgood.mono hsub) (by omega)
    have h2 : pair (fun l => f (l.map a) + f (l.map b)) (whole c) =
        pair (cob (prism a b f)) (whole c) := by
      refine pair_congr _ fun l hl => ?_
      rw [← prism_boundary, h1 l hl, add_zero]
    rw [h2, ← stokes, hc, map_zero]
  rw [pair_plus] at he
  exact add_right_cancel (he.trans (CharTwo.add_self_eq_zero _).symm)

end Arnold1988_24.ModTwo
