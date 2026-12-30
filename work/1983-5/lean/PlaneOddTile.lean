module
public import PlaneOddBase
public import PlaneTile

/-! # Signs of the unit triangles below the upper fan

The two intercepts of the slanted edge may carry arbitrary positive
coefficients. Every other coefficient has the sign of the even construction.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan

open Heights Tiles
variable {U : Finset Vertex} {d : ℕ} {s : ℤ} {a b : ℝ} {H : Vertex → ℚ} {p q t : Vertex}

def palette (d : ℕ) (s : ℤ) (a b : ℝ) (w : Vertex) : ℝ :=
  if w = Q d s then a else if w = E d then b else Tiles.color d w

def color (d : ℕ) (a b : ℝ) := palette d 0 a b

def Positive (U : Finset Vertex) := ∀ p ∈ U, 0 ≤ p.1 ∧ 0 ≤ p.2

private lemma nz (ha : 0 < a) (hb : 0 < b) (d : ℕ) (p : Vertex) : palette d s a b p ≠ 0 := by
  unfold palette Tiles.color
  split_ifs
  · exact ha.ne'
  · exact hb.ne'
  · norm_num
  · norm_num

private lemma pos (ha : 0 < a) (hb : 0 < b) (h : ¬(EvenV p ∧ boundary d p)) :
    0 < palette d s a b p := by
  unfold palette Tiles.color
  split_ifs <;> first | assumption | norm_num

private lemma neg (he : d % 2 = 1) (h : EvenV p ∧ boundary d p) :
    palette d s a b p < 0 := by
  have hq : p ≠ Q d s := by
    rintro rfl
    simp only [EvenV,Q] at h
    omega
  have hx : p ≠ E d := by
    rintro rfl
    simp only [EvenV,E] at h
    omega
  simp [palette,Tiles.color,hq,hx,h]

lemma reverse (e : Exposed U H p q t) : Exposed U H p t q := by
  obtain ⟨hp,hq,ht,u,v,h,hh⟩ := e
  refine ⟨hp,ht,hq,u,v,h,fun w hw => ?_⟩
  simpa only [or_comm] using hh w hw

private lemma quadrant (hU : Positive U) (e : Exposed U H p q t) :
    0 ≤ p.1 ∧ 0 ≤ p.2 ∧ 0 ≤ q.1 ∧ 0 ≤ q.2 ∧ 0 ≤ t.1 ∧ 0 ≤ t.2 := by
  have hp := hU p e.1
  have hq := hU q e.2.1
  have ht := hU t e.2.2.1
  exact ⟨hp.1,hp.2,hq.1,hq.2,ht.1,ht.2⟩

lemma peak (hU : Positive U) (ha : 0 < a) (hb : 0 < b) (he : d % 2 = 1)
    (e : Exposed U H p q t)
    (hu : ¬boundary d p)
    (hs : 0 < cross q t ∧ cross t p < 0 ∧ cross p q < 0)
    (hd : cross p q + cross q t + cross t p = 1)
    (hp : EvenV p ∨ (EvenV q ∧ boundary d q) ∨ (EvenV t ∧ boundary d t) ∨
      (EvenV (p+q+t) ∧ ¬EvenV q ∧ ¬EvenV t)) :
    Tile U H (palette d s a b) p True 1 := by
  have hpos := pos (s := s) ha hb (p := p) (d := d) (fun h => hu h.2)
  refine ⟨q,t,e,⟨quadrant hU e,⟨nz ha hb _ _,nz ha hb _ _,nz ha hb _ _⟩,
    ⟨hs.1.ne',hs.2.1.ne,hs.2.2.ne⟩,by simpa using hd,fun _ => hs,Or.inl ⟨rfl,fun _ => ?_⟩⟩,
    fun h => (h trivial).elim⟩
  rcases hp with h | h | h | ⟨h,hq,ht⟩
  · exact Or.inl ⟨h,hpos⟩
  · exact Or.inr (Or.inl ⟨h.1,neg he h⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨h.1,neg he h⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨h,mul_pos
      (mul_pos hpos (pos ha hb (fun f => hq f.1))) (pos ha hb (fun f => ht f.1))⟩))

lemma saddle (hU : Positive U) (ha : 0 < a) (hb : 0 < b)
    (e : Exposed U H p q t)
    (hs : cross q t < 0 ∧ 0 < cross t p ∧ 0 < cross p q)
    (hd : cross p q + cross q t + cross t p = 1) :
    Tile U H (palette d s a b) p False 1 := by
  exact ⟨q,t,e,⟨quadrant hU e,⟨nz ha hb _ _,nz ha hb _ _,nz ha hb _ _⟩,
    ⟨hs.1.ne,hs.2.1.ne',hs.2.2.ne'⟩,by simpa using hd,False.elim,
    Or.inl ⟨rfl,False.elim⟩⟩,fun _ => hs⟩

local macro "tile_arith" : tactic =>
  `(tactic| (all_goals simp only [cross,EvenV,boundary,east,north,both,diag,Prod.fst_add,
      Prod.snd_add,Prod.fst_neg,Prod.snd_neg]; all_goals ring_nf; all_goals omega))

set_option maxHeartbeats 1500000 in
theorem lower_peak (hU : Positive U) (ha : 0 < a) (hb : 0 < b) (he : d % 2 = 1)
    (hx : 0 < p.1) (hy : 0 < p.2) (hi : p.1+p.2 < (d:ℤ)-2)
    (e : Exposed U H p (first (d-1) p) (second (d-1) p)) :
    Tile U H (palette d s a b) p True 1 := by
  unfold first second offsets at e
  rw [ite_eq_right (by omega)] at e
  split_ifs at e
  · apply peak hU ha hb he e; tile_arith
  · apply peak hU ha hb he (reverse e); tile_arith
  · apply peak hU ha hb he (reverse e); tile_arith
  · apply peak hU ha hb he e; tile_arith
  · apply peak hU ha hb he e; tile_arith
  · apply peak hU ha hb he (reverse e); tile_arith
  · apply peak hU ha hb he e; tile_arith

set_option maxHeartbeats 1000000 in
theorem lower_saddle (hU : Positive U) (ha : 0 < a) (hb : 0 < b)
    (hx : 0 < p.1) (hy : 0 < p.2) (hi : p.1+p.2 ≤ (d:ℤ)-2)
    (e : Exposed U H p (sfirst (d-1) p) (ssecond (d-1) p)) :
    Tile U H (palette d s a b) p False 1 := by
  unfold sfirst ssecond saddleOffsets at e
  rw [ite_eq_right (by omega)] at e
  split_ifs at e
  · apply saddle hU ha hb e; tile_arith
  · apply saddle hU ha hb e; tile_arith
  · apply saddle hU ha hb e; tile_arith
  · apply saddle hU ha hb e; tile_arith
  · apply saddle hU ha hb (reverse e); tile_arith
  · apply saddle hU ha hb (reverse e); tile_arith
  · apply saddle hU ha hb e; tile_arith
  · apply saddle hU ha hb (reverse e); tile_arith

end Arnold1983_5.Plane.OddFan
