module
public import PlaneTriAlgebra
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Real solutions of two Laurent monomial equations

Explicit integer powers invert the exponent matrix for a unit triangle.
In normalized area two we use positive square roots and reflect a
nonzero coordinate pair without changing the three monomials.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Tri

variable {a b d : Vertex} {x y : ℝ}

theorem mon_ne (a : Vertex) (hx : x ≠ 0) (hy : y ≠ 0) : mon a x y ≠ 0 :=
  mul_ne_zero (zpow_ne_zero _ hx) (zpow_ne_zero _ hy)

private theorem mon_product (a b : Vertex) (hx : x ≠ 0) (hy : y ≠ 0) :
    mon (a+b) x y = mon a x y * mon b x y := by
  simp only [mon, Prod.fst_add, Prod.snd_add,zpow_add₀ hx,zpow_add₀ hy]
  ring

private theorem mon_ratio (a b : Vertex) (hx : x ≠ 0) (hy : y ≠ 0) :
    mon (b-a) x y * mon a x y = mon b x y := by
  rw [← mon_product _ _ hx hy,sub_add_cancel]

private theorem even_power_pos {u : ℤ} (hu : u % 2 = 0) (hx : x ≠ 0) :
    0 < x^u := by
  obtain ⟨v,rfl⟩ := Int.even_iff.mpr hu
  rw [zpow_add₀ hx,← pow_two]
  exact sq_pos_of_ne_zero (zpow_ne_zero _ hx)

private theorem even_mon_pos (he : EvenV a) (hx : x ≠ 0) (hy : y ≠ 0) :
    0 < mon a x y := mul_pos (even_power_pos he.1 hx) (even_power_pos he.2 hy)

