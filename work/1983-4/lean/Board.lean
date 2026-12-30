module
public import Score
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Order.Interval.Set.Infinite

/-!
# Arnold 1983-4 on the whole real plane

Use lines as sets, allowing arbitrary directions and finite concurrences.
A coloring is constant on connected components of the complement. Two
different components that meet in their closures at a point of exactly
one line must have different colors.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4

variable {n : ℕ}

def IsLine (L : Set Plane) : Prop :=
  ∃ a d c : ℝ, (a ≠ 0 ∨ d ≠ 0) ∧ L = {p | a*p.1 + d*p.2 + c = 0}

def Arrangement (L : Fin n → Set Plane) : Prop :=
  Function.Injective L ∧ ∀ i, IsLine (L i)

def away (L : Fin n → Set Plane) : Set Plane := {p | ∀ i, p ∉ L i}

def adjacent (L : Fin n → Set Plane) (p q : Plane) : Prop :=
  p ∈ away L ∧ q ∈ away L ∧
  connectedComponentIn (away L) p ≠ connectedComponentIn (away L) q ∧
  ∃ z ∈ closure (connectedComponentIn (away L) p) ∩ closure (connectedComponentIn (away L) q),
    ∃! i, z ∈ L i

def Checkerboard (L : Fin n → Set Plane) (paint : Plane → Bool) : Prop :=
  (∀ p ∈ away L, ∀ q ∈ connectedComponentIn (away L) p, paint q = paint p) ∧
  (∀ p q, adjacent L p q → paint p ≠ paint q)

/-- One entry per component, regardless of how many points it contains. -/
def painted (L : Fin n → Set Plane) (paint : Plane → Bool) (t : Bool) : Set (Set Plane) :=
  {R | ∃ p ∈ away L, R = connectedComponentIn (away L) p ∧ paint p = t}

def imbalance (L : Fin n → Set Plane) (paint : Plane → Bool) : ℕ :=
  Int.natAbs ((painted L paint true).ncard - ((painted L paint false).ncard : ℤ))

def possible (n : ℕ) : Set ℕ :=
  {k | ∃ (L : Fin n → Set Plane) (paint : Plane → Bool),
    Arrangement L ∧ Checkerboard L paint ∧ imbalance L paint = k}

def graph (m b : Fin n → ℝ) (i : Fin n) : Set Plane :=
  {p | height m b i p.1 = p.2}

def standard (m b : Fin n → ℝ) (p : Plane) : Bool := decide (color m b p = 0)

open Wiring

variable {m b : Fin n → ℝ} {p q : Plane}

theorem away_graph (m b : Fin n → ℝ) : away (graph m b) = offLines m b := rfl

theorem graph_eq_line (m b : Fin n → ℝ) (i : Fin n) : IsLine (graph m b i) := by
  refine ⟨m i,-1,b i,Or.inr (by norm_num),?_⟩
  ext p
  change m i*p.1 + b i = p.2 ↔ m i*p.1 + -1*p.2 + b i = 0
  constructor <;> intro h <;> linarith

theorem graph_arrangement (hd : Distinct m b) : Arrangement (graph m b) := by
  refine ⟨?_,graph_eq_line m b⟩
  intro i j he
  have h (x) : height m b j x = height m b i x := by
    have hx : (x,height m b i x) ∈ graph m b i := rfl
    rw [he] at hx
    exact hx
  have hb : b i = b j := by simpa [height] using (h 0).symm
  exact hd i j (by simpa [height,hb] using (h 1).symm) hb

theorem standard_checkerboard (m b : Fin n → ℝ) : Checkerboard (graph m b) (standard m b) := by
  constructor
  · intro p hp q hq
    unfold standard
    rw [same_color (m := m) (b := b) (p := p) (q := q) hp hq]
  · intro p q h e
    have hn := neighbors_color (m := m) (b := b) (p := p) (q := q) h
    have iff : color m b p = 0 ↔ color m b q = 0 := by simpa [standard] using e
    unfold color at hn iff
    omega

theorem graph_painted_finite (m b : Fin n → ℝ) (paint : Plane → Bool) (t : Bool) :
    (painted (graph m b) paint t).Finite := by
  apply (Set.finite_range (cell m b)).subset
  rintro R ⟨p,hp,hR,_⟩
  exact ⟨below m b p, (regionAt_eq_cell (m := m) (b := b) (p := p) hp).symm.trans hR.symm⟩

theorem standard_imbalance (m b : Fin n → ℝ) :
    imbalance (graph m b) (standard m b) = (excess m b).natAbs := by
  have he (p : Plane) : standard m b p = true ↔ (below m b p).card % 2 = 0 := by
    exact decide_eq_true_iff
  have ho (p : Plane) : standard m b p = false ↔ (below m b p).card % 2 = 1 := by
    refine decide_eq_false_iff_not.trans ?_
    unfold color
    omega
  have H (t : Bool) (r : ℕ)
      (hr : ∀ p, standard m b p = t ↔ (below m b p).card % 2 = r) :
      painted (graph m b) (standard m b) t = regions m b (fun k => k % 2 = r) := by
    ext R
    simp only [painted,regions,Set.mem_ofPred_eq,away_graph,regionAt,hr]
  rw [imbalance,H true 0 he,H false 1 ho,excess_counts]
  rfl

theorem graph_possible (hd : Distinct m b) : (excess m b).natAbs ∈ possible n :=
  ⟨_,_,graph_arrangement hd,standard_checkerboard m b,standard_imbalance m b⟩

theorem possible_nonempty (n : ℕ) : (possible n).Nonempty := by
  let b : Fin n → ℝ := fun i => i.val
  have h : Distinct (fun _ : Fin n => 0) b := by
    intro i j _ he
    exact Fin.ext (Nat.cast_inj.mp he)
  exact ⟨_,graph_possible h⟩

end Arnold1983_4
