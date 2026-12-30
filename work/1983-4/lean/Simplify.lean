module
public import Displace
public import SweepEvents

/-!
# Removing all finite multiple crossings

Move one intercept at a time in either direction. The better of the
two moves preserves or improves the absolute imbalance. All earlier
ordinary crossings on a processed line stay ordinary.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4
open Finset Filter Topology Wiring
open scoped Classical

variable {n : ℕ} {m b : Fin n → ℝ} {i j k : Fin n}

namespace Moving

def shift (b : Fin n → ℝ) (i : Fin n) (t : ℝ) (j : Fin n) : ℝ :=
  if j = i then b i + t else b j

@[simp] theorem shift_zero (b : Fin n → ℝ) (i : Fin n) : shift b i 0 = b := by
  ext j
  by_cases h : j = i <;> simp [shift,h]

theorem shift_cont (b : Fin n → ℝ) (i j : Fin n) :
    Continuous (fun t => shift b i t j) := by
  by_cases h : j = i <;> simp only [shift,h,ite_true,ite_false] <;> fun_prop

private theorem lt_stays (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g) :
    ∀ᶠ t in 𝓝 (0:ℝ), f 0 < g 0 → f t < g t := by
  by_cases h : f 0 < g 0
  · exact (hf.continuousAt.eventually_lt hg.continuousAt h).mono fun _ h' _ => h'
  · exact Eventually.of_forall fun _ e => False.elim (h e)

private theorem keep_patterns (m b : Fin n → ℝ) (i : Fin n) :
    ∀ᶠ t in 𝓝 (0:ℝ), ∀ s, Realized m b s → Realized m (shift b i t) s := by
  refine eventually_all.mpr fun s => ?_
  by_cases hs : Realized m b s
  · obtain ⟨x,y,hlo,hhi⟩ := hs
    let f := fun (j : Fin n) (t : ℝ) => height m (shift b i t) j x
    have hc (j) : Continuous (f j) := continuous_const.add (shift_cont b i j)
    have lo := eventually_all.mpr (fun j => lt_stays _ (fun _ => y) (hc j) continuous_const)
    have hi := eventually_all.mpr (fun j => lt_stays (fun _ => y) _ continuous_const (hc j))
    filter_upwards [lo,hi] with t hl hu
    refine fun _ => ⟨x,y,fun j hj => hl j ?_, fun j hj => hu j ?_⟩
    · simpa [f] using hlo j hj
    · simpa [f] using hhi j hj
  exact Eventually.of_forall fun _ h => False.elim (hs h)

private theorem keep_order (b : Fin n → ℝ) (i : Fin n) :
    ∀ᶠ t in 𝓝 (0:ℝ), ∀ j k, b j < b k → shift b i t j < shift b i t k := by
  refine eventually_all.mpr fun j => eventually_all.mpr fun k => ?_
  simpa using lt_stays _ _ (shift_cont b i j) (shift_cont b i k)

private theorem keep_separated (m b : Fin n → ℝ) (i : Fin n) :
    ∀ᶠ t in 𝓝 (0:ℝ), ∀ l j k, crossX m b l j ≠ crossX m b l k →
      crossX m (shift b i t) l j ≠ crossX m (shift b i t) l k := by
  refine eventually_all.mpr fun l => eventually_all.mpr fun j => eventually_all.mpr fun k => ?_
  let f := fun t => crossX m (shift b i t) l j - crossX m (shift b i t) l k
  have h : Continuous f := ((shift_cont b i l).sub (shift_cont b i j)).div_const _ |>.sub
    (((shift_cont b i l).sub (shift_cont b i k)).div_const _)
  by_cases e : crossX m b l j = crossX m b l k
  · exact Eventually.of_forall fun _ h => False.elim (h e)
  have he : f 0 ≠ 0 := by simpa [f,sub_ne_zero] using e
  filter_upwards [h.continuousAt.eventually_ne he] with _ hh
  exact fun _ => sub_ne_zero.mp hh

private theorem split_crossing (hd : Distinct m b) (hj : j ∈ across m i)
    (hk : k ∈ across m i) {t : ℝ} (ht : t ≠ 0)
    (h0 : crossX m b i j = crossX m b i k)
    (h1 : crossX m (shift b i t) i j = crossX m (shift b i t) i k) : j = k := by
  have hjm : m j ≠ m i := (mem_filter.mp hj).2
  have hkm : m k ≠ m i := (mem_filter.mp hk).2
  have hji : j ≠ i := fun e => hjm (congrArg _ e)
  have hki : k ≠ i := fun e => hkm (congrArg _ e)
  unfold crossX at h0 h1
  rw [div_eq_div_iff (sub_ne_zero.mpr hjm) (sub_ne_zero.mpr hkm)] at h0 h1
  simp only [shift,hji,hki,ite_true,ite_false] at h1
  have e : t*(m j - m k) = 0 := by linear_combination h0 - h1
  have em := sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left ht)
  rw [em] at h0
  have hb := mul_right_cancel₀ (sub_ne_zero.mpr hkm) h0
  exact hd j k em (by linarith)

