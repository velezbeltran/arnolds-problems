module
public import PlanePatchBase

/-! # Local data for signed trinomial models -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane

structure Seed (S : Finset Vertex) (H : Vertex → ℚ) (c : Vertex → ℝ) (peak : Prop) where
  a : Vertex
  b : Vertex
  d : Vertex
  x : Pt
  ab : a ≠ b
  ad : a ≠ d
  bd : b ≠ d
  face : Exposed S H a b d
  nx : x 0 ≠ 0
  ny : x 1 ≠ 0
  good : Good (tri c a b d) x peak

def Seed.vertices {S H c peak} (s : Seed S H c peak) : Finset Vertex := {s.a,s.b,s.d}

def Seeds (S : Finset Vertex) (H : Vertex → ℚ) (c : Vertex → ℝ) (peak : Prop) (k : ℕ) : Prop :=
  ∃ z : Fin k → Seed S H c peak, ∀ i j, (z i).vertices = (z j).vertices → (z i).x = (z j).x → i = j

end Arnold1983_5.Plane
