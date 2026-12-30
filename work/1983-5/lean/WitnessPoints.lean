module
public import WitnessHessian

/-!
# Combining critical-point witnesses in a single equation

All nonzero conditions are imposed by one inverse variable for their
product. The remaining equations contribute individual squares. The
coefficients of the final integer polynomial depend only on the sizes
and the choice of variant.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Encoding
open MvPolynomial
open scoped Matrix

variable {α : Type} {n d k m : ℕ}

/-- The sum of the squares of the top-degree coefficients. -/
def topFactor (a : Exponent n d → Expr α) : Expr α :=
  if d = 0 then 1 else sos fun e : Exponent n d => if e.val.degree = d then a e else 0

theorem topFactor_ne (a : Exponent n d → Expr α) (r : α → ℝ) :
    aeval r (topFactor a) ≠ 0 ↔ (polynomial (read r a)).totalDegree = d := by
  rw [exact_degree]
  by_cases hd : d = 0
  · simp [topFactor, hd]
  · simp only [topFactor, hd, ite_false, false_or, Ne, sos_zero, not_forall]
    refine exists_congr fun e => ?_
    by_cases he : e.val.degree = d <;> simp [he, read]

def separation (x : Fin k → Fin n → Expr α) : Expr α :=
  ∏ e ∈ Finset.univ.filter (fun e : Fin k × Fin k => e.1 < e.2),
    sos fun i => x e.1 i - x e.2 i

theorem separation_ne (x : Fin k → Fin n → Expr α) (r : α → ℝ) :
    aeval r (separation x) ≠ 0 ↔ Function.Injective (fun i => read r (x i)) := by
  rw [separation, map_prod, Finset.prod_ne_zero_iff]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Ne, sos_zero, map_sub, sub_eq_zero,
    ← funext_iff]
  constructor
  · intro h i j he
    rcases lt_trichotomy i j with hij | hij | hij
    · exact (h (i, j) hij he).elim
    · exact hij
    · exact (h (j, i) hij he.symm).elim
  · intro h e he
    exact h.ne he.ne

def guardProduct (a : Exponent n d → Expr α) (x : Fin k → Fin n → Expr α)
    (y : Fin m → Fin n → Expr α) : Expr α :=
  topFactor a * (separation x * ((∏ i, determinant a (x i)) *
    (separation y * ∏ j, determinant a (y j))))

theorem guardProduct_ne (a : Exponent n d → Expr α) (x : Fin k → Fin n → Expr α)
    (y : Fin m → Fin n → Expr α) (r : α → ℝ) :
    aeval r (guardProduct a x y) ≠ 0 ↔
      (polynomial (read r a)).totalDegree = d ∧
      Function.Injective (fun i => read r (x i)) ∧
      (∀ i, (-hessAt (polynomial (read r a)) (read r (x i))).det ≠ 0) ∧
      Function.Injective (fun j => read r (y j)) ∧
      ∀ j, nonsingular (polynomial (read r a)) (read r (y j)) := by
  simp only [guardProduct, map_mul, mul_ne_zero_iff, topFactor_ne, separation_ne, map_prod,
    Finset.prod_ne_zero_iff, Finset.mem_univ, forall_true_left, determinant_eval, regular_iff]

def residual (a : Exponent n d → Expr α) (x : Fin k → Fin n → Expr α)
    (y : Fin m → Fin n → Expr α) (L : Fin k → Square n (Expr α)) : Expr α :=
  (∑ i, sos (gradient a (x i))) + ((∑ i, sos (gramRows a (x i) (L i))) +
    ∑ j, sos (gradient a (y j)))

theorem residual_nonneg (a : Exponent n d → Expr α) (x : Fin k → Fin n → Expr α)
    (y : Fin m → Fin n → Expr α) (L : Fin k → Square n (Expr α)) (r : α → ℝ) :
    0 ≤ aeval r (residual a x y L) := by
  simp only [residual, map_add, map_sum]
  exact add_nonneg (Finset.sum_nonneg fun _ _ => sos_nonneg _ _)
    (add_nonneg (Finset.sum_nonneg fun _ _ => sos_nonneg _ _)
      (Finset.sum_nonneg fun _ _ => sos_nonneg _ _))

theorem residual_zero (a : Exponent n d → Expr α) (x : Fin k → Fin n → Expr α)
    (y : Fin m → Fin n → Expr α) (L : Fin k → Square n (Expr α)) (r : α → ℝ) :
    aeval r (residual a x y L) = 0 ↔
      (∀ i, critical (polynomial (read r a)) (read r (x i))) ∧
      (∀ i, -hessAt (polynomial (read r a)) (read r (x i)) =
        (readMatrix r (L i))ᵀ * readMatrix r (L i)) ∧
      (∀ j, critical (polynomial (read r a)) (read r (y j))) := by
  simp only [residual, map_add, map_sum]
  rw [add_eq_zero_iff_of_nonneg (Finset.sum_nonneg fun _ _ => sos_nonneg _ _)
    (add_nonneg (Finset.sum_nonneg fun _ _ => sos_nonneg _ _)
      (Finset.sum_nonneg fun _ _ => sos_nonneg _ _)),
    add_eq_zero_iff_of_nonneg (Finset.sum_nonneg fun _ _ => sos_nonneg _ _)
      (Finset.sum_nonneg fun _ _ => sos_nonneg _ _)]
  simp only [Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sos_nonneg _ _),
    Finset.mem_univ, forall_true_left, gradient_zero, gram_zero]

/-- One extra scalar enforces all the nonequalities at once. -/
def squash (p q : Expr α) : Expr (α ⊕ Unit) :=
  (rename Sum.inl p * X (Sum.inr ()) - 1) ^ 2 + rename Sum.inl q

theorem squash_iff (p q : Expr α) (r : α → ℝ) (hq : 0 ≤ aeval r q) :
    (∃ z : Unit → ℝ, aeval (Sum.elim r z) (squash p q) = 0) ↔
      aeval r p ≠ 0 ∧ aeval r q = 0 := by
  have he (z : Unit → ℝ) : aeval (Sum.elim r z) (squash p q) = 0 ↔
      (aeval r p * z () = 1 ∧ aeval r q = 0) := by
    rw [squash, map_add, map_pow, map_sub, map_one, map_mul, aeval_X, aeval_rename,
      aeval_rename]
    change (aeval r p * z () - 1)^2 + aeval r q = 0 ↔ _
    rw [add_eq_zero_iff_of_nonneg (sq_nonneg _) hq, sq_eq_zero_iff, sub_eq_zero]
  simp only [he]
  constructor
  · rintro ⟨z, hz, h⟩
    exact ⟨left_ne_zero_of_mul_eq_one hz, h⟩
  · rintro ⟨hp, h⟩
    exact ⟨fun _ => (aeval r p)⁻¹, mul_inv_cancel₀ hp, h⟩

end Arnold1983_5.Encoding
