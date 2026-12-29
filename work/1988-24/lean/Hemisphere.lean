module

public import HemisphereGeometry
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Arbitrarily fine hemispheres on the ℓ¹ unit sphere

Each positive hemisphere is a cone on the previous sphere. Taking both
signs gives a cycle modulo two. Equivariant barycentric subdivision
preserves all the boundary relations and uniformly reduces mesh.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
namespace Hemispheres

variable {n : ℕ}

def axis (k : ℕ) : Fin n → ℝ := fun j => if j.val = k then 1 else 0

def coarse : ℕ → Chain (Fin n → ℝ)
  | 0 => Finsupp.single [axis 0] 1
  | i + 1 => prepend (axis (i+1)) (coarse i + antipode (coarse i))

theorem coarse_boundary (i : ℕ) :
    boundary (coarse (n := n) (i+1)) = coarse i + antipode (coarse i) := by
  induction i with
  | zero =>
    rw [coarse.eq_2, boundary_prepend]
    have h : boundary (coarse (n := n) 0 + antipode (coarse 0)) = 0 := by
      simp [coarse, faces_cons, faces_nil, chain_double]
    rw [h, map_zero, add_zero]
  | succ i ih =>
    rw [coarse.eq_2, boundary_prepend]
    have h : boundary (coarse (n := n) (i+1) + antipode (coarse (i+1))) = 0 := by
      rw [map_add, boundary_antipode, ih, map_add, antipode_twice, add_comm (antipode _),
        chain_double]
    rw [h, map_zero, add_zero]

def supportedBelow (k : ℕ) (l : List (Fin n → ℝ)) : Prop :=
  ∀ x ∈ l, ∀ j : Fin n, k ≤ j.val → x j = 0

theorem cone_side {k : ℕ} (hk : k < n) {l : List (Fin n → ℝ)}
    (hf : inFace l) (hl : supportedBelow k l) :
    inFace (axis k :: l) ∧ supportedBelow (k+1) (axis k :: l) := by
  obtain ⟨s,hs,hlx⟩ := hf
  let t : Fin n → ℝ := fun j => if j.val = k then 1 else s j
  constructor
  · refine ⟨t,fun j => ?_,fun x hx => ?_⟩
    · unfold t
      split
      · exact abs_one
      · exact hs j
    rcases List.mem_cons.mp hx with rfl | hx
    · constructor
      · intro j
        by_cases h : j.val = k <;> simp [t,axis,h]
      · rw [Finset.sum_eq_single (⟨k,hk⟩ : Fin n)]
        · simp [axis,t]
        · intro j _ h
          have hne : j.val ≠ k := fun he => h (Fin.ext he)
          simp [axis,hne]
        · simp
    · have ht (j : Fin n) : t j * x j = s j * x j := by
        by_cases h : j.val = k
        · simp [hl x hx j h.ge]
        · simp [t,h]
      simpa only [onSide,ht] using hlx x hx
  · intro x hx j hj
    rcases List.mem_cons.mp hx with rfl | hx
    · simp [axis,show j.val ≠ k by omega]
    · exact hl x hx j (by omega)

theorem coarse_geometry {i : ℕ} (hi : i < n) :
    ∀ l ∈ (coarse (n := n) i).support,
      l.length = i+1 ∧ inFace l ∧ supportedBelow (i+1) l := by
  induction i with
  | zero =>
    intro l hl
    rw [coarse] at hl
    obtain rfl := mem_pt hl
    exact ⟨rfl, cone_side hi ⟨fun _ => 1, fun _ => abs_one, by simp⟩ (by simp [supportedBelow])⟩
  | succ i ih =>
    classical
    intro l hl
    rw [coarse] at hl
    obtain ⟨b,hb,rfl⟩ := prepend_support hl
    have h : b.length = i+1 ∧ inFace b ∧ supportedBelow (i+1) b := by
      rcases Finset.mem_union.mp (Finsupp.support_add hb) with h | h
      · exact ih (by omega) b h
      obtain ⟨a,ha,rfl⟩ := antipode_support h
      obtain ⟨hlen,⟨s,hs,hside⟩,hz⟩ := ih (by omega) a ha
      refine ⟨by rw [List.length_map, hlen], ⟨-s, ?_, ?_⟩, ?_⟩
      · intro j
        simpa using hs j
      · intro x hx
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
        simpa [onSide] using hside y hy
      · intro x hx j hj
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
        simp [hz y hy j hj]
    exact ⟨by rw [List.length_cons,h.1], cone_side hi h.2.1 h.2.2⟩

def refined : ℕ → ℕ → Chain (Fin n → ℝ)
  | 0 => coarse
  | k + 1 => fun i => refineChain (refined k i)

theorem refined_base (k : ℕ) :
    refined (n := n) k 0 = Finsupp.single [axis 0] 1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [refined, ih, refine_point, pieces_one]

theorem refined_boundary (k i : ℕ) :
    boundary (refined (n := n) k (i+1)) = refined k i + antipode (refined k i) := by
  induction k with
  | zero => exact coarse_boundary _
  | succ k ih =>
    simp only [refined, refine_boundary, ih, map_add, refine_antipode]

theorem refined_geometry (k : ℕ) {i : ℕ} (hi : i < n) :
    ∀ l ∈ (refined (n := n) k i).support,
      l.length = i+1 ∧ inFace l ∧ mesh l (ratio n ^ k * 2) := by
  induction k with
  | zero =>
    intro l hl
    obtain ⟨hlen,hf,_⟩ := coarse_geometry hi l hl
    exact ⟨hlen,hf, by simpa using hf.mesh_two⟩
  | succ k ih =>
    rw [refined, pow_succ', mul_assoc]
    exact refine_geometry hi (mul_nonneg (pow_nonneg (ratio_nonneg _) _) (by positivity)) ih

end Hemispheres

open Hemispheres

/-- Choose arbitrarily fine nested hemisphere chains on the ℓ¹ unit sphere.
The boundary of each positive hemisphere is the sum of both signs of
the preceding one. -/
theorem fine_hemispheres {n : ℕ} (_hn : 0 < n) {ε : ℝ} (he : 0 < ε) :
    ∃ (H : ℕ → Chain (Fin n → ℝ)) (x : Fin n → ℝ),
      H 0 = Finsupp.single [x] 1 ∧
      (∀ i, i + 1 < n → boundary (H (i + 1)) = H i + antipode (H i)) ∧
      ∀ i, i < n → ∀ l ∈ (H i).support, l.length = i + 1 ∧
        (∀ y ∈ l, ∑ j, |y j| = 1) ∧ ∀ y ∈ l, ∀ z ∈ l, dist y z < ε := by
  obtain ⟨k,hk⟩ := exists_pow_lt_of_lt_one (half_pos he) (ratio_lt_one n)
  refine ⟨refined k, axis 0, refined_base _, fun i _ => refined_boundary _ _, ?_⟩
  intro i hi l hl
  obtain ⟨hlen,hf,hm⟩ := refined_geometry k hi l hl
  exact ⟨hlen, fun _ h => hf.sum_abs h,
    fun y hy z hz => (hm y hy z hz).trans_lt ((lt_div_iff₀ (by positivity : (0:ℝ) < 2)).mp hk)⟩

end Arnold1988_24
