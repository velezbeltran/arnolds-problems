module
public import RootProduct
public import Orbit
public import Winding
public import Family
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Infinitely many based loop classes in each nonmaximal count region

Track the product of the points of local minimum, without ordering them.
One step of the cyclic symmetry rotates each of the m minima backwards
by one (n+1)-st of a turn. The product moves when 1 ≤ m ≤ n.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
variable {m n : ℕ}

theorem minima_spin (a : ↥(chamber n (2*m))) :
    rootProduct (spin a).val = (turn n ^ m)⁻¹ * rootProduct a.val := by
  classical
  let f := fun z : Circle => (turn n)⁻¹ * z
  have hi : Function.Injective f := fun _ _ he => mul_left_cancel he
  have he : (minima_finite (rotate a.val)).toFinset =
      (minima_finite a.val).toFinset.image f := by
    ext z
    simp only [Finset.mem_image, Set.Finite.mem_toFinset,minima,Set.mem_ofPred_eq,
      D_rotate,slope_rotate]
    constructor
    · intro h
      exact ⟨turn n * z,h,inv_mul_cancel_left _ _⟩
    · rintro ⟨u,hu,rfl⟩
      simpa [f] using hu
  have hc : (minima_finite a.val).toFinset.card = m := by
    rw [← Set.ncard_eq_toFinset_card _ (minima_finite a.val)]
    have := twice_minima a.property
    omega
  change rootProduct (rotate a.val) = _
  unfold rootProduct
  rw [he,Finset.prod_image hi.injOn]
  dsimp only [f]
  rw [Finset.prod_mul_distrib,Finset.prod_const,hc,inv_pow]

theorem infinite_loops (hm : 0 < m) (hn : m ≤ n) :
    ∃ x : ↥(domain n (2*m)), Infinite (Path.Homotopic.Quotient x x) := by
  obtain ⟨a,ha⟩ := spin_joined hm hn
  have hu : (turn n ^ m)⁻¹ ≠ 1 := by simpa using turn_pow_ne hm hn
  obtain ⟨d,hd,hmv⟩ := cyclic_loop (Nat.succ_pos n) (continuous_rootProduct n (2*m))
    (continuous_spin n (2*m)) minima_spin hu ha (spin_order a)
  let e := domainHomeo n (2*m)
  exact ⟨e.symm a,(hmv.pullback e).infinite hd
    ((continuous_rootProduct n (2*m)).comp e.continuous)⟩

theorem not_simply_connected (hm : 0 < m) (hn : m ≤ n) :
    ¬SimplyConnectedSpace ↥(domain n (2*m)) := by
  intro h
  obtain ⟨x,hx⟩ := infinite_loops hm hn
  exact hx.false

theorem not_contractible (hm : 0 < m) (hn : m ≤ n) :
    ¬ContractibleSpace ↥(domain n (2*m)) := by
  intro h
  exact not_simply_connected hm hn inferInstance

end Arnold2001_5
