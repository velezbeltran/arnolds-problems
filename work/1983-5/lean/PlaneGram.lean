module
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# Real Gram decomposition of the binary gradient Bézoutian

Factor the dehomogenized form over the reals. A linear factor gives
one negative square. A monic irreducible quadratic gives one positive
square and two negative squares, which need not be independent.
After padding with zeros, center the negative rows to incorporate
the product of the two derivatives in the gradient Bézoutian.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Polynomial

variable {p q m n : ℕ} {f g : ℝ[X]}

private def rows (a : Fin n → ℝ[X]) (t : ℝ) : ℝ := ∑ i, (a i).eval t

private def pairing (a : Fin n → ℝ[X]) (t s : ℝ) : ℝ :=
  ∑ i, (a i).eval t * (a i).eval s

private theorem join_rows (a : Fin m → ℝ[X]) (b : Fin n → ℝ[X]) (t : ℝ) :
    rows (Fin.append a b) t = rows a t + rows b t := by
  simp only [rows,Fin.sum_univ_add,Fin.append_left,Fin.append_right]

private theorem join_pairing (a : Fin m → ℝ[X]) (b : Fin n → ℝ[X]) (t s : ℝ) :
    pairing (Fin.append a b) t s = pairing a t s + pairing b t s := by
  simp only [pairing,Fin.sum_univ_add,Fin.append_left,Fin.append_right]

private theorem mult_rows (a : Fin n → ℝ[X]) (g : ℝ[X]) (t : ℝ) :
    rows (fun i => a i * g) t = rows a t * g.eval t := by
  simp only [rows,Finset.sum_mul,eval_mul]

private theorem mult_pairing (a : Fin n → ℝ[X]) (g : ℝ[X]) (t s : ℝ) :
    pairing (fun i => a i * g) t s = pairing a t s * (g.eval t * g.eval s) := by
  simp only [pairing,Finset.sum_mul,eval_mul]
  exact Finset.sum_congr rfl fun i _ => by ring

private def decomposition (f : ℝ[X]) (p n : ℕ) : Prop :=
  ∃ a : Fin p → ℝ[X], ∃ b : Fin n → ℝ[X],
    (∀ t, rows b t = (derivative f).eval t) ∧
    ∀ t s : ℝ, (t-s) * (pairing a t s - pairing b t s) =
      (derivative f).eval t * f.eval s - f.eval t * (derivative f).eval s

private theorem pad (hp : p ≤ q) (hm : m ≤ n) (h : decomposition f p m) :
    decomposition f q n := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hp
  obtain ⟨l,rfl⟩ := Nat.exists_eq_add_of_le hm
  obtain ⟨a,b,hb,hab⟩ := h
  refine ⟨Fin.append a (fun _ => 0),Fin.append b (fun _ => 0),?_,?_⟩
  · intro t
    rw [join_rows,hb]
    simp [rows]
  · intro t s
    rw [join_pairing,join_pairing,← hab]
    simp [pairing]

private theorem combine (hf : decomposition f p m) (hg : decomposition g q n) :
    decomposition (f*g) (p+q) (m+n) := by
  obtain ⟨a,b,hb,hab⟩ := hf
  obtain ⟨c,e,he,hce⟩ := hg
  refine ⟨Fin.append (fun i => a i * g) (fun i => c i * f),
    Fin.append (fun i => b i * g) (fun i => e i * f),?_,?_⟩
  · intro t
    rw [join_rows,mult_rows,mult_rows,hb,he,derivative_mul,eval_add,eval_mul,eval_mul]
    ring
  · intro t s
    rw [join_pairing,join_pairing,mult_pairing,mult_pairing,mult_pairing,mult_pairing]
    simp only [derivative_mul,eval_add,eval_mul]
    linear_combination (g.eval t * g.eval s) * hab t s + (f.eval t * f.eval s) * hce t s

private theorem linear_piece (a : ℝ) : decomposition (X + C a) 0 1 := by
  refine ⟨fun _ => 0, fun _ => 1,?_,?_⟩
  · intro t
    simp [rows]
  · intro t s
    simp [pairing]

private theorem quadratic_piece (a b : ℝ) (hab : 0 ≤ 2*b - a^2/2) :
    decomposition (X^2 + C a * X + C b) 1 2 := by
  refine ⟨fun _ => C (Real.sqrt (2*b - a^2/2)), fun _ => X + C (a/2),?_,?_⟩
  · intro t
    simp [rows]
    ring
  · intro t s
    simp [pairing]
    linear_combination (t-s) * Real.sq_sqrt hab

