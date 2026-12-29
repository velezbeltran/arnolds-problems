module
public import Model
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Positivity

/-!
# A grid inside every sufficiently large dilation

Start at an interior point c. Round R*c upward and take two further
steps to keep all grid coordinates at least two. For R ≥ L the total
rounding error and the side length together fit within 5*R/L, so a
fixed choice of L works for the entire tail of dilations.
-/

@[expose] public section
noncomputable section
namespace Arnold1999_9

theorem interior_grid {n : ℕ} {D : Set (Fin n → ℝ)}
    (hp : ∀ x ∈ D, ∀ i, 0 < x i) (hi : (interior D).Nonempty) :
    ∃ (L B : ℕ), 0 < L ∧ ∃ T : ℕ, ∀ R : ℝ, (T:ℝ) ≤ R →
      ∃ (t : ℕ) (b : Vec n), R ≤ (L:ℝ)*t ∧ (∀ i, 2 ≤ b i) ∧ (∀ i, b i ≤ B*t) ∧
      ∀ x : Vec n, (∀ i, b i ≤ x i ∧ x i < b i+t) → (fun i => (x i : ℝ)/R) ∈ D := by
  obtain ⟨c,hc⟩ := hi
  obtain ⟨r,hr,hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hc)
  obtain ⟨L,hL⟩ := exists_nat_gt (5/r)
  have hLpos : (0:ℝ) < L := lt_trans (by positivity) hL
  let N := Finset.univ.sup fun i => ⌈c i⌉₊
  refine ⟨L,N*L+3,Nat.cast_pos.mp hLpos,L,?_⟩
  intro R hR
  have hRpos := hLpos.trans_le hR
  have hsize : 1 ≤ R/L := (one_le_div hLpos).mpr hR
  let t := ⌈R/L⌉₊
  let b : Vec n := fun i => ⌈c i*R⌉₊+2
  have ht : R/L ≤ (t:ℝ) := Nat.le_ceil _
  have hRt : R ≤ (L:ℝ)*t := by rw [mul_comm]; exact (div_le_iff₀ hLpos).mp ht
  have hb (i : Fin n) : (b i:ℝ) < c i*R + 3 := by
    have hu := Nat.ceil_lt_add_one (mul_pos (hp c (interior_subset hc) i) hRpos).le
    unfold b
    push_cast
    linarith only [hu]
  refine ⟨t,b,hRt,fun i => Nat.le_add_left 2 _,?_,?_⟩
  · intro i
    have hcN : c i ≤ (N:ℝ) :=
      (Nat.le_ceil _).trans (Nat.cast_le.mpr (Finset.le_sup (f := fun j => ⌈c j⌉₊) (Finset.mem_univ i)))
    have hu := mul_le_mul hcN hRt hRpos.le (Nat.cast_nonneg _)
    have h : (b i:ℝ) ≤ ((N:ℝ)*L+3)*t := by linarith only [hu,hb i,hsize,ht]
    exact_mod_cast h
  · intro x hx
    refine hball (Metric.mem_ball.mpr ((dist_pi_lt_iff hr).mpr ?_))
    intro i
    rw [Real.dist_eq]
    have hlo : c i*R ≤ (x i:ℝ) := by
      have hx' : ⌈c i*R⌉₊ ≤ x i := (Nat.le_add_right _ 2).trans (hx i).1
      exact (Nat.le_ceil _).trans (Nat.cast_le.mpr hx')
    have hhi : (x i:ℝ) < (b i:ℝ) + t := by exact_mod_cast (hx i).2
    have ht' : (t:ℝ) < R/L + 1 := Nat.ceil_lt_add_one (by positivity)
    have hmargin : 5*(R/L) < r*R := by
      rw [div_lt_iff₀ hr] at hL
      rw [← mul_div_assoc, div_lt_iff₀ hLpos]
      linarith only [mul_lt_mul_of_pos_right hL hRpos]
    rw [abs_of_nonneg (sub_nonneg.mpr ((le_div_iff₀ hRpos).mpr hlo)),
      sub_lt_iff_lt_add, div_lt_iff₀ hRpos]
    linarith only [hhi,hb i,ht',hmargin,hsize]

end Arnold1999_9
