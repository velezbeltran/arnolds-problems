module
public import ZeroSet
public import Realization
public import Fourier

/-! # The list of critical-point counts is complete -/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Set Filter Topology
open scoped Real
variable {n r : ℕ}

/-- The zero mean and continuity force a real critical point. -/
theorem D_has_zero (a : Coeff n) : ∃ z, D a z = 0 := by
  have hc : Continuous (D a) := continuous_D.comp (continuous_const.prodMk continuous_id)
  obtain ⟨x,hx⟩ : ∃ x, D a x ≤ 0 := by
    by_contra! h
    exact (avg_pos hc h).ne' (avg_D a)
  obtain ⟨y,hy⟩ : ∃ y, 0 ≤ D a y := by
    by_contra! h
    have hh := avg_lt hc (continuous_const (y := (0:ℝ))) (fun z => (h z).le) (h 1)
    rw [avg_const,avg_D] at hh
    exact (lt_irrefl _ hh)
  obtain ⟨z,_,hz⟩ := isPreconnected_univ.intermediate_value₂ (mem_univ x) (mem_univ y)
    hc.continuousOn (continuous_const (y := (0:ℝ))).continuousOn hx hy
  exact ⟨z,hz⟩

/-- The next root in positive cyclic order, allowing a full turn for a singleton. -/
private theorem next_root {a : Coeff n} {x : Circle} (hx : D a x = 0) :
    ∃ y : Circle, ∃ t : ℝ, 0 < t ∧ x * Circle.exp t = y ∧ D a y = 0 ∧
      ∀ s ∈ Ioo 0 t, D a (x * Circle.exp s) ≠ 0 := by
  classical
  let Z := (D_finite_zeros a).toFinset
  have hz (z : Circle) : z ∈ Z ↔ D a z = 0 := by simp [Z]
  let T (z : Circle) := if z = x then 2*π else x.angleDiff z
  have ht (z : Circle) : T z ∈ Ioc 0 (2*π) ∧ x * Circle.exp (T z) = z := by
    unfold T
    split
    · subst z
      simp [Circle.exp_two_pi,Real.pi_pos]
    · rename_i h
      exact ⟨⟨Circle.angleDiff_pos (Ne.symm h),(Circle.angleDiff_lt_two_pi _ _).le⟩,
        (mul_comm _ _).trans Circle.exp_angleDiff_mul⟩
  obtain ⟨y,hy,hl⟩ := Finset.exists_min_image Z T ⟨x,(hz _).mpr hx⟩
  refine ⟨y,T y,(ht y).1.1,(ht y).2,(hz y).mp hy,?_⟩
  intro s hs he
  let w := x * Circle.exp s
  have hsin : s ∈ Ioc 0 (2*π) := ⟨hs.1,hs.2.le.trans (ht y).1.2⟩
  have htw : T w = s := Circle.exp_injOn_Ioc (by simp) (ht w).1 hsin
    (mul_left_cancel (ht w).2)
  exact hs.2.not_ge ((hl w ((hz w).mpr he)).trans_eq htw)

private theorem forced_return {a : Coeff n} {x y : Circle} {t u : ℝ}
    (ht : 0 < t) (h : t < u) (he : x * Circle.exp t = y * Circle.exp u)
    (hx : D a x = 0)
    (hn : ∀ s ∈ Ioo 0 u, D a (y * Circle.exp s) ≠ 0) : False := by
  have hy : y * Circle.exp (u-t) = x := by
    rw [Circle.exp_sub,← mul_div_assoc,← he,mul_div_cancel_right]
  exact hn _ ⟨sub_pos.mpr h,sub_lt_self _ ht⟩ (hy.symm ▸ hx)

private def directed (a : Coeff n) (c : ℝ) :=
  {z | D a z = 0 ∧ 0 < c * slope (D a) z}

private theorem finite_directed (a : Coeff n) (c : ℝ) : (directed a c).Finite :=
  (D_finite_zeros a).subset fun _ hx => hx.1

