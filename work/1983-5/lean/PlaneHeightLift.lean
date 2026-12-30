module
public import PlaneHeightBase
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Exposing triangles by successive refinements -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights
open Filter


abbrev Height := Vertex → ℚ

def triSet (a b c : Vertex) : Set Vertex := {w | w = a ∨ w = b ∨ w = c}

def Cuts (S : Set Vertex) (H : Height) (T : Set Vertex) : Prop :=
  ∃ u v h : ℚ, ∀ w ∈ S,
    h + u * w.1 + v * w.2 ≤ H w ∧ (h + u * w.1 + v * w.2 = H w ↔ w ∈ T)

variable {S T U V : Set Vertex} {H K : Height}

theorem Cuts.restrict (h : Cuts S H T) (hU : U ⊆ S) : Cuts U H T := by
  obtain ⟨u,v,c,h⟩ := h
  exact ⟨u,v,c,fun w hw => h w (hU hw)⟩

theorem Cuts.refine (hs : S.Finite) (h : Cuts S H U) (ht : T ⊆ U)
    (k : Cuts U K T) :
    ∀ᶠ t : ℚ in atTop, Cuts S (fun w => t * H w + K w) T := by
  obtain ⟨u,v,c,h⟩ := h
  obtain ⟨a,b,e,k⟩ := k
  have hall : ∀ᶠ t : ℚ in atTop, ∀ w ∈ S,
      (t*c+e) + (t*u+a) * w.1 + (t*v+b) * w.2 ≤ t * H w + K w ∧
      ((t*c+e) + (t*u+a) * w.1 + (t*v+b) * w.2 = t * H w + K w ↔ w ∈ T) := by
    refine (hs.eventually_all).mpr ?_
    intro w hw
    obtain ⟨hle,heq⟩ := h w hw
    by_cases hwu : w ∈ U
    · obtain ⟨hkl,hke⟩ := k w hwu
      filter_upwards with t
      rw [← heq.mpr hwu, ← hke]
      constructor
      · linarith
      · constructor <;> intro h' <;> linarith
    · have hp := sub_pos.mpr (hle.lt_of_ne (mt heq.mp hwu))
      filter_upwards [eventually_gt_atTop
        ((e+a*w.1+b*w.2-K w)/(H w-(c+u*w.1+v*w.2)))] with t ht'
      have hf := (div_lt_iff₀ hp).mp ht'
      have hw' : w ∉ T := fun hwt => hwu (ht hwt)
      refine ⟨by linarith, iff_of_false ?_ hw'⟩
      intro h'
      linarith
  exact hall.mono fun t ht' => ⟨t*u+a,t*v+b,t*c+e,ht'⟩

theorem interp (p q r : Vertex) (H : Height)
    (h : ((q.1:ℚ)-p.1) * (r.2-p.2:ℚ) - ((q.2:ℚ)-p.2) * (r.1-p.1:ℚ) ≠ 0) :
    Cuts (triSet p q r) H (triSet p q r) := by
  let D := ((q.1:ℚ)-p.1) * (r.2-p.2:ℚ) - ((q.2:ℚ)-p.2) * (r.1-p.1:ℚ)
  let u := ((H q-H p) * (r.2-p.2:ℚ) - (H r-H p) * (q.2-p.2:ℚ))/D
  let v := ((H r-H p) * (q.1-p.1:ℚ) - (H q-H p) * (r.1-p.1:ℚ))/D
  refine ⟨u,v,H p-u*p.1-v*p.2,?_⟩
  intro w hw
  suffices he : H p-u*p.1-v*p.2 + u*w.1 + v*w.2 = H w from
    ⟨he.le,iff_of_true he hw⟩
  rcases hw with rfl|rfl|rfl
  · ring
  all_goals
    have hD : D ≠ 0 := h
    unfold u v
    field_simp [hD]
    unfold D
    ring

def center (p : Vertex) : Prop :=
  0 < p.1 ∧ 0 < p.2 ∧ p.1%2 = 0 ∧ p.2%2 = 0

instance (p : Vertex) : Decidable (center p) := by unfold center; infer_instance

def Q (p : Vertex) : ℚ := (p.1:ℚ)^2 + (p.1:ℚ)*p.2 + (p.2:ℚ)^2

def layer (d : ℕ) (p : Vertex) : ℚ := if p.1+p.2 = (d:ℤ) then 1 else 0

