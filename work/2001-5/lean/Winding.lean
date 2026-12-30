module
public import Model
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Detecting infinitely many loop classes by a cyclic symmetry

The observable takes values on the circle and is multiplied by a fixed
nonidentity phase under a finite-order symmetry. A path to the rotated
point has nonzero angular displacement. Concatenating translated copies
closes the path without cancelling that displacement.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open unitInterval
variable {X : Type*} [TopologicalSpace X] {f : X → Circle}
variable {x y z : X} {d e : ℝ}

def Move (f : X → Circle) (x y : X) (d : ℝ) : Prop :=
  ∀ a : ℝ, Circle.exp a = f x →
    ∃ (γ : Path x y) (L : Path a (a+d)), ∀ t, Circle.exp (L t) = f (γ t)

theorem Move.zero (f : X → Circle) (x : X) : Move f x x 0 := by
  intro a ha
  exact ⟨Path.refl _, (Path.refl a).cast rfl (add_zero a), fun _ => ha⟩

theorem Move.trans (h : Move f x y d) (k : Move f y z e) : Move f x z (d+e) := by
  intro a ha
  obtain ⟨γ,L,hl⟩ := h a ha
  obtain ⟨η,M,hm⟩ := k (a+d) (by simpa using hl 1)
  refine ⟨γ.trans η,(L.trans M).cast rfl (add_assoc a d e).symm,fun t => ?_⟩
  rw [Path.cast_coe, Path.trans_apply, Path.trans_apply]
  split
  · exact hl _
  · exact hm _

theorem Move.rotate {g : X → X} (h : Move f x y d) (hg : Continuous g) {u : Circle}
    (hu : ∀ z, f (g z) = u * f z) : Move f (g x) (g y) d := by
  intro a ha
  obtain ⟨b,hb⟩ := Circle.exp_surjective u
  obtain ⟨γ,L,hl⟩ := h (a-b) (by rw [Circle.exp_sub,ha,hu,hb,mul_div_cancel_left])
  let shift : ℝ → ℝ := fun t => t+b
  have hc : Continuous shift := by unfold shift; fun_prop
  refine ⟨γ.map hg,(L.map hc).cast (by unfold shift; ring) (by unfold shift; ring),fun t => ?_⟩
  change Circle.exp (L t + b) = f (g (γ t))
  rw [Circle.exp_add,hl,hb,hu,mul_comm]

theorem Move.iterate {g : X → X} (h : Move f x (g x) d) (hg : Continuous g)
    {u : Circle} (hu : ∀ z, f (g z) = u * f z) (n : ℕ) : Move f x (g^[n] x) (n*d) := by
  induction n with
  | zero => simpa using Move.zero f x
  | succ n ih =>
    rw [Function.iterate_succ_apply',Nat.cast_succ,add_mul,one_mul,add_comm]
    exact h.trans (ih.rotate hg hu)

theorem exists_move (hf : Continuous f) (h : Joined x y) (hne : f y ≠ f x) :
    ∃ d, d ≠ 0 ∧ Move f x y d := by
  obtain ⟨γ⟩ := h
  obtain ⟨b,hb⟩ := Circle.exp_surjective (f x)
  let F := (γ.map hf).toContinuousMap
  have h0 : F 0 = Circle.exp b := (γ.map hf).source.trans hb.symm
  let L := Circle.isCoveringMap_exp.liftPath F b h0
  have hl (t : I) : Circle.exp (L t) = f (γ t) :=
    congrFun (Circle.isCoveringMap_exp.liftPath_lifts F b h0) t
  have hl0 : L 0 = b := Circle.isCoveringMap_exp.liftPath_zero F b h0
  refine ⟨L 1 - b,sub_ne_zero.mpr ?_,?_⟩
  · intro he
    exact hne (by simpa [he,hb] using (hl 1).symm)
  intro a ha
  have hL : Continuous (fun t => L t - b + a) := by fun_prop
  refine ⟨γ, ⟨⟨_,hL⟩,?_,?_⟩,fun t => ?_⟩
  · change L 0 - b + a = a
    rw [hl0]; ring
  · exact add_comm _ _
  · change Circle.exp (L t - b + a) = _
    rw [Circle.exp_add,Circle.exp_sub,hl,ha,hb,div_mul_cancel]

private theorem lift_final (hf : Continuous f) {a b : ℝ} (ha : Circle.exp a = f x)
    {γ : Path x y} {L : Path a b} (hl : ∀ t, Circle.exp (L t) = f (γ t)) :
    Circle.isCoveringMap_exp.liftPath (γ.map hf).toContinuousMap a
      ((γ.map hf).source.trans ha.symm) 1 = b := by
  have he : L.toContinuousMap = Circle.isCoveringMap_exp.liftPath (γ.map hf).toContinuousMap a
      ((γ.map hf).source.trans ha.symm) :=
    (Circle.isCoveringMap_exp.eq_liftPath_iff' _).mpr ⟨funext hl,L.source⟩
  rw [← he]
  exact L.target

theorem Move.infinite (h : Move f x x d) (hd : d ≠ 0) (hf : Continuous f) :
    Infinite (Path.Homotopic.Quotient x x) := by
  obtain ⟨a,ha⟩ := Circle.exp_surjective (f x)
  have hrep (j : ℕ) : Move f x x (j*d) := by
    induction j with
    | zero => simpa using Move.zero f x
    | succ j ih => rw [Nat.cast_succ,add_mul,one_mul]; exact ih.trans h
  choose γ L he using fun j => hrep j a ha
  apply Infinite.of_injective (fun j => Path.Homotopic.Quotient.mk (γ j))
  intro i j hij
  have hh := (Path.Homotopic.Quotient.exact hij).map (⟨f,hf⟩ : C(X,Circle))
  have eq := Circle.isCoveringMap_exp.liftPath_apply_one_eq_of_homotopicRel
    (γ₀ := ((γ i).map hf).toContinuousMap) (γ₁ := ((γ j).map hf).toContinuousMap)
    hh a (((γ i).map hf).source.trans ha.symm) (((γ j).map hf).source.trans ha.symm)
  rw [lift_final hf ha (he i),lift_final hf ha (he j)] at eq
  exact Nat.cast_injective (R := ℝ) (mul_right_cancel₀ hd (add_left_cancel eq))

theorem Move.pullback {Y : Type*} [TopologicalSpace Y] (h : Move f x x d) (e : Y ≃ₜ X) :
    Move (f ∘ e) (e.symm x) (e.symm x) d := by
  intro a ha
  obtain ⟨γ,L,hl⟩ := h a (by simpa using ha)
  refine ⟨γ.map e.symm.continuous,L,fun t => ?_⟩
  change Circle.exp (L t) = f (e (e.symm (γ t)))
  rw [e.apply_symm_apply,hl]

theorem cyclic_loop {g : X → X} {u : Circle} {N : ℕ} (hN : 0 < N)
    (hf : Continuous f) (hg : Continuous g) (hu : ∀ z, f (g z) = u * f z)
    (hne : u ≠ 1) (h : Joined x (g x)) (hx : g^[N] x = x) : ∃ d, d ≠ 0 ∧ Move f x x d := by
  have he : f (g x) ≠ f x := by
    rw [hu]
    exact fun h' => hne (mul_right_cancel (h'.trans (one_mul _).symm))
  obtain ⟨d,hd,hm⟩ := exists_move hf h he
  exact ⟨N*d,mul_ne_zero (by positivity) hd,by simpa only [hx] using hm.iterate hg hu N⟩

end Arnold2001_5
