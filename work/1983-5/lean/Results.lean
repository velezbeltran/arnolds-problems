module
public import Simpler
public import LowBound
public import LowExample
public import OneBound
public import GridLower

/-! # Comparing the four answers and evaluating special cases -/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Filter Topology

variable {n d k : ℕ} {f : MvPolynomial (Fin n) ℝ}

theorem one_degree (m : Mode) (hn : 0 < n) : answer m n 1 = 0 := by
  simp [answer,zero_pow hn.ne']

theorem simple_allowed (m : Mode) (hd2 : 2 ≤ d)
    (hd : f.totalDegree = d) (hs : allSimple d f) : allowed m d f := by
  refine ⟨hd,?_⟩
  cases m
  · trivial
  · exact hs.1
  · exact ⟨hs.1,simple_exhaust hd.le hd2 hs⟩
  · exact hs

theorem compare_answers (hn : 0 < n) (hd : 0 < d) :
    answer .simple n d ≤ answer .onlyReal n d ∧
    answer .onlyReal n d ≤ answer .realCount n d ∧
    answer .realCount n d ≤ answer .unrestricted n d := by
  by_cases hd2 : 2 ≤ d
  · obtain ⟨f,hf,ef⟩ := attained .simple hn hd
    obtain ⟨g,hg,eg⟩ := attained .onlyReal hn hd
    obtain ⟨h,hh,eh⟩ := attained .realCount hn hd
    refine ⟨?_,?_,?_⟩
    · rw [← ef]
      exact upper_bound hn hd (simple_allowed .onlyReal hd2 hf.1 hf.2)
    · rw [← eg]
      exact upper_bound hn hd (f := g) ⟨hg.1,hg.2.1⟩
    · rw [← eh]
      exact upper_bound hn hd (f := h) ⟨hh.1,trivial⟩
  · have : d = 1 := by omega
    simp [this,one_degree _ hn]

theorem at_least (m : Mode) (hn : 0 < n) (hd : 0 < d)
    (hf : allowed m d f) {x : Fin k → Fin n → ℝ} (hi : Function.Injective x)
    (hm : ∀ i, x i ∈ maxima f) : k ≤ answer m n d := by
  have h := (test_iff m n d k).mpr ⟨f,hf,x,hi,hm⟩
  obtain ⟨_,hr,hk⟩ := (check_iff _ _ _ _).mp h
  exact hk.trans ((arnold_1983_5 m hn hd).2 hr)

theorem at_most (m : Mode) (hn : 0 < n) (hd : 0 < d)
    (h : ∀ {f : MvPolynomial (Fin n) ℝ}, f.totalDegree ≤ d →
      ∀ {r : ℕ} {x : Fin r → Fin n → ℝ}, Function.Injective x →
        (∀ i, x i ∈ maxima f) → r ≤ k) : answer m n d ≤ k := by
  obtain ⟨f,hf,x,hi,hx⟩ := (test_iff m n d _).mp
    ((check_iff m n d (answer m n d)).mpr ⟨_,(arnold_1983_5 m hn hd).1,le_rfl⟩)
  exact h hf.1.le hi hx

theorem two_or_three (m : Mode) (hn : 0 < n) (hd : d = 2 ∨ d = 3) :
    answer m n d = 1 := by
  have hp : 0 < d := by omega
  apply le_antisymm
  · exact at_most m hn hp (fun {_} hf {_ _} hi hx => low_bound hf (by omega) hi hx)
  · obtain ⟨f,hf,hs,x,hx⟩ := low_example hn hd
    exact at_least m hn hp (simple_allowed m (by omega) hf hs) (x := fun _ => x)
      (fun _ _ _ => Subsingleton.elim _ _) (fun _ => hx)

theorem lower (m : Mode) (hn : 0 < n) (hd : 0 < d) :
    (d / 2)^n ≤ answer m n d := by
  by_cases hd2 : 2 ≤ d
  · obtain ⟨f,hf,hs,x,hi,hx⟩ := grid_lower hn hd2
    exact at_least m hn hd (simple_allowed m hd2 hf hs) hi hx
  · have : d = 1 := by omega
    simp [this,zero_pow hn.ne']

theorem one_variable (m : Mode) (hd : 0 < d) :
    answer m 1 d = d / 2 := by
  apply le_antisymm
  · exact at_most m (by decide) hd (fun {_} hf {_ _} hi hx => one_bound hf hi hx)
  · simpa using lower m (n := 1) (by decide) hd

end Arnold1983_5