private theorem parity (hb : EvenV b) (hd : EvenV d) (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ x' y' : ℝ, x' ≠ 0 ∧ y' ≠ 0 ∧ (x' ≠ x ∨ y' ≠ y) ∧
      mon a x' y' = mon a x y ∧ mon b x' y' = mon b x y ∧ mon d x' y' = mon d x y := by
  have hnx : -x ≠ x := by intro h; apply hx; linarith
  have hny : -y ≠ y := by intro h; apply hy; linarith
  by_cases h₁ : Even a.1
  · refine ⟨-x,y,neg_ne_zero.mpr hx,hy,Or.inl hnx,?_⟩
    simp only [mon,h₁.neg_zpow,(Int.even_iff.mpr hb.1).neg_zpow,
      (Int.even_iff.mpr hd.1).neg_zpow,and_self]
  by_cases h₂ : Even a.2
  · refine ⟨x,-y,hx,neg_ne_zero.mpr hy,Or.inr hny,?_⟩
    simp only [mon,h₂.neg_zpow,(Int.even_iff.mpr hb.2).neg_zpow,
      (Int.even_iff.mpr hd.2).neg_zpow,and_self]
  refine ⟨-x,-y,neg_ne_zero.mpr hx,neg_ne_zero.mpr hy,Or.inl hnx,?_⟩
  have h₁' := Int.not_even_iff_odd.mp h₁
  have h₂' := Int.not_even_iff_odd.mp h₂
  simp only [mon,h₁'.neg_zpow,h₂'.neg_zpow,neg_mul_neg,(Int.even_iff.mpr hb.1).neg_zpow,
    (Int.even_iff.mpr hd.1).neg_zpow,(Int.even_iff.mpr hb.2).neg_zpow,
    (Int.even_iff.mpr hd.2).neg_zpow,and_self]

private theorem invert (u v : Vertex) {e f : ℝ} (he : e ≠ 0) (hf : f ≠ 0) :
    ∃ x y : ℝ, x ≠ 0 ∧ y ≠ 0 ∧ mon u x y = e ^ cross u v ∧ mon v x y = f ^ cross u v := by
  refine ⟨e ^ v.2 * f ^ (-u.2),e ^ (-v.1) * f ^ u.1,
    mul_ne_zero (zpow_ne_zero _ he) (zpow_ne_zero _ hf),
    mul_ne_zero (zpow_ne_zero _ he) (zpow_ne_zero _ hf),?_⟩
  have hm (w : Vertex) :
      mon w (e ^ v.2 * f ^ (-u.2)) (e ^ (-v.1) * f ^ u.1) =
        e ^ cross w v * f ^ cross u w := by
    simp only [mon,cross,mul_zpow,← zpow_mul]
    rw [mul_mul_mul_comm,← zpow_add₀ he,← zpow_add₀ hf]
    congr 2 <;> ring
  rw [hm,hm,show cross u u = 0 by unfold cross; ring,show cross v v = 0 by unfold cross; ring]
  simp

theorem base_point {k : ℕ} (hk : cross a b + cross b d + cross d a = k)
    {e f U V : ℝ} (he : e ≠ 0) (hf : f ≠ 0) (hU : e ^ k = U) (hV : f ^ k = V) :
    ∃ x y : ℝ, x ≠ 0 ∧ y ≠ 0 ∧ mon b x y = U * mon a x y ∧ mon d x y = V * mon a x y := by
  have ht : cross (b-a) (d-a) = k := by
    rw [← hk]
    simp only [cross,Prod.fst_sub,Prod.snd_sub]
    ring
  obtain ⟨x,y,hx,hy,h₁,h₂⟩ := invert (b-a) (d-a) he hf
  rw [ht,zpow_natCast,hU] at h₁
  rw [ht,zpow_natCast,hV] at h₂
  exact ⟨x,y,hx,hy,by rw [← h₁,mon_ratio a b hx hy],by rw [← h₂,mon_ratio a d hx hy]⟩

variable {c : Vertex → ℝ} {S : ℝ}

def Proportional (c : Vertex → ℝ) (a b d : Vertex) (S x y : ℝ) : Prop :=
  c a * mon a x y = S * (cross b d : ℝ) ∧
  c b * mon b x y = S * (cross d a : ℝ) ∧
  c d * mon d x y = S * (cross a b : ℝ)

theorem second_point (hb : EvenV b) (hd : EvenV d) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : Proportional c a b d S x y) :
    ∃ x' y' : ℝ, x' ≠ 0 ∧ y' ≠ 0 ∧ (x' ≠ x ∨ y' ≠ y) ∧ Proportional c a b d S x' y' := by
  obtain ⟨u,v,hu,hv,ht,ha',hb',hd'⟩ := parity (a := a) hb hd hx hy
  exact ⟨u,v,hu,hv,ht,by simpa only [Proportional,ha',hb',hd'] using h⟩

theorem point {k : ℕ} (hk : cross a b + cross b d + cross d a = k)
    (ha : c a ≠ 0) (hb : c b ≠ 0) (hd : c d ≠ 0)
    (hA : cross b d ≠ 0)
    {e f : ℝ} (he : e ≠ 0) (hf : f ≠ 0)
    (hU : e ^ k = (cross d a : ℝ) * c a / ((cross b d : ℝ) * c b))
    (hV : f ^ k = (cross a b : ℝ) * c a / ((cross b d : ℝ) * c d)) :
    ∃ S x y : ℝ, x ≠ 0 ∧ y ≠ 0 ∧ S ≠ 0 ∧ Proportional c a b d S x y := by
  obtain ⟨x,y,hx,hy,h₁,h₂⟩ := base_point hk he hf hU hV
  have hn : (cross b d : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hA
  refine ⟨c a * mon a x y / (cross b d : ℝ),x,y,hx,hy,
    div_ne_zero (mul_ne_zero ha (mon_ne a hx hy)) hn,?_,?_,?_⟩
  · rw [div_mul_cancel₀ _ hn]
  · rw [h₁]
    field_simp
  · rw [h₂]
    field_simp

theorem positive_scale (hA : 0 < cross b d) (hB : cross d a < 0) (hC : cross a b < 0)
    (hs : (EvenV a ∧ 0 < c a) ∨ (EvenV b ∧ c b < 0) ∨ (EvenV d ∧ c d < 0) ∨
      (EvenV (a+b+d) ∧ 0 < c a * c b * c d)) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : Proportional c a b d S x y) : 0 < S := by
  have ha : 0 < (cross b d : ℝ) := Int.cast_pos.mpr hA
  have hb : (cross d a : ℝ) < 0 := Int.cast_lt_zero.mpr hB
  have hd : (cross a b : ℝ) < 0 := Int.cast_lt_zero.mpr hC
  obtain ⟨h₁,h₂,h₃⟩ := h
  by_contra! hn
  rcases hs with ⟨he,hp⟩|⟨he,hp⟩|⟨he,hp⟩|⟨he,hp⟩
  · exact (mul_pos hp (even_mon_pos he hx hy)).not_ge
      (h₁.trans_le <| mul_nonpos_of_nonpos_of_nonneg hn ha.le)
  · exact (mul_neg_of_neg_of_pos hp (even_mon_pos he hx hy)).not_ge
      ((mul_nonneg_of_nonpos_of_nonpos hn hb.le).trans h₂.ge)
  · exact (mul_neg_of_neg_of_pos hp (even_mon_pos he hx hy)).not_ge
      ((mul_nonneg_of_nonpos_of_nonpos hn hd.le).trans h₃.ge)
  · have hpos := mul_pos hp (even_mon_pos he hx hy)
    rw [mon_product _ _ hx hy,mon_product _ _ hx hy] at hpos
    have hex : c a * c b * c d * (mon a x y * mon b x y * mon d x y) =
        S * (cross b d : ℝ) * (S * (cross d a : ℝ)) * (S * (cross a b : ℝ)) := by
      rw [← h₁,← h₂,← h₃]
      ring
    rw [hex] at hpos
    exact hpos.not_ge (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg hn ha.le)
        (mul_nonneg_of_nonpos_of_nonpos hn hb.le)) (mul_nonneg_of_nonpos_of_nonpos hn hd.le))

end Arnold1983_5.Plane.Tri
