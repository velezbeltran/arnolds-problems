module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Analysis.Calculus.Deriv.Polynomial
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
public import Mathlib.Topology.Algebra.Polynomial
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Topology.Order.Compact
public import Mathlib.Data.Finset.Max

/-!
# Exact upper bound in one variable

Between two strict local maxima there must be a local minimum. A finite
list of k maxima therefore witnesses at least 2k−1 distinct derivative
roots, counting neither repeated roots nor their multiplicities twice.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open MvPolynomial Filter Topology

namespace OneBound

open scoped Classical

/-- An interior low point exists between two strict local maxima. -/
private theorem separator {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ} (hab : a < b)
    (ha : ∀ᶠ t in 𝓝 a, t ≠ a → f t < f a)
    (hb : ∀ᶠ t in 𝓝 b, t ≠ b → f t < f b) :
    ∃ c, (a < c ∧ c < b) ∧ IsLocalMin f c := by
  obtain ⟨c, hc, hmin⟩ := isCompact_Icc.exists_isMinOn
    (Set.nonempty_Icc.mpr hab.le) hf.continuousOn
  have hac : a < c := by
    refine hc.1.lt_of_ne ?_
    rintro rfl
    obtain ⟨t, ht, hp⟩ := (Filter.Eventually.and
      (show ∀ᶠ t in 𝓝[>] a, t ∈ Set.Ioo a b from Ioo_mem_nhdsGT hab)
      (ha.filter_mono nhdsWithin_le_nhds)).exists
    exact (hp ht.1.ne').not_ge (hmin (Set.Ioo_subset_Icc_self ht))
  have hcb : c < b := by
    refine hc.2.lt_of_ne ?_
    rintro rfl
    obtain ⟨t, ht, hp⟩ := (Filter.Eventually.and
      (show ∀ᶠ t in 𝓝[<] c, t ∈ Set.Ioo a c from Ioo_mem_nhdsLT hab)
      (hb.filter_mono nhdsWithin_le_nhds)).exists
    exact (hp ht.2.ne).not_ge (hmin (Set.Ioo_subset_Icc_self ht))
  exact ⟨c, ⟨hac,hcb⟩, hmin.isLocalMin (Icc_mem_nhds hac hcb)⟩

/-- Count the selected peaks and the intervening derivative zeros up to c. -/
private theorem slots (f : ℝ → ℝ) (hf : Continuous f) (r : Finset ℝ)
    (hroot : ∀ x, deriv f x = 0 → x ∈ r) (s : Finset ℝ)
    (hs : ∀ x ∈ s, ∀ᶠ t in 𝓝 x, t ≠ x → f t < f x)
    (c : ℝ) (hc : ∀ x ∈ s, x ≤ c) :
    2 * s.card ≤ (r.filter (· ≤ c)).card + 1 := by
  induction s using Finset.induction_on_max generalizing c with
  | empty => simp
  | insert a s ha ih =>
    have hm := hs a (Finset.mem_insert_self a s)
    have hm' : IsLocalMax f a := by
      unfold IsLocalMax IsMaxFilter
      filter_upwards [hm] with t ht
      exact (eq_or_ne t a).elim (fun h => by rw [h]) fun h => (ht h).le
    have ar : a ∈ r.filter (· ≤ c) :=
      Finset.mem_filter.mpr ⟨hroot a hm'.deriv_eq_zero, hc a (Finset.mem_insert_self a s)⟩
    rw [Finset.card_insert_of_notMem (show a ∉ s from fun h => (ha a h).false)]
    by_cases h : s.Nonempty
    · let b := s.max' h
      have hb : b ∈ s := s.max'_mem h
      have hs' := fun x (hx : x ∈ s) => hs x (Finset.mem_insert_of_mem hx)
      obtain ⟨z, ⟨hbz,hza⟩, hz⟩ := separator hf (ha b hb) (hs' b hb) hm
      have bz : ∀ x ∈ s, x ≤ b := fun x hx => s.le_max' x hx
      have hrec := ih hs' b bz
      let t := r.filter (· ≤ b)
      have hsub : insert a (insert z t) ⊆ r.filter (· ≤ c) := by
        have hac := (Finset.mem_filter.mp ar).2
        intro u hu
        simp only [Finset.mem_insert] at hu
        rcases hu with rfl|rfl|hu
        · exact ar
        · exact Finset.mem_filter.mpr ⟨hroot _ hz.deriv_eq_zero, hza.le.trans hac⟩
        · exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hu).1,
            ((Finset.mem_filter.mp hu).2.trans (ha b hb).le).trans hac⟩
      have hbound := Finset.card_le_card hsub
      have hzt : z ∉ t := fun h => hbz.not_ge (Finset.mem_filter.mp h).2
      have hat : a ∉ insert z t := by
        intro h
        exact (Finset.mem_insert.mp h).elim hza.ne'
          (fun h => (ha b hb).not_ge (Finset.mem_filter.mp h).2)
      rw [Finset.card_insert_of_notMem hat, Finset.card_insert_of_notMem hzt] at hbound
      unfold t at hbound
      omega
    · have hsize := Finset.card_pos.mpr ⟨a,ar⟩
      rw [Finset.not_nonempty_iff_eq_empty.mp h, Finset.card_empty]
      omega

private theorem polynomial (p : Polynomial ℝ) (s : Finset ℝ)
    (hs : ∀ x ∈ s, ∀ᶠ t in 𝓝 x, t ≠ x → p.eval t < p.eval x) :
    s.card ≤ p.natDegree / 2 := by
  rcases s.eq_empty_or_nonempty with rfl|h
  · simp
  let a := s.max' h
  have hd : p.natDegree ≠ 0 := by
    intro hz
    obtain ⟨t, ht, hp⟩ := (Filter.Eventually.and
      (show ∀ᶠ t in 𝓝[>] a, a < t from self_mem_nhdsWithin)
      ((hs _ (s.max'_mem h)).filter_mono nhdsWithin_le_nhds)).exists
    have hlt := hp ht.ne'
    rw [Polynomial.eq_C_of_natDegree_eq_zero hz, Polynomial.eval_C, Polynomial.eval_C] at hlt
    exact (lt_irrefl _) hlt
  have hdr : p.derivative ≠ 0 := mt Polynomial.derivative_eq_zero.mp hd
  let r := p.derivative.roots.toFinset
  have hroot (x : ℝ) (hx : deriv (fun t => p.eval t) x = 0) : x ∈ r := by
    rw [Polynomial.deriv] at hx
    exact Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hdr).mpr hx)
  have hslots := slots _ p.continuous r hroot s hs a (fun x hx => s.le_max' x hx)
  have hcard : (r.filter (· ≤ a)).card ≤ p.natDegree - 1 :=
    (Finset.card_filter_le _ _).trans <| (Multiset.toFinset_card_le _).trans <|
      (Polynomial.card_roots' _).trans <| Polynomial.natDegree_derivative_le _
  omega

end OneBound

/-- In one variable a polynomial of degree at most d has at most ⌊d/2⌋
strict local maxima. This includes degenerate maxima. -/
theorem one_bound {d k : ℕ} {f : MvPolynomial (Fin 1) ℝ}
    (hd : f.totalDegree ≤ d) {x : Fin k → Fin 1 → ℝ} (hinj : Function.Injective x)
    (hmax : ∀ i, ∀ᶠ y in 𝓝 (x i), y ≠ x i → eval y f < eval (x i) f) :
    k ≤ d / 2 := by
  let p := (finSuccEquiv ℝ 0 f).map (eval (0 : Fin 0 → ℝ))
  have hp : p.natDegree ≤ d := by
    refine Polynomial.natDegree_map_le.trans ?_
    rw [natDegree_finSuccEquiv]
    exact (degreeOf_le_totalDegree f 0).trans hd
  let e := fun t : ℝ => fun _ : Fin 1 => t
  have hev (t : ℝ) : p.eval t = eval (e t) f := by
    have ht : e t = Fin.cons t (0 : Fin 0 → ℝ) := by
      funext i
      rw [Subsingleton.elim i 0, Fin.cons_zero]
    rw [ht, eval_eq_eval_mv_eval']
  have ht (z : Fin 1 → ℝ) : e (z 0) = z := by
    funext i
    rw [Subsingleton.elim i 0]
  let y : Fin k → ℝ := fun i => x i 0
  have hi : Function.Injective y := by
    intro i j hij
    exact hinj ((ht (x i)).symm.trans ((congrArg e hij).trans (ht (x j))))
  have hc : Continuous e := continuous_pi fun _ => continuous_id
  have hh : ∀ a ∈ Finset.univ.image y, ∀ᶠ t in 𝓝 a, t ≠ a → p.eval t < p.eval a := by
    intro a ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ha
    have he : e (y i) = x i := ht _
    have hti := hc.tendsto (y i)
    rw [he] at hti
    filter_upwards [hti.eventually (hmax i)] with t hh
    intro hne
    rw [hev, hev, he]
    exact hh (fun h => hne (congrFun h 0))
  have bound := OneBound.polynomial p _ hh
  rw [Finset.card_image_of_injective _ hi, Finset.card_fin] at bound
  omega

end Arnold1983_5
