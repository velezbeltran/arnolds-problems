module

public import Model
import Mathlib.Data.DFinsupp.WellFounded
import Mathlib.Tactic.FinCases

/-!
# The shape of the two-dimensional Apéry cell

Inside the bounding rectangle, a minimal omitted point must have
both coordinates positive. A representative of the same residue
cannot share a positive coordinate with it, by cancellation and
minimality. Hence that representative is zero. Two such omitted points
would still be congruent after removing the same unit vector from
both, contradicting injectivity inside the cell.
-/

@[expose] public section
namespace Arnold1999_9

variable {d q : ℕ} {a : Vec d} {D : Finset (Vec d)}

private def Cut (D : Finset (Vec d)) (x : Vec d) : Prop :=
  x ∉ D ∧ ∀ y < x, y ∈ D

private theorem below_cut {p : Vec d} (hp : p ∉ D) : ∃ x ≤ p, Cut D x := by
  obtain ⟨x,⟨hle,hx⟩,hmin⟩ := wellFounded_lt.has_min {x : Vec d | x ≤ p ∧ x ∉ D}
    ⟨p,le_rfl,hp⟩
  refine ⟨x,hle,hx,fun y hy => ?_⟩
  exact by_contra fun hn => hmin y ⟨hy.le.trans hle,hn⟩ hy

private theorem cancel_unit (h : Cell q a D) (i : Fin d) {x y : Vec d}
    (hx : 0 < x i) (hy : 0 < y i) (hxy : cost a x % q = cost a y % q)
    (hxm : ∀ z < x, z ∈ D) (hym : ∀ z < y, z ∈ D) : x = y := by
  let e : Vec d := fun j => if j = i then 1 else 0
  have sub {z : Vec d} (hz : 0 < z i) : z - e + e = z ∧ z - e < z := by
    constructor
    · funext j
      change z j - e j + e j = z j
      by_cases hj : j = i
      · simpa [e,hj] using (Nat.sub_add_cancel hz)
      · simp [e,hj]
    · refine lt_of_le_of_ne (fun j => Nat.sub_le _ _) fun he => ?_
      have hi : z i - 1 = z i := by simpa [e] using congrFun he i
      omega
  obtain ⟨ex,hx'⟩ := sub hx
  obtain ⟨ey,hy'⟩ := sub hy
  have eq : cost a (x-e) ≡ cost a (y-e) [MOD q] := by
    apply Nat.ModEq.add_right_cancel' (cost a e)
    rw [← cost_add,← cost_add,ex,ey]
    exact hxy
  have he := h.unique _ (hxm _ hx') _ (hym _ hy') eq
  exact ex.symm.trans ((congrArg (· + e) he).trans ey)

private theorem cut_zero (hq : 0 < q) (h : Cell q a D) {x : Vec d}
    (hx : Cut D x) (hp : ∀ i, 0 < x i) : cost a x % q = 0 := by
  obtain ⟨y,hy,he⟩ := h.cover _ (Nat.mod_lt (cost a x) hq)
  have eq : y = 0 := by
    funext i
    by_contra hn
    have hi : 0 < y i := Nat.pos_of_ne_zero hn
    have hxy := cancel_unit h i (hp i) hi he.symm hx.2 (fun z hz => h.down y hy z hz.le)
    exact hx.1 (hxy.symm ▸ hy)
  simpa [eq] using he.symm

/-- Two generators in addition to q give a rectangle with at most one
upper-right rectangle removed. If no cut is present take u=X, v=Y. -/
theorem cell_shape {q : ℕ} {a : Vec 2} {D : Finset (Vec 2)} (hq : 0 < q) (h : Cell q a D) :
    ∃ X Y u v : ℕ, 0 < u ∧ u ≤ X ∧ 0 < v ∧ v ≤ Y ∧
      ∀ p : Vec 2, p ∈ D ↔ p 0 < X ∧ p 1 < Y ∧ (p 0 < u ∨ p 1 < v) := by
  have hn : D.Nonempty := Finset.card_pos.mp (h.card.symm ▸ hq)
  obtain ⟨x,hx,mx⟩ := Finset.exists_max_image D (fun p => p 0) hn
  obtain ⟨y,hy,my⟩ := Finset.exists_max_image D (fun p => p 1) hn
  let X := x 0 + 1
  let Y := y 1 + 1
  have limits (p) (hp : p ∈ D) : p 0 < X ∧ p 1 < Y :=
    ⟨Nat.lt_succ_of_le (mx p hp),Nat.lt_succ_of_le (my p hp)⟩
  have pos (p : Vec 2) (hp : p ∉ D) (p0 : p 0 < X) (p1 : p 1 < Y) : ∀ i, 0 < p i := by
    have h0 : p 0 ≤ x 0 := Nat.le_of_lt_succ p0
    have h1 : p 1 ≤ y 1 := Nat.le_of_lt_succ p1
    intro i
    fin_cases i
    · by_contra! hn
      apply hp (h.down y hy p ?_)
      intro j
      fin_cases j
      · exact hn.trans (Nat.zero_le _)
      · exact h1
    · by_contra! hn
      apply hp (h.down x hx p ?_)
      intro j
      fin_cases j
      · exact h0
      · exact hn.trans (Nat.zero_le _)
  by_cases hm : ∃ p : Vec 2, p ∉ D ∧ p 0 < X ∧ p 1 < Y
  · obtain ⟨p,hp,h0,h1⟩ := hm
    obtain ⟨z,hz,hcut⟩ := below_cut hp
    have z0 := (hz 0).trans_lt h0
    have z1 := (hz 1).trans_lt h1
    have posz := pos z hcut.1 z0 z1
    refine ⟨X,Y,z 0,z 1,posz 0,z0.le,posz 1,z1.le,fun r => ⟨?_,?_⟩⟩
    · intro hr
      obtain ⟨r0,r1⟩ := limits r hr
      refine ⟨r0,r1,?_⟩
      by_contra! hle
      apply hcut.1 (h.down r hr z ?_)
      intro i
      fin_cases i
      · exact hle.1
      · exact hle.2
    · rintro ⟨r0,r1,hr⟩
      by_contra hr'
      obtain ⟨w,hw,hcut'⟩ := below_cut hr'
      have posw := pos w hcut'.1 ((hw 0).trans_lt r0) ((hw 1).trans_lt r1)
      have he : z = w := cancel_unit h 0 (posz 0) (posw 0)
        ((cut_zero hq h hcut posz).trans (cut_zero hq h hcut' posw).symm) hcut.2 hcut'.2
      rw [he] at hr
      exact hr.elim (hw 0).not_gt (hw 1).not_gt
  · refine ⟨X,Y,X,Y,Nat.succ_pos _,le_rfl,Nat.succ_pos _,le_rfl,fun p => ⟨?_,?_⟩⟩
    · intro hp
      obtain ⟨h0,h1⟩ := limits p hp
      exact ⟨h0,h1,Or.inl h0⟩
    · rintro ⟨h0,h1,_⟩
      exact by_contra fun hp => hm ⟨p,hp,h0,h1⟩

end Arnold1999_9
