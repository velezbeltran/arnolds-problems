module
public import Curvature
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Certifying an isolated stationary point in a rectangle

A normalized linear combination of the two gradient entries approximates
the identity in local box coordinates. Its squared norm is smaller at
the center than on the boundary. At an interior minimum, nonsingularity
of the Hessian forces the gradient to vanish.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial Topology Filter
open Arnold1983_4.Stationary

namespace Box

variable {f : MvPolynomial (Fin 2) ℝ} {p : Fin 2 → ℝ}

def row (f : MvPolynomial (Fin 2) ℝ) (a b : ℝ) : MvPolynomial (Fin 2) ℝ :=
  C a * pderiv 0 f + C b * pderiv 1 f

theorem row_eval (a b : ℝ) :
    eval p (row f a b) = a * eval p (pderiv 0 f) + b * eval p (pderiv 1 f) := by
  simp [row]

private theorem row_deriv (a b : ℝ) (i : Fin 2) :
    eval p (pderiv i (row f a b)) =
      a * eval p (pderiv 0 (pderiv i f)) + b * eval p (pderiv 1 (pderiv i f)) := by
  simp [row,Derivation.leibniz]
  rw [pderiv_comm i 0,pderiv_comm i 1]

theorem vanishing (a b c d : ℝ)
    (hn : nonsingular f p)
    (hm : IsLocalMin (fun z => eval z (row f a b ^ 2 + row f c d ^ 2)) p) :
    eval p (row f a b) = 0 ∧ eval p (row f c d) = 0 := by
  let g := eval p (row f a b)
  let h := eval p (row f c d)
  have hv : ![a*g+c*h,b*g+d*h] = 0 := by
    apply hn
    intro i
    have he : eval p (pderiv i (row f a b ^ 2 + row f c d ^ 2)) = 0 := by
      rw [eval_pderiv,hm.fderiv_eq_zero]
      rfl
    simp only [map_add,pderiv_pow,map_mul,map_pow,map_natCast,row_deriv] at he
    simp only [Fin.sum_univ_two,Matrix.cons_val_zero,Matrix.cons_val_one]
    dsimp [g,h]
    linear_combination he / 2
  have h0 : a*g+c*h = 0 := congrFun hv 0
  have h1 : b*g+d*h = 0 := congrFun hv 1
  have hg : g = a * eval p (pderiv 0 f) + b * eval p (pderiv 1 f) := row_eval _ _
  have hh : h = c * eval p (pderiv 0 f) + d * eval p (pderiv 1 f) := row_eval _ _
  have hs : g^2 + h^2 = 0 := by
    linear_combination (eval p (pderiv 0 f)) * h0 + (eval p (pderiv 1 f)) * h1 + g * hg + h * hh
  have hgh := add_eq_zero_iff_of_nonneg (sq_nonneg g) (sq_nonneg h) |>.mp hs
  exact ⟨sq_eq_zero_iff.mp hgh.1,sq_eq_zero_iff.mp hgh.2⟩

private theorem coord {x r t : ℝ} (hr : 0 < r) (h₀ : x-r ≤ t) (h₁ : t ≤ x+r) :
    ∃ u : ℝ, |u| ≤ 1 ∧ t = x+r*u := by
  refine ⟨(t-x)/r,?_,?_⟩
  · rw [abs_div,abs_of_pos hr,div_le_iff₀ hr,abs_le]
    constructor <;> linarith
  · rw [mul_div_cancel₀ _ hr.ne']
    ring

private theorem uncoord {x r u : ℝ} (hr : 0 < r) (hu : |u| < 1) :
    x-r < x+r*u ∧ x+r*u < x+r := by
  obtain ⟨h₀,h₁⟩ := abs_lt.mp hu
  constructor
  · linarith [mul_lt_mul_of_pos_left h₀ hr]
  · linarith [mul_lt_mul_of_pos_left h₁ hr]

private theorem coord_bound {u g : ℝ} (ha : |g-u| < 1/4) (hg : g^2 < 1/8) :
    |u| < 1 := by
  have h : |g| < 1/2 := abs_lt_of_sq_lt_sq (by linarith) (by norm_num)
  rw [abs_lt] at ha h ⊢
  constructor <;> linarith

theorem interior (G H : MvPolynomial (Fin 2) ℝ) (x y r s : ℝ)
    (hr : 0 < r) (hs : 0 < s)
    (he : ∀ u v : ℝ, |u| ≤ 1 → |v| ≤ 1 →
      let p := ![x+r*u,y+s*v]
      |eval p G - u| < 1/4 ∧ |eval p H - v| < 1/4) :
    ∃ u v : ℝ, |u| ≤ 1 ∧ |v| ≤ 1 ∧
      IsLocalMin (fun z => eval z (G^2 + H^2)) ![x+r*u,y+s*v] := by
  let L : Fin 2 → ℝ := ![x-r,y-s]
  let U : Fin 2 → ℝ := ![x+r,y+s]
  have hxy : ![x,y] ∈ Set.Icc L U := by
    constructor <;> intro i <;> fin_cases i <;> simp [L,U,hr.le,hs.le]
  obtain ⟨p,hp,hm⟩ := (isCompact_Icc (a := L) (b := U)).exists_isMinOn
    ⟨_,hxy⟩ (differentiable_eval (G^2 + H^2)).continuous.continuousOn
  obtain ⟨u,hu,hx⟩ := coord hr (t := p 0) (hp.1 0) (hp.2 0)
  obtain ⟨v,hv,hy⟩ := coord hs (t := p 1) (hp.1 1) (hp.2 1)
  have hp' : p = ![x+r*u,y+s*v] := by
    funext i
    fin_cases i
    · exact hx
    · exact hy
  subst p
  refine ⟨u,v,hu,hv,hm.isLocalMin ?_⟩
  have hcost : eval ![x+r*u,y+s*v] G ^ 2 + eval ![x+r*u,y+s*v] H ^ 2 < 1/8 := by
    have hb := hm hxy
    change eval _ _ ≤ eval _ _ at hb
    simp only [map_add,map_pow] at hb
    have hzero := he 0 0 (by simp) (by simp)
    simp only [mul_zero,add_zero,sub_zero] at hzero
    have hx' := sq_lt_sq.mpr (show |eval ![x,y] G| < |(1/4:ℝ)| by simpa using hzero.1)
    have hy' := sq_lt_sq.mpr (show |eval ![x,y] H| < |(1/4:ℝ)| by simpa using hzero.2)
    linarith
  obtain ⟨hg,hh⟩ := he u v hu hv
  have hu' := coord_bound hg ((le_add_of_nonneg_right (sq_nonneg _)).trans_lt hcost)
  have hv' := coord_bound hh ((le_add_of_nonneg_left (sq_nonneg _)).trans_lt hcost)
  have h₀ := uncoord (x := x) hr hu'
  have h₁ := uncoord (x := y) hs hv'
  let z : Fin 2 → ℝ := ![x+r*u,y+s*v]
  have hmem (i : Fin 2) : ∀ᶠ w in 𝓝 z, w i ∈ Set.Icc (L i) (U i) := by
    apply (continuous_apply i).continuousAt.eventually
    fin_cases i
    · exact Icc_mem_nhds h₀.1 h₀.2
    · exact Icc_mem_nhds h₁.1 h₁.2
  filter_upwards [eventually_all.mpr hmem] with w hw
  exact ⟨fun i => (hw i).1,fun i => (hw i).2⟩

theorem error {a b D r u : ℝ} (hd : D ≠ 0) (hr : 0 < r)
    (he : 4 * |a * eval p (pderiv 0 f) - b * eval p (pderiv 1 f) - D*r*u| < |D| * r) :
    |eval p (row f (a/(D*r)) (-b/(D*r))) - u| < 1/4 := by
  have heq : eval p (row f (a/(D*r)) (-b/(D*r))) - u =
      (a * eval p (pderiv 0 f) - b * eval p (pderiv 1 f) - D*r*u) / (D*r) := by
    rw [row_eval,sub_eq_iff_eq_add,div_add' _ _ _ (mul_ne_zero hd hr.ne')]
    ring
  rw [heq,abs_div,abs_mul,abs_of_pos hr,div_lt_iff₀ (mul_pos (abs_pos.mpr hd) hr)]
  linarith

