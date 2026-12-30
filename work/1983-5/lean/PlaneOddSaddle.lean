module
public import PlaneAngular
public import PlaneMesh
public import PlaneOddThreeBase
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The critical point on the lower side of the shared quadratic

In the chart x = t y the quadratic has its stationary point at t = −3/2.
The derivative of the angular equation is nonzero there.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan3
open OddFan Polynomial

private def quadratic (d : ℕ) : Polynomial ℝ :=
  (X+1)*(X+C 2)*C (2*((d:ℝ)-2))⁻¹

private lemma evaluate {d : ℕ} (hd : 7 ≤ d) {c : Vertex → ℝ}
    (hR : c (R d 0) = -1) (h0 : c (Q d 0) = 1/((d:ℝ)-2))
    (h1 : c (Q d 1) = 3/(2*((d:ℝ)-2))) (h2 : c (Q d 2) = 1/(2*((d:ℝ)-2)))
    (t y : ℝ) :
    MvPolynomial.eval ![t*y,y] (model {R d 0,Q d 0,Q d 1,Q d 2} c) =
      y^(d-3) * ((-1 : Polynomial ℝ).eval t + y*(quadratic d).eval t) := by
  have hr : R d 0 ≠ Q d 0 := by simp only [Ne,R,Q,Prod.ext_iff]; omega
  have hr1 : R d 0 ≠ Q d 1 := by norm_num [R,Q]
  have hr2 : R d 0 ≠ Q d 2 := by norm_num [R,Q]
  have h01 : Q d 0 ≠ Q d 1 := by norm_num [Q]
  have h02 : Q d 0 ≠ Q d 2 := by norm_num [Q]
  have h12 : Q d 1 ≠ Q d 2 := by norm_num [Q]
  simp [model,hr,hr1,hr2,h01,h02,h12,hR,h0,h1,h2]
  norm_num [term,quadratic,R,Q]
  have h (j k : ℕ) (hj : j = d-4+k) : y^j = y^(d-4) * y^k := by rw [hj,pow_add]
  rw [h ((d:ℤ)-2).toNat 2 (by omega),h ((d:ℤ)-3).toNat 1 (by omega),
    show ((d:ℤ)-2-2).toNat = d-4 by omega,h (d-3) 1 (by omega),h (((d:ℤ)-2).toNat-1) 1 (by omega)]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem saddle {d : ℕ} (hd : 7 ≤ d) (ho : d%2 = 1) {c : Vertex → ℝ}
    (hR : c (R d 0) = -1) (h0 : c (Q d 0) = 1/((d:ℝ)-2))
    (h1 : c (Q d 1) = 3/(2*((d:ℝ)-2))) (h2 : c (Q d 2) = 1/(2*((d:ℝ)-2))) :
    BasePoints (model {R d 0,Q d 0,Q d 1,Q d 2} c) False 1 := by
  let n := d-3
  let t : ℝ := -3/2
  have hn : 0 < n := by unfold n; omega
  have hn' : Even n := Nat.even_iff.mpr (by unfold n; omega)
  have hm : 0 < (n:ℝ) := Nat.cast_pos.mpr hn
  have he : 0 < (d:ℝ)-2 := sub_pos.mpr (by exact_mod_cast (show 2 < d by omega))
  have ht : t ≠ 0 := by norm_num [t]
  have ha : (-1 : Polynomial ℝ).eval t ≠ 0 := by simp
  have hb : (quadratic d).eval t ≠ 0 := by
    simp only [quadratic,eval_mul,eval_add,eval_X,eval_one,eval_C]
    exact mul_ne_zero (by norm_num [t]) (by positivity)
  have hD : (angularD n (-1) (quadratic d)).eval t = 0 := by
    simp [angularD,quadratic,derivative_mul,t]
    norm_num
  have hD' : (derivative (angularD n (-1) (quadratic d))).eval t ≠ 0 := by
    simp [angularD,quadratic,derivative_mul]
    exact ⟨hn.ne',he.ne'⟩
  let y := -(n:ℝ) * (-1 : Polynomial ℝ).eval t / (((n:ℝ)+1) * (quadratic d).eval t)
  have hy : y ≠ 0 := div_ne_zero (mul_ne_zero (neg_ne_zero.mpr hm.ne') ha)
    (mul_ne_zero (by positivity) hb)
  refine ⟨fun _ => ![t*y,y],Function.injective_of_subsingleton _,fun _ =>
    ⟨mul_ne_zero ht hy,hy,?_⟩⟩
  exact good_angular hn hn' (evaluate hd hR h0 h1 h2) ha hb hD hD' rfl False.elim

end Arnold1983_5.Plane.OddFan3
