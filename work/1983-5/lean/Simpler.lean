module
public import Maxima
public import TwoForms
public import WitnessEquation
public import Curvature
public import Regularize
public import ExtraRoots

/-!
# Two trace matrices per threshold for polynomial maxima

The two modes here are unrestricted and full simple reality.
The unrestricted formula also accounts for strict maxima with singular
Hessian by a perturbation of the polynomial before encoding the witness.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Topology Filter

variable {n d k : ℕ} {f : MvPolynomial (Fin n) ℝ}

theorem simple_exhaust (hd : f.totalDegree ≤ d) (hd2 : 2 ≤ d)
    (hs : allSimple d f) : noNonreal f := by
  obtain ⟨⟨x,hi,hx⟩,hs⟩ := hs
  exact (full_of_list hd hd2 hi (fun i => by
    have hc := (hx _).mpr ⟨i,rfl⟩
    exact ⟨hc,hs _ hc⟩)).2

private theorem weak_of_strict {x} (h : x ∈ maxima f) :
    IsLocalMax (fun y => eval y f) x := by
  change ∀ᶠ y in 𝓝 x, y ≠ x → eval y f < eval x f at h
  filter_upwards [h] with y hy
  rcases eq_or_ne y x with rfl|hne
  · exact le_rfl
  · exact (hy hne).le

def directMode (full : Bool) : Mode := if full then .simple else .unrestricted

theorem witness_iff (n k : ℕ) (hd2 : 2 ≤ d) (full : Bool) :
    witnessTarget n d k full ↔ (question (directMode full) n d k).check = true := by
  rw [test_iff]
  constructor
  · rintro ⟨f,hd,⟨x,hi,hx⟩,hfull⟩
    refine ⟨f,⟨hd,?_⟩,x,hi,fun i => strict_of_pos (hx i).1 (hx i).2⟩
    cases full
    · trivial
    · obtain ⟨y,hj,hy⟩ := hfull rfl
      exact (full_of_list hd.le hd2 hj hy).1
  · rintro ⟨f,⟨hd,hfull⟩,x,hi,hx⟩
    cases full
    · obtain ⟨g,hg,y,hj,hy⟩ := regularize hd hd2 hi hx
      exact ⟨g,hg,⟨y,hj,fun i => maximum_iff.mp (hy i)⟩,by simp⟩
    · change allSimple d f at hfull
      obtain ⟨⟨y,hj,hy⟩,hs⟩ := hfull
      refine ⟨f,hd,⟨x,hi,fun i => ?_⟩,fun _ => ⟨y,hj,fun i => ?_⟩⟩
      · have hw := weak_of_strict (hx i)
        exact maximum_iff.mp ⟨hw,hs _ (critical_of_localMax hw)⟩
      · have hc := (hy _).mpr ⟨i,rfl⟩
        exact ⟨hc,hs _ hc⟩

/-- Finite arithmetic formula with no real variables, quantifier elimination
or recursion on the number of variables. -/
def directAnswer (full : Bool) (n d : ℕ) : ℕ :=
  ((Finset.range ((d-1)^n)).filter fun i =>
    Direct.solve (witnessEquation n d (i+1) full) = true).card

theorem direct_eq (full : Bool) (hn : 0 < n) (d : ℕ) :
    directAnswer full n d = answer (directMode full) n d := by
  by_cases hd : 2 ≤ d
  · simp only [directAnswer,answer,Direct.solve_iff,witnessEquation_iff,witness_iff _ _ hd]
  · have h : d-1 = 0 := by omega
    simp [directAnswer,answer,h,zero_pow hn.ne']

/-- The two-matrix formula is optimal and attained for every positive n,d. -/
theorem direct_greatest (full : Bool) (hn : 0 < n) (hd : 0 < d) :
    IsGreatest (counts (directMode full) n d) (directAnswer full n d) := by
  rw [direct_eq full hn]
  exact arnold_1983_5 _ hn hd

theorem unrestricted (hn : 0 < n) (hd : 0 < d) :
    IsGreatest {r | ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧
      Nat.card (maxima f) = r} (directAnswer false n d) := by
  simpa only [counts,allowed,directMode,Bool.false_eq_true,ite_false,and_true] using
    direct_greatest false hn hd

theorem full_simple (hn : 0 < n) (hd : 0 < d) :
    IsGreatest {r | ∃ f : MvPolynomial (Fin n) ℝ, f.totalDegree = d ∧
      allSimple d f ∧ Nat.card (maxima f) = r} (directAnswer true n d) := by
  simpa only [counts,allowed,directMode,ite_true,and_assoc] using direct_greatest true hn hd

theorem constants (hn : 0 < n) :
    IsGreatest (counts .unrestricted n 0) (directAnswer false n 0) := by
  have hz : directAnswer false n 0 = 0 := by simp [directAnswer,zero_pow hn.ne']
  have hb : ∀ k ∈ counts .unrestricted n 0, k ≤ 0 := by
    intro k hk
    simpa [zero_pow hn.ne'] using count_bound hk
  rw [hz]
  refine ⟨?_,fun k hk => hb k hk⟩
  have hm : Nat.card (maxima (1 : MvPolynomial (Fin n) ℝ)) ∈ counts .unrestricted n 0 :=
    ⟨1,⟨by simp,trivial⟩,rfl⟩
  exact (Nat.eq_zero_of_le_zero (hb _ hm)) ▸ hm

end Arnold1983_5
