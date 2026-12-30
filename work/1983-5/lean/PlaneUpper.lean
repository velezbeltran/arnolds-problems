module
public import PlaneSignature
public import PlaneRank

/-!
# A closed upper bound for strict maxima in the plane

Apply the rank estimate to the determinant of divided differences of
the gradient, after regularizing a finite list of strict maxima.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial
variable {k m d : ℕ}

def target (d : ℕ) : ℕ := if d = 3 then 1 else ((d-1)^2+1)/2

theorem regular_bound (f : Poly2) (h : f.totalDegree ≤ m+2)
    {x : Fin k → Pt} (hi : Function.Injective x)
    (hx : ∀ i, critical f (x i) ∧ (-hess f (x i)).PosDef) :
    k ≤ m*(m+1)/2 + (m+2)/2 := by
  obtain ⟨a,b,hg⟩ := middle_gram f m h
  exact signed_bound x (kernel f) (kernel_deg f h) (fun i => kernel_pos (hx i).2)
    (fun i j hne => kernel_zero (hx i).1 (hx j).1 (hi.ne hne)) hg

theorem rounding (m : ℕ) :
    m*(m+1)/2 + (m+2)/2 = ((m+1)^2+1)/2 := by
  obtain ⟨r,hr⟩ : Even (m*(m+1)) := by
    rcases Nat.even_or_odd m with h|h
    · exact h.mul_right _
    · exact (h.add_one).mul_left _
  rw [show (m+1)^2+1 = m*(m+1)+(m+2) by ring,hr]
  omega

theorem strict_bound {f : Poly2} (hd : f.totalDegree = d)
    {x : Fin k → Pt} (hi : Function.Injective x) (hx : ∀ i, x i ∈ maxima f) :
    k ≤ target d := by
  by_cases h3 : d = 3
  · simpa only [target,h3,ite_true] using low_bound hd.le h3.le hi hx
  rw [target,ite_eq_right_of_eq_false _ _ (eq_false h3)]
  by_cases h2 : 2 ≤ d
  · obtain ⟨g,hg,y,hj,hy⟩ := regularize hd h2 hi hx
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le h2
    rw [add_comm 2] at hg ⊢
    rw [show m+2-1 = m+1 by omega, ← rounding]
    exact regular_bound g hg.le hj (fun i => maximum_iff.mp (hy i))
  · have hz := strict_max_bound_sharp hd.le hi hx
    simpa [show d-1 = 0 by omega] using hz

/-- Every mode, including unrestricted polynomials with degenerate maxima. -/
theorem upper (mode : Mode) (hd : 0 < d) :
    answer mode 2 d ≤ target d := by
  obtain ⟨f,hf,x,hi,hx⟩ := (test_iff mode 2 d _).mp
    ((check_iff mode 2 d (answer mode 2 d)).mpr
      ⟨_,(arnold_1983_5 mode (by decide) hd).1,le_rfl⟩)
  exact strict_bound hf.1 hi hx

theorem sharp_of_witness (mode : Mode) (hd : 2 ≤ d)
    (hw : witnessTarget 2 d (target d) true) : answer mode 2 d = target d := by
  have hp : 0 < d := by omega
  apply le_antisymm (upper mode hp)
  obtain ⟨f,hf,x,hi,hx⟩ := (test_iff .simple 2 d _).mp ((witness_iff 2 _ hd true).mp hw)
  exact at_least mode (by decide) hp (simple_allowed mode hd hf.1 hf.2) hi hx

theorem sharp_low (mode : Mode) (hp : 0 < d) (hd : d ≤ 3) : answer mode 2 d = target d := by
  interval_cases d
  · exact one_degree mode (by decide)
  · exact two_or_three mode (by decide) (Or.inl rfl)
  · exact two_or_three mode (by decide) (Or.inr rfl)

end Arnold1983_5.Plane
