module
public import PlaneTile
public import PlaneSeeds
public import PlaneTri

/-! # Distinct local models from the oriented triangles -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Tiles

variable {S : Finset Vertex} {H : Vertex → ℚ} {c : Vertex → ℝ}
variable {a b t x y z : Vertex} {k l : ℕ} {peak peak' : Prop}

def Orient (a b t : Vertex) (peak : Prop) : Prop :=
  0 < cross a b + cross b t + cross t a ∧
    ((peak ∧ 0 < cross b t ∧ cross t a < 0 ∧ cross a b < 0) ∨
      (¬peak ∧ cross b t < 0 ∧ 0 < cross t a ∧ 0 < cross a b))

private lemma self (a : Vertex) : cross a a = 0 := by
  unfold cross; ring

private lemma skew (a b : Vertex) : cross a b = -cross b a := by
  unfold cross; ring

/-- A face identifies its apex and its inward or outward direction. -/
private lemma apex (f : ({a,b,t} : Finset Vertex) = {x,y,z})
    (o : Orient a b t peak) (q : Orient x y z peak') :
    a = x ∧ (peak ↔ peak') := by
  have h (u : Vertex) (hu : u ∈ ({x,y,z} : Finset Vertex)) : u = a ∨ u = b ∨ u = t := by
    rw [← f] at hu
    simpa only [Finset.mem_insert,Finset.mem_singleton] using hu
  have hx := h x (by simp)
  have hy := h y (by simp)
  have hz := h z (by simp)
  have ax := skew a b
  have bx := skew b t
  have tx := skew t a
  have aa := self a
  have bb := self b
  have tt := self t
  unfold Orient at o q
  grind


private lemma separated (h : cross a b ≠ 0) : a ≠ b := by
  rintro rfl
  exact h (self a)

private lemma block (h : Tile S H c a peak k) :
    ∃ z : Fin k → Seed S H c peak,
      (∀ i, (z i).a = a ∧ Orient (z i).a (z i).b (z i).d peak) ∧
        Function.Injective (fun i => (z i).x) := by
  obtain ⟨b,t,e,tile,inward⟩ := h
  obtain ⟨x,hx,good⟩ := tri_witness tile
  obtain ⟨_,_,⟨hbt,hta,hab⟩,area,outward,hk⟩ := tile
  have o : Orient a b t peak := by
    refine ⟨?_,?_⟩
    · rcases hk with hk | hk <;> omega
    · by_cases hp : peak
      · exact Or.inl ⟨hp,outward hp⟩
      · exact Or.inr ⟨hp,inward hp⟩
  exact ⟨fun i => ⟨a,b,t,x i,separated hab,(separated hta).symm,separated hbt,e,
    (good i).1,(good i).2.1,(good i).2.2⟩,fun _ => ⟨rfl,o⟩,hx⟩

def Family (S : Finset Vertex) (H : Vertex → ℚ) (c : Vertex → ℝ)
    (peak : Prop) (k : ℕ) : Prop :=
  ∃ z : Fin k → Seed S H c peak, (∀ i, Orient (z i).a (z i).b (z i).d peak) ∧
    ∀ i j, (z i).vertices = (z j).vertices → (z i).x = (z j).x → i = j

lemma Family.seeds (h : Family S H c peak k) : Seeds S H c peak k := by
  obtain ⟨z,_,hz⟩ := h
  exact ⟨z,hz⟩

theorem family (V : Finset Vertex) (n : Vertex → ℕ)
    (h : ∀ a ∈ V, Tile S H c a peak (n a)) : Family S H c peak (∑ a ∈ V, n a) := by
  classical
  choose z hz hi using (fun a : V => block (h a a.property))
  let I := Σ a : V, Fin (n a)
  have card : Fintype.card I = ∑ a ∈ V, n a := by
    simp only [I, Fintype.card_sigma, Fintype.card_fin]
    exact Finset.sum_attach V n
  let e := (Fintype.equivFinOfCardEq card).symm
  let f : I → Seed S H c peak := fun i => z i.1 i.2
  have inj : ∀ i j, (f i).vertices = (f j).vertices → (f i).x = (f j).x → i = j := by
    rintro ⟨a,i⟩ ⟨b,j⟩ hv hx
    have hab : (z a i).a = (z b j).a := (apex hv (hz a i).2 (hz b j).2).1
    rw [(hz a i).1,(hz b j).1] at hab
    have he : a = b := Subtype.ext hab
    subst b
    have he' : i = j := hi a hx
    rw [he']
  exact ⟨f ∘ e,fun i => (hz _ _).2,fun i j hv hx => e.injective (inj (e i) (e j) hv hx)⟩

private def weak (s : Seed S H c True) : Seed S H c False :=
  ⟨s.a,s.b,s.d,s.x,s.ab,s.ad,s.bd,s.face,s.nx,s.ny,⟨s.good.1,s.good.2.1,False.elim⟩⟩

theorem merge (h : Family S H c True k) (g : Family S H c False l) :
    Seeds S H c False (k+l) := by
  obtain ⟨z,oz,hz⟩ := h
  obtain ⟨w,ow,hw⟩ := g
  let f : Fin k ⊕ Fin l → Seed S H c False := Sum.elim (weak ∘ z) w
  have disjoint (i : Fin k) (j : Fin l) : (z i).vertices ≠ (w j).vertices :=
    fun he => (apex he (oz i) (ow j)).2.mp trivial
  have inj : ∀ i j, (f i).vertices = (f j).vertices → (f i).x = (f j).x → i = j := by
    rintro (i|i) (j|j) hv hx
    · exact congrArg Sum.inl (hz i j hv hx)
    · exact (disjoint i j hv).elim
    · exact (disjoint j i hv.symm).elim
    · exact congrArg Sum.inr (hw i j hv hx)
  let e := (Fintype.equivFinOfCardEq (show Fintype.card (Fin k ⊕ Fin l) = k+l by simp)).symm
  exact ⟨f ∘ e,fun i j hv hx => e.injective (inj (e i) (e j) hv hx)⟩

end Arnold1983_5.Plane.Tiles
