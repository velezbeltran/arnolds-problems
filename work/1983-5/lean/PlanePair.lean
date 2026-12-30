module
public import PlaneStar
public import PlanePairData

/-! # The angular pair gives two new maxima and four regular points -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
namespace Pair
open Wedge MvPolynomial
variable {d j g : ℕ} {a b : ℝ}

private lemma eval_term (t y : ℝ) (w : Vertex) (c : ℝ) :
    eval ![t*y,y] (term w c) =
      c * t^w.1.toNat * y^(w.1.toNat + w.2.toNat) := by
  simp [term,mul_pow,pow_add]
  ring

private lemma upper_model (hj : g < j) (h : 2*j+3 ≤ d) (a b : ℝ) (t y : ℝ) :
    eval ![t*y,y] (model {mid d j g,r d j,s d j,r d (j+1)} (color d j g a b)) =
      y^(d-1) * (t^(j+g+1) + y * (a*t^(2*j+1) * (1 - 2*t + beta (d-1) j g * t^2))) := by
  obtain ⟨_,_,_,_,qr,qs,qe,rs,re,se⟩ := different d hj
  obtain ⟨_,hq,hr,hs,he⟩ := colors d hj a b
  simp [model,qr,qs,qe,rs,re,se,hq,hr,hs,he,eval_term]
  have hq' : (mid d j g).1.toNat + (mid d j g).2.toNat = d-1 := by simp only [mid]; omega
  have hr' : (r d j).1.toNat + (r d j).2.toNat = (d-1)+1 := by simp only [r]; omega
  have hs' : (s d j).1.toNat + (s d j).2.toNat = (d-1)+1 := by simp only [s]; omega
  have he' : (r d (j+1)).1.toNat + (r d (j+1)).2.toNat = (d-1)+1 := by simp only [r]; omega
  rw [hq',hr',hs',he',pow_succ]
  rw [show (mid d j g).1.toNat = j+g+1 by simp only [mid]; omega,
      show (r d j).1.toNat = 2*j+1 by simp only [r]; omega,
      show (s d j).1.toNat = 2*j+2 by simp only [s]; omega,
      show (r d (j+1)).1.toNat = 2*j+3 by simp only [r]; omega]
  ring

private lemma peak (hd : 5 ≤ d) (ho : d%2=1)
    (hj : g < j) (h : 2*j+3 ≤ d) (ha : 0 < a) (hb : 0 < b) :
    BasePoints (tri (color d j g a b) (base d g) (mid d j g) (r d j)) True 1 := by
  have hh : tri (color d j g a b) (base d g) (mid d j g) (r d j) =
      tri (color d j g a b) (mid d j g) (r d j) (base d g) := by unfold tri; ac_rfl
  rw [hh]
  exact tri_witness (sign_left hd ho hj h ha hb)

private lemma saddle (hd : 5 ≤ d) (hj : g < j) (h : 2*j+3 ≤ d) (ha : 0 < a) (hb : 0 < b) :
    BasePoints (tri (color d j g a b) (base d g) (mid d j g) (r d (j+1))) False 1 := by
  have hh : tri (color d j g a b) (base d g) (mid d j g) (r d (j+1)) =
      tri (color d j g a b) (mid d j g) (base d g) (r d (j+1)) := by unfold tri; ac_rfl
  rw [hh]
  exact tri_witness (sign_right hd hj h ha hb)

theorem mesh (hd : 5 ≤ d) (ho : d%2=1)
    (hj : g < j) (h : 2*j+3 ≤ d) (ha : 0 < a) (hb : 0 < b) :
    ∃ c, Mesh (cell d j g) c 2 4 ∧ c (base d g) = b ∧
      c (r d j) = a ∧ 0 < c (r d (j+1)) := by
  obtain ⟨hp,_,hr,_,he⟩ := Pair.colors d hj a b
  have hn : 3 ≤ d-1 := by omega
  have hev : Even (d-1) := ⟨(d-1)/2,by omega⟩
  have hb' := Pair.beta_gt hn hj (by omega)
  refine ⟨Pair.color d j g a b,?_,hp,hr,by rw [he]; positivity⟩
  exact Mesh.star (Pair.five d hj) (Pair.left d hj) (Pair.right d hj) (Pair.upper d hj)
    (Pair.peak hd ho hj h ha hb) (Pair.saddle hd hj h ha hb)
    (Pair.two_points hn hev hj (by omega) ha (Pair.upper_model hj h a b))

end Pair

open Wedge

theorem pair_mesh {d j : ℕ} (hd : 5 ≤ d) (ho : d%2=1)
    (hj : 1 ≤ j) (h : 2*j+3 ≤ d) {a : ℝ} (ha : 0 < a) :
    ∃ c, Mesh (Wedge.pair d j) c 2 4 ∧ c (p d) = 1/((d:ℝ)-2) ∧
      c (r d j) = a ∧ 0 < c (r d (j+1)) := by
  have hd' : (5:ℝ) ≤ d := by exact_mod_cast hd
  have hb : 0 < 1/((d:ℝ)-2) := one_div_pos.mpr (by linarith)
  simpa [Pair.cell,Pair.base,Pair.mid,Wedge.pair,p,q] using
    Pair.mesh (g := 0) hd ho hj h ha hb

end Arnold1983_5.Plane
