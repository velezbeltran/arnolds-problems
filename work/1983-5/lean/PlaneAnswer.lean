module
public import PlaneLast
public import PlaneAttain
public import PlaneTileEven

/-! # Sharp bounds for strict local maxima in the plane -/
@[expose] public section
namespace Arnold1983_5.Plane

theorem even_witness {d : ℕ} (hd : 4 ≤ d) (he : d % 2 = 0) :
    witnessTarget 2 d (target d) true := by
  obtain ⟨_,_,_,hs,hm,hr⟩ := even_seeds hd he
  exact (Mesh.of_seeds hm hr).witness hd hs

theorem sharp_even (mode : Mode) {d : ℕ} (hd : 0 < d) (he : d % 2 = 0) :
    answer mode 2 d = target d := by
  by_cases h : d ≤ 3
  · exact sharp_low mode hd h
  · exact sharp_of_witness mode (by omega) (even_witness (by omega) he)

theorem greatest_even (mode : Mode) {d : ℕ} (hd : 0 < d) (he : d % 2 = 0) :
    IsGreatest (counts mode 2 d) (((d-1)^2+1)/2) := by
  have h : d ≠ 3 := by omega
  rw [show ((d-1)^2+1)/2 = target d by simp [target,h],← sharp_even mode hd he]
  exact arnold_1983_5 mode (by decide) hd

theorem odd_witness {d : ℕ} (hd : 5 ≤ d) (ho : d%2=1) :
    witnessTarget 2 d (target d) true := by
  rcases show d%4=1 ∨ d%4=3 by omega with he|he
  · exact one_mod_four_witness hd he
  · exact three_mod_four_witness (by omega) he

/-- All four readings of the problem have the same answer in the plane. -/
theorem sharp (mode : Mode) {d : ℕ} (hd : 0 < d) :
    answer mode 2 d = target d := by
  by_cases h : d ≤ 3
  · exact sharp_low mode hd h
  by_cases he : d%2=0
  · exact sharp_even mode hd he
  exact sharp_of_witness mode (by omega) (odd_witness (by omega) (by omega))

/-- Arnold's planar maximum for polynomials of exact positive degree. -/
theorem closed_form (mode : Mode) {d : ℕ} (hd : 0 < d) :
    IsGreatest (counts mode 2 d) (if d = 3 then 1 else ((d-1)^2+1)/2) := by
  change IsGreatest _ (target d)
  rw [← sharp mode hd]
  exact arnold_1983_5 mode (by decide) hd

/-- A single extremizer can meet all the critical-point requirements. -/
theorem simultaneous {d : ℕ} (hd : 2 ≤ d) :
    ∃ f : Poly2, f.totalDegree = d ∧ allSimple d f ∧ noNonreal f ∧
      Nat.card (maxima f) = (if d = 3 then 1 else ((d-1)^2+1)/2) := by
  obtain ⟨f,hf,hm⟩ := (closed_form .simple (d := d) (by omega)).1
  exact ⟨f,hf.1,hf.2,simple_exhaust hf.1.le hd hf.2,hm⟩

/-- The unrestricted inequality on an arbitrary plane polynomial, even a constant. -/
theorem bound (f : Poly2) :
    Nat.card (maxima f) ≤ if f.totalDegree = 3 then 1 else ((f.totalDegree-1)^2+1)/2 := by
  let : Fintype (maxima f) := (maxima_finite f).fintype
  let x := (Finite.equivFin (maxima f)).symm
  exact strict_bound rfl (Subtype.val_injective.comp x.injective) (fun i => (x i).property)

end Arnold1983_5.Plane
