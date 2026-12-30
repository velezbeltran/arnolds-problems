module
public import PlaneChart

/-! # Disjointness and simultaneous lifting for finitely many charts -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Topology MvPolynomial

variable {S : Finset Vertex} {H : Vertex → ℚ} {c : Vertex → ℝ} {peak : Prop}
  {z w : Mark S H c peak} (A : Chart z) (B : Chart w)

theorem Chart.unique (hu : A.u = B.u) (hv : A.v = B.v) : z.vertices = w.vertices := by
  have aux {z w : Mark S H c peak} (A : Chart z) (B : Chart w)
      (hu : A.u = B.u) (hv : A.v = B.v) : B.h ≤ A.h := by
    obtain ⟨p,hp⟩ := Finset.card_pos.mp (lt_of_lt_of_le (by decide) z.size)
    have ee := (A.face p (z.sub hp)).2.mpr hp
    have le := (B.face p (z.sub hp)).1
    rw [hu,hv] at ee
    linarith
  have hh := (aux A B hu hv).antisymm (aux B A hu.symm hv.symm)
  ext p
  by_cases hp : p ∈ S
  · rw [← (A.face p hp).2,← (B.face p hp).2,hu,hv,hh]
  · exact iff_of_false (fun h => hp (z.sub h)) (fun h => hp (w.sub h))

private theorem different_scales {u v x y : ℝ} (huv : u < v) (hy : y ≠ 0) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ a b : ℝ, |a| < 2*|x| → |y|/2 < |b| →
      t ^ (-u) * a ≠ t ^ (-v) * b := by
  have hpos : 0 < v-u := sub_pos.mpr huv
  have ht : Tendsto (fun t : ℝ => t ^ (v-u) * (2*|x|)) (𝓝[>] 0) (𝓝 0) := by
    have hc := ((Real.continuousAt_rpow_const 0 (v-u)
      (Or.inr hpos.le)).mul_const (2*|x|)).continuousWithinAt (s := Set.Ioi 0)
    simpa [ContinuousWithinAt,Real.zero_rpow hpos.ne'] using hc
  filter_upwards [ht.eventually (gt_mem_nhds (half_pos (abs_pos.mpr hy))),self_mem_nhdsWithin]
    with t h htp
  have hp : 0 < t := htp
  intro a b ha hb he
  have hb' : t ^ (v-u) * a = b := by
    apply mul_left_cancel₀ (Real.rpow_pos_of_pos hp (-v)).ne'
    rw [← mul_assoc, ← Real.rpow_add hp, show -v + (v-u) = -u by ring, he]
  have hg := (mul_lt_mul_of_pos_left ha (Real.rpow_pos_of_pos hp (v-u))).trans h
  rw [← abs_of_pos (Real.rpow_pos_of_pos hp (v-u)),← abs_mul,hb'] at hg
  exact (not_lt_of_ge hb.le) hg

def window (x : Pt) := {y : Pt | ∀ i, |x i| / 2 < |y i| ∧ |y i| < 2 * |x i|}

theorem Mark.window_mem (z : Mark S H c peak) : window z.x ∈ 𝓝 z.x := by
  change ∀ᶠ y in 𝓝 z.x, ∀ i, |z.x i|/2 < |y i| ∧ |y i| < 2*|z.x i|
  apply eventually_all.mpr
  intro i
  have hx : z.x i ≠ 0 := by fin_cases i; exact z.nx; exact z.ny
  have hp := abs_pos.mpr hx
  have h := (continuous_apply (A := fun _ : Fin 2 => ℝ) i).abs.continuousAt (x := z.x)
  exact (h.eventually (lt_mem_nhds (by linarith : |z.x i|/2 < |z.x i|))).and
    (h.eventually (gt_mem_nhds (by linarith : |z.x i| < 2 * |z.x i|)))

private theorem separate_axes {u v : ℚ} (huv : u ≠ v) {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ a b : ℝ, (|x|/2 < |a| ∧ |a| < 2*|x|) →
      (|y|/2 < |b| ∧ |b| < 2*|y|) → t ^ (-(u:ℝ)) * a ≠ t ^ (-(v:ℝ)) * b := by
  rcases lt_or_gt_of_ne huv with h|h
  · filter_upwards [different_scales (x := x) (Rat.cast_lt.mpr h) hy] with t ht
    exact fun a b ha hb => ht a b ha.2 hb.1
  · filter_upwards [different_scales (x := y) (Rat.cast_lt.mpr h) hx] with t ht
    exact fun a b ha hb => (ht b a hb.2 ha.1).symm

theorem Chart.apart :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ a ∈ window z.x, ∀ b ∈ window w.x,
      A.point t a = B.point t b → z.vertices = w.vertices ∧ a = b := by
  by_cases hu : A.u = B.u
  · by_cases hv : A.v = B.v
    · filter_upwards [self_mem_nhdsWithin] with t ht
      have ht' : 0 < t := ht
      intro a _ b _ h
      refine ⟨A.unique B hu hv,?_⟩
      simp only [Chart.point,hu,hv] at h
      funext i
      fin_cases i
      · exact mul_left_cancel₀ (Real.rpow_pos_of_pos ht' (-(B.u:ℝ))).ne' (congrFun h 0)
      · exact mul_left_cancel₀ (Real.rpow_pos_of_pos ht' (-(B.v:ℝ))).ne' (congrFun h 1)
    · filter_upwards [separate_axes hv z.ny w.ny] with t ht
      exact fun a ha b hb he => False.elim (ht _ _ (ha 1) (hb 1) (congrFun he 1))
  · filter_upwards [separate_axes hu z.nx w.nx] with t ht
    exact fun a ha b hb he => False.elim (ht _ _ (ha 0) (hb 0) (congrFun he 0))

theorem Atlas.lift {k : ℕ} (Z : Atlas S H c peak k) (hs : ∀ w ∈ S, 0 ≤ w.1 ∧ 0 ≤ w.2) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∃ x : Fin k → Pt, Function.Injective x ∧
      ∀ i, Good (patch S H c t) (x i) peak := by
  obtain ⟨f,hf⟩ := Z
  let X := fun i => (f i).x
  let C : ∀ i, Chart (f i) := fun i => Classical.choice (f i).chart
  obtain ⟨U,hU,hdis⟩ := (Set.finite_range X).t2_separation
  have pairwise := eventually_all.mpr fun i => eventually_all.mpr fun j => (C i).apart (C j)
  have each := eventually_all.mpr fun i => (C i).lift hs
    (inter_mem (f i).window_mem ((hU (X i)).2.mem_nhds (hU _).1))
  filter_upwards [pairwise,each] with t hp he
  choose y hy hg using he
  refine ⟨fun i => (C i).point t (y i),?_,hg⟩
  intro i j hij
  obtain ⟨hv,hij'⟩ := hp i j _ (hy i).1 _ (hy j).1 hij
  apply hf i j hv
  apply hdis.elim (Set.mem_range_self i) (Set.mem_range_self j)
  exact fun hd => Set.disjoint_left.mp hd (hy i).2 (hij'.symm ▸ (hy j).2)

end Arnold1983_5.Plane
