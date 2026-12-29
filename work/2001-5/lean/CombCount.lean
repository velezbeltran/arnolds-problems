module
public import CombModel
public import Chord
public import Morse

/-! # Counting simple critical points along the common degeneration

Each level inside the real diameter gives two simple roots on the circle.
Levels above one contribute no roots. We keep the two zeros of the initial
sine factor throughout the product induction.
-/

@[expose] public section
noncomputable section
namespace Arnold2001_5
open Complex
variable {n : ℕ}

private structure RootCount (f : Circle → ℝ) (k : ℕ) : Prop where
  finite : {z | f z = 0}.Finite
  count : {z | f z = 0}.ncard = k
  diff : ∀ z, HasDerivAt (fun t : ℝ => f (z * Circle.exp t)) (slope f z) 0
  simple : ∀ z, f z = 0 → slope f z ≠ 0

private theorem RootCount.mul {f g : Circle → ℝ} {k l : ℕ}
    (hf : RootCount f k) (hg : RootCount g l) (h : ∀ z, f z = 0 → g z ≠ 0) :
    RootCount (fun z => f z * g z) (k+l) := by
  have he : {z | f z * g z = 0} = {z | f z = 0} ∪ {z | g z = 0} := by
    ext; simp
  have hd : Disjoint {z | f z = 0} {z | g z = 0} := Set.disjoint_left.mpr (fun _ hz => h _ hz)
  have hs (z : Circle) : slope (fun z => f z * g z) z = slope f z * g z + f z * slope g z := by
    simpa only [slope,Circle.exp_zero,mul_one] using ((hf.diff z).fun_mul (hg.diff z)).deriv
  refine ⟨by rw [he]; exact hf.finite.union hg.finite,?_,?_,?_⟩
  · rw [he,Set.ncard_union_eq hd hf.finite hg.finite,hf.count,hg.count]
  · intro z
    exact ((hf.diff z).fun_mul (hg.diff z)).congr_deriv
      (by rw [hs,Circle.exp_zero,mul_one])
  · intro z hz
    rw [hs]
    rcases mul_eq_zero.mp hz with hz | hz
    · rw [hz,zero_mul,add_zero]
      exact mul_ne_zero (hf.simple _ hz) (h _ hz)
    · rw [hz,mul_zero,zero_add]
      exact mul_ne_zero (fun he' => h _ he' hz) (hg.simple _ hz)

private theorem chord_count (c : Circle) {s : ℝ} (hs : -1 < s ∧ s < 1) :
    RootCount (chord c s) 2 := by
  obtain ⟨u,v,h⟩ := chord_exists c hs
  have he : {z | chord c s z = 0} = {u,v} := by ext; simp [h.zeros]
  refine ⟨by rw [he]; exact (Set.finite_singleton v).insert u,
    by rw [he]; exact Set.ncard_pair h.ne, chord_hasDerivAt c s, ?_⟩
  intro z hz
  rcases (h.zeros _).mp hz with rfl | rfl
  · exact h.pos.ne'
  · exact h.neg.ne

private theorem sine_count : RootCount (mode I 1) 2 := by
  let c : Circle := ⟨I,mem_sphere_zero_iff_norm.mpr norm_I⟩
  have he : mode I 1 = chord c 0 := by
    funext z
    simp [chord,mode,c]
  rw [he]
  exact chord_count _ (by norm_num)

private def line (s : ℝ) (z : Circle) : ℝ := 2*((z:ℂ).re - s)

private theorem line_zero (s : ℝ) (z : Circle) :
    line s z = 0 ↔ (z:ℂ).re = s := by simp [line,sub_eq_zero]

