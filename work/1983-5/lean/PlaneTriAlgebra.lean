module
public import PlaneTriData
public import PlaneScale
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A logarithmic Hessian test for a trinomial

For an oriented nonradial triangle, take monomial values proportional
to the three cyclic cross products. The logarithmic first derivatives
vanish and the Hessian determinant has a factored expression.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

namespace Tri

variable {a b d : Vertex} {x y : ℝ}

/-- Laurent monomial evaluation on the real torus. -/
def mon (a : Vertex) (x y : ℝ) : ℝ := x ^ a.1 * y ^ a.2

private theorem term_eval (ha : 0 ≤ a.1) (ha' : 0 ≤ a.2) (c x y : ℝ) :
    eval ![x,y] (term a c) = c * mon a x y := by
  simp [term,mon,← zpow_natCast,Int.toNat_of_nonneg ha,Int.toNat_of_nonneg ha',mul_assoc]

/-- Euler operator in one coordinate. -/
def logD (i : Fin 2) (f : Poly2) : Poly2 := X i * pderiv i f

private theorem log_add (i : Fin 2) (f g : Poly2) :
    logD i (f+g) = logD i f + logD i g := by
  simp [logD,mul_add]

private theorem log_C (i : Fin 2) (u : ℝ) (f : Poly2) :
    logD i (C u * f) = C u * logD i f := by
  simp [logD,Derivation.leibniz]
  ring

private theorem log_x (ha : 0 ≤ a.1) (c : ℝ) :
    logD 0 (term a c) = C (a.1 : ℝ) * term a c := by
  have h : C (a.1 : ℝ) = (a.1.toNat : Poly2) := by
    rw [map_intCast,← Int.cast_natCast,Int.toNat_of_nonneg ha]
  rw [h]
  unfold term
  cases a.1.toNat with
  | zero => simp [logD,Derivation.leibniz,pderiv_X]
  | succ n =>
    simp [logD,Derivation.leibniz,pderiv_X]
    rw [pow_succ]
    ring

private theorem log_y (ha : 0 ≤ a.2) (c : ℝ) :
    logD 1 (term a c) = C (a.2 : ℝ) * term a c := by
  have h : C (a.2 : ℝ) = (a.2.toNat : Poly2) := by
    rw [map_intCast,← Int.cast_natCast,Int.toNat_of_nonneg ha]
  rw [h]
  unfold term
  cases a.2.toNat with
  | zero => simp [logD,Derivation.leibniz,pderiv_X]
  | succ n =>
    simp [logD,Derivation.leibniz,pderiv_X]
    rw [pow_succ]
    ring

private theorem second_x (f : Poly2) (p : Pt) :
    p 0 ^ 2 * hess f p 0 0 = eval p (logD 0 (logD 0 f)) - eval p (logD 0 f) := by
  simp [logD,hess,Derivation.leibniz,pderiv_X]
  ring

private theorem second_y (f : Poly2) (p : Pt) :
    p 1 ^ 2 * hess f p 1 1 = eval p (logD 1 (logD 1 f)) - eval p (logD 1 f) := by
  simp [logD,hess,Derivation.leibniz,pderiv_X]
  ring

private theorem second_xy (f : Poly2) (p : Pt) :
    p 0 * p 1 * hess f p 0 1 = eval p (logD 1 (logD 0 f)) := by
  simp [logD,hess,Derivation.leibniz,pderiv_X]
  ring

private theorem entry_neg {A B C U V W S h j l : ℝ}
    (hA : 0 < A) (hB : B < 0) (hC : C < 0) (hS : 0 < S) (hD : 0 < A+B+C)
    (he : A*U + B*V + C*W = 0)
    (hh : h = S * (A * U^2 + B * V^2 + C * W^2))
    (hd : 0 < h * l - j^2) : h < 0 := by
  have hBC := mul_pos_of_neg_of_neg hB hC
  have ht : B * V^2 + C * W^2 ≤ 0 :=
    add_nonpos (mul_nonpos_of_nonpos_of_nonneg hB.le (sq_nonneg _))
      (mul_nonpos_of_nonpos_of_nonneg hC.le (sq_nonneg _))
  have hf : A*(A*U^2+B*V^2+C*W^2) =
      (A+B+C)*(B*V^2+C*W^2) - B*C*(V-W)^2 := by
    linear_combination (A*U-B*V-C*W) * he
  have hz : A*(A*U^2+B*V^2+C*W^2) ≤ 0 := hf.trans_le (sub_nonpos.mpr
    ((mul_nonpos_of_nonneg_of_nonpos hD.le ht).trans (mul_nonneg hBC.le (sq_nonneg _))))
  have hn : A*U^2+B*V^2+C*W^2 ≤ 0 := nonpos_of_mul_nonpos_right hz hA
  refine lt_of_le_of_ne (hh.trans_le <| mul_nonpos_of_nonneg_of_nonpos hS.le hn) ?_
  intro hzero
  rw [hzero,zero_mul] at hd
  exact (sq_nonneg j).not_gt (sub_pos.mp hd)

private theorem det_identity (A B C S u v w x y z : ℝ)
    (ha : v*z - w*y = A) (hb : w*x - u*z = B) (hc : u*y - v*x = C) :
    (S*(A*u^2+B*v^2+C*w^2)) * (S*(A*x^2+B*y^2+C*z^2)) -
      (S*(A*u*x+B*v*y+C*w*z))^2 = S^2*A*B*C*(A+B+C) := by
  calc
    _ = S^2 * (A*B*(u*y-v*x)^2 + B*C*(v*z-w*y)^2 + C*A*(w*x-u*z)^2) := by ring
    _ = _ := by rw [ha,hb,hc]; ring

variable {c : Vertex → ℝ} {k : ℕ} {peak : Prop} {S : ℝ}

theorem cross_sum_pos (h : TriHyp c a b d k peak) :
    0 < (cross b d : ℝ) + cross d a + cross a b := by
  have ht : 0 < k := by rcases h.2.2.2.2.2 with h|h <;> omega
  have hd : 0 < cross b d + cross d a + cross a b := by
    rw [add_comm _ (cross a b),← add_assoc,h.2.2.2.1]
    exact_mod_cast ht
  exact_mod_cast hd

theorem good_of_monomials (h : TriHyp c a b d k peak) (hx : x ≠ 0) (hy : y ≠ 0)
    (ha : c a * mon a x y = S * (cross b d : ℝ))
    (hb : c b * mon b x y = S * (cross d a : ℝ))
    (hd : c d * mon d x y = S * (cross a b : ℝ))
    (hn : S ≠ 0) (hp : peak → 0 < S) :
    Good (tri c a b d) ![x,y] peak := by
  have hD := cross_sum_pos h
  obtain ⟨⟨a₀,a₁,b₀,b₁,d₀,d₁⟩,_,⟨hA,hB,hC⟩,_,hs,_⟩ := h
  let A : ℝ := cross b d
  let B : ℝ := cross d a
  let T : ℝ := cross a b
  let H : ℝ := S * (A * a.1^2 + B * b.1^2 + T * d.1^2)
  let J : ℝ := S * (A * a.1 * a.2 + B * b.1 * b.2 + T * d.1 * d.2)
  let L : ℝ := S * (A * a.2^2 + B * b.2^2 + T * d.2^2)
  have h₀ : A * a.1 + B * b.1 + T * d.1 = 0 := by
    simp only [A,B,T,cross,Int.cast_sub,Int.cast_mul]
    ring
  have h₁ : A * a.2 + B * b.2 + T * d.2 = 0 := by
    simp only [A,B,T,cross,Int.cast_sub,Int.cast_mul]
    ring
  have ea := (term_eval a₀ a₁ (c a) x y).trans ha
  have eb := (term_eval b₀ b₁ (c b) x y).trans hb
  have ed := (term_eval d₀ d₁ (c d) x y).trans hd
  have gx : eval ![x,y] (logD 0 (tri c a b d)) = 0 := by
    rw [tri,log_add,log_add,log_x a₀,log_x b₀,log_x d₀]
    simp only [map_add,map_mul,eval_C,ea,eb,ed]
    dsimp [A,B,T] at h₀
    linear_combination S * h₀
  have gy : eval ![x,y] (logD 1 (tri c a b d)) = 0 := by
    rw [tri,log_add,log_add,log_y a₁,log_y b₁,log_y d₁]
    simp only [map_add,map_mul,eval_C,ea,eb,ed]
    dsimp [A,B,T] at h₁
    linear_combination S * h₁
  have hdet : H*L - J^2 = S^2*A*B*T*(A+B+T) := by
    exact det_identity A B T S a.1 b.1 d.1 a.2 b.2 d.2
      (by simp [A,cross]; ring) (by simp [B,cross]; ring) (by simp [T,cross]; ring)
  refine good_of_log (x := ![x,y]) hx hy ?_ ?_ (a := H) (b := J) (c := L) ?_ ?_ ?_ ?_ ?_
  · simpa only [logD,map_mul,eval_X] using gx
  · simpa only [logD,map_mul,eval_X] using gy
  · rw [second_x,gx,sub_zero]
    simp only [tri,log_add,log_C,log_x a₀,log_x b₀,log_x d₀,
      map_add,map_mul,eval_C,ea,eb,ed,H,A,B,T]
    ring
  · rw [second_xy]
    simp only [tri,log_add,log_C,log_x a₀,log_x b₀,log_x d₀,log_y a₁,log_y b₁,log_y d₁,
      map_add,map_mul,eval_C,ea,eb,ed,J,A,B,T]
    ring
  · rw [second_y,gy,sub_zero]
    simp only [tri,log_add,log_C,log_y a₁,log_y b₁,log_y d₁,
      map_add,map_mul,eval_C,ea,eb,ed,L,A,B,T]
    ring
  · rw [hdet]
    have ha' : A ≠ 0 := Int.cast_ne_zero.mpr hA
    have hb' : B ≠ 0 := Int.cast_ne_zero.mpr hB
    have hc' : T ≠ 0 := Int.cast_ne_zero.mpr hC
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 hn) ha') hb') hc')
      hD.ne'
  · intro hpeak
    obtain ⟨ha',hb',hc'⟩ := hs hpeak
    have hAA : 0 < A := Int.cast_pos.mpr ha'
    have hBB : B < 0 := Int.cast_lt_zero.mpr hb'
    have hCC : T < 0 := Int.cast_lt_zero.mpr hc'
    have he : 0 < H*L - J^2 := by
      rw [hdet, mul_assoc (S^2*A) B T]
      exact mul_pos (mul_pos (mul_pos (sq_pos_of_ne_zero hn) hAA) (mul_pos_of_neg_of_neg hBB hCC)) hD
    exact ⟨entry_neg hAA hBB hCC (hp hpeak) hD h₀ rfl he,he⟩

end Tri
end Arnold1983_5.Plane
