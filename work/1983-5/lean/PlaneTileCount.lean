module
public import PlaneTilePack

/-! # Counting the faces and their real critical points -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Tiles

open Heights Finset
open scoped Classical
variable {d : ℕ}

def inner (d : ℕ) : Finset Vertex :=
  (support d).filter fun a => 0 < a.1 ∧ 0 < a.2 ∧ a.1 + a.2 < (d : ℤ)

def edge (d : ℕ) : Finset Vertex :=
  (support d).filter fun a => 0 < a.1 ∧ 0 < a.2 ∧ a.1 + a.2 = (d : ℤ)

lemma mem_inner (a : Vertex) :
    a ∈ inner d ↔ 0 < a.1 ∧ 0 < a.2 ∧ a.1 + a.2 < (d : ℤ) := by
  rw [inner,mem_filter,mem_support]
  omega

lemma mem_edge (a : Vertex) :
    a ∈ edge d ↔ 0 < a.1 ∧ 0 < a.2 ∧ a.1 + a.2 = (d : ℤ) ∧ a.1 % 2 = 0 := by
  rw [edge,mem_filter,mem_support]
  omega

lemma triangle_card (d : ℕ) : (inner d).card * 2 = (d-1)*(d-2) := by
  let V : Finset (Σ _ : ℕ, ℕ) := (range (d-1)).sigma range
  have h : V.card = (inner d).card := by
    apply card_bij (fun i _ => ((i.2:ℤ)+1,(i.1:ℤ)-i.2))
    · rintro ⟨i,j⟩ hij
      simp only [V, mem_sigma, mem_range] at hij
      rw [mem_inner]
      dsimp
      omega
    · rintro ⟨i,j⟩ _ ⟨k,l⟩ _ he
      simp only [Prod.mk.injEq] at he
      rw [show i = k by omega,show j = l by omega]
    · intro a ha
      rw [mem_inner] at ha
      refine ⟨⟨(a.1 + a.2 - 1).toNat,(a.1 - 1).toNat⟩,?_,?_⟩
      · simp only [V,mem_sigma,mem_range]
        omega
      · exact Prod.ext (by dsimp; omega) (by dsimp; omega)
  rw [←h]
  simp only [V,card_sigma,card_range,sum_range_id_mul_two]
  rw [Nat.sub_sub]

private lemma edge_card (he : d % 2 = 0) : (edge d).card = d/2-1 := by
  rw [← card_range (d/2-1)]
  symm
  apply card_bij (fun (i : ℕ) _ => (2*(i:ℤ)+2,(d:ℤ)-2*(i:ℤ)-2))
  · intro i hi
    rw [mem_range] at hi
    rw [mem_edge]
    dsimp
    omega
  · intro i _ j _ hij
    simp only [Prod.mk.injEq] at hij
    omega
  · intro a ha
    rw [mem_edge] at ha
    exact ⟨a.1.toNat/2-1,mem_range.mpr (by omega),Prod.ext (by dsimp; omega) (by dsimp; omega)⟩

private def topX (d i : ℕ) : ℤ :=
  if 2*(i:ℤ)+2 = d then (d:ℤ)-2 else 2*(i:ℤ)+1

private lemma twice_card (hd : 4 ≤ d) (he : d % 2 = 0) :
    ((inner d).filter (twice d)).card = d/2 := by
  rw [← card_range (d/2)]
  symm
  apply card_bij (fun i _ => (topX d i,(d:ℤ)-1-topX d i))
  · intro i hi
    rw [mem_range] at hi
    rw [mem_filter,mem_inner]
    simp only [twice,topX]
    split <;> omega
  · intro i _ j _ hij
    simp only [Prod.mk.injEq,topX] at hij
    split_ifs at hij <;> omega
  · intro a ha
    rw [mem_filter,mem_inner,twice] at ha
    refine ⟨a.1.toNat/2,mem_range.mpr (by omega),?_⟩
    have hx : topX d (a.1.toNat/2) = a.1 := by
      unfold topX
      split <;> omega
    rw [hx]
    exact Prod.ext rfl (by dsimp; omega)


