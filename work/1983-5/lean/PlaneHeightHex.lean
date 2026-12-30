module
public import PlaneHeightGrid
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # The two coherent refinements inside each raised hexagon -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights
open Filter


/-- Values after subtracting a local affine function. The sign of `t`
determines which alternating triple is incident to the center. -/
structure HexHeights (p : Vertex) (t f : ℚ) : Prop where
  values : ∃ L a : ℚ, skew p = L + f ∧
    skew (p+east) = L - a - t ∧
    skew (p+north) = L + a + t ∧
    skew (p+diag) = L - 2*a + t ∧
    skew (p-east) = L + a + t ∧
    skew (p-north) = L - a - t ∧
    skew (p-diag) = L + 2*a - t

def z (p : Vertex) : ℚ := (p.1:ℚ)-p.2-1/2

theorem table (p : Vertex) (hp : center p) :
    HexHeights p (16*z p) ((if p.1 ≤ p.2 then 16*z p else -16*z p)-1) := by
  constructor
  refine ⟨-(z p)^4,4*(z p)^3-24*z p,?_,?_,?_,?_,?_,?_,?_⟩
  · simp only [skew, z, hp.2.2.1, hp.2.2.2, and_self, ite_true]
    split <;> ring
  all_goals
    simp only [center] at hp
    simp only [skew]
    split
    · next bad => simp only [east,north,diag,Prod.fst_add,Prod.snd_add,Prod.fst_sub,
          Prod.snd_sub] at bad; omega
    · split <;> simp only [east,north,diag,Prod.fst_add,Prod.snd_add,Prod.fst_sub,
          Prod.snd_sub] at *
      all_goals first | omega | (unfold g z; push_cast; ring)

theorem HexHeights.check {p : Vertex} {t f : ℚ} {T : Set Vertex}
    (hh : HexHeights p t f) (a b c : ℚ)
    (hp : c ≤ f ∧ (c = f ↔ p ∈ T))
    (he : c+a ≤ -t ∧ (c+a = -t ↔ p+east ∈ T))
    (hn : c+b ≤ t ∧ (c+b = t ↔ p+north ∈ T))
    (hd : c+a-b ≤ t ∧ (c+a-b = t ↔ p+diag ∈ T))
    (hw : c-a ≤ t ∧ (c-a = t ↔ p-east ∈ T))
    (hs : c-b ≤ -t ∧ (c-b = -t ↔ p-north ∈ T))
    (hu : c-a+b ≤ -t ∧ (c-a+b = -t ↔ p-diag ∈ T)) : Cuts (hex p) skew T := by
  obtain ⟨L,u,vP,vE,vN,vD,vW,vS,vU⟩ := hh.values
  apply shifted p (a-u) (b+u) (L+c)
  intro q hq
  rcases hq with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rw [vP, ← hp.2]
    simp [hp.1]
  all_goals
    first
    | rw [vE, ← he.2]; have hle := he.1
    | rw [vN, ← hn.2]; have hle := hn.1
    | rw [vD, ← hd.2]; have hle := hd.1
    | rw [vW, ← hw.2]; have hle := hw.1
    | rw [vS, ← hs.2]; have hle := hs.1
    | rw [vU, ← hu.2]; have hle := hu.1
    simp only [east,north,diag,Prod.fst_add,Prod.snd_add,Prod.fst_sub,
      Prod.snd_sub,Int.cast_add,Int.cast_sub,Int.cast_neg,Int.cast_one,Int.cast_zero]
    exact ⟨by linarith only [hle], by constructor <;> intro heq <;> linarith only [heq]⟩

end Arnold1983_5.Plane.Heights