def grid (p : Vertex) : ℚ := Q p + if center p then 1 else 0

def roof (d : ℕ) (p : Vertex) : ℚ :=
  (p.1:ℚ)^2 - (d-1:ℚ)*p.1 + (d-1:ℚ)^2 - if p.1 = (d:ℤ) then 4 else 0

def mesh (d : ℕ) (p : Vertex) : ℚ :=
  if p.1+p.2 = (d:ℤ) then roof d p else grid p

def g (r t : ℚ) : ℚ := -t^4 + 6*r^2*t^2 - 5*r^4

def skew (p : Vertex) : ℚ :=
  let t := (p.1:ℚ)-p.2-1/2
  if p.1%2 = 0 ∧ p.2%2 = 0 then
    if p.1 ≤ p.2 then -t^4+16*t-1 else -t^4-16*t-1
  else if p.1%2 = 1 ∧ p.2%2 = 1 then g 2 t else g 1 t

def height (d : ℕ) (y z : ℚ) (p : Vertex) :=
  z * layer d p + (y * mesh d p + skew p)

def base (d : ℕ) : Set Vertex :=
  {w | w ∈ support d ∧ w.1 + w.2 < (d:ℤ)}

def strip (d : ℕ) : Set Vertex :=
  {w | w ∈ support d ∧ (d:ℤ)-1 ≤ w.1 + w.2}

def lifted (d : ℕ) (T : Set Vertex) :=
  ∀ᶠ y : ℚ in atTop, ∀ᶠ z : ℚ in atTop, Cuts (support d) (height d y z) T

theorem cut_base (d : ℕ) : Cuts (support d) (layer d) (base d) := by
  refine ⟨0,0,0,fun w hw => ?_⟩
  change w ∈ support d at hw
  have h := (mem_support d w).mp hw
  simp only [layer, base, Set.mem_ofPred_eq, hw, true_and, zero_mul, add_zero]
  split <;> norm_num <;> omega

theorem cut_strip (d : ℕ) : Cuts (support d) (layer d) (strip d) := by
  refine ⟨1,1,1-d,fun w hw => ?_⟩
  change w ∈ support d at hw
  have h := (mem_support d w).mp hw
  simp only [layer, strip, Set.mem_ofPred_eq, hw, true_and, one_mul]
  have hq : (w.1:ℚ)+w.2 ≤ d := by exact_mod_cast h.2.2.1
  split
  · next he =>
      have hh : (w.1:ℚ)+w.2 = d := by exact_mod_cast he
      exact ⟨by linarith,iff_of_true (by linarith) (by omega)⟩
  · have hw' : (w.1:ℚ)+w.2+1 ≤ d := by
      exact_mod_cast (show w.1+w.2+1 ≤ (d:ℤ) by omega)
    refine ⟨by linarith,?_⟩
    constructor
    · intro he
      have hh : (d:ℚ) ≤ w.1+w.2+1 := by linarith
      have hz : (d:ℤ) ≤ w.1+w.2+1 := by exact_mod_cast hh
      omega
    · intro he
      have hh : (d:ℚ) ≤ w.1+w.2+1 := by
        exact_mod_cast (show (d:ℤ) ≤ w.1+w.2+1 by omega)
      linarith

theorem from_base {d : ℕ} (hb : T ⊆ base d) (hU : Cuts (base d) grid U)
    (ht : T ⊆ U) (hk : Cuts U skew T) : lifted d T := by
  have h : Cuts (base d) (mesh d) U := by
    obtain ⟨u,v,c,h⟩ := hU
    refine ⟨u,v,c,fun w hw => ?_⟩
    simpa only [mesh,ite_eq_right (ne_of_lt hw.2)] using h w hw
  have hs : (base d).Finite := (support d).finite_toSet.subset fun _ h' => h'.1
  exact ((Cuts.refine hs h ht hk).mono fun _ he =>
    Cuts.refine (support d).finite_toSet (cut_base d) hb he)

theorem from_strip {d : ℕ} (hb : T ⊆ strip d) (h : Cuts (strip d) (mesh d) T)
    (hk : Cuts T skew T) : lifted d T := by
  have hs : (strip d).Finite := (support d).finite_toSet.subset fun _ h' => h'.1
  exact ((Cuts.refine hs h (Set.Subset.refl _) hk).mono fun _ he =>
    Cuts.refine (support d).finite_toSet (cut_strip d) hb he)

end Arnold1983_5.Plane.Heights
