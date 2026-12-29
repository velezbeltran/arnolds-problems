module

public import HemisphereSubdivision
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! Barycentric subdivision preserves the faces of the cross polytope.
In a simplex with at most n vertices it shrinks diameters by a factor
at most n / (n + 1). -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
namespace Hemispheres

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Diameter bounded by the supplied radius. -/
def mesh (l : List V) (r : ℝ) : Prop := ∀ x ∈ l, ∀ y ∈ l, dist x y ≤ r

def ratio (n : ℕ) : ℝ := n / ((n : ℝ) + 1)

theorem ratio_nonneg (n : ℕ) : 0 ≤ ratio n := by unfold ratio; positivity

theorem ratio_lt_one (n : ℕ) : ratio n < 1 := by
  unfold ratio
  rw [div_lt_iff₀ (by positivity)]
  linarith

private theorem residual (l : List V) (p : V) (r : ℝ) (h : ∀ x ∈ l, dist x p ≤ r) :
    ‖l.sum - (l.length : ℝ) • p‖ ≤ l.length * r := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hp := h x List.mem_cons_self
    rw [dist_eq_norm] at hp
    have hl := ih fun y hy => h y (List.mem_cons_of_mem _ hy)
    rw [List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one, add_smul, one_smul,
      add_mul, one_mul, add_comm _ p, add_sub_add_comm, add_comm _ r]
    exact (norm_add_le _ _).trans (add_le_add hp hl)

private theorem center_le {l : List V} (hl : l ≠ []) (p : V) (r : ℝ)
    (h : ‖l.sum - (l.length : ℝ) • p‖ ≤ l.length * r) : dist (center l) p ≤ r := by
  have hpos : 0 < (l.length : ℝ) := by exact_mod_cast List.length_pos_iff.mpr hl
  have he : center l - p = (l.length : ℝ)⁻¹ • (l.sum - (l.length : ℝ) • p) := by
    rw [smul_sub, inv_smul_smul₀ hpos.ne']
    rfl
  rw [dist_eq_norm, he, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hpos),
    inv_mul_le_iff₀ hpos]
  exact h

