module
public import PlanePatchBase
public import Mathlib.Data.Int.Interval

/-! # Exponents and triangles of the even-degree example -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights

def support (d : ℕ) : Finset Vertex :=
  ((Finset.Icc 0 (d:ℤ)) ×ˢ (Finset.Icc 0 (d:ℤ))).filter fun p =>
    p.1 + p.2 ≤ (d:ℤ) ∧ (p.1 + p.2 = (d:ℤ) → p.1 % 2 = 0)

theorem mem_support (d : ℕ) (p : Vertex) :
    p ∈ support d ↔ 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ (d:ℤ) ∧
      (p.1 + p.2 = (d:ℤ) → p.1 % 2 = 0) := by
  simp only [support, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
  omega

def east : Vertex := (1,0)
def north : Vertex := (0,1)
def diag : Vertex := (1,-1)
def both : Vertex := (1,1)

def offsets (d : ℕ) (p : Vertex) : Vertex × Vertex :=
  if p.1+p.2 = (d:ℤ)-1 then
    if p.1%2 = 1 then ((-1,2),east)
    else if p.1 = (d:ℤ)-2 then (north,(2,-1))
    else (north,diag)
  else if p.1%2 = 1 then
    if p.2%2 = 1 then (east,north)
    else if p.1 < p.2 then (north,both) else (north,diag)
  else if p.2%2 = 1 then
    if p.1 ≤ p.2+1 then (east,-diag) else (east,both)
  else if p.1 ≤ p.2 then (north,diag) else (east,-diag)

def saddleOffsets (d : ℕ) (p : Vertex) : Vertex × Vertex :=
  if p.1+p.2 = (d:ℤ) then (-east,-north)
  else if p.1%2 = 1 then
    if p.2%2 = 1 ∨ p.1 = 1 then (-east,-north)
    else if p.1-1 ≤ p.2 then (-diag,-north) else (-east,-both)
  else if p.2%2 = 1 then
    if p.2 = 1 then (-east,-north)
    else if p.1 ≤ p.2-1 then (-north,-both) else (diag,-east)
  else if p.1 ≤ p.2 then (-east,diag) else (-north,-diag)

def first (d : ℕ) (p : Vertex) := p + (offsets d p).1
def second (d : ℕ) (p : Vertex) := p + (offsets d p).2
def sfirst (d : ℕ) (p : Vertex) := p + (saddleOffsets d p).1
def ssecond (d : ℕ) (p : Vertex) := p + (saddleOffsets d p).2

end Arnold1983_5.Plane.Heights
