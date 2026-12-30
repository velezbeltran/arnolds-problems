module
public import PlaneMesh
public import PlaneWedge
public import PlaneCubic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The initial seven-vertex face for the odd-degree wedge -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Wedge
open MvPolynomial

def start (d : ℕ) : Finset Vertex :=
  {p d,(0,(d:ℤ)-1),q d 0,(0,(d:ℤ)),r d 0,s d 0,r d 1}

private def coeff (d : ℕ) (w : Vertex) : ℝ :=
  if w.1 = 0 then
    if w.2 = (d:ℤ)-2 then 1 / ((d:ℝ)-2)
    else if w.2 = (d:ℤ)-1 then ((22*(d:ℝ)-24)/((d:ℝ)-1) - 120) / (11*(d:ℝ)-24)
    else 316 / (11*(d:ℝ)-24)
  else if w.1 = 1 then
    if w.2 = (d:ℤ)-2 then -120 / (11*(d:ℝ)-24) else 780 / (11*(d:ℝ)-24)
  else if w.1 = 2 then 525 / (11*(d:ℝ)-24)
  else 50 / (11*(d:ℝ)-24)

private theorem size (d : ℕ) : 3 ≤ (start d).card := by
  norm_num [start,p,q,r,s]

private theorem eval_start {d : ℕ} (hd : 5 ≤ d) (t y : ℝ) :
    eval ![t*y,y] (model (start d) (coeff d)) =
      y^(d-2) * (1/((d:ℝ)-2) + y * Cubic.a d t + y^2 * Cubic.b d t) := by
  norm_num [model,start,p,q,r,s,Finset.sum_insert,term,coeff]
  rw [ite_eq_right (show (d:ℤ) ≠ (d:ℤ)-2 by omega),ite_eq_right (show (d:ℤ) ≠ (d:ℤ)-1 by omega),
    show ((d:ℤ)-2).toNat = d-2 by omega,show d-2-1 = d-3 by omega]
  have h (j k : ℕ) (hj : j = d-3+k) : y^j = y^(d-3) * y^k := by rw [hj,pow_add]
  rw [h d 3 (by omega),h (d-1) 2 (by omega),h (d-2) 1 (by omega)]
  unfold Cubic.a Cubic.b
  ring

theorem start_mesh {d : ℕ} (hd : 5 ≤ d) (ho : d % 2 = 1) :
    ∃ c, Mesh (start d) c 2 4 ∧ c (p d) = 1/((d:ℝ)-2) ∧ 0 < c (r d 1) := by
  obtain ⟨x,hi,hx⟩ := seed_witness (by omega : 5 ≤ d) (Nat.odd_iff.mpr ho) (eval_start hd)
  refine ⟨coeff d,Mesh.single (size d) ?_ ?_,by simp [coeff,p],?_⟩
  · let j (i : Fin 2) : Fin 4 := ⟨i.val,by omega⟩
    refine ⟨fun i => x (j i),fun _ _ h => Fin.ext (congrArg (fun i : Fin 4 => i.val) (hi h)),?_⟩
    intro i
    obtain ⟨h₁,h₂,h₃,h₄,h₅⟩ := hx (j i)
    exact ⟨h₁,h₂,h₃,h₄,fun _ => h₅ i.isLt⟩
  · refine ⟨x,hi,?_⟩
    intro i
    obtain ⟨h₁,h₂,h₃,h₄,_⟩ := hx i
    exact ⟨h₁,h₂,h₃,h₄,False.elim⟩
  · have hd' : (5:ℝ) ≤ d := by exact_mod_cast hd
    norm_num [coeff,r]
    linarith

end Arnold1983_5.Plane.Wedge
