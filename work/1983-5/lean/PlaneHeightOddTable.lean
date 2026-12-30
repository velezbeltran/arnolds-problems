module
public import PlaneHeightOddLift
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Local height table on a projected block -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan
open Filter Heights


def k (d : ℕ) (i : ℤ) := 2*i-1-d

structure Start (d : ℕ) (i : ℤ) : Prop where
  mod : d%2=1
  left : (d:ℤ)<2*i
  right : i ≤ (d:ℤ)-2
  odd : i%2=1

theorem Start.key {d : ℕ} {i : ℤ} (h : Start d i) : (k d i+(d:ℤ)-1)%4=0 := by
  obtain ⟨_,_,_,_⟩ := h
  unfold k
  omega

def fan (d : ℕ) (i : ℤ) := top d ∩ block d (k d i)

theorem fan_cover {d : ℕ} {i : ℤ} {p : Vertex} (hp : p ∈ fan d i) :
    p=E d ∨ p=P d i ∨ p=P d (i+1) ∨ ∃ j : ℤ, 0 ≤ j ∧ j ≤ 4 ∧ p=Q d (k d i+j) := by
  obtain ⟨ht,hb⟩ := hp
  rcases hb with h|h
  · exact Or.inl h
  rcases top_cases ht with he|he|he
  · exact Or.inl he
  · rw [J,ite_eq_left he,k] at h
    right
    have hs : p.1=i ∨ p.1=i+1 := by omega
    rcases hs with h'|h'
    · left; simp only [P,Prod.ext_iff]; omega
    · right; left; simp only [P,Prod.ext_iff]; omega
  · rw [J,ite_eq_right (by omega)] at h
    refine Or.inr (Or.inr (Or.inr ⟨p.1-k d i,by omega,by omega,?_⟩))
    simp only [Q,Prod.ext_iff]; omega

theorem fan_E (d : ℕ) (i : ℤ) : E d ∈ fan d i := by
  refine ⟨⟨(mem_S _ _).mpr ?_,?_⟩,Or.inl rfl⟩ <;> simp [E]

theorem J_P (d : ℕ) (i : ℤ) : J d (P d i) = 2*i-d := by
  rw [J,ite_eq_left (by simp only [P]; omega)]
  rfl

theorem fan_P {d : ℕ} {i : ℤ} (h : Start d i) {j : ℤ} (hj : i ≤ j ∧ j ≤ i+1) :
    P d j ∈ fan d i := by
  obtain ⟨_,_,_,_⟩ := h
  refine ⟨⟨(mem_S _ _).mpr ?_,?_⟩,Or.inr ?_⟩
  · simp only [P]; omega
  · simp only [P]; omega
  · rw [J_P,k]; omega

theorem fan_Q {d : ℕ} {i : ℤ} (h : Start d i) {j : ℤ}
    (hj : k d i ≤ j ∧ j ≤ k d i + 4 ∧ j ≤ (d:ℤ)-2) : Q d j ∈ fan d i := by
  obtain ⟨_,_,_,_⟩ := h
  unfold k at hj
  refine ⟨⟨(mem_S _ _).mpr ?_,?_⟩,Or.inr ?_⟩
  · simp only [Q]; omega
  · simp only [Q]; omega
  · rw [J,ite_eq_right (by simp only [Q]; omega),k]
    simp only [Q]; omega

/-- Remove the affine term from the fine heights. -/
def A (d : ℕ) (r : ℤ) : ℚ := ((r:ℚ)^2-(d-2:ℚ)*r+(d-2:ℚ)^2)/2
def C (d : ℕ) (r : ℤ) : ℚ := (2*r+4-(d-2:ℚ))/2
def D (d : ℕ) (r : ℤ) (p : Vertex) : ℚ :=
  fine d p - A d r * u d p - C d r * v d r p

theorem table_E (d : ℕ) (r : ℤ) :
    u d (E d)=0 ∧ v d r (E d)=0 ∧ D d r (E d)=0 := by
  simp [D, fine, u, v, E]

theorem table_P {d : ℕ} {i : ℤ} (h : Start d i) {j : ℤ} (hj : i ≤ j ∧ j ≤ i+1) :
    u d (P d j) = 1 ∧ v d (k d i) (P d j) = 2*(j-i:ℚ)+1 ∧
    D d (k d i) (P d j) = -(if j%2=1 then 6 else 5/2) := by
  have hu : u d (P d j) = 1 := by simp [u,P]
  have hv : v d (k d i) (P d j) = 2*(j-i:ℚ)+1 := by rw [v,hu]; simp [P,k]; ring
  refine ⟨hu,hv,?_⟩
  have hb := (B_line h.key (2*j-d)).2.mpr (by unfold k; omega)
  rw [D,hu,hv,fine,ite_eq_right (by simp only [P]; omega),
    ite_eq_left (by simp only [P]; omega),J_P,← hb]
  simp only [P,A,C,k]
  push_cast
  ring_nf
  rfl

