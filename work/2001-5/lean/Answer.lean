module
public import Common
public import Cylinder
public import Essential
public import Incidence
public import Plane

/-!
# Arnold 2001-5. Critical-point regions in the original real coefficients

The general results include the range of critical-point counts, a marked
model of the discriminant, the full two-point region with its closure and
frontier, a shared boundary point,
and a topological obstruction in every nonmaximal region.
In degree two both regions and the common astroid are classified.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
variable {n r : ℕ}

theorem domain_preimage (n r : ℕ) :
    domain n r = normalize n ⁻¹' chamber n r := Set.ext fun _ => mem_domain_iff

theorem domain_open (n r : ℕ) : IsOpen (domain n r) :=
  domain_preimage n r ▸ (isOpen_chamber n r).preimage (normalize n).continuous

theorem domain_counts (n r : ℕ) :
    (domain n r).Nonempty ↔ ∃ m : ℕ, 0 < m ∧ m ≤ n+1 ∧ r = 2*m := by
  rw [← chamber_nonempty_iff]
  constructor
  · exact fun ⟨p,hp⟩ => ⟨_,mem_domain_iff.mp hp⟩
  · rintro ⟨a,ha⟩
    exact ⟨(normalize n).symm a,mem_domain_iff.mpr (by simpa)⟩

theorem off_discriminant {p : Input n} :
    p ∉ discriminant n ↔ ∃! r, p ∈ domain n r := by
  constructor
  · intro hp
    have hm : ∀ t : ℝ, deriv (family p) t = 0 → deriv (deriv (family p)) t ≠ 0 :=
      fun t h h' => hp ⟨t,h,h'⟩
    exact ⟨_,⟨rfl,hm⟩,fun _ h => h.1.symm⟩
  · rintro ⟨r,hr,_⟩ ⟨t,ht,hf⟩
    exact hr.2 t ht hf

theorem domain_frontier_subset (n r : ℕ) : frontier (domain n r) ⊆ discriminant n := by
  intro p hp
  by_contra hn
  obtain ⟨s,hs,hu⟩ := off_discriminant.mp hn
  have he : p ∈ closure (domain n r) := frontier_subset_closure hp
  obtain ⟨q,hq,hq'⟩ := mem_closure_iff.mp he (domain n s) (domain_open n s) hs
  have hsr : s = r := hq.1.symm.trans hq'.1
  exact hp.2 ((domain_open n r).interior_eq.symm ▸ (hsr ▸ hs : p ∈ domain n r))

abbrev RSpace (j : ℕ) := Fin j → ℝ

def realCoords (k : ℕ) : Coeff k ≃ₜ RSpace (2*k) :=
  (ContinuousLinearEquiv.ofFinrankEq (𝕜 := ℝ) (E := Coeff k) (F := RSpace (2*k))
    (by simp [Coeff,RSpace,Module.finrank_pi_fintype, Complex.finrank_real_complex,
      Nat.mul_comm])).toHomeomorph

def auxCoords (k : ℕ) : Aux k ≃ₜ RSpace (2*k+1) :=
  (ContinuousLinearEquiv.ofFinrankEq (𝕜 := ℝ) (E := Aux k) (F := RSpace (2*k+1))
    (by rw [aux_dim, Module.finrank_pi,Fintype.card_fin]; omega)).toHomeomorph

/-- Here n = k+1 in the book, and the top frequency is k+2. -/
def two_region (k : ℕ) : domain (k+1) 2 ≃ₜ Circle × RSpace (2*k+1) :=
  (domainHomeo (k+1) 2).trans ((openChart k).trans
    ((Homeomorph.refl Circle).prodCongr (auxCoords k)))

def two_closure (k : ℕ) : closure (domain (k+1) 2) ≃ₜ
    Circle × Set.Ici (0:ℝ) × RSpace (2*k) :=
  ((normalize (k+1)).subtype (p := fun p => p ∈ closure (domain (k+1) 2))
    (q := fun a => a ∈ closure (chamber (k+1) 2)) fun p => by
      rw [domain_preimage, ← Homeomorph.preimage_closure]; rfl).trans
    ((closedChart k).trans ((Homeomorph.refl _).prodCongr
      ((Homeomorph.refl _).prodCongr (realCoords k))))

def two_boundary (k : ℕ) : frontier (domain (k+1) 2) ≃ₜ Circle × RSpace (2*k) :=
  ((normalize (k+1)).subtype (p := fun p => p ∈ frontier (domain (k+1) 2))
    (q := fun a => a ∈ frontier (chamber (k+1) 2)) fun p => by
      rw [domain_preimage, ← Homeomorph.preimage_frontier]; rfl).trans
    ((frontierChart k).trans ((Homeomorph.refl _).prodCongr (realCoords k)))

def marked_discriminant (k : ℕ) : incidence (k+1) ≃ₜ Circle × RSpace (2*k) :=
  (incidenceHomeo k).symm.trans ((Homeomorph.refl _).prodCongr (realCoords k))

/-- In the single closed model the boundary is the zero section of the half-line. -/
theorem two_closure_edge (k : ℕ) (p : ↥(closure (domain (k+1) 2))) :
    p.val ∈ frontier (domain (k+1) 2) ↔ ((two_closure k p).2.1 : ℝ) = 0 := by
  obtain ⟨q,rfl⟩ := (two_closure k).symm.surjective p
  rw [Homeomorph.apply_symm_apply]
  let v := (closedParam k).symm (q.1,q.2.1,(realCoords k).symm q.2.2)
  change (normalize (k+1)).symm (draw v) ∈ frontier (domain (k+1) 2) ↔ _
  rw [domain_preimage,← Homeomorph.preimage_frontier,Set.mem_preimage,
    Homeomorph.apply_symm_apply,draw_frontier,positive_iff]
  change ¬0 < q.2.1.val - weightMin q.1 ((realCoords k).symm q.2.2) +
    weightMin q.1 ((realCoords k).symm q.2.2) ↔ _
  rw [sub_add_cancel,not_lt]
  exact ⟨fun h => le_antisymm h q.2.1.property,fun h => h.le⟩

theorem two_topology (n : ℕ) (hn : 0 < n) :
    Nonempty (domain n 2 ≃ₜ Circle × RSpace (2*n-1)) ∧
    Nonempty (closure (domain n 2) ≃ₜ Circle × Set.Ici (0:ℝ) × RSpace (2*n-2)) ∧
    Nonempty (frontier (domain n 2) ≃ₜ Circle × RSpace (2*n-2)) := by
  cases n with
  | zero => omega
  | succ k =>
    rw [show 2*(k+1)-1=2*k+1 by omega,show 2*(k+1)-2=2*k by omega]
    exact ⟨⟨two_region k⟩,⟨two_closure k⟩,⟨two_boundary k⟩⟩

/-- One polynomial has a degenerate point at angle zero, only one other
critical point, and every critical-point count occurs arbitrarily near it. -/
theorem common_collision (n : ℕ) (hn : 0 < n) :
    collision n ∈ discriminant n ∧
    {z : Circle | ∃ t : ℝ, Circle.exp t = z ∧ deriv (family (collision n)) t = 0}
      = {1,-1} ∧
    ∀ m : ℕ, 1 ≤ m → m ≤ n+1 → collision n ∈ frontier (domain n (2*m)) := by
  refine ⟨domain_frontier_subset n 2 (common_frontier (m := 1) hn (by decide) (by omega)),
    ?_, fun _ hm hle => common_frontier hn hm hle⟩
  rw [critical_set,collision_D]
  ext z
  exact collision_zeros n z

end Arnold2001_5
