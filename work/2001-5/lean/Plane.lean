module
public import Phase
public import Family

/-! # The astroid and its two chambers in the printed coordinates -/

@[expose] public section
noncomputable section
namespace Arnold2001_5

/-- Arnold's original real coefficients in degree two. -/
theorem input_chart_iff (p : Input 1) (z : Circle) :
    normalize 1 p = astroidChart z ↔
      p.1 0 = -4*(z:ℂ).re^3 ∧ p.2 0 = 4*(z:ℂ).im^3 := by
  rw [← double_zero_chart, double_zero_iff, normalize_apply]
  norm_num
  constructor <;> rintro ⟨ha,hb⟩ <;> constructor <;> linarith

theorem family_astroid_iff (p : Input 1) :
    (∃ t : ℝ, deriv (family p) t = 0 ∧ deriv (deriv (family p)) t = 0) ↔
    ∃ z : Circle, p.1 0 = -4*(z:ℂ).re^3 ∧ p.2 0 = 4*(z:ℂ).im^3 := by
  simp only [← input_chart_iff, ← double_zero_chart, deriv_family, deriv_deriv_family]
  have hn : ((1 : ℕ) + 1 : ℝ) ≠ 0 := by norm_num
  simp only [mul_eq_zero, hn, false_or]
  constructor
  · rintro ⟨t,ht⟩
    exact ⟨Circle.exp t,ht⟩
  · rintro ⟨z,hz⟩
    obtain ⟨t,rfl⟩ := Circle.exp_surjective z
    exact ⟨t,hz⟩

theorem family_astroid_counts (p : Input 1) (z : Circle)
    (ha : p.1 0 = -4*(z:ℂ).re^3) (hb : p.2 0 = 4*(z:ℂ).im^3) :
    {w : Circle | ∃ t : ℝ, Circle.exp t = w ∧ deriv (family p) t = 0}.ncard =
      if (z:ℂ).re = 0 ∨ (z:ℂ).im = 0 then 2 else 3 := by
  rw [critical_set, (input_chart_iff _ _).mpr ⟨ha,hb⟩, astroid_counts]

private theorem domain_one_preimage (r : ℕ) : domain 1 r = normalize 1 ⁻¹' chamber 1 r :=
  Set.ext fun _ => mem_domain_iff

theorem family_frontiers :
    frontier (domain 1 4) = {p : Input 1 | ∃ z : Circle,
      p.1 0 = -4*(z:ℂ).re^3 ∧ p.2 0 = 4*(z:ℂ).im^3} ∧
    frontier (domain 1 2) = frontier (domain 1 4) := by
  rw [domain_one_preimage, domain_one_preimage, ← Homeomorph.preimage_frontier,
    ← Homeomorph.preimage_frontier, degree_two_frontier.2, degree_two_frontier.1]
  refine ⟨?_,rfl⟩
  ext p
  simp only [Set.mem_preimage, Set.mem_ofPred_eq, double_zero_chart, input_chart_iff]

theorem family_degree_two (p : Input 1) (r : ℕ) :
    p ∈ domain 1 r ↔ (gauge (normalize 1 p) < 1 ∧ r = 4) ∨
      (1 < gauge (normalize 1 p) ∧ r = 2) :=
  mem_domain_iff.trans (degree_two _ _)

def family_four_plane : domain 1 4 ≃ₜ ℂ := (domainHomeo 1 4).trans four_plane

def family_two_cylinder : domain 1 2 ≃ₜ Circle × ℝ := (domainHomeo 1 2).trans two_cylinder

def family_closed_disk : closure (domain 1 4) ≃ₜ Metric.closedBall (0:ℂ) 1 :=
  ((normalize 1).subtype (p := fun p => p ∈ closure (domain 1 4))
    (q := fun a => a ∈ closure (chamber 1 4)) fun p => by
      rw [domain_one_preimage, ← Homeomorph.preimage_closure]; rfl).trans four_closed_disk

def family_boundary_circle : frontier (domain 1 4) ≃ₜ Circle :=
  ((normalize 1).subtype (p := fun p => p ∈ frontier (domain 1 4))
    (q := fun a => a ∈ frontier (chamber 1 4)) fun p => by
      rw [domain_one_preimage, ← Homeomorph.preimage_frontier]; rfl).trans four_boundary_circle

end Arnold2001_5
