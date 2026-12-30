module
public import PlaneHeightCells
public import PlaneOddBase
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Projecting the odd-degree fan onto blocks of four -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan
open Filter Heights


def low (d : ℕ) : Set Vertex := {p | p ∈ S d ∧ p.1+p.2 ≤ (d:ℤ)-2}
def top (d : ℕ) : Set Vertex := {p | p ∈ S d ∧ (d:ℤ)-2 ≤ p.1+p.2}

def ridge (d : ℕ) (p : Vertex) : ℚ := max 0 ((p.1:ℚ)+p.2-(d-2:ℚ))

/-- Project from E onto the row of Q's. On lower rows this depends on y only. -/
def J (d : ℕ) (p : Vertex) : ℤ :=
  if p.1+p.2=(d:ℤ)-1 then 2*p.1-d else (d:ℤ)-2-p.2

/-- Linear interpolation of the square function at the left endpoints of fan blocks. -/
def B (d : ℕ) (j : ℤ) : ℚ := (j:ℚ)^2 + ((j+(d:ℤ)-1)%4:ℤ) * (4-((j+(d:ℤ)-1)%4:ℤ):ℚ)

def block (d : ℕ) (k : ℤ) : Set Vertex :=
  {p | p = E d ∨ k ≤ J d p ∧ J d p ≤ k+4}

def coarse (d : ℕ) (p : Vertex) : ℚ :=
  if p.1+p.2=(d:ℤ) then 0 else
    if p.1+p.2=(d:ℤ)-1 then B d (J d p)/2 else B d (J d p)

def fine (d : ℕ) (p : Vertex) : ℚ :=
  if p.1+p.2=(d:ℤ) then 0 else
    if p.1+p.2=(d:ℤ)-1 then
      (B d (J d p)-(d-2:ℚ)*J d p+(d-2:ℚ)^2)/2 -
        (if p.1%2=1 then 6 else 5/2)
    else grid p

def layers (d : ℕ) (x y z : ℚ) (p : Vertex) : ℚ :=
  z*ridge d p + (y*coarse d p + (x*fine d p + skew p))

def ExposesOn (d : ℕ) (W : Finset Vertex) (a b c : Vertex) : Prop :=
  ∀ᶠ x : ℚ in atTop, ∀ᶠ y : ℚ in atTop, ∀ᶠ z : ℚ in atTop,
    Exposed W (layers d x y z) a b c

abbrev Exposes (d : ℕ) := ExposesOn d (S d)

theorem ridge_low (d : ℕ) : Cuts (S d) (ridge d) (low d) := by
  refine ⟨0,0,0,fun p hp => ?_⟩
  change p ∈ S d at hp
  simp only [low, Set.mem_ofPred_eq, hp, true_and, ridge, zero_mul, add_zero]
  refine ⟨le_max_left _ _, ?_⟩
  rw [eq_comm, max_eq_left_iff, sub_nonpos]
  norm_cast

theorem ridge_top (d : ℕ) : Cuts (S d) (ridge d) (top d) := by
  refine ⟨1,1,2-d,fun p hp => ?_⟩
  change p ∈ S d at hp
  simp only [top, Set.mem_ofPred_eq, hp, true_and, ridge, one_mul]
  rw [show 2-(d:ℚ)+p.1+p.2 = (p.1:ℚ)+p.2-(d-2:ℚ) by ring]
  refine ⟨le_max_right _ _, ?_⟩
  rw [eq_comm, max_eq_right_iff, sub_nonneg]
  norm_cast

