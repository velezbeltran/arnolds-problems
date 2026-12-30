module
public import Model

/-! # A uniform bound on all critical points, including the discriminant -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped Real ComplexConjugate
open Complex Polynomial
variable {n r : ℕ}

/-- Clear the negative powers in twice the derivative. -/
def cleared (a : Coeff n) : ℂ[X] :=
  ∑ i : Fin n, (C (a i) * X^(n+1+(i.val+1)) + C (conj (a i)) * X^(n-i.val)) +
    (C I * X^(2*(n+1)) + C (-I))

theorem cleared_degree (a : Coeff n) : (cleared a).natDegree ≤ 2*(n+1) := by
  unfold cleared
  apply natDegree_add_le_of_degree_le
  · refine natDegree_sum_le_of_forall_le _ _ (fun i _ => ?_)
    exact natDegree_add_le_of_degree_le ((natDegree_C_mul_X_pow_le _ _).trans (by omega))
      ((natDegree_C_mul_X_pow_le _ _).trans (by omega))
  · exact natDegree_add_le_of_degree_le (natDegree_C_mul_X_pow_le _ _) (by simp)

theorem cleared_ne_zero (a : Coeff n) : cleared a ≠ 0 := by
  have he : (cleared a).eval 0 = -I := by
    unfold cleared
    rw [eval_add,eval_finsetSum,Finset.sum_eq_zero,zero_add]
    · simp [zero_pow (by omega : 2*(n+1) ≠ 0)]
    · intro i _
      simp [zero_pow (by omega : n+1+(i.val+1) ≠ 0),zero_pow (by omega : n-i.val ≠ 0)]
  intro h
  rw [h,eval_zero] at he
  exact (neg_ne_zero.mpr I_ne_zero) he.symm

private theorem pair_eval (a : ℂ) (z : Circle) (j k : ℕ) :
    a * (z:ℂ)^(k+j+j) + conj a * (z:ℂ)^k =
      (z:ℂ)^(k+j) * ((2 * mode a j z : ℝ) : ℂ) := by
  have hu : (z:ℂ)^j * conj ((z:ℂ)^j) = 1 := by
    rw [mul_conj]; simp
  rw [mode,← add_conj,map_mul,mul_add]
  congr 1
  · ring
  · calc
      _ = conj a * (z:ℂ)^k * ((z:ℂ)^j * conj ((z:ℂ)^j)) := by rw [hu,mul_one]
      _ = _ := by ring

theorem cleared_eval (a : Coeff n) (z : Circle) :
    (cleared a).eval (z:ℂ) = (z:ℂ)^(n+1) * ((2*D a z : ℝ) : ℂ) := by
  unfold cleared D wave
  rw [eval_add,eval_finsetSum]
  conv_rhs => rw [mul_add,Finset.mul_sum,ofReal_add,ofReal_sum,mul_add,Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl (fun i _ => ?_)
    have he := pair_eval (a i) z (i.val+1) (n-i.val)
    rw [show n-i.val+(i.val+1) = n+1 by omega] at he
    simpa only [eval_add,eval_mul,eval_C,eval_pow,eval_X] using he
  · have he := pair_eval I z (n+1) 0
    rw [zero_add,← two_mul,pow_zero,mul_one,conj_I] at he
    simpa only [eval_add,eval_mul,eval_C,eval_pow,eval_X] using he

private theorem in_roots (a : Coeff n) :
    MapsTo (fun z : Circle => (z:ℂ)) {z | D a z = 0} ↑(cleared a).roots.toFinset := by
  intro z hz
  change D a z = 0 at hz
  rw [Finset.mem_coe,Multiset.mem_toFinset,mem_roots (cleared_ne_zero a),IsRoot.def,
    cleared_eval,hz,mul_zero,ofReal_zero,mul_zero]

theorem D_finite_zeros (a : Coeff n) : {z | D a z = 0}.Finite :=
  Set.Finite.of_injOn (in_roots a) (fun _ _ _ _ h => Circle.ext h) (Finset.finite_toSet _)

theorem D_zero_bound (a : Coeff n) : {z | D a z = 0}.ncard ≤ 2*(n+1) := by
  calc
    _ ≤ (↑(cleared a).roots.toFinset : Set ℂ).ncard :=
      ncard_le_ncard_of_injOn _ (fun _ hz => in_roots a hz) (fun _ _ _ _ h => Circle.ext h)
    _ = (cleared a).roots.toFinset.card := ncard_coe_finset _
    _ ≤ (cleared a).roots.card := Multiset.toFinset_card_le _
    _ ≤ _ := (card_roots' _).trans (cleared_degree a)

theorem D_dense_nonzero (a : Coeff n) : Dense {z | D a z ≠ 0} := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x,hx⟩ => ?_
  let X := fun t : ℝ => x * Circle.exp t
  have hh : X ⁻¹' U ∈ 𝓝 (0:ℝ) :=
    (show Continuous X by unfold X; fun_prop).continuousAt.preimage_mem_nhds
      (hU.mem_nhds (by simpa [X] using hx))
  obtain ⟨δ,hδ,hsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hh
  rw [Real.closedBall_eq_Icc,zero_sub,zero_add] at hsub
  let I := Ioo (0:ℝ) (min δ π)
  have hi : ∀ t ∈ I, X t ∈ U := fun t ht =>
    hsub ⟨(neg_neg_of_pos hδ).le.trans ht.1.le, ht.2.le.trans (min_le_left _ _)⟩
  have hX : InjOn X I := by
    intro t ht s hs he
    have hl : min δ π - 0 < 2*π := by linarith [min_le_right δ π, Real.pi_pos]
    exact Circle.exp_injOn_Icc hl (Ioo_subset_Icc_self ht) (Ioo_subset_Icc_self hs)
      (mul_left_cancel he)
  by_contra h
  have hf : MapsTo X I {z | D a z = 0} := fun t ht => by
    change D a (X t) = 0
    by_contra hn
    exact h ⟨X t,hi t ht,hn⟩
  exact Ioo_infinite (lt_min hδ Real.pi_pos) (Set.Finite.of_injOn hf hX (D_finite_zeros a))

end Arnold2001_5