def Progress (m b : Fin n → ℝ) (i : Fin n) (a : Fin n → ℝ) : Prop :=
  SmallMove m b i a ∧ Distinct m a ∧ ∀ l, Regular m b l → Regular m a l

theorem progress_near (hd : Distinct m b) (i : Fin n) :
    ∀ᶠ t in 𝓝 (0:ℝ), t ≠ 0 → Progress m b i (shift b i t) := by
  filter_upwards [keep_patterns m b i,keep_order b i,keep_separated m b i]
    with t keep ord sep
  intro ht
  have dist : Distinct m (shift b i t) := by
    intro j k h eq
    rcases lt_trichotomy (b j) (b k) with lt|e|gt
    · exact False.elim ((ord j k lt).ne eq)
    · exact hd j k h e
    · exact False.elim ((ord k j gt).ne eq.symm)
  have par (l j : Fin n) (h : j ≠ l) (he : m j = m l) :
      shift b i t j ≠ shift b i t l := fun e => h (dist j l he e)
  refine ⟨⟨fun j hj => by simp [shift,hj], keep, ?_, par i, ?_⟩,dist,?_⟩
  · ext j
    simp only [before,mem_filter,mem_univ,true_and]
    by_cases heq : m j = m i
    · have iff : shift b i t j < shift b i t i ↔ b j < b i := by
        refine ⟨fun h => ?_,ord j i⟩
        rcases lt_trichotomy (b j) (b i) with lt|e|gt
        · exact lt
        · exact False.elim (h.ne (congrArg _ (hd j i heq e)))
        · exact False.elim (h.not_ge (ord i j gt).le)
      rw [iff]
    · simp [heq]
  · intro j hj k hk e
    exact split_crossing hd hj hk ht
      (Classical.byContradiction fun hn => sep i j k hn e) e
  · intro l old
    refine ⟨par l,?_⟩
    intro j hj k hk e
    exact old.2 hj hk (Classical.byContradiction fun hn => sep l j k hn e)

theorem step (hd : Distinct m b) (i : Fin n) :
    ∃ a, Progress m b i a ∧ (excess m b).natAbs ≤ (excess m a).natAbs := by
  have pos : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t := self_mem_nhdsWithin
  have neg : ∀ᶠ t : ℝ in 𝓝[<] 0, t < 0 := self_mem_nhdsWithin
  obtain ⟨u,hu,pu⟩ := (pos.and ((progress_near hd i).filter_mono nhdsWithin_le_nhds)).exists
  obtain ⟨v,hv,pv⟩ := (neg.and ((progress_near hd i).filter_mono nhdsWithin_le_nhds)).exists
  specialize pu hu.ne'
  specialize pv hv.ne
  have av := average pu.1 pv.1 (by simp [shift,hu.le]) (by simp [shift,hv.le])
  by_cases h : (excess m b).natAbs ≤ (excess m (shift b i u)).natAbs
  · exact ⟨_,pu,h⟩
  · exact ⟨_,pv,by omega⟩

private theorem process (hd : Distinct m b) (s : Finset (Fin n)) :
    ∃ a, Distinct m a ∧ (∀ j ∈ s, Regular m a j) ∧
      (excess m b).natAbs ≤ (excess m a).natAbs := by
  induction s using Finset.induction_on with
  | empty => exact ⟨b,hd,by simp⟩
  | @insert i s _ ih =>
    obtain ⟨a,ha,hreg,hge⟩ := ih
    obtain ⟨a',hp,hge'⟩ := step ha i
    refine ⟨a',hp.2.1,?_,hge.trans hge'⟩
    intro j hj
    rcases mem_insert.mp hj with rfl|hs
    · exact hp.1.reg
    · exact hp.2.2 j (hreg j hs)

theorem ordinary_of_regular (hr : ∀ i, Regular m b i) : NoThree m b := by
  intro i j k hm he
  by_cases hk : k = i
  · exact .inl hk
  right
  have hne : m k ≠ m i := by
    intro e
    apply (hr i).1 k hk e
    unfold height at he
    rwa [e,add_right_inj] at he
  apply (hr i).2 (show k ∈ across m i from mem_filter.mpr ⟨mem_univ _,hne⟩)
    (show j ∈ across m i from mem_filter.mpr ⟨mem_univ _,hm.ne'⟩)
  change (b i - b k) / (m k - m i) = crossX m b i j
  rw [div_eq_iff (sub_ne_zero.mpr hne)]
  unfold height at he
  linarith

end Moving

/-- Every absolute imbalance is matched or improved with exactly the same
slopes, by distinct lines without finite triple points. -/
theorem remove_concurrences (hd : Distinct m b) :
    ∃ a, Distinct m a ∧ NoThree m a ∧ (excess m b).natAbs ≤ (excess m a).natAbs := by
  obtain ⟨a,ha,hr,hge⟩ := Moving.process hd univ
  exact ⟨a,ha,Moving.ordinary_of_regular (fun i => hr i (mem_univ _)),hge⟩

end Arnold1983_4