private theorem irreducible_piece (hm : Monic f) (hi : Irreducible f) :
    decomposition f (f.natDegree/2) f.natDegree := by
  have hd := hi.natDegree_pos
  have hd' := hi.natDegree_le_two
  rcases show f.natDegree = 1 ∨ f.natDegree = 2 by omega with h|h
  · rw [h]
    obtain ⟨a,rfl⟩ := isMonicOfDegree_one_iff.mp (show IsMonicOfDegree f 1 from ⟨h,hm⟩)
    exact linear_piece a
  · rw [h]
    obtain ⟨a,b,rfl⟩ := isMonicOfDegree_two_iff.mp (show IsMonicOfDegree f 2 from ⟨h,hm⟩)
    apply quadratic_piece
    by_contra! hn
    have hs := Real.sq_sqrt (show 0 ≤ a^2/4 - b by linarith)
    have hz : IsRoot (X^2 + C a * X + C b) (Real.sqrt (a^2/4 - b) - a/2) := by
      simp only [IsRoot,eval_add,eval_pow,eval_X,eval_C,eval_mul]
      linear_combination hs
    exact hi.not_isRoot_of_natDegree_ne_one (by omega) hz

private theorem factor_decomp (f : ℝ[X]) :
    decomposition f (f.natDegree/2) f.natDegree := by
  by_cases hz : f.natDegree = 0
  · rw [hz,eq_C_of_natDegree_eq_zero hz]
    exact ⟨fun _ => 0, fun _ => 0, by simp [rows], by simp [pairing]⟩
  obtain ⟨g,hm,hi,r,hf⟩ := exists_monic_irreducible_factor f
    (not_isUnit_of_natDegree_pos f (Nat.pos_of_ne_zero hz))
  have hr : r ≠ 0 := by
    rintro rfl
    simp [hf] at hz
  have he : f.natDegree = g.natDegree + r.natDegree := hf ▸ natDegree_mul hi.ne_zero hr
  have hpos := hi.natDegree_pos
  have hdec := combine (irreducible_piece hm hi) (factor_decomp r)
  rw [← hf] at hdec
  exact pad (by omega) (by omega) hdec
termination_by f.natDegree
decreasing_by omega

private theorem shift_pairing (a : Fin n → ℝ[X]) (f : ℝ[X]) (t s : ℝ) :
    pairing (fun i => a i - f) t s = pairing a t s -
      rows a t * f.eval s - f.eval t * rows a s + n * (f.eval t * f.eval s) := by
  have hs : (n : ℝ) * (f.eval t * f.eval s) = ∑ _i : Fin n, f.eval t * f.eval s := by simp
  rw [hs]
  simp only [rows,pairing,Finset.sum_mul,Finset.mul_sum,← Finset.sum_sub_distrib,
    ← Finset.sum_add_distrib,eval_sub]
  exact Finset.sum_congr rfl fun i _ => by ring

private theorem recenter (a : Fin p → ℝ[X]) (b : Fin n → ℝ[X]) (hn : n ≠ 0)
    (hb : ∀ t, rows b t = (derivative f).eval t) (t s : ℝ) :
    pairing (fun i => a i * C (Real.sqrt n)) t s -
        pairing (fun i => (b i - derivative f * C (n : ℝ)⁻¹) * C (Real.sqrt n)) t s =
      n * (pairing a t s - pairing b t s) +
        (derivative f).eval t * (derivative f).eval s := by
  have hnr : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [mult_pairing,mult_pairing,shift_pairing,hb,hb]
  simp only [eval_C,eval_mul,← pow_two,Real.sq_sqrt (Nat.cast_nonneg _)]
  field_simp
  ring

/-- A signed polynomial Gram representation of the gradient Bézoutian.
There are at most ⌊d/2⌋ positive rows, including when the univariate
polynomial has degree strictly less than d or has multiple roots. -/
theorem gram (d : ℕ) (h : ℝ[X]) (hh : h.natDegree ≤ d) :
    ∃ a : Fin (d/2) → ℝ[X], ∃ b : Fin d → ℝ[X], ∀ t s : ℝ,
      (t-s) * ((∑ i, (a i).eval t * (a i).eval s) - ∑ i, (b i).eval t * (b i).eval s) =
      (derivative h).eval t * ((d:ℝ) * h.eval s - s * (derivative h).eval s) -
      ((d:ℝ) * h.eval t - t * (derivative h).eval t) * (derivative h).eval s := by
  by_cases hd : d = 0
  · subst d
    rw [eq_C_of_natDegree_eq_zero (Nat.eq_zero_of_le_zero hh)]
    exact ⟨fun _ => 0,fun _ => 0,by simp⟩
  obtain ⟨a,b,hb,hab⟩ := pad (show h.natDegree/2 ≤ d/2 by omega) hh (factor_decomp h)
  refine ⟨fun i => a i * C (Real.sqrt d),
    fun i => (b i - derivative h * C (d : ℝ)⁻¹) * C (Real.sqrt d),fun t s => ?_⟩
  change (t-s) * (pairing _ t s - pairing _ t s) = _
  rw [recenter a b hd hb]
  linear_combination (d : ℝ) * hab t s

end Arnold1983_5.Plane
