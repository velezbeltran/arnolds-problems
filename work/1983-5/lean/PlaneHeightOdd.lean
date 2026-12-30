module
public import PlaneHeightOddFaces
public import PlaneHeightOddLow
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # A single height assignment for the lower odd-degree triangle -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.OddFan
open Filter Heights


private theorem synchronize {W : Finset Vertex} {R : Vertex → ℚ → ℚ → ℚ → Prop}
    (h : ∀ p ∈ W, ∀ᶠ x in atTop, ∀ᶠ y in atTop, ∀ᶠ z in atTop, R p x y z) :
    ∀ᶠ x in atTop, ∀ᶠ y in atTop, ∀ᶠ z in atTop, ∀ p ∈ W, R p x y z := by
  have hs := W.finite_toSet
  have h' : ∀ᶠ x in atTop, ∀ p ∈ W, ∀ᶠ y in atTop, ∀ᶠ z in atTop, R p x y z :=
    hs.eventually_all.mpr h
  filter_upwards [h'] with x hx
  have h'' : ∀ᶠ y in atTop, ∀ p ∈ W, ∀ᶠ z in atTop, R p x y z :=
    hs.eventually_all.mpr hx
  exact h''.mono fun _ hy => hs.eventually_all.mpr hy

theorem simultaneous (d : ℕ) (W : Finset Vertex) :
    ∃ H : Height, ∀ p q r, ExposesOn d W p q r → Exposed W H p q r := by
  have h : ∀ᶠ x : ℚ in atTop, ∀ᶠ y : ℚ in atTop, ∀ᶠ z : ℚ in atTop,
      ∀ p ∈ W, ∀ q ∈ W, ∀ r ∈ W,
        ExposesOn d W p q r → Exposed W (layers d x y z) p q r := by
    apply synchronize
    intro p _
    apply synchronize
    intro q _
    apply synchronize
    intro r _
    by_cases h : ExposesOn d W p q r
    · exact h.mono fun _ hx => hx.mono fun _ hy => hy.mono fun _ hz _ => hz
    · filter_upwards with x
      filter_upwards with y
      filter_upwards with z
      exact fun hh => (h hh).elim
  obtain ⟨x,hx⟩ := h.exists
  obtain ⟨y,hy⟩ := hx.exists
  obtain ⟨z,hz⟩ := hy.exists
  refine ⟨layers d x y z,fun p q r h => ?_⟩
  obtain ⟨_,hu⟩ := h.exists
  obtain ⟨_,hv⟩ := hu.exists
  obtain ⟨_,hp,hq,hr,_⟩ := hv.exists
  exact hz p hp q hq r hr h

theorem all_exposed {d : ℕ} (hd : 5 ≤ d) (he : d % 4 = 1) : Exposure d := by
  obtain ⟨H,h⟩ := simultaneous d (S d)
  have hodd : d%2=1 := by omega
  refine ⟨H,fun p hx hy hp => h _ _ _ (low_peak hd hodd p hx hy hp),
    fun p hx hy hp => h _ _ _ (low_saddle hd hodd p hx hy hp),?_⟩
  intro i hl hr hi
  have hs : Start d i := ⟨hodd,hl,hr,hi⟩
  exact ⟨h _ _ _ (left_face hs),fun _ h₀ h₁ h₂ => h _ _ _ (pair_face hs h₀ h₁ h₂),
    fun ht => ⟨h _ _ _ (first_star hs),h _ _ _ (second_star hs ht),
      h _ _ _ (third_star hs ht)⟩⟩

end Arnold1983_5.Plane.OddFan
