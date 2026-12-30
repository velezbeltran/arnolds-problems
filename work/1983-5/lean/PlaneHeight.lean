module
public import PlaneHeightCells
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Simultaneous exposure of all triangles for even degree -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights
open Filter


theorem Patch.expose {d : ℕ} {p q r : Vertex} (h : Patch d (triSet p q r)) :
    ∀ᶠ y : ℚ in atTop, ∀ᶠ z : ℚ in atTop, Exposed (support d) (height d y z) p q r := by
  obtain ⟨hs,h⟩ := h
  exact h.mono fun _ hy => hy.mono fun _ hz =>
    ⟨hs (Or.inl rfl),hs (Or.inr (Or.inl rfl)),hs (Or.inr (Or.inr rfl)),hz⟩

private theorem synchronize {d : ℕ} {P : Vertex → ℚ → ℚ → Prop}
    (h : ∀ p ∈ support d, ∀ᶠ y in atTop, ∀ᶠ z in atTop, P p y z) :
    ∀ᶠ y in atTop, ∀ᶠ z in atTop, ∀ p ∈ support d, P p y z := by
  have hs := (support d).finite_toSet
  have h' : ∀ᶠ y in atTop, ∀ p ∈ support d, ∀ᶠ z in atTop, P p y z :=
    hs.eventually_all.mpr h
  exact h'.mono fun _ hy => hs.eventually_all.mpr hy

/-- A single rational height assignment exposing every prescribed triangle. -/
theorem all_exposed {d : ℕ} (_hd : 4 ≤ d) (he : d % 2 = 0) :
    ∃ H : Vertex → ℚ,
      (∀ p : Vertex, 0 < p.1 → 0 < p.2 → p.1 + p.2 < (d : ℤ) →
        Exposed (support d) H p (first d p) (second d p)) ∧
      (∀ p : Vertex, 0 < p.1 → 0 < p.2 → p ∈ support d →
        Exposed (support d) H p (sfirst d p) (ssecond d p)) := by
  have h : ∀ᶠ y : ℚ in atTop, ∀ᶠ z : ℚ in atTop, ∀ p ∈ support d,
      0 < p.1 → 0 < p.2 →
      (p.1+p.2 < (d:ℤ) → Exposed (support d) (height d y z) p (first d p) (second d p)) ∧
      Exposed (support d) (height d y z) p (sfirst d p) (ssecond d p) := by
    apply synchronize
    intro p hp
    by_cases hxy : 0 < p.1 ∧ 0 < p.2
    · have hs := (saddle he p hxy.1 hxy.2 hp).expose
      by_cases ht : p.1+p.2 < (d:ℤ)
      · have hm := (peak he p hxy.1 hxy.2 ht).expose
        filter_upwards [hs,hm] with y sy my
        filter_upwards [sy,my] with z sz mz
        exact fun _ _ => ⟨fun _ => mz,sz⟩
      · filter_upwards [hs] with y sy
        filter_upwards [sy] with z sz
        exact fun _ _ => ⟨fun h' => (ht h').elim,sz⟩
    · filter_upwards with y
      filter_upwards with z
      exact fun hx hy => (hxy ⟨hx,hy⟩).elim
  obtain ⟨y,hy⟩ := h.exists
  obtain ⟨z,hz⟩ := hy.exists
  refine ⟨height d y z,?_,fun p hx hy hp => (hz p hp hx hy).2⟩
  intro p hx hy hp
  exact (hz p ((mem_support _ _).mpr (by omega)) hx hy).1 hp

end Arnold1983_5.Plane.Heights