/-- The exact support intervals of the interpolated square function. -/
theorem B_line {d : ℕ} {k : ℤ} (hk : (k+(d:ℤ)-1)%4=0) (j : ℤ) :
    (k:ℚ)^2 + (2*k+4:ℚ)*(j-k:ℚ) ≤ B d j ∧
    ((k:ℚ)^2 + (2*k+4:ℚ)*(j-k:ℚ) = B d j ↔ k ≤ j ∧ j ≤ k+4) := by
  unfold B
  by_cases hi : k ≤ j ∧ j ≤ k+4
  · suffices h : (k:ℚ)^2 + (2*k+4:ℚ)*(j-k:ℚ) =
        (j:ℚ)^2 + ((j+(d:ℤ)-1)%4:ℤ)*(4-((j+(d:ℤ)-1)%4:ℤ):ℚ) from ⟨h.le,iff_of_true h hi⟩
    by_cases hj : j = k+4
    · rw [show (j+(d:ℤ)-1)%4=0 by omega,hj]
      push_cast
      ring
    · rw [show (j+(d:ℤ)-1)%4=j-k by omega]
      push_cast
      ring
  · have h1 : 0 ≤ (((j+(d:ℤ)-1)%4:ℤ):ℚ) := by exact_mod_cast (show 0 ≤ (j+(d:ℤ)-1)%4 by omega)
    have h2 : (((j+(d:ℤ)-1)%4:ℤ):ℚ) ≤ 4 := by exact_mod_cast (show (j+(d:ℤ)-1)%4 ≤ 4 by omega)
    have hs : 0 < ((j:ℚ)-k)*((j:ℚ)-k-4) := by
      rcases (show j < k ∨ k+4 < j by omega) with h|h
      · have hq : (j:ℚ) < k := by exact_mod_cast h
        exact mul_pos_of_neg_of_neg (by linarith) (by linarith)
      · have hq : (k:ℚ)+4 < j := by exact_mod_cast h
        exact mul_pos (by linarith) (by linarith)
    have hn := mul_nonneg h1 (sub_nonneg.mpr h2)
    exact ⟨by linarith,iff_of_false (by linarith) hi⟩

theorem coarse_low (d : ℕ) {k : ℤ} (hk : (k+(d:ℤ)-1)%4=0) :
    Cuts (low d) (coarse d) (block d k) := by
  refine ⟨0,-(2*k+4:ℚ),(k:ℚ)^2+(2*k+4:ℚ)*(d-2-k:ℚ),fun p hp => ?_⟩
  have hl := hp.2
  have he : p ≠ E d := by intro h; subst p; simp only [E] at hl; omega
  have hj : J d p = (d:ℤ)-2-p.2 := by rw [J,ite_eq_right (by omega)]
  have h := B_line hk (J d p)
  simp only [coarse,ite_eq_right (show p.1+p.2 ≠ (d:ℤ) by omega),
    ite_eq_right (show p.1+p.2 ≠ (d:ℤ)-1 by omega), block, Set.mem_ofPred_eq, he,false_or]
  rw [show (k:ℚ)^2+(2*k+4:ℚ)*(d-2-k:ℚ) + 0*p.1 + -(2*k+4:ℚ)*p.2 =
      (k:ℚ)^2+(2*k+4:ℚ)*(J d p-k:ℚ) by rw [hj]; push_cast; ring]
  exact h

def u (d : ℕ) (p : Vertex) : ℚ := (d:ℚ)-p.1-p.2
def v (d : ℕ) (k : ℤ) (p : Vertex) : ℚ := 2*((p.1:ℚ)-d)+((d:ℚ)-k)*u d p

theorem fan_plane {d : ℕ} {F : Height} {U T : Set Vertex} (k : ℤ) (a b c : ℚ)
    (h : ∀ p ∈ U, c+a*u d p+b*v d k p ≤ F p ∧
      (c+a*u d p+b*v d k p = F p ↔ p ∈ T)) : Cuts U F T := by
  refine ⟨-a+b*(2-d+k:ℚ),-a-b*(d-k:ℚ),c+a*d+b*(d:ℚ)*(d-k-2:ℚ),fun p hp => ?_⟩
  rw [show c+a*d+b*(d:ℚ)*(d-k-2:ℚ)+(-a+b*(2-d+k:ℚ))*p.1+(-a-b*(d-k:ℚ))*p.2 =
      c+a*u d p+b*v d k p by unfold v u; ring]
  exact h p hp