theorem zero {a b D r : ℝ} (hd : D ≠ 0) (hr : 0 < r)
    (he : eval p (row f (a/(D*r)) (-b/(D*r))) = 0) :
    a * eval p (pderiv 0 f) - b * eval p (pderiv 1 f) = 0 := by
  apply (div_eq_zero_iff.mp ?_).resolve_right (mul_ne_zero hd hr.ne')
  rw [row_eval] at he
  convert he using 1
  ring

end Box

theorem box_witness (f : MvPolynomial (Fin 2) ℝ) (x y r s a b c : ℝ)
    (hr : 0 < r) (hs : 0 < s) (hd : a*c-b*b ≠ 0)
    (he : ∀ u v : ℝ, |u| ≤ 1 → |v| ≤ 1 →
      let p := ![x+r*u,y+s*v]
      let g := eval p (pderiv 0 f)
      let h := eval p (pderiv 1 f)
      let D := a*c-b*b
      4 * |c*g-b*h-D*r*u| < |D| * r ∧
      4 * |a*h-b*g-D*s*v| < |D| * s ∧
      nonsingular f p) :
    ∃ u v : ℝ, |u| ≤ 1 ∧ |v| ≤ 1 ∧ critical f ![x+r*u,y+s*v] := by
  let D := a*c-b*b
  let G := Box.row f (c/(D*r)) (-b/(D*r))
  let H := Box.row f (-b/(D*s)) (a/(D*s))
  have herr (u v : ℝ) (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
      let p := ![x+r*u,y+s*v]
      |eval p G - u| < 1/4 ∧ |eval p H - v| < 1/4 := by
    refine ⟨Box.error hd hr (he u v hu hv).1,?_⟩
    obtain hh := (he u v hu hv).2.1
    have h := Box.error (p := ![x+r*u,y+s*v]) (f := f) (a := -b) (b := -a)
      (u := v) hd hs (by rw [show ∀ g h : ℝ, -b*g- -a*h = a*h-b*g from
        fun _ _ => by ring]; exact hh)
    simp only [neg_neg] at h
    exact h
  obtain ⟨u,v,hu,hv,hmin⟩ := Box.interior G H x y r s hr hs herr
  refine ⟨u,v,hu,hv,?_⟩
  obtain ⟨hg,hh⟩ := Box.vanishing _ _ _ _ (he u v hu hv).2.2 hmin
  have h₀ := Box.zero hd hr hg
  have h₁ := Box.zero (a := -b) (b := -a) (f := f) (p := ![x+r*u,y+s*v])
    hd hs (by rw [neg_neg]; exact hh)
  intro i
  apply (mul_eq_zero.mp (show (a*c-b*b) * eval ![x+r*u,y+s*v] (pderiv i f) = 0 from ?_)).resolve_left hd
  rcases show i = 0 ∨ i = 1 by omega with hi|hi <;> rw [hi]
  · linear_combination a * h₀ + b * h₁
  · linear_combination b * h₀ + c * h₁

end Arnold1983_5.Plane
