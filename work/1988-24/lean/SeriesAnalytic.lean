module

public import Series
public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
public import Mathlib.Analysis.Analytic.Uniqueness
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Matrix.Normed
import Mathlib.Tactic.FieldSimp

/-!
# Convergent series at the zero matrix

Take real analytic germs on a finite-dimensional vector space. Restriction
to a line through zero identifies each homogeneous part with the corresponding
ordinary Taylor coefficient. The one-variable product rule then gives the
formal identity without a common radius for all directions.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

open Filter Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {ok : V → ℝ → Prop} {h m : ℕ}

/-- An analytic sum of squares on some neighborhood of zero, tested on
the admissible inputs in that neighborhood. -/
def AnalyticSOS (ok : V → ℝ → Prop) (m : ℕ) : Prop :=
  ∃ p : Fin m → V → ℝ, (∀ i, AnalyticAt ℝ (p i) 0) ∧
    ∀ᶠ x in 𝓝 (0 : V), ∀ d, ok x d → ∑ i, p i x ^ 2 = d

theorem IsPoly.analyticAt {f : V → ℝ} (hf : IsPoly f) (x : V) :
    AnalyticAt ℝ f x := by
  induction hf with
  | const => exact analyticAt_const
  | linear L => exact L.analyticAt x
  | add _ _ ih ig => exact ih.add ig
  | mul _ _ ih ig => exact ih.mul ig

theorem PolynomialSOS.toAnalytic (hp : PolynomialSOS ok m) : AnalyticSOS ok m := by
  obtain ⟨p,hp,he⟩ := hp
  exact ⟨p, fun i => (hp i).analyticAt _, Eventually.of_forall he⟩

private theorem poly_prod {ι : Type*} {s : Finset ι} {p : ι → V → ℝ}
    (hp : ∀ i ∈ s, IsPoly (p i)) : IsPoly (fun x => ∏ i ∈ s, p i x) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (IsPoly.const (V := V) 1)
  | @insert i s hi ih =>
    simp only [Finset.prod_insert hi]
    exact (hp i (by simp)).mul (ih (fun j hj => hp j (by simp [hj])))

/-- A multilinear form evaluated on the diagonal is a homogeneous
polynomial in real linear coordinates. -/
theorem isForm_diagonal [FiniteDimensional ℝ V] {n : ℕ}
    (P : ContinuousMultilinearMap ℝ (fun _ : Fin n => V) ℝ) :
    IsForm n (fun x => P (fun _ => x)) := by
  classical
  constructor
  · let b := Module.finBasis ℝ V
    let ι := Fin (Module.finrank ℝ V)
    have H : (fun x => P (fun _ => x)) = fun x =>
        ∑ r : Fin n → ι, (∏ i, b.repr x (r i)) * P (fun i => b (r i)) := by
      funext x
      have g := P.map_sum (α := fun _ => ι) (fun _ j => b.repr x j • b j)
      simp only [ι, b.sum_repr] at g
      rw [g]
      refine Finset.sum_congr rfl (fun r _ => ?_)
      exact P.map_smul_univ (fun i => b.repr x (r i)) (fun i => b (r i))
    rw [H]
    apply IsPoly.sum (p := fun r : Fin n → ι => fun x =>
      (∏ i, b.repr x (r i)) * P (fun i => b (r i)))
    intro r _
    apply IsPoly.mul _ (.const _)
    exact poly_prod (p := fun i x => b.repr x (r i))
      (fun i _ => .linear (b.coord (r i)).toContinuousLinearMap)
  · intro r x
    simpa using P.map_smul_univ (fun _ => r) (fun _ => x)

private theorem line_series {f : V → ℝ} {P : FormalMultilinearSeries ℝ V ℝ}
    (hp : HasFPowerSeriesAt f P 0) (x : V) :
    HasFPowerSeriesAt (fun t : ℝ => f (t • x))
      (P.compContinuousLinearMap (ContinuousLinearMap.toSpanSingleton ℝ x)) 0 := by
  let L := ContinuousLinearMap.toSpanSingleton ℝ x
  have h : HasFPowerSeriesAt f P (L 0) := by rwa [map_zero]
  exact h.compContinuousLinearMap

private theorem line_coeff {f : V → ℝ} {P : FormalMultilinearSeries ℝ V ℝ}
    (hp : HasFPowerSeriesAt f P 0) (x : V) (j : ℕ) :
    P j (fun _ => x) =
      iteratedDeriv j (fun t : ℝ => f (t • x)) 0 / (j.factorial : ℝ) := by
  have hl := line_series hp x
  have he := hl.eq_formalMultilinearSeries hl.analyticAt.hasFPowerSeriesAt
  have hc := congrArg (fun Q : FormalMultilinearSeries ℝ ℝ ℝ => Q.coeff j) he
  rw [FormalMultilinearSeries.coeff_ofScalars] at hc
  dsimp only [FormalMultilinearSeries.coeff] at hc
  rw [FormalMultilinearSeries.compContinuousLinearMap_apply] at hc
  simpa only [Function.comp_def, Pi.one_apply, ContinuousLinearMap.toSpanSingleton_apply,
    one_smul] using hc

