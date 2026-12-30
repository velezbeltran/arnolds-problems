module
public import PlaneMesh

/-! # Combining two systems of exposed faces across a common edge -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Heights

variable {S T U : Finset Vertex} {H K J : Vertex → ℚ} {c e : Vertex → ℝ}
  {p : Prop} {k l m n : ℕ}

def OnSide (U : Finset Vertex) (J : Vertex → ℚ) (e : Vertex → ℝ)
    (p : Prop) (k : ℕ) (S : Finset Vertex) : Prop :=
  ∃ z : Fin k → Mark U J e p, (∀ i, (z i).vertices ⊆ S) ∧
    ∀ i j, (z i).vertices = (z j).vertices → (z i).x = (z j).x → i = j

theorem Atlas.refine (z : Atlas S H c p k) (hs : S ⊆ U) (cut : Cuts (↑U) J (↑S))
    (hc : ∀ w ∈ S, e w = c w)
    (hk : ∃ a b d : ℚ, ∀ w ∈ S, K w = H w + a + b * w.1 + d * w.2) :
    ∀ᶠ t : ℚ in atTop, OnSide U (fun w => t * J w + K w) e p k S := by
  obtain ⟨f,hf⟩ := z
  obtain ⟨a,b,d,hk⟩ := hk
  have step (i : Fin k) : ∀ᶠ t : ℚ in atTop,
      Cuts (↑U) (fun w => t * J w + K w) (↑(f i).vertices) := by
    apply cut.refine U.finite_toSet (show (↑(f i).vertices : Set Vertex) ⊆ ↑S from (f i).sub)
    obtain ⟨u,v,h,hg⟩ := (f i).face
    refine ⟨u+b,v+d,h+a,fun w hw => ?_⟩
    rw [hk w hw,show h+a+(u+b)*w.1+(v+d)*w.2 = (h+u*w.1+v*w.2)+a+b*w.1+d*w.2 by ring]
    simpa only [add_le_add_iff_right,add_left_inj] using hg w hw
  filter_upwards [eventually_all.mpr step] with t ht
  have point (i : Fin k) : Good (model (f i).vertices e) (f i).x p := by
    have eq : model (f i).vertices e = model (f i).vertices c := by
      refine Finset.sum_congr rfl (fun w hw => ?_)
      rw [hc w ((f i).sub hw)]
    rw [eq]
    exact (f i).good
  exact ⟨fun i => ⟨_,_,Finset.Subset.trans (f i).sub hs,(f i).size,ht i,
    (f i).nx,(f i).ny,point i⟩,fun i => (f i).sub,hf⟩

theorem OnSide.merge (s : OnSide U J c p k S) (t : OnSide U J c p l T)
    (h : (S ∩ T).card ≤ 2) : Atlas U J c p (k+l) := by
  obtain ⟨f,sf,hf⟩ := s
  obtain ⟨g,sg,hg⟩ := t
  let w : Fin k ⊕ Fin l → Mark U J c p := Sum.elim f g
  have disjoint (i : Fin k) (j : Fin l) : (f i).vertices ≠ (g j).vertices := by
    intro e
    have sub : (f i).vertices ⊆ S ∩ T := Finset.subset_inter (sf i) (e.symm ▸ sg j)
    exact Nat.not_succ_le_self 2 ((f i).size.trans ((Finset.card_le_card sub).trans h))
  have inj : ∀ i j, (w i).vertices = (w j).vertices → (w i).x = (w j).x → i = j := by
    rintro (i|i) (j|j) hv hx
    · exact congrArg Sum.inl (hf i j hv hx)
    · exact (disjoint i j hv).elim
    · exact (disjoint j i hv.symm).elim
    · exact congrArg Sum.inr (hg i j hv hx)
  exact ⟨w ∘ finSumFinEquiv.symm,fun i j hv hx =>
    finSumFinEquiv.symm.injective (inj _ _ hv hx)⟩

def line (a b h : ℤ) (w : Vertex) := h+a*w.1+b*w.2

