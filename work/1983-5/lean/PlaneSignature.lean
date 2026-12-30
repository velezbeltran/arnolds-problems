module
public import PlaneTop
public import PlaneMiddle
public import PlaneKernel
public import PlaneGram
public import PlaneSlice

/-!
# The middle form on pairs of directions

The bidegree-(m,m) part of the determinant restricts to the Bézoutian
of the leading gradient on two rays. The resulting signed sum of
squares has at most (m+2)/2 positive terms.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial

private theorem eval_ray (P : Poly2) (x : Pt) (i : Fin 2) (t : ℝ) :
    eval x (Polynomial.aeval (X i) (ray P t)) = eval ![x i * t, x i] P := by
  rw [← MvPolynomial.aeval_eq_eval x, ← Polynomial.aeval_algHom_apply,
    aeval_X, Polynomial.aeval_def, ← ray_eval]
  simp

private theorem slice_diff (P : Poly2) (t s : ℝ) :
    slice t s (diff P 0) * (X 0 * C t - X 1 * C s) + slice t s (diff P 1) * (X 0 - X 1) =
      Polynomial.aeval (X 0) (ray P t) - Polynomial.aeval (X 1) (ray P s) := by
  apply MvPolynomial.funext
  intro x
  simp only [map_add,map_mul,map_sub,slice_eval,eval_X,eval_C,eval_ray]
  exact diff_id P ![x 0 * t,x 0] ![x 1 * s,x 1]

private theorem middle_ray (f : Poly2) (m : ℕ) (hd : f.totalDegree ≤ m+2) (t s : ℝ) :
    (t-s) * middle m (kernel f) t s =
      (ray (pderiv 0 f) t).coeff (m+1) * (ray (pderiv 1 f) s).coeff (m+1) -
      (ray (pderiv 1 f) t).coeff (m+1) * (ray (pderiv 0 f) s).coeff (m+1) := by
  have dd (i j : Fin 2) : (slice t s (diff (pderiv i f) j)).totalDegree ≤ m :=
    (slice_deg _ _ _).trans (diff_deg _ _ (Bound.pderiv_degree hd i))
  rw [middle,kernel,map_sub,map_mul,map_mul]
  exact plane_middle (dd 0 0) (dd 0 1) (dd 1 0) (dd 1 1)
    (slice_diff _ t s) (slice_diff _ t s)

private theorem continuous_gram {n : ℕ} (a : Fin n → Polynomial ℝ) (t : ℝ) :
    Continuous (fun s => ∑ i, (a i).eval t * (a i).eval s) :=
  continuous_finsetSum _ (fun i _ => continuous_const.mul (a i).continuous)

theorem middle_gram (f : Poly2) (m : ℕ) (hd : f.totalDegree ≤ m+2) :
    ∃ a : Fin ((m+2)/2) → ℝ → ℝ, ∃ b : Fin (m+2) → ℝ → ℝ, ∀ t s : ℝ,
      middle m (kernel f) t s = (∑ i, a i t * a i s) - ∑ i, b i t * b i s := by
  obtain ⟨h,hh,he⟩ := ray_top f m
  obtain ⟨a,b,hab⟩ := gram (m+2) h hh
  refine ⟨fun i t => (a i).eval t, fun i t => (b i).eval t, fun t s => ?_⟩
  have hoff : Set.EqOn (middle m (kernel f) t) (fun u =>
      (∑ i, (a i).eval t * (a i).eval u) - ∑ i, (b i).eval t * (b i).eval u) {t}ᶜ := by
    intro u hu
    apply mul_left_cancel₀ (sub_ne_zero.mpr (Ne.symm (show u ≠ t from hu)))
    rw [middle_ray f m hd t u,(he t).1,(he u).2,(he t).2,(he u).1]
    exact (hab t u).symm
  exact hoff.closure (continuous_middle _ _ _) ((continuous_gram a t).sub (continuous_gram b t))
    (dense_compl_singleton t s)

end Arnold1983_5.Plane
