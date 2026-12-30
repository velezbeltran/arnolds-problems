module
public import Weights
public import Fourier
public import Products

/-!
# Allowing the weight to vanish

Its highest harmonic stays nonzero, so the mean remains positive.
The same top-coefficient test for the product with a chord excludes
the two extreme projections even when the weight has zeros.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped ComplexConjugate
variable {n k : ℕ} {c : Circle} {p : Aux k}

theorem top_nonzero {F : Circle → ℝ} {t : ℂ} (ht : t ≠ 0)
    (hb : F - mode t (n+1) ∈ band n) : F ≠ 0 := by
  obtain ⟨q,hq⟩ := hb
  let a : Coeff (n+1) := Fin.snoc q.2 t
  have ha (z : Circle) : wave a z = wave q.2 z + mode t (n+1) z := by
    unfold wave
    rw [Fin.sum_univ_castSucc]
    simp only [a, Fin.snoc_last, Fin.snoc_castSucc, Fin.val_castSucc, Fin.val_last]
  intro hF
  have he : (q.1,a) = (0:Aux (n+1)) := by
    refine aux_injective (funext fun z => ?_)
    change q.1 + wave a z = (0 : ℝ) + wave (0 : Coeff (n+1)) z
    rw [ha, ← add_assoc, ← synth_apply q, hq, hF]
    simp [wave, mode]
  have hz := congrArg (fun r : Aux (n+1) => r.2 (Fin.last n)) he
  change a (Fin.last n) = 0 at hz
  exact ht (by simpa only [a, Fin.snoc_last] using hz)

theorem derivative_ne_zero (a : Coeff n) : D a ≠ 0 := by
  apply top_nonzero Complex.I_ne_zero (n := n)
  change wave a + mode Complex.I (n+1) - mode Complex.I (n+1) ∈ _
  rw [add_sub_cancel_right]
  exact wave_mem a

theorem chord_weight_ne_zero (c : Circle) (s : ℝ) (p : Aux k) :
    chord c s * weight c p ≠ 0 :=
  top_nonzero Complex.I_ne_zero (product_mem c s p)

theorem weight_ne_zero (c : Circle) (p : Aux k) : weight c p ≠ 0 := by
  intro h
  apply chord_weight_ne_zero c 0 p
  rw [h,mul_zero]

theorem avg_weight_pos (hp : ∀ z, 0 ≤ weight c p z) : 0 < avg (weight c p) := by
  obtain ⟨z,hz⟩ := Function.ne_iff.mp (weight_ne_zero c p)
  rw [← avg_const 0]
  exact avg_lt continuous_const (by unfold weight wave mode; fun_prop)
    hp ((hp z).lt_of_ne hz.symm)

theorem balance_weight_iff (s : ℝ) (hp : ∀ z, 0 ≤ weight c p z) :
    avg (fun z => chord c s z * weight c p z) = 0 ↔ s = balance c (weight c p) := by
  unfold balance chord
  simp only [sub_mul]
  rw [avg_sub (f := fun z => s * weight c p z)
    (g := fun z => mode (conj (c:ℂ)) 1 z * weight c p z)
    (by unfold weight wave mode; fun_prop) (by unfold weight wave mode; fun_prop),
    eq_div_iff (avg_weight_pos hp).ne', sub_eq_zero]
  unfold avg
  rw [MeasureTheory.integral_const_mul]

theorem balance_weight_mem (hp : ∀ z, 0 ≤ weight c p z) :
    balance c (weight c p) ∈ Ioo (-1) 1 := by
  let s := balance c (weight c p)
  let F := fun z => chord c s z * weight c p z
  have hf : Continuous F := by unfold F chord weight wave mode; fun_prop
  have hav : avg F = 0 := (balance_weight_iff s hp).mpr rfl
  obtain ⟨z,hz⟩ := Function.ne_iff.mp (chord_weight_ne_zero c s p)
  change F z ≠ 0 at hz
  have hb (w : Circle) : -1 ≤ mode (conj (c:ℂ)) 1 w ∧ mode (conj (c:ℂ)) 1 w ≤ 1 := by
    apply abs_le.mp
    unfold mode
    exact (Complex.abs_re_le_norm _).trans (by simp)
  change -1 < s ∧ s < 1
  constructor
  · by_contra! h
    have hle (w : Circle) : F w ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (h.trans (hb w).1)) (hp w)
    have := avg_lt hf continuous_const hle ((hle z).lt_of_ne hz)
    rw [hav, avg_const] at this
    exact lt_irrefl _ this
  · by_contra! h
    have hle (w : Circle) : 0 ≤ F w :=
      mul_nonneg (sub_nonneg.mpr ((hb w).2.trans h)) (hp w)
    have := avg_lt continuous_const hf hle ((hle z).lt_of_ne hz.symm)
    rw [hav, avg_const] at this
    exact lt_irrefl _ this

theorem continuous_balance_weight {X : Type*} [TopologicalSpace X] {c : X → Circle} {p : X → Aux k}
    (hc : Continuous c) (hp : Continuous p) (hn : ∀ x z, 0 ≤ weight (c x) (p x) z) :
    Continuous (fun x => balance (c x) (weight (c x) (p x))) := by
  unfold balance
  apply Continuous.div (continuous_avg ?_) (continuous_avg ?_)
  · exact fun x => (avg_weight_pos (hn x)).ne'
  · unfold Function.uncurry weight wave mode
    fun_prop
  · unfold Function.uncurry weight wave mode
    fun_prop

theorem closure_positive (k : ℕ) :
    closure (Positive k) = {q | ∀ z, 0 ≤ weight q.1 q.2 z} := by
  apply Set.Subset.antisymm
  · intro q hq z
    have hs : Positive k ⊆ {p : Circle × Aux k | 0 ≤ weight p.1 p.2 z} :=
      fun _ h => (h z).le
    exact closure_minimal hs (isClosed_le continuous_const (by unfold weight wave mode; fun_prop)) hq
  · intro q hq
    let f : ℝ → Circle × Aux k := fun ε => (q.1,q.2.1 + ε,q.2.2)
    have hf : Continuous f := by unfold f; fun_prop
    have ht : Tendsto f (𝓝[>] 0) (𝓝 q) := by
      simpa [f] using (hf.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Ioi (0:ℝ)))
    apply mem_closure_of_tendsto ht
    filter_upwards [self_mem_nhdsWithin] with ε hε
    intro z
    change 0 < ε at hε
    change 0 < weight q.1 (q.2.1 + ε,q.2.2) z
    have hz : 0 ≤ weight q.1 q.2 z := hq z
    unfold weight at hz ⊢
    dsimp only
    linarith

end Arnold2001_5