/-- Sending each upward crossing to the following downward one is injective.
Multiplying by a negative constant reverses the roles of the two directions. -/
private theorem directed_le {a : Coeff n} (ha : ∀ z, D a z = 0 → slope (D a) z ≠ 0)
    {c : ℝ} (hc : c ≠ 0) :
    (directed a c).ncard ≤ (directed a (-c)).ncard := by
  have nex (x : Circle) (hx : x ∈ directed a c) := next_root hx.1
  choose! y t ht he hz hn using nex
  refine ncard_le_ncard_of_injOn y ?_ ?_ (finite_directed a _)
  · intro x hx
    have h := hz x hx
    refine ⟨h,?_⟩
    rw [neg_mul,neg_pos]
    have hne := mul_ne_zero hc (ha (y x) h)
    by_contra! hbad
    let f := fun v : ℝ => c * D a (x * Circle.exp v)
    have h0 : f 0 = 0 := by simp [f,hx.1]
    have he' : f (t x) = 0 := by simp [f,he x hx,h]
    have hd (v : ℝ) : HasDerivAt f (c * slope (D a) (x * Circle.exp v)) v :=
      (hasDerivAt_D_shift a x v).const_mul _
    have hf : Continuous f := continuous_iff_continuousAt.mpr (fun v => (hd v).continuousAt)
    have hh : 0 < c * slope (D a) (x * Circle.exp (t x)) := by
      rw [he x hx]
      exact lt_of_le_of_ne hbad hne.symm
    obtain ⟨s,hs,hs'⟩ := intermediate_root (ht x hx) hf h0 he'
      ((hasDerivAt_D a x).const_mul c) (hd (t x)) hx.2 hh
    exact hn x hx s hs ((mul_eq_zero.mp hs').resolve_left hc)
  · intro x hx w hw h
    have eq := (he x hx).trans (h.trans (he w hw).symm)
    rcases lt_trichotomy (t x) (t w) with h' | h' | h'
    · exact (forced_return (ht x hx) h' eq hx.1 (hn w hw)).elim
    · rw [h'] at eq
      exact mul_right_cancel eq
    · exact (forced_return (ht w hw) h' eq.symm hw.1 (hn x hx)).elim

theorem morse_even {a : Coeff n} (ha : ∀ z, D a z = 0 → slope (D a) z ≠ 0) :
    {z | D a z = 0}.ncard = 2 * {z | D a z = 0 ∧ 0 < slope (D a) z}.ncard := by
  have he : (directed a 1).ncard = (directed a (-1)).ncard := Nat.le_antisymm
    (directed_le ha one_ne_zero) (by simpa using directed_le ha (neg_ne_zero.mpr one_ne_zero))
  have hd : Disjoint (directed a 1) (directed a (-1)) := by
    apply disjoint_left.mpr
    rintro z ⟨_,hp⟩ ⟨_,hn⟩
    linarith
  have hu : {z | D a z = 0} = directed a 1 ∪ directed a (-1) := by
    ext z
    constructor
    · intro hz
      rcases (ha z hz).lt_or_gt with h | h
      · exact Or.inr ⟨hz,by linarith⟩
      · exact Or.inl ⟨hz,by linarith⟩
    · rintro (⟨h,_⟩ | ⟨h,_⟩) <;> exact h
  rw [hu,ncard_union_eq hd (finite_directed _ _) (finite_directed _ _),← he,← two_mul]
  simp [directed]

theorem chamber_nonempty_iff (n r : ℕ) :
    (chamber n r).Nonempty ↔ ∃ m : ℕ, 0 < m ∧ m ≤ n+1 ∧ r = 2*m := by
  constructor
  · rintro ⟨a,hr,ha⟩
    have he := morse_even ha
    have hp := (ncard_pos (D_finite_zeros a)).mpr (D_has_zero a)
    have hb := D_zero_bound a
    exact ⟨_,by omega,by omega,hr.symm.trans he⟩
  · rintro ⟨m,hm,hn,rfl⟩
    exact chamber_nonempty hm hn

end Arnold2001_5