theorem top_cases {d : ℕ} {p : Vertex} (hp : p ∈ top d) :
    p = E d ∨ p.1+p.2=(d:ℤ)-1 ∨ p.1+p.2=(d:ℤ)-2 := by
  obtain ⟨hs,ht⟩ := hp
  rcases ((mem_S _ _).mp hs).2.2 with h|h|h
  · exact Or.inr (Or.inr (by omega))
  · exact Or.inr (Or.inl h.1)
  · exact Or.inl h

theorem coarse_top (d : ℕ) {k : ℤ} (hk : (k+(d:ℤ)-1)%4=0) :
    Cuts (top d) (coarse d) (block d k) := by
  apply fan_plane (d:=d) k ((k:ℚ)^2/2) ((2*k+4:ℚ)/2) 0
  intro p hp
  have h := B_line hk (J d p)
  rcases top_cases hp with he|ht|ht
  · subst p
    simp [E, u, v, coarse, block]
  · have he : p ≠ E d := by intro h'; subst p; simp only [E] at ht; omega
    have hq : (p.1:ℚ)+p.2 = (d:ℚ)-1 := by exact_mod_cast ht
    have hu : u d p = 1 := by unfold u; linarith
    have hv : v d k p = (J d p:ℚ)-k := by
      rw [v, hu, J,ite_eq_left ht]
      push_cast
      ring
    rw [hu,hv,coarse,ite_eq_right (by omega),ite_eq_left ht]
    simp only [block,Set.mem_ofPred_eq,he,false_or, ← h.2]
    exact ⟨by linarith only [h.1],by constructor <;> intro h' <;> linarith only [h']⟩
  · have he : p ≠ E d := by intro h'; subst p; simp only [E] at ht; omega
    have hq : (p.1:ℚ)+p.2 = (d:ℚ)-2 := by exact_mod_cast ht
    have hu : u d p = 2 := by unfold u; linarith
    have hv : v d k p = 2*((J d p:ℚ)-k) := by
      rw [v,hu,J,ite_eq_right (by omega)]
      push_cast
      linarith
    rw [hu,hv,coarse,ite_eq_right (by omega),ite_eq_right (by omega)]
    simp only [block,Set.mem_ofPred_eq,he,false_or, ← h.2]
    exact ⟨by linarith only [h.1],by constructor <;> intro h' <;> linarith only [h']⟩

/-- Successive refinements, first by the ridge and then by a block. -/
theorem refine_block {d : ℕ} {W : Finset Vertex} {p q r : Vertex} {U V : Set Vertex}
    (hu : U ⊆ W) (h₀ : Cuts W (ridge d) U) (h₁ : Cuts U (coarse d) V)
    (ht : triSet p q r ⊆ U ∩ V)
    (hf : ∀ᶠ x : ℚ in atTop,
      Cuts (U ∩ V) (fun w => x*fine d w + skew w) (triSet p q r)) :
    ExposesOn d W p q r := by
  have hU := W.finite_toSet.subset hu
  have hm : Cuts U (coarse d) (U ∩ V) := by
    obtain ⟨a,b,c,h⟩ := h₁
    refine ⟨a,b,c,fun w hw => ?_⟩
    simpa only [Set.mem_inter_iff,hw,true_and] using h w hw
  have hs : triSet p q r ⊆ W := fun w hw => hu (ht hw).1
  filter_upwards [hf] with x hx
  filter_upwards [Cuts.refine hU hm ht hx] with y hy
  filter_upwards [Cuts.refine W.finite_toSet h₀ (fun w hw => (ht hw).1) hy] with z hz
  exact ⟨hs (Or.inl rfl),hs (Or.inr (Or.inl rfl)),hs (Or.inr (Or.inr rfl)),hz⟩

end Arnold1983_5.Plane.OddFan