private theorem line_count {s : ℝ} (hs : (-1 < s ∧ s < 1) ∨ 1 < s) :
    RootCount (line s) (if s < 1 then 2 else 0) := by
  have he : line s = fun z => -2 * chord 1 s z := by
    ext; simp [chord,mode,line]; ring
  have hder (z : Circle) :
      HasDerivAt (fun t : ℝ => line s (z * Circle.exp t)) (-2*slope (chord 1 s) z) 0 := by
    rw [he]; exact (chord_hasDerivAt 1 s z).const_mul _
  have hd (z : Circle) : HasDerivAt (fun t : ℝ => line s (z * Circle.exp t)) (slope (line s) z) 0 :=
    (hder z).congr_deriv (hder z).deriv.symm
  rcases hs with hs | hs
  · have hc := chord_count 1 hs
    have hz : ∀ z, line s z = 0 ↔ chord 1 s z = 0 := by intro z; rw [he]; simp
    exact ⟨by simp only [hz]; exact hc.finite,
      by simp only [hz,ite_eq_left hs.2]; exact hc.count,hd,
      fun z h => by
        rw [slope,(hder z).deriv]
        exact mul_ne_zero (by norm_num) (hc.simple z ((hz z).mp h))⟩
  · have hn : ∀ z, line s z ≠ 0 := by
      intro z h
      have hle := re_le_norm (z:ℂ)
      rw [(line_zero _ _).mp h,z.norm_coe] at hle
      exact hs.not_ge hle
    exact ⟨by simp [hn],by simp [hn,hs.not_gt],hd, fun z h => (hn z h).elim⟩

private theorem comb_count {t : Fin n → ℝ}
    (ht : ∀ i, (-1 < t i ∧ t i < 1) ∨ 1 < t i)
    (hin : ∀ i j, t i < 1 → t j < 1 → t i = t j → i = j)
    (S : Finset (Fin n)) :
    RootCount (fun z => mode I 1 z * ∏ i ∈ S, line (t i) z)
      (2 * ((S.filter (fun i => t i < 1)).card + 1)) := by
  induction S using Finset.induction_on with
  | empty => simpa using sine_count
  | @insert i S hi ih =>
    have hdis (z : Circle) (hz : line (t i) z = 0) :
        mode I 1 z * ∏ j ∈ S, line (t j) z ≠ 0 := by
      have hx := (line_zero _ _).mp hz
      have hle := re_le_norm (z:ℂ)
      rw [hx,z.norm_coe] at hle
      have hr := (ht i).resolve_right (not_lt_of_ge hle)
      apply mul_ne_zero
      · intro hs
        have hy : (z:ℂ).im = 0 := by simpa [mode] using hs
        have he := z.normSq_coe
        rw [normSq_apply,hx,hy,zero_mul,add_zero,← sq] at he
        exact ((sq_lt_one_iff_abs_lt_one _).mpr (abs_lt.mpr hr)).ne he
      · apply Finset.prod_ne_zero_iff.mpr
        intro j hj hg
        have h := hx.symm.trans ((line_zero _ _).mp hg)
        exact hi ((hin _ _ hr.2 (h ▸ hr.2) h).symm ▸ hj)
    have he : (fun z => mode I 1 z * ∏ j ∈ insert i S, line (t j) z) =
        fun z => line (t i) z * (mode I 1 z * ∏ j ∈ S, line (t j) z) := by
      funext z
      rw [Finset.prod_insert hi,mul_left_comm]
    have hc : 2*((Finset.filter (fun i => t i < 1) (insert i S)).card+1) =
        (if t i < 1 then 2 else 0) + 2*((S.filter (fun i => t i < 1)).card+1) := by
      have hn : i ∉ S.filter (fun i => t i < 1) := fun h => hi (Finset.mem_filter.mp h).1
      rw [Finset.filter_insert]
      split
      · rw [Finset.card_insert_of_notMem hn]; omega
      · omega
    rw [he,hc]
    exact (line_count (ht i)).mul ih hdis

theorem comb_chamber {t : Fin n → ℝ} {a : Coeff n} (ha : ∀ z, D a z = comb t z)
    (ht : ∀ i, (-1 < t i ∧ t i < 1) ∨ 1 < t i)
    (hin : ∀ i j, t i < 1 → t j < 1 → t i = t j → i = j) :
    a ∈ chamber n (2*((Finset.univ.filter (fun i => t i < 1)).card+1)) := by
  have h := comb_count ht hin Finset.univ
  rw [chamber,Set.mem_ofPred_eq,funext ha]
  exact ⟨h.count,h.simple⟩

end Arnold2001_5