private theorem square_coeff {g : ℝ → ℝ} (hg : AnalyticAt ℝ g 0) (n : ℕ) :
    (∑ j ∈ Finset.range (n+1),
      (iteratedDeriv j g 0 / (j.factorial : ℝ)) *
        (iteratedDeriv (n-j) g 0 / ((n-j).factorial : ℝ))) =
      iteratedDeriv n (fun t => g t ^ 2) 0 / (n.factorial : ℝ) := by
  simp only [sq]
  rw [iteratedDeriv_fun_mul (f := g) (g := g) hg.contDiffAt hg.contDiffAt,
    Finset.sum_div]
  refine Finset.sum_congr rfl (fun j hj => ?_)
  have hle : j ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  have hc : (n.choose j : ℝ) * (j.factorial : ℝ) * ((n-j).factorial : ℝ) =
      (n.factorial : ℝ) := by exact_mod_cast Nat.choose_mul_factorial_mul_factorial hle
  have h1 : (j.factorial : ℝ) ≠ 0 := by positivity
  have h2 : ((n-j).factorial : ℝ) ≠ 0 := by positivity
  have h3 : (n.factorial : ℝ) ≠ 0 := by positivity
  rw [div_mul_div_comm, div_eq_div_iff (mul_ne_zero h1 h2) h3, ← hc]
  ring

private theorem scalar_coeff {g : Fin m → ℝ → ℝ} (hg : ∀ i, AnalyticAt ℝ (g i) 0)
    {d : ℝ} {k : ℕ}
    (he : (fun t => ∑ i, g i t ^ 2) =ᶠ[𝓝 0] (fun t : ℝ => t^k * d)) (n : ℕ) :
    (∑ i, ∑ j ∈ Finset.range (n+1),
      (iteratedDeriv j (g i) 0 / (j.factorial : ℝ)) *
        (iteratedDeriv (n-j) (g i) 0 / ((n-j).factorial : ℝ))) =
      if n = k then d else 0 := by
  have hs : ∀ i ∈ Finset.univ, ContDiffAt ℝ n (fun t => g i t ^ 2) 0 :=
    fun i _ => ((hg i).pow 2).contDiffAt
  calc
    _ = ∑ i, iteratedDeriv n (fun t => g i t ^ 2) 0 / (n.factorial : ℝ) :=
      Finset.sum_congr rfl (fun i _ => square_coeff (hg i) n)
    _ = _ := by
      rw [← Finset.sum_div, ← iteratedDeriv_fun_sum hs, he.iteratedDeriv_eq n,
        iteratedDeriv_mul_const_field, iteratedDeriv_fun_pow_zero]
      by_cases hn : n = k
      · subst n
        have h1 : (k.factorial : ℝ) ≠ 0 := by positivity
        simp only [↓reduceIte]
        field_simp
      · simp [hn]

/-- Taylor expansion along each line gives an identity of formal series
even when the analytic equality only holds in a neighborhood of zero. -/
theorem AnalyticSOS.toFormal [FiniteDimensional ℝ V] (ha : AnalyticSOS ok m)
    (hscale : ∀ x d, ok x d → ∀ t : ℝ, ok (t • x) (t^(2*h)*d)) :
    FormalSOS ok h m := by
  obtain ⟨f,hf,he⟩ := ha
  choose P hP using hf
  refine ⟨fun i n x => P i n (fun _ => x), fun i n => isForm_diagonal (P i n), ?_⟩
  intro x d hx n
  let g (i : Fin m) (t : ℝ) := f i (t • x)
  have hg : ∀ i, AnalyticAt ℝ (g i) 0 := fun i => (line_series (hP i) x).analyticAt
  have ht : Tendsto (fun t : ℝ => t • x) (𝓝 0) (𝓝 0) := by
    have hcon : Continuous (fun t : ℝ => t • x) := continuous_id.smul continuous_const
    simpa only [zero_smul] using hcon.tendsto 0
  have hline : (fun t => ∑ i, g i t ^ 2) =ᶠ[𝓝 0] (fun t : ℝ => t^(2*h) * d) := by
    filter_upwards [ht.eventually he] with t hh
    exact hh _ (hscale x d hx t)
  simp_rw [line_coeff (hP _) x]
  exact scalar_coeff hg hline n

theorem analytic_iff_formal [FiniteDimensional ℝ V]
    (hscale : ∀ x d, ok x d → ∀ t : ℝ, ok (t • x) (t^(2*h)*d)) :
    AnalyticSOS ok m ↔ FormalSOS ok h m :=
  ⟨fun ha => ha.toFormal hscale, fun hf => hf.toPolynomial.toAnalytic⟩

end Arnold1988_24
