module
public import PlaneTriSigns
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Real stationary points supplied by unit and double-area triangles
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane

namespace Tri

variable {a b d : Vertex} {c : Vertex → ℝ} {peak : Prop}

/-- A unit triangle admits arbitrary nonzero monomial ratios. -/
theorem single (h : TriHyp c a b d 1 peak) :
    ∃ x : Fin 1 → Pt, Function.Injective x ∧
      ∀ i, x i 0 ≠ 0 ∧ x i 1 ≠ 0 ∧ Good (tri c a b d) (x i) peak := by
  have h' := h
  obtain ⟨_,⟨ha,hb,hd⟩,⟨hA,hB,hC⟩,hk,hp,ht⟩ := h'
  have hα := Int.cast_ne_zero (α := ℝ) |>.mpr hA
  have hβ := Int.cast_ne_zero (α := ℝ) |>.mpr hB
  have hγ := Int.cast_ne_zero (α := ℝ) |>.mpr hC
  obtain ⟨S,x,y,hx,hy,hn,hm⟩ := point hk ha hb hd hA
    (div_ne_zero (mul_ne_zero hβ ha) (mul_ne_zero hα hb))
    (div_ne_zero (mul_ne_zero hγ ha) (mul_ne_zero hα hd)) (pow_one _) (pow_one _)
  refine ⟨fun _ => ![x,y], fun _ _ _ => Subsingleton.elim _ _, fun _ => ⟨hx,hy,?_⟩⟩
  refine good_of_monomials h hx hy hm.1 hm.2.1 hm.2.2 hn ?_
  intro hpeak
  obtain ⟨hh₁,hh₂,hh₃⟩ := hp hpeak
  rcases ht with ⟨_,hs⟩|⟨hne,_⟩
  · exact positive_scale hh₁ hh₂ hh₃ (hs hpeak) hx hy hm
  · contradiction

private theorem sign_pick (hodd : ¬ EvenV a) (heb : EvenV b) (hed : EvenV d)
    {x y A : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ u v : ℝ, u ≠ 0 ∧ v ≠ 0 ∧ A * mon a u v = |A| * mon a x y ∧
      mon b u v = mon b x y ∧ mon d u v = mon d x y := by
  rcases le_or_gt 0 A with hp|hn
  · exact ⟨x,y,hx,hy,by rw [abs_of_nonneg hp],rfl,rfl⟩
  by_cases h₀ : Even a.1
  · have h₁ : Odd a.2 := Int.not_even_iff_odd.mp
      (fun h => hodd ⟨Int.even_iff.mp h₀,Int.even_iff.mp h⟩)
    refine ⟨x,-y,hx,neg_ne_zero.mpr hy,?_⟩
    simp [mon,abs_of_neg hn,h₁.neg_zpow,(Int.even_iff.mpr heb.2).neg_zpow,
      (Int.even_iff.mpr hed.2).neg_zpow]
  · refine ⟨-x,y,neg_ne_zero.mpr hx,hy,?_⟩
    simp [mon,abs_of_neg hn,(Int.not_even_iff_odd.mp h₀).neg_zpow,
      (Int.even_iff.mpr heb.1).neg_zpow,(Int.even_iff.mpr hed.1).neg_zpow]

/-- In area two the even outer endpoints give two solutions with the same monomial values. -/
theorem double (h : TriHyp c a b d 2 peak) :
    ∃ x : Fin 2 → Pt, Function.Injective x ∧
      ∀ i, x i 0 ≠ 0 ∧ x i 1 ≠ 0 ∧ Good (tri c a b d) (x i) peak := by
  have h' := h
  obtain ⟨_,⟨ha,hb,hd⟩,⟨hA,_,_⟩,hk,hp,ht⟩ := h'
  obtain ⟨_,hpeak,hodd,heb,hed,hb',hd'⟩ := ht.resolve_left (fun t => by omega)
  obtain ⟨hh₁,hh₂,hh₃⟩ := hp hpeak
  have hα : 0 < (cross b d : ℝ) := Int.cast_pos.mpr hh₁
  have hβ : (cross d a : ℝ) < 0 := Int.cast_lt_zero.mpr hh₂
  have hγ : (cross a b : ℝ) < 0 := Int.cast_lt_zero.mpr hh₃
  have hneg (A : ℝ) (hn : A < 0) (C : ℝ) (hc : C < 0) :
      0 < A * |c a| / ((cross b d : ℝ) * C) :=
    div_pos_of_neg_of_neg (mul_neg_of_neg_of_pos hn (abs_pos.mpr ha))
      (mul_neg_of_pos_of_neg hα hc)

  have hU := hneg _ hβ _ hb'
  have hV := hneg _ hγ _ hd'
  obtain ⟨x,y,hx,hy,h₁,h₂⟩ := base_point hk
    (Real.sqrt_pos_of_pos hU).ne' (Real.sqrt_pos_of_pos hV).ne'
    (Real.sq_sqrt hU.le) (Real.sq_sqrt hV.le)
  obtain ⟨u,v,hu,hv,hua,hub,hud⟩ := sign_pick (A := c a) hodd heb hed hx hy
  let S := |c a| * mon a x y / (cross b d : ℝ)
  have hα' := hα.ne'
  have hm : Proportional c a b d S u v := by
    refine ⟨?_,?_,?_⟩
    · rw [hua]
      exact (div_mul_cancel₀ _ hα').symm
    · rw [hub,h₁]
      dsimp [S]
      field_simp
    · rw [hud,h₂]
      dsimp [S]
      field_simp
  have hn : S ≠ 0 :=
    div_ne_zero (mul_ne_zero (abs_ne_zero.mpr ha) (mon_ne a hx hy)) hα'
  have hs : 0 < S :=
    positive_scale hh₁ hh₂ hh₃ (Or.inr (Or.inl ⟨heb,hb'⟩)) hu hv hm
  obtain ⟨u',v',hu',hv',hne,hm'⟩ := second_point heb hed hu hv hm
  have hpt : (![u',v'] : Pt) ≠ ![u,v] := by
    intro he
    exact hne.elim (fun h => h (congrFun he 0)) (fun h => h (congrFun he 1))
  refine ⟨![![u,v],![u',v']],?_,?_⟩
  · intro i j hi
    fin_cases i <;> fin_cases j
    · rfl
    · exact False.elim (hpt hi.symm)
    · exact False.elim (hpt hi)
    · rfl
  · intro i
    fin_cases i
    · exact ⟨hu,hv,good_of_monomials h hu hv hm.1 hm.2.1 hm.2.2 hn (fun _ => hs)⟩
    · exact ⟨hu',hv',good_of_monomials h hu' hv' hm'.1 hm'.2.1 hm'.2.2 hn (fun _ => hs)⟩

end Tri

theorem tri_witness {c : Vertex → ℝ} {a b d : Vertex} {k : ℕ} {peak : Prop}
    (h : TriHyp c a b d k peak) :
    ∃ x : Fin k → Pt, Function.Injective x ∧
      ∀ i, x i 0 ≠ 0 ∧ x i 1 ≠ 0 ∧ Good (tri c a b d) (x i) peak := by
  rcases h.2.2.2.2.2 with h₁|h₂
  · obtain rfl := h₁.1
    exact Tri.single h
  · obtain rfl := h₂.1
    exact Tri.double h

end Arnold1983_5.Plane
