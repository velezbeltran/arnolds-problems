module
public import PlaneHeightBase
public import PlaneTriData

/-! # Signed faces of the even-degree construction

Each positive lattice point below the top row labels an outward triangle.
Each positive point of the support, including the top row, labels an inward
triangle. We orient all faces with positive determinant.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Tiles
open Heights
variable {S : Finset Vertex} {H : Vertex → ℚ} {c : Vertex → ℝ}
variable {a b t : Vertex} {d k : ℕ}

def Tile (S : Finset Vertex) (H : Vertex → ℚ) (c : Vertex → ℝ)
    (a : Vertex) (peak : Prop) (k : ℕ) : Prop :=
  ∃ b t, Exposed S H a b t ∧ TriHyp c a b t k peak ∧
    (¬peak → cross b t < 0 ∧ 0 < cross t a ∧ 0 < cross a b)

def boundary (d : ℕ) (a : Vertex) : Prop :=
  a.1 = 0 ∨ a.2 = 0 ∨ a.1 + a.2 = (d:ℤ)

def color (d : ℕ) (a : Vertex) : ℝ := by
  classical
  exact if EvenV a ∧ boundary d a then -1 else 1

def twice (d : ℕ) (a : Vertex) : Prop :=
  a.1 + a.2 = (d:ℤ)-1 ∧ (a.1 % 2 = 1 ∨ a.1 = (d:ℤ)-2)

def weight (d : ℕ) (a : Vertex) : ℕ := by
  classical
  exact if twice d a then 2 else 1

private lemma nz (d : ℕ) (a : Vertex) : color d a ≠ 0 := by
  unfold color
  split <;> norm_num

private lemma pos (h : ¬(EvenV a ∧ boundary d a)) : 0 < color d a := by
  simp [color, h]

private lemma neg (h : EvenV a ∧ boundary d a) : color d a < 0 := by
  simp [color, h]

private lemma reverse (e : Exposed S H a b t) : Exposed S H a t b := by
  obtain ⟨ha,hb,ht,u,v,h,hh⟩ := e
  refine ⟨ha,ht,hb,u,v,h,fun w hw => ?_⟩
  simpa only [or_comm] using hh w hw

private lemma quadrant (e : Exposed (support d) H a b t) :
    0 ≤ a.1 ∧ 0 ≤ a.2 ∧ 0 ≤ b.1 ∧ 0 ≤ b.2 ∧ 0 ≤ t.1 ∧ 0 ≤ t.2 := by
  have ha := (mem_support d a).mp e.1
  have hb := (mem_support d b).mp e.2.1
  have ht := (mem_support d t).mp e.2.2.1
  exact ⟨ha.1,ha.2.1,hb.1,hb.2.1,ht.1,ht.2.1⟩

private lemma unitTile (e : Exposed (support d) H a b t)
    (ha : ¬boundary d a) (hw : ¬twice d a)
    (hs : 0 < cross b t ∧ cross t a < 0 ∧ cross a b < 0)
    (hd : cross a b + cross b t + cross t a = 1)
    (hp : EvenV a ∨ (EvenV b ∧ boundary d b) ∨ (EvenV t ∧ boundary d t) ∨
      (EvenV (a+b+t) ∧ ¬EvenV b ∧ ¬EvenV t)) :
    Tile (support d) H (color d) a True (weight d a) := by
  have hapos := pos (a := a) (d := d) (fun h => ha h.2)
  rw [show weight d a = 1 by simp [weight, hw]]
  refine ⟨b,t,e,⟨quadrant e,⟨nz _ _,nz _ _,nz _ _⟩,
    ⟨hs.1.ne',hs.2.1.ne,hs.2.2.ne⟩,by simpa using hd,fun _ => hs,Or.inl ⟨rfl,fun _ => ?_⟩⟩,
    fun h => (h trivial).elim⟩
  rcases hp with h | h | h | ⟨h,hb,ht⟩
  · exact Or.inl ⟨h,hapos⟩
  · exact Or.inr (Or.inl ⟨h.1,neg h⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨h.1,neg h⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨h,mul_pos
      (mul_pos hapos (pos (fun f => hb f.1))) (pos (fun f => ht f.1))⟩))