private lemma peak_count (hd : 4 ≤ d) (he : d % 2 = 0) :
    ∑ a ∈ inner d, weight d a = (inner d).card + d / 2 := by
  rw [← twice_card hd he,card_filter]
  have hw (a : Vertex) : weight d a = 1 + if twice d a then 1 else 0 := by
    unfold weight
    split <;> rfl
  simp only [hw,sum_add_distrib,sum_const,nsmul_eq_mul,Nat.cast_id,mul_one]

private lemma saddle_count (he : d % 2 = 0) :
    ∑ _a ∈ inner d ∪ edge d, 1 = (inner d).card + (d / 2 - 1) := by
  have h : Disjoint (inner d) (edge d) := by
    apply disjoint_left.mpr
    intro a ha hb
    rw [mem_inner] at ha
    rw [mem_edge] at hb
    omega
  simp only [sum_const,nsmul_eq_mul,Nat.cast_id,mul_one,card_union_of_disjoint h,edge_card he]

lemma totals (hd : 4 ≤ d) (he : d % 2 = 0) :
    (∑ a ∈ inner d, weight d a) = target d ∧
    (∑ a ∈ inner d, weight d a) + (∑ _a ∈ inner d ∪ edge d, 1) = (d-1)^2 := by
  rw [peak_count hd he,saddle_count he,target,ite_eq_right (by omega)]
  have ht := triangle_card d
  have hs : (d-1)^2 = (d-1)*(d-2) + (d-1) := by
    rw [← Nat.mul_succ,show (d-2).succ = d-1 by omega,pow_two]
  omega


def Exposure (d : ℕ) : Prop :=
  ∃ H : Vertex → ℚ,
    (∀ a : Vertex, 0 < a.1 → 0 < a.2 → a.1 + a.2 < (d:ℤ) →
      Exposed (support d) H a (first d a) (second d a)) ∧
    (∀ a : Vertex, 0 < a.1 → 0 < a.2 → a ∈ support d →
      Exposed (support d) H a (sfirst d a) (ssecond d a))

theorem even_seeds_of (hd : 4 ≤ d) (he : d % 2 = 0)
    (exposed : Exposure d) :
    ∃ S H c, (∀ a ∈ S, 0 ≤ a.1 ∧ 0 ≤ a.2 ∧ a.1 + a.2 ≤ (d:ℤ)) ∧
      Seeds S H c True (target d) ∧ Seeds S H c False ((d-1)^2) := by
  obtain ⟨H,outFace,inFace⟩ := exposed
  have outTile (a : Vertex) (ha : a ∈ inner d) :
      Tile (support d) H (color d) a True (weight d a) := by
    obtain ⟨hx,hy,ht⟩ := (mem_inner a).mp ha
    exact outward he hx hy ht (outFace a hx hy ht)
  have inTile (a : Vertex) (ha : a ∈ inner d ∪ edge d) :
      Tile (support d) H (color d) a False 1 := by
    simp only [mem_union,inner,edge,mem_filter] at ha
    rcases ha with ⟨hs,hx,hy,_⟩ | ⟨hs,hx,hy,_⟩ <;>
      exact inward hx hy (inFace a hx hy hs)
  have peaks := family (inner d) (weight d) outTile
  have saddles := family (inner d ∪ edge d) (fun _ => 1) inTile
  obtain ⟨hp,hall⟩ := totals hd he
  refine ⟨support d,H,color d,?_,hp ▸ peaks.seeds,hall ▸ merge peaks saddles⟩
  intro a ha
  obtain ⟨hx,hy,ht,_⟩ := (mem_support d a).mp ha
  exact ⟨hx,hy,ht⟩

end Arnold1983_5.Plane.Tiles
