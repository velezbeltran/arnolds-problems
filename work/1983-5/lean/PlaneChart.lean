module
public import PlaneMesh
public import PlanePath
public import PlaneScale

/-! # Lifting critical points from an exposed face -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Filter Topology MvPolynomial

variable {S : Finset Vertex} {H : Vertex → ℚ} {c : Vertex → ℝ} {peak : Prop}

def patch (S : Finset Vertex) (H : Vertex → ℚ) (c : Vertex → ℝ) (t : ℝ) : Poly2 :=
  ∑ w ∈ S, C (t ^ (H w : ℝ)) * term w (c w)

structure Chart (z : Mark S H c peak) where
  u : ℚ
  v : ℚ
  h : ℚ
  face : ∀ w ∈ S, h + u * w.1 + v * w.2 ≤ H w ∧
      (h + u * w.1 + v * w.2 = H w ↔ w ∈ z.vertices)

theorem Mark.chart (z : Mark S H c peak) : Nonempty (Chart z) := by
  obtain ⟨u,v,h,q⟩ := z.face
  exact ⟨u,v,h,q⟩

variable {z : Mark S H c peak} (A : Chart z)

def Chart.gap (w : Vertex) := H w - (A.h + A.u * w.1 + A.v * w.2)
def Chart.point (t : ℝ) (x : Pt) : Pt := ![t ^ (-(A.u:ℝ)) * x 0, t ^ (-(A.v:ℝ)) * x 1]

theorem Chart.model :
    (∑ w ∈ S, if A.gap w = 0 then term w (c w) else 0) = model z.vertices c := by
  have sub := z.sub
  have eq : S.filter (fun w => A.gap w = 0) = z.vertices := by
    ext w
    rw [Finset.mem_filter]
    have he (hw : w ∈ S) : A.gap w = 0 ↔ w ∈ z.vertices := by
      rw [Chart.gap,sub_eq_zero,eq_comm,(A.face w hw).2]
    exact ⟨fun hw => (he hw.1).mp hw.2, fun hw => ⟨sub hw,(he (sub hw)).mpr hw⟩⟩
  rw [← Finset.sum_filter,eq]
  rfl

variable (hs : ∀ w ∈ S, 0 ≤ w.1 ∧ 0 ≤ w.2)
include hs

theorem Chart.identity {t : ℝ} (ht : 0 < t) (x : Pt) :
    eval x (∑ w ∈ S, C (t ^ (A.gap w : ℝ)) * term w (c w)) =
    t ^ (-(A.h:ℝ)) * eval (A.point t x) (patch S H c t) := by
  rw [patch,map_sum,map_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro w hw
  have he : (A.gap w : ℝ) = -(A.h:ℝ) + (H w:ℝ) +
      (-(A.u:ℝ)) * w.1.toNat + (-(A.v:ℝ)) * w.2.toNat := by
    have h1 : (w.1.toNat:ℝ) = w.1 := by exact_mod_cast Int.toNat_of_nonneg (hs w hw).1
    have h2 : (w.2.toNat:ℝ) = w.2 := by exact_mod_cast Int.toNat_of_nonneg (hs w hw).2
    rw [h1,h2,Chart.gap]
    push_cast
    ring
  simp only [term, map_mul,eval_C,map_pow,eval_X,Chart.point,Matrix.cons_val_zero,
    Matrix.cons_val_one,mul_pow,he,Real.rpow_add ht,Real.rpow_mul_natCast ht.le]
  ring

theorem Chart.lift {U : Set Pt} (hu : U ∈ 𝓝 z.x) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∃ y ∈ U, Good (patch S H c t) (A.point t y) peak := by
  have hg : ∀ w ∈ S, 0 ≤ A.gap w := fun w hw => sub_nonneg.mpr (A.face w hw).1
  have h := on_scale S (fun w => term w (c w)) A.gap hg hu (peak := peak)
  rw [A.model] at h
  filter_upwards [h z.good,self_mem_nhdsWithin] with t ht ht'
  have hpos : 0 < t := ht'
  obtain ⟨y,hy,hy'⟩ := ht
  exact ⟨y,hy,good_scale (Real.rpow_pos_of_pos hpos _) (Real.rpow_pos_of_pos hpos _)
    (Real.rpow_pos_of_pos hpos _) (A.identity hs hpos) hy'⟩

end Arnold1983_5.Plane