theorem Mesh.join {x y : Vertex} (hy : x.1 < y.1)
    (a b h : ℤ) (s : Mesh S c m k) (t : Mesh T e n l)
    (xs : x ∈ S) (ys : y ∈ S) (xt : x ∈ T) (yt : y ∈ T)
    (cx : c x = e x) (cy : c y = e y)
    (ls : ∀ w ∈ S, line a b h w ≤ 0 ∧ (line a b h w = 0 → w = x ∨ w = y))
    (lt : ∀ w ∈ T, 0 ≤ line a b h w ∧ (line a b h w = 0 → w = x ∨ w = y)) :
    ∃ g, Mesh (S ∪ T) g (m+n) (k+l) ∧ (∀ w ∈ S, g w = c w) ∧ (∀ w ∈ T, g w = e w) := by
  have inter (w) (hs : w ∈ S) (ht : w ∈ T) : w = x ∨ w = y :=
    (ls w hs).2 ((ls w hs).1.antisymm (lt w ht).1)
  have card : (S ∩ T).card ≤ 2 := by
    have sub : S ∩ T ⊆ ({x,y} : Finset Vertex) := by
      intro w hw
      obtain ⟨hs,ht⟩ := Finset.mem_inter.mp hw
      simpa only [Finset.mem_insert,Finset.mem_singleton] using inter w hs ht
    exact (Finset.card_le_card sub).trans (Finset.card_le_two)
  let J (w : Vertex) : ℚ := max 0 (line a b h w : ℚ)
  have cutS : Cuts (↑(S ∪ T)) J (↑S) := by
    refine ⟨0,0,0,fun w hw => ?_⟩
    simp only [zero_mul,add_zero,J,le_max_iff,le_refl,true_or,true_and,
      eq_comm (a := (0:ℚ)),max_eq_left_iff,Int.cast_nonpos,Finset.mem_coe]
    constructor
    · intro he
      rcases Finset.mem_union.mp hw with hs|ht
      · exact hs
      rcases (lt w ht).2 (he.antisymm (lt w ht).1) with rfl|rfl
      · exact xs
      · exact ys
    exact fun hw => (ls w hw).1
  have cutT : Cuts (↑(S ∪ T)) J (↑T) := by
    refine ⟨a,b,h,fun w hw => ?_⟩
    rw [show (h:ℚ)+a*w.1+b*w.2 = (line a b h w : ℚ) by simp [line]]
    refine ⟨le_max_right _ _,?_⟩
    unfold J
    rw [eq_comm,max_eq_right_iff,Int.cast_nonneg_iff,Finset.mem_coe]
    constructor
    · intro he
      rcases Finset.mem_union.mp hw with hs|ht
      · rcases (ls w hs).2 ((ls w hs).1.antisymm he) with rfl|rfl
        · exact xt
        · exact yt
      exact ht
    exact fun hw => (lt w hw).1
  obtain ⟨H,hm,hk⟩ := s
  obtain ⟨K,hn,hl⟩ := t
  let g (w : Vertex) := if w ∈ S then c w else e w
  have gs : ∀ w ∈ S, g w = c w := fun w hw => ite_eq_left hw
  have gt : ∀ w ∈ T, g w = e w := by
    intro w hw
    by_cases hs : w ∈ S
    · rw [gs w hs]
      rcases inter w hs hw with rfl|rfl
      · exact cx
      · exact cy
    exact ite_eq_right hs
  let v := ((H y - K y) - (H x - K x)) / ((y.1:ℚ)-x.1)
  let u := H x - K x - v*x.1
  let F (w : Vertex) := if w ∈ S then H w else K w + u + v * w.1
  have hs : ∃ i j r : ℚ, ∀ w ∈ S, F w = H w + i + j * w.1 + r * w.2 :=
    ⟨0,0,0,fun w hw => by simp [F,hw]⟩
  have ht : ∃ i j r : ℚ, ∀ w ∈ T, F w = K w + i + j * w.1 + r * w.2 := by
    refine ⟨u,v,0,fun w hw => ?_⟩
    rw [zero_mul,add_zero]
    by_cases h' : w ∈ S
    · rw [show F w = H w from ite_eq_left h']
      rcases inter w h' hw with hh|hh <;> subst w
      · unfold u; ring
      · have he : (y.1:ℚ) - x.1 ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hy.ne')
        have hv : v * ((y.1:ℚ) - x.1) = (H y - K y) - (H x - K x) := div_mul_cancel₀ _ he
        unfold u
        linarith
    exact ite_eq_right h'
  have lsub : S ⊆ S ∪ T := Finset.subset_union_left
  have rsub : T ⊆ S ∪ T := Finset.subset_union_right
  obtain ⟨t,⟨a,b⟩,c,d⟩ := (((hm.refine lsub cutS gs hs).and (hn.refine rsub cutT gt ht)).and
    ((hk.refine lsub cutS gs hs).and (hl.refine rsub cutT gt ht))).exists
  exact ⟨g,⟨_,a.merge b card,c.merge d card⟩,gs,gt⟩

end Arnold1983_5.Plane
