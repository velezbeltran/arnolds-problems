module
public import PlaneBridgeAngular
public import PlaneOddBase
public import PlaneTri
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A bridge with three marked maxima and four regular critical points -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
namespace Bridge
open OddFan MvPolynomial

variable {d : ℕ} {a : ℝ}

def support (d : ℕ) : Finset Vertex :=
  {Q d 0, Q d 1, Q d 2, (5,(d:ℤ)-5), P d 3}

private def tip (d : ℕ) : Vertex := (5,(d:ℤ)-5)

private def base (d : ℕ) : Finset Vertex := {Q d 0, Q d 1, Q d 2, P d 3}

private def H (w : Vertex) : ℚ := if w.1 = 5 then 1 else 0

private def c (d : ℕ) (a : ℝ) (w : Vertex) : ℝ :=
  if w.1 = 0 then 1/((d:ℝ)-2)
  else if w.1 = 1 then 3/(2*((d:ℝ)-2))
  else if w.1 = 2 then 1/(2*((d:ℝ)-2))
  else if w.1 = 3 then 1 else a

private theorem left (d : ℕ) : Exposed (support d) H (P d 3) (tip d) (Q d 0) := by
  refine ⟨by simp [support],by simp [support,tip],by simp [support],
    2,3,-3*((d:ℚ)-2),?_⟩
  intro w hw
  simp only [support,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl
  all_goals norm_num [H,tip,Q,P]
  all_goals ring_nf
  all_goals norm_num

private theorem right (d : ℕ) : Exposed (support d) H (P d 3) (Q d 2) (tip d) := by
  refine ⟨by simp [support],by simp [support],by simp [support,tip],
    0,-1,(d:ℚ)-4,?_⟩
  intro w hw
  simp only [support,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl
  all_goals norm_num [H,tip,Q,P]
  all_goals ring_nf
  all_goals norm_num

private theorem bottom (d : ℕ) : Heights.Cuts (↑(support d)) H (↑(base d)) := by
  refine ⟨0,0,0,?_⟩
  intro w hw
  simp only [support,Finset.mem_coe,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl <;> norm_num [H,Q,P,base]

private theorem left_sign (hd : 7 ≤ d) (ho : d % 2 = 1) (ha : 0 < a) :
    TriHyp (c d a) (P d 3) (tip d) (Q d 0) 1 True := by
  have h : 0 < (d:ℝ)-2 := by
    have h' : (7:ℝ) ≤ d := by exact_mod_cast hd
    linarith
  have hs : 0 < cross (tip d) (Q d 0) ∧ cross (Q d 0) (P d 3) < 0 ∧
      cross (P d 3) (tip d) < 0 := by
    simp only [cross,P,Q,tip]
    ring_nf
    omega
  refine ⟨?_,?_,⟨hs.1.ne',hs.2.1.ne,hs.2.2.ne⟩,?_,fun _ => hs,
    Or.inl ⟨rfl,fun _ => Or.inr (Or.inr (Or.inr ⟨?_,?_⟩))⟩⟩
  · simp only [P,Q,tip]; omega
  · norm_num [c,P,Q,tip,ha.ne',h.ne']
  · simp only [cross,P,Q,tip,Nat.cast_one]; ring
  · simp only [EvenV,P,Q,tip,Prod.fst_add,Prod.snd_add]; omega
  · norm_num [c,P,Q,tip]
    positivity

private theorem right_sign (hd : 7 ≤ d) (ha : 0 < a) :
    TriHyp (c d a) (P d 3) (Q d 2) (tip d) 1 False := by
  have h : 0 < (d:ℝ)-2 := by
    have h' : (7:ℝ) ≤ d := by exact_mod_cast hd
    linarith
  refine ⟨?_,?_,?_,?_,False.elim,Or.inl ⟨rfl,False.elim⟩⟩
  · simp only [P,Q,tip]; omega
  · norm_num [c,P,Q,tip,ha.ne',h.ne']
  · simp only [cross,P,Q,tip]; ring_nf; omega
  · simp only [cross,P,Q,tip,Nat.cast_one]; ring

private theorem bottom_points (hd : 7 ≤ d) (ho : d % 2 = 1) (a : ℝ) :
    BasePoints (model (base d) (c d a)) True 2 := by
  apply two_peaks (n := d-2) (by omega) (Nat.odd_iff.mpr (by omega))
  intro t y
  norm_num [model,base,Q,P,Finset.sum_insert,c,term]
  rw [show ((d:ℤ)-2).toNat = d-2 by omega,show ((d:ℤ)-2-2).toNat = d-4 by omega,
    show ((d:ℤ)-1-3).toNat = d-4 by omega,Nat.cast_sub (by omega)]
  have h (j k : ℕ) (hj : j = d-4+k) : y^j = y^(d-4) * y^k := by rw [hj,pow_add]
  rw [h (d-2) 2 (by omega),h (d-2-1) 1 (by omega),Nat.cast_ofNat]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

private def forget {S : Finset Vertex} {g : Vertex → ℝ} (p : Mark S H g True) :
    Mark S H g False :=
  ⟨p.vertices,p.x,p.sub,p.size,p.face,p.nx,p.ny,⟨p.good.1,p.good.2.1,False.elim⟩⟩

private theorem join {S : Finset Vertex} {g : Vertex → ℝ}
    (p q r : Mark S H g True) (s : Mark S H g False)
    (pq : p.vertices ≠ q.vertices) (ps : p.vertices ≠ s.vertices)
    (qs : q.vertices ≠ s.vertices) (qr : q.vertices = r.vertices) (hne : q.x ≠ r.x) :
    Atlas S H g True 3 ∧ Atlas S H g False 4 := by
  have pr : p.vertices ≠ r.vertices := qr ▸ pq
  have rs : r.vertices ≠ s.vertices := qr ▸ qs
  refine ⟨⟨![p,q,r],?_⟩,⟨![forget p,forget q,forget r,s],?_⟩⟩
  · intro i j hv hx
    fin_cases i <;> fin_cases j <;> simp at hv hx <;> grind
  · intro i j hv hx
    fin_cases i <;> fin_cases j <;> simp [forget] at hv hx <;> grind

private theorem atlas (hd : 7 ≤ d) (ho : d%2=1) (ha : 0 < a) :
    Atlas (support d) H (c d a) True 3 ∧ Atlas (support d) H (c d a) False 4 := by
  obtain ⟨p,_,hp⟩ := tri_witness (left_sign hd ho ha)
  obtain ⟨s,_,hs⟩ := tri_witness (right_sign hd ha)
  obtain ⟨x,hi,hx⟩ := bottom_points hd ho a
  let L : Seed (support d) H (c d a) True :=
    ⟨P d 3,tip d,Q d 0,p 0,by norm_num [P,tip],by norm_num [P,Q],by norm_num [tip,Q],
      left d,(hp 0).1,(hp 0).2.1,(hp 0).2.2⟩
  let R : Seed (support d) H (c d a) False :=
    ⟨P d 3,Q d 2,tip d,s 0,by norm_num [P,Q],by norm_num [P,tip],by norm_num [Q,tip],
      right d,(hs 0).1,(hs 0).2.1,(hs 0).2.2⟩
  have sub : base d ⊆ support d := by
    intro w hw
    simp only [base,support,Finset.mem_insert,Finset.mem_singleton] at hw ⊢
    tauto
  have size : 3 ≤ (base d).card := by norm_num [base,Q,P]
  let m (i : Fin 2) : Mark (support d) H (c d a) True :=
    ⟨base d,x i,sub,size,bottom d,(hx i).1,(hx i).2.1,(hx i).2.2⟩
  refine join L.mark (m 0) (m 1) R.mark ?_ ?_ ?_ rfl (hi.ne (by decide))
  · intro h
    have mem : tip d ∈ base d :=
      show tip d ∈ (m 0).vertices from h ▸ (show tip d ∈ L.mark.vertices by
        simp [L,Seed.mark,Seed.vertices])
    norm_num [base,tip,Q,P] at mem
  · intro h
    have mem : Q d 0 ∈ R.mark.vertices :=
      h ▸ (show Q d 0 ∈ L.mark.vertices by simp [L,Seed.mark,Seed.vertices])
    norm_num [R,Seed.mark,Seed.vertices,tip,Q,P] at mem
  · intro h
    have mem : tip d ∈ base d :=
      show tip d ∈ (m 0).vertices from h.symm ▸ (show tip d ∈ R.mark.vertices by
        simp [R,Seed.mark,Seed.vertices])
    norm_num [base,tip,Q,P] at mem

end Bridge

theorem bridge_mesh {d : ℕ} (hd : 7 ≤ d) (ho : d%2=1) {a : ℝ} (ha : 0 < a) :
    ∃ c, (∃ H, Atlas (Bridge.support d) H c True 3 ∧ Atlas (Bridge.support d) H c False 4 ∧
      H (OddFan.Q d 0) + H (OddFan.Q d 2) = 2 * H (OddFan.Q d 1)) ∧
      c (OddFan.Q d 0) = 1/((d:ℝ)-2) ∧ c (OddFan.Q d 1) = 3/(2*((d:ℝ)-2)) ∧
      c (OddFan.Q d 2) = 1/(2*((d:ℝ)-2)) ∧ c (5,(d:ℤ)-5) = a := by
  obtain ⟨h₁,h₂⟩ := Bridge.atlas hd ho ha
  exact ⟨Bridge.c d a,⟨Bridge.H,h₁,h₂,by norm_num [Bridge.H,OddFan.Q]⟩,
    by norm_num [Bridge.c,OddFan.Q]⟩

end Arnold1983_5.Plane
