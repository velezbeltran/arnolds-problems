module
public import Factor
public import BoundaryWeight

/-!
# Convergent products have convergent factors along a subsequence

The normal and level live in compact sets. Away from the one or two
limiting chord zeros we can divide pointwise. On this dense set,
evaluation of the lower coefficients is a closed linear embedding.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Topology Filter Complex
open scoped ComplexConjugate
variable {k : ℕ}

private theorem avoid (c : Circle) {s : ℝ} (hs : s ∈ Set.Icc (-1) 1) :
    ∃ u v : Circle, u ≠ v ∧ ∀ z, z ≠ u → z ≠ v → chord c s z ≠ 0 := by
  by_cases ht : s ∈ Set.Ioo (-1) 1
  · obtain ⟨u,v,h⟩ := chord_exists c ht
    exact ⟨u,v,h.ne,fun z hu hv hz => ((h.zeros z).mp hz).elim hu hv⟩
  have he : s = -1 ∨ s = 1 := by
    simp only [Set.mem_Icc, Set.mem_Ioo] at hs ht
    grind
  refine ⟨c,-c,?_,?_⟩
  · intro h
    have := congrArg (fun z : Circle => (z:ℂ)) h
    simp only [Circle.coe_neg] at this
    exact c.coe_ne_zero (by linear_combination this / 2)
  intro z hz hn h
  let w := conj (c:ℂ)*(z:ℂ)
  have hw : w.re = s := by simpa [chord,mode,sub_eq_zero,w,eq_comm] using h
  have hu : w.re*w.re+w.im*w.im=1 := by rw [← normSq_apply]; simp [w]
  have hmul : (c:ℂ)*w = z := by
    rw [show w = conj (c:ℂ)*(z:ℂ) by rfl, ← mul_assoc,Complex.mul_conj,Circle.normSq_coe,
      ofReal_one, one_mul]
  rcases he with rfl | rfl
  · have hw' : w = -1 := Complex.ext (by simpa) (by simp; nlinarith)
    exact hn (Subtype.ext (by rw [← hmul,hw']; simp))
  · have hw' : w = 1 := Complex.ext (by simpa) (by simp; nlinarith)
    exact hz (Subtype.ext (by rw [← hmul,hw']; simp))

private def observations (k : ℕ) (u v : Circle) :
    Aux k →ₗ[ℝ] ({z : Circle // z ≠ u ∧ z ≠ v} → ℝ) where
  toFun p z := synth k p z.val
  map_add' p q := by ext; simp
  map_smul' r p := by ext; simp

theorem quotient_limit {c : ℕ → Circle} {s : ℕ → ℝ} {a : ℕ → Coeff (k+1)}
    {p : ℕ → Aux k} {x : Circle} {r : ℝ} {b : Coeff (k+1)}
    (hc : Tendsto c atTop (𝓝 x)) (hs : Tendsto s atTop (𝓝 r))
    (ha : Tendsto a atTop (𝓝 b)) (hr : r ∈ Set.Icc (-1) 1)
    (he : ∀ i z, D (a i) z = chord (c i) (s i) z * weight (c i) (p i) z) :
    ∃ q, Tendsto p atTop (𝓝 q) := by
  obtain ⟨u,v,huv,hd⟩ := avoid x hr
  let f := observations k u v
  have hf : IsClosedEmbedding f := LinearMap.isClosedEmbedding_of_injective
    (LinearMap.ker_eq_bot.mpr (restrict_injective huv))
  let g := fun z : {z : Circle // z ≠ u ∧ z ≠ v} =>
    D b z.val / chord x r z.val - mode (-2*I*(x:ℂ)) (k+1) z.val
  have hfg : Tendsto (f ∘ p) atTop (𝓝 g) := by
    apply tendsto_pi_nhds.mpr
    intro z
    have hne := hd z.val z.property.1 z.property.2
    have hD : Tendsto (fun i => D (a i) z.val) atTop (𝓝 (D b z.val)) :=
      (continuous_D.tendsto _).comp (ha.prodMk_nhds tendsto_const_nhds)
    have hch : Continuous (fun t : Circle × ℝ => chord t.1 t.2 z.val) := by
      unfold chord mode; fun_prop
    have hch' : Tendsto (fun i => chord (c i) (s i) z.val) atTop (𝓝 (chord x r z.val)) :=
      (hch.tendsto _).comp (hc.prodMk_nhds hs)
    have ht : Continuous (fun t : Circle => mode (-2*I*(t:ℂ)) (k+1) z.val) := by
      unfold mode; fun_prop
    apply ((hD.div hch' hne).sub ((ht.tendsto _).comp hc)).congr'
    filter_upwards [hch'.eventually_ne hne] with i hi
    change D (a i) z.val / chord (c i) (s i) z.val - _ = synth k (p i) z.val
    rw [he,mul_div_cancel_left₀ _ hi,weight,Function.comp_apply,add_sub_cancel_right]
    rfl
  obtain ⟨q,hq⟩ := hf.isClosed_range.mem_of_tendsto hfg
    (Eventually.of_forall fun i => ⟨p i,rfl⟩)
  exact ⟨q,hf.tendsto_nhds_iff.mpr (hq.symm ▸ hfg)⟩

end Arnold2001_5
