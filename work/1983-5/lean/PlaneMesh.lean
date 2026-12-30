module
public import PlaneSeeds
public import PlaneHeightLift

/-! # A finite collection of marked stationary points on exposed faces -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane

def model (S : Finset Vertex) (c : Vertex → ℝ) : Poly2 := ∑ w ∈ S, term w (c w)

def BasePoints (f : Poly2) (peak : Prop) (k : ℕ) : Prop :=
  ∃ x : Fin k → Pt, Function.Injective x ∧ ∀ i, x i 0 ≠ 0 ∧ x i 1 ≠ 0 ∧ Good f (x i) peak

structure Mark (S : Finset Vertex) (H : Vertex → ℚ) (c : Vertex → ℝ) (peak : Prop) where
  vertices : Finset Vertex
  x : Pt
  sub : vertices ⊆ S
  size : 3 ≤ vertices.card
  face : Heights.Cuts (↑S) H (↑vertices)
  nx : x 0 ≠ 0
  ny : x 1 ≠ 0
  good : Good (model vertices c) x peak

def Atlas (S : Finset Vertex) (H : Vertex → ℚ) (c : Vertex → ℝ) (peak : Prop) (k : ℕ) : Prop :=
  ∃ z : Fin k → Mark S H c peak, ∀ i j, (z i).vertices = (z j).vertices → (z i).x = (z j).x → i = j

def Mesh (S : Finset Vertex) (c : Vertex → ℝ) (m k : ℕ) : Prop :=
  ∃ H, Atlas S H c True m ∧ Atlas S H c False k

variable {S : Finset Vertex} {H : Vertex → ℚ} {c : Vertex → ℝ} {peak : Prop} {m k : ℕ}

def Seed.mark (z : Seed S H c peak) : Mark S H c peak where
  vertices := z.vertices
  x := z.x
  sub := by
    intro w hw
    simp only [Seed.vertices,Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl|rfl
    · exact z.face.1
    · exact z.face.2.1
    · exact z.face.2.2.1
  size := by simp [Seed.vertices,z.ab,z.ad,z.bd]
  face := by
    obtain ⟨u,v,h,q⟩ := z.face.2.2.2
    exact ⟨u,v,h,fun w hw => by simpa [Seed.vertices] using q w hw⟩
  nx := z.nx
  ny := z.ny
  good := by simpa [model,Seed.vertices,tri,z.ab,z.ad,z.bd,add_assoc] using z.good

theorem Seeds.atlas (z : Seeds S H c peak k) : Atlas S H c peak k := by
  obtain ⟨f,hf⟩ := z
  exact ⟨fun i => (f i).mark,hf⟩

theorem Mesh.of_seeds (a : Seeds S H c True m) (b : Seeds S H c False k) :
    Mesh S c m k := ⟨H,a.atlas,b.atlas⟩

theorem Mesh.single (hs : 3 ≤ S.card)
    (a : BasePoints (model S c) True m) (b : BasePoints (model S c) False k) :
    Mesh S c m k := by
  have aux {p k} (x : BasePoints (model S c) p k) : Atlas S (fun _ => 0) c p k := by
    obtain ⟨f,hf,hg⟩ := x
    refine ⟨fun i => ⟨S,f i,Finset.Subset.refl _,hs,?_,(hg i).1,(hg i).2.1,(hg i).2.2⟩,
      fun _ _ _ h => hf h⟩
    exact ⟨0,0,0,fun w hw => by simp [hw]⟩
  exact ⟨_,aux a,aux b⟩

end Arnold1983_5.Plane