private lemma doubleTile (e : Exposed (support d) H a b t)
    (hw : twice d a)
    (hs : 0 < cross b t ∧ cross t a < 0 ∧ cross a b < 0)
    (hd : cross a b + cross b t + cross t a = 2)
    (hp : ¬EvenV a ∧ (EvenV b ∧ boundary d b) ∧ (EvenV t ∧ boundary d t)) :
    Tile (support d) H (color d) a True (weight d a) := by
  rw [show weight d a = 2 by simp [weight, hw]]
  refine ⟨b,t,e,⟨quadrant e,⟨nz _ _,nz _ _,nz _ _⟩,
    ⟨hs.1.ne',hs.2.1.ne,hs.2.2.ne⟩,by simpa using hd,fun _ => hs,Or.inr ?_⟩,fun h => (h trivial).elim⟩
  exact ⟨rfl,trivial,hp.1,hp.2.1.1,hp.2.2.1,neg hp.2.1,neg hp.2.2⟩

private lemma saddleTile (e : Exposed (support d) H a b t)
    (hs : cross b t < 0 ∧ 0 < cross t a ∧ 0 < cross a b)
    (hd : cross a b + cross b t + cross t a = 1) :
    Tile (support d) H (color d) a False 1 := by
  exact ⟨b,t,e,⟨quadrant e,⟨nz _ _,nz _ _,nz _ _⟩,
    ⟨hs.1.ne,hs.2.1.ne',hs.2.2.ne'⟩,by simpa using hd,False.elim,
    Or.inl ⟨rfl,False.elim⟩⟩,fun _ => hs⟩


local macro "tile_arith" : tactic =>
  `(tactic| (all_goals simp only [twice, cross, EvenV, boundary, east, north, both, diag, Prod.fst_add, Prod.snd_add,
      Prod.fst_neg, Prod.snd_neg]; all_goals ring_nf; all_goals omega))

set_option maxHeartbeats 1600000 in
theorem outward (he : d % 2 = 0) (ha : 0 < a.1) (hb : 0 < a.2)
    (hi : a.1 + a.2 < (d:ℤ))
    (e : Exposed (support d) H a (first d a) (second d a)) :
    Tile (support d) H (color d) a True (weight d a) := by
  have hu : ¬boundary d a := by unfold boundary; omega
  unfold first second offsets at e
  split_ifs at e
  · apply doubleTile (reverse e); tile_arith
  · apply doubleTile (reverse e); tile_arith
  · apply unitTile (reverse e) hu; tile_arith
  · apply unitTile e hu; tile_arith
  · apply unitTile (reverse e) hu; tile_arith
  · apply unitTile (reverse e) hu; tile_arith
  · apply unitTile e hu; tile_arith
  · apply unitTile e hu; tile_arith
  · apply unitTile (reverse e) hu; tile_arith
  · apply unitTile e hu; tile_arith

set_option maxHeartbeats 1000000 in
theorem inward (ha : 0 < a.1) (hb : 0 < a.2)
    (e : Exposed (support d) H a (sfirst d a) (ssecond d a)) :
    Tile (support d) H (color d) a False 1 := by
  unfold sfirst ssecond saddleOffsets at e
  split_ifs at e
  · apply saddleTile e; tile_arith
  · apply saddleTile e; tile_arith
  · apply saddleTile e; tile_arith
  · apply saddleTile e; tile_arith
  · apply saddleTile e; tile_arith
  · apply saddleTile (reverse e); tile_arith
  · apply saddleTile (reverse e); tile_arith
  · apply saddleTile e; tile_arith
  · apply saddleTile (reverse e); tile_arith

end Arnold1983_5.Plane.Tiles
