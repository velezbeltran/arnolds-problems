module
public import PlaneHeightBase

/-! # The lower Newton triangle with intercepts d and d−2

For d congruent to one modulo four, the upper strip is a fan of odd
vertices on the penultimate row. Its remaining interior vertices split
triangles of normalized area three into unit triangles.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan

open Heights
def S (d : ℕ) : Finset Vertex :=
  ((Finset.Icc 0 (d:ℤ)) ×ˢ (Finset.Icc 0 (d:ℤ))).filter fun p =>
    p.1 + p.2 ≤ (d:ℤ)-2 ∨
    (p.1 + p.2 = (d:ℤ)-1 ∧ (d:ℤ) < 2*p.1) ∨ p = ((d:ℤ),0)

def Q (d : ℕ) (i : ℤ) : Vertex := (i,(d:ℤ)-2-i)
def P (d : ℕ) (i : ℤ) : Vertex := (i,(d:ℤ)-1-i)
def E (d : ℕ) : Vertex := ((d:ℤ),0)

theorem mem_S (d : ℕ) (p : Vertex) :
    p ∈ S d ↔ 0 ≤ p.1 ∧ 0 ≤ p.2 ∧
      (p.1 + p.2 ≤ (d:ℤ)-2 ∨
      (p.1 + p.2 = (d:ℤ)-1 ∧ (d:ℤ) < 2*p.1) ∨ p = E d) := by
  simp only [S,E,Finset.mem_filter,Finset.mem_product,Finset.mem_Icc,Prod.ext_iff]
  omega

def Exposure (d : ℕ) : Prop :=
  ∃ H : Vertex → ℚ,
    (∀ p : Vertex, 0 < p.1 → 0 < p.2 → p.1+p.2 < (d:ℤ)-2 →
      Exposed (S d) H p (first (d-1) p) (second (d-1) p)) ∧
    (∀ p : Vertex, 0 < p.1 → 0 < p.2 → p.1+p.2 ≤ (d:ℤ)-2 →
      Exposed (S d) H p (sfirst (d-1) p) (ssecond (d-1) p)) ∧
    (∀ i : ℤ, (d:ℤ) < 2*i → i ≤ (d:ℤ)-2 → i%2 = 1 →
      Exposed (S d) H (P d i) (E d) (Q d (2*i-1-d)) ∧
      (∀ j : ℤ, 2*i-1-d ≤ j → j < 2*i+3-d → j < (d:ℤ)-2 →
        Exposed (S d) H (P d i) (Q d j) (Q d (j+1))) ∧
      (i < (d:ℤ)-2 →
        Exposed (S d) H (P d (i+1)) (E d) (P d i) ∧
        Exposed (S d) H (P d (i+1)) (E d) (Q d (2*i+3-d)) ∧
        Exposed (S d) H (P d i) (P d (i+1)) (Q d (2*i+3-d))))

end Arnold1983_5.Plane.OddFan