private theorem center_vertex {l : List V} {n : ℕ} (hl : l.length ≤ n)
    {r : ℝ} (hr : 0 ≤ r) (hm : mesh l r) {p : V} (hp : p ∈ l) :
    dist (center l) p ≤ ratio n * r := by
  apply center_le (List.ne_nil_of_mem hp)
  obtain ⟨a,b,rfl⟩ := List.append_of_mem hp
  have ha := residual a p r fun y hy =>
    hm y (List.mem_append_left _ hy) p hp
  have hb := residual b p r fun y hy =>
    hm y (List.mem_append_right _ (List.mem_cons_of_mem _ hy)) p hp
  simp only [List.sum_append, List.sum_cons, List.length_append, List.length_cons,
    Nat.cast_add, Nat.cast_one, add_smul, one_smul]
  rw [add_sub_add_comm, add_comm p, add_sub_add_right_eq_sub]
  apply (norm_add_le _ _).trans
  apply (add_le_add ha hb).trans
  rw [← add_mul, ← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ hr
  have hlen : (a.length : ℝ) + (b.length + 1) ≤ n := by
    simpa only [List.length_append, List.length_cons, Nat.cast_add, Nat.cast_one]
      using (Nat.cast_le (α := ℝ)).mpr hl
  unfold ratio
  rw [← mul_div_assoc, le_div_iff₀ (by positivity)]
  nlinarith

private theorem center_face {l b : List V} {n : ℕ} (hl : l.length ≤ n)
    {r : ℝ} (hr : 0 ≤ r) (hm : mesh l r) (hb : b ≠ []) (hs : b ⊆ l) :
    dist (center l) (center b) ≤ ratio n * r := by
  rw [dist_comm]
  apply center_le hb
  apply residual
  intro x hx
  rw [dist_comm]
  exact center_vertex hl hr hm (hs hx)

omit [NormedSpace ℝ V] in
theorem mesh.subset {r : ℝ} {l b : List V} (h : mesh l r) (hs : b ⊆ l) :
    mesh b r :=
  fun x hx y hy => h x (hs hx) y (hs hy)

/-- Each new vertex is the barycenter of some nonempty face. -/
theorem pieces_geometry {l z : List V} {n : ℕ} (hl : l.length ≤ n) {r : ℝ}
    (hr : 0 ≤ r) (hm : mesh l r) (hz : z ∈ (pieces l).support) :
    z.length = l.length ∧ mesh z (ratio n * r) ∧
    ∀ x ∈ z, ∃ b : List V, b ≠ [] ∧ b ⊆ l ∧ x = center b := by
  by_cases h : l = []
  · subst l
    rw [pieces_nil] at hz
    obtain rfl := mem_pt hz
    simp [mesh]
  obtain ⟨i,hi,b,hb,rfl⟩ := pieces_support h hz
  have hs := (l.eraseIdx_sublist i).subset
  have he : (l.eraseIdx i).length = l.length - 1 := by
    rw [List.length_eraseIdx, ite_eq_left hi]
  obtain ⟨hlen,hmesh,hevery⟩ := pieces_geometry (n := n) (l := l.eraseIdx i)
    (by omega) hr (hm.subset hs) hb
  have hc : ∀ x ∈ b, dist (center l) x ≤ ratio n * r := by
    intro x hx
    obtain ⟨s,hsne,hsub,rfl⟩ := hevery x hx
    exact center_face hl hr hm hsne (List.Subset.trans hsub hs)
  refine ⟨by rw [List.length_cons]; omega, ?_, ?_⟩
  · intro x hx y hy
    rcases List.mem_cons.mp hx with rfl | hx <;>
      rcases List.mem_cons.mp hy with rfl | hy
    · rw [dist_self]; exact mul_nonneg (ratio_nonneg _) hr
    · exact hc y hy
    · rw [dist_comm]; exact hc x hx
    · exact hmesh x hx y hy
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact ⟨l, h, List.Subset.refl _, rfl⟩
    obtain ⟨s,hsne,hsub,hx⟩ := hevery x hx
    exact ⟨s,hsne,List.Subset.trans hsub hs,hx⟩
termination_by l.length
decreasing_by omega

variable {n : ℕ}

def onSide (s x : Fin n → ℝ) : Prop :=
  (∀ j, 0 ≤ s j * x j) ∧ ∑ j, s j * x j = 1

def inFace (l : List (Fin n → ℝ)) : Prop :=
  ∃ s : Fin n → ℝ, (∀ j, |s j| = 1) ∧ ∀ x ∈ l, onSide s x

theorem inFace.sum_abs {l : List (Fin n → ℝ)} (h : inFace l) {x : Fin n → ℝ}
    (hx : x ∈ l) : ∑ j, |x j| = 1 := by
  obtain ⟨s,hs,hside⟩ := h
  obtain ⟨hpos,hsum⟩ := hside x hx
  rw [← hsum]
  refine Finset.sum_congr rfl ?_
  intro j _
  have hj := abs_of_nonneg (hpos j)
  rw [abs_mul, hs, one_mul] at hj
  exact hj

theorem inFace.mesh_two {l : List (Fin n → ℝ)} (h : inFace l) : mesh l 2 := by
  have hn : ∀ x ∈ l, ‖x‖ ≤ 1 := by
    intro x hx
    rw [pi_norm_le_iff_of_nonneg zero_le_one]
    intro j
    rw [Real.norm_eq_abs, ← h.sum_abs hx]
    exact Finset.single_le_sum (f := fun k => |x k|) (fun _ _ => abs_nonneg _) (Finset.mem_univ j)
  intro x hx y hy
  calc
    dist x y ≤ ‖x‖ + ‖y‖ := dist_le_norm_add_norm _ _
    _ ≤ 1 + 1 := add_le_add (hn x hx) (hn y hy)
    _ = _ := one_add_one_eq_two

private theorem onSide_sum {s : Fin n → ℝ} {b : List (Fin n → ℝ)}
    (h : ∀ x ∈ b, onSide s x) :
    (∀ j, 0 ≤ s j * b.sum j) ∧ ∑ j, s j * b.sum j = (b.length : ℝ) := by
  induction b with
  | nil => simp
  | cons x b ih =>
    obtain ⟨hx,hxs⟩ := h x List.mem_cons_self
    obtain ⟨hb,hbs⟩ := ih fun y hy => h y (List.mem_cons_of_mem _ hy)
    simp only [List.sum_cons, Pi.add_apply, mul_add, Finset.sum_add_distrib, hxs, hbs,
      List.length_cons, Nat.cast_add, Nat.cast_one]
    exact ⟨fun j => add_nonneg (hx j) (hb j), add_comm _ _⟩

theorem onSide_center {s : Fin n → ℝ} {b : List (Fin n → ℝ)} (hb : b ≠ [])
    (h : ∀ x ∈ b, onSide s x) : onSide s (center b) := by
  have hpos : 0 < (b.length : ℝ) := by exact_mod_cast List.length_pos_iff.mpr hb
  obtain ⟨h₁,h₂⟩ := onSide_sum h
  have he (j : Fin n) : s j * (center b) j = (b.length : ℝ)⁻¹ * (s j * b.sum j) := by
    rw [center, Pi.smul_apply, smul_eq_mul, mul_left_comm]
  simp only [onSide, he, ← Finset.mul_sum, h₂, inv_mul_cancel₀ hpos.ne']
  exact ⟨fun j => mul_nonneg (inv_pos.mpr hpos).le (h₁ j), trivial⟩

theorem refine_geometry {c : Chain (Fin n → ℝ)} {i : ℕ} (hi : i < n)
    {r : ℝ} (hr : 0 ≤ r) (hc : ∀ l ∈ c.support, l.length = i + 1 ∧ inFace l ∧ mesh l r) :
    ∀ z ∈ (refineChain c).support, z.length = i + 1 ∧ inFace z ∧ mesh z (ratio n * r) := by
  intro z hz
  unfold refineChain at hz
  obtain ⟨l,hl,hz⟩ := lc_support hz
  obtain ⟨hlen,⟨s,hs,hside⟩,hm⟩ := hc l hl
  obtain ⟨hzlen,hzm,hzside⟩ := pieces_geometry (n := n) (by omega) hr hm hz
  refine ⟨hzlen.trans hlen, ⟨s,hs,?_⟩, hzm⟩
  intro x hx
  obtain ⟨b,hb,hsub,rfl⟩ := hzside x hx
  exact onSide_center hb fun y hy => hside y (hsub hy)

end Hemispheres
end Arnold1988_24
