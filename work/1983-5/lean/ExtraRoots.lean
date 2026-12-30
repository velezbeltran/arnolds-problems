module
public import PersistRoots
public import BoundSharp
public import Translate
public import EncodeComplex

/-!
# Exhaustion of the complex critical set

Keep any alleged extra zero fixed under a small complex perturbation.
All simple zeros persist off this point, contradicting the box bound.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Filter Topology MvPolynomial
namespace Deform
variable {n k : ℕ}

private theorem prepend {a : V n} {y : Fin k → V n}
    (hi : Function.Injective y) (hne : ∀ i, y i ≠ a) :
    Function.Injective (Fin.cons (α := fun _ => V n) 0 (fun i => y i - a)) := by
  intro i j
  cases i using Fin.cases <;> cases j using Fin.cases
  · exact fun _ => rfl
  · simp [eq_comm, sub_eq_zero]
    exact (hne _).symm
  · simp [sub_eq_zero, hne]
  · simp [hi.eq_iff]

theorem avoid {E : Type} [AddCommGroup E] [Module ℂ E] [FiniteDimensional ℂ E]
    (M : Module.End ℂ E) :
    ∀ᶠ t : ℂ in 𝓝[≠] 0, ¬ M.HasEigenvalue t := by
  let S := {t : ℂ | M.HasEigenvalue t}
  have hS : S.Finite := M.finite_hasEigenvalue
  have hmem : (S \ {0})ᶜ ∈ 𝓝 (0 : ℂ) :=
    hS.sdiff.isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [mem_nhdsWithin_of_mem_nhds hmem, self_mem_nhdsWithin] with t ht hn
  exact fun he => ht ⟨he,hn⟩

end Deform

variable {n d : ℕ} {f : MvPolynomial (Fin n) ℝ}

theorem exhaust_complex (hd : f.totalDegree ≤ d) (hd2 : 2 ≤ d)
    {x : Fin ((d-1)^n) → Fin n → ℝ} (hi : Function.Injective x)
    (hx : ∀ i, critical f (x i) ∧ nonsingular f (x i))
    (a : Fin n → ℂ) (ha : complexGradient f a = 0) :
    ∃ j, a = fun i => (x j i : ℂ) := by
  let D := d - 1
  have hD : D ≠ 0 := by unfold D; omega
  let u : Fin (D^n) → Deform.V n := fun j i => (x j i : ℂ)
  have hin : Function.Injective u := fun _ _ h => hi
    (funext fun i => Complex.ofReal_injective (congrFun h i))
  by_contra he
  have hne : ∀ i, u i ≠ a := fun i h => he ⟨i,h.symm⟩
  have hp := Deform.many D a hin hne (fun i => complex_critical (hx i).1)
    (fun i => complex_regular (hx i).2)
  let Q := fun i => shift a (pderiv i f)
  have hQ : ∀ i, (Q i).totalDegree ≤ D := fun i =>
    (shift_degree _ _).trans (Bound.pderiv_degree hd i)
  obtain ⟨t,ht,y,hyi,hya,hy⟩ := ((Deform.avoid (Bound.boundedOp Q D (D^n+1) hQ)).and
    (hp.filter_mono nhdsWithin_le_nhds)).exists
  have heq : ∀ j i, aeval ((Fin.cons (α := fun _ => Deform.V n) 0
      (fun i => y i - a)) j) (Q i) =
      t * ((Fin.cons (α := fun _ => Deform.V n) 0 (fun i => y i - a)) j i)^D := by
    intro j i
    rw [aeval_eq_eval]
    cases j using Fin.cases with
    | zero =>
      simp only [Fin.cons_zero,Q,shift_eval,zero_add,Pi.zero_apply,zero_pow hD,mul_zero]
      exact congrFun ha i
    | succ j =>
      simp only [Fin.cons_succ,Q,shift_eval,sub_add_cancel]
      exact congrFun (hy j) i
  exact Nat.not_succ_le_self _ (Bound.le_box Q hQ ht (Deform.prepend hyi hya) heq)

theorem full_of_list (hd : f.totalDegree ≤ d) (hd2 : 2 ≤ d)
    {x : Fin ((d-1)^n) → Fin n → ℝ} (hi : Function.Injective x)
    (hx : ∀ i, critical f (x i) ∧ nonsingular f (x i)) :
    allSimple d f ∧ noNonreal f := by
  have hreal (y) (hy : critical f y) : ∃ j, y = x j := by
    obtain ⟨j,hj⟩ := exhaust_complex hd hd2 hi hx _ (complex_critical hy)
    exact ⟨j,funext fun i => Complex.ofReal_injective (congrFun hj i)⟩
  refine ⟨⟨⟨x,hi,fun y => ⟨hreal y,?_⟩⟩,?_⟩,?_⟩
  · rintro ⟨i,rfl⟩
    exact (hx i).1
  · intro y hy
    obtain ⟨i,rfl⟩ := hreal y hy
    exact (hx i).2
  · intro y hy i
    obtain ⟨j,rfl⟩ := exhaust_complex hd hd2 hi hx y (funext hy)
    exact Complex.ofReal_im _

end Arnold1983_5