theorem table_Q {d : ℕ} {i : ℤ} (h : Start d i) (j : ℤ) :
    u d (Q d (k d i+j)) = 2 ∧ v d (k d i) (Q d (k d i+j)) = 2*(j:ℚ) ∧
    D d (k d i) (Q d (k d i+j)) = (j:ℚ)^2-4*j := by
  have hu : u d (Q d (k d i+j)) = 2 := by simp [u,Q]
  have hv : v d (k d i) (Q d (k d i+j)) = 2*(j:ℚ) := by rw [v,hu]; simp [Q]; ring
  refine ⟨hu,hv,?_⟩
  have hc : ¬center (Q d (k d i+j)) := by
    have he := h.mod
    simp only [center,Q]
    omega
  rw [D,hu,hv,fine,ite_eq_right (by simp only [Q]; omega),
    ite_eq_right (by simp only [Q]; omega),grid,ite_eq_right hc]
  simp only [Heights.Q,Q,A,C]
  push_cast
  ring

theorem check {d : ℕ} {i : ℤ} {T : Set Vertex} (h : Start d i) (a b c : ℚ)
    (he : c ≤ 0 ∧ (c=0 ↔ E d ∈ T))
    (ha : c+a+b ≤ -6 ∧ (c+a+b= -6 ↔ P d i ∈ T))
    (hb : c+a+b*3 ≤ -(5/2) ∧ (c+a+b*3= -(5/2) ↔ P d (i+1) ∈ T))
    (hq : ∀ j : ℤ, 0 ≤ j → j ≤ 4 →
      c+a*2+b*(2*j:ℚ) ≤ (j:ℚ)^2-4*j ∧
      (c+a*2+b*(2*j:ℚ) = (j:ℚ)^2-4*j ↔ Q d (k d i+j) ∈ T)) :
    Cuts (fan d i) (fine d) T := by
  apply fan_plane (d:=d) (k d i) (A d (k d i)+a) (C d (k d i)+b) c
  intro p hp
  suffices hw : c+a*u d p+b*v d (k d i) p ≤ D d (k d i) p ∧
      (c+a*u d p+b*v d (k d i) p = D d (k d i) p ↔ p ∈ T) by
    rw [← hw.2]
    unfold D at *
    exact ⟨by linarith only [hw.1], by constructor <;> intro h' <;> linarith only [h']⟩
  rcases fan_cover hp with h'|h'|h'|⟨j,h₁,h₂,h'⟩
  · subst p
    obtain ⟨hu,hv,hd⟩ := table_E d (k d i)
    simpa only [hu,hv,hd,mul_zero,add_zero] using he
  · subst p
    obtain ⟨hu,hv,hd⟩ := table_P h (j:=i) (by omega)
    rw [hu,hv,hd,ite_eq_left h.odd]
    simpa only [sub_self,mul_zero,zero_add,mul_one] using ha
  · subst p
    obtain ⟨hu,hv,hd⟩ := table_P h (j:=i+1) (by omega)
    have hi := h.odd
    rw [hu,hv,hd,ite_eq_right (by omega)]
    rw [show 2*((↑(i+1:ℤ):ℚ)-i)+1 = 3 by push_cast; ring,mul_one]
    exact hb
  · subst p
    obtain ⟨hu,hv,hd⟩ := table_Q h j
    rw [hu,hv,hd]
    exact hq j h₁ h₂

theorem fan_expose {d : ℕ} {i : ℤ} {p q r : Vertex} (h : Start d i)
    (hp : p ∈ fan d i) (hq : q ∈ fan d i) (hr : r ∈ fan d i)
    (hne : ((q.1:ℚ)-p.1) * (r.2-p.2:ℚ) - ((q.2:ℚ)-p.2) * (r.1-p.1:ℚ) ≠ 0)
    (hf : Cuts (fan d i) (fine d) (triSet p q r)) : Exposes d p q r := by
  have ht : triSet p q r ⊆ fan d i := by
    intro w hw
    rcases hw with h'|h'|h'
    · exact h'.symm ▸ hp
    · exact h'.symm ▸ hq
    · exact h'.symm ▸ hr
  refine refine_block (U := top d) (fun _ hw => hw.1)
    (ridge_top d) (coarse_top d h.key) ht ?_
  have hs : (fan d i).Finite :=
    (S d).finite_toSet.subset fun _ hw => hw.1.1
  exact Cuts.refine hs hf (Set.Subset.refl _) (interp _ _ _ _ hne)

end Arnold1983_5.Plane.OddFan
