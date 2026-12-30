module
public import LiftRoot
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Analysis.Calculus.FDeriv.Pow
public import Mathlib.Analysis.Calculus.FDeriv.Prod
public import Mathlib.Analysis.Calculus.FDeriv.Add
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly

/-! # Persistence of a finite list of nonsingular complex zeros -/

@[expose] public section
noncomputable section
namespace Arnold1983_5
open Filter Topology
namespace Deform
variable {n k : ℕ}
abbrev V (n : ℕ) := Fin n → ℂ
variable (D : ℕ) (a : V n)

def dir (u : V n) : V n := fun i => (u i - a i)^D

private theorem dir_diff (x : V n) :
    ∃ A : V n →L[ℂ] V n, HasStrictFDerivAt (dir D a) A x := by
  refine ⟨ContinuousLinearMap.pi (fun i => (D • (x i - a i) ^ (D-1)) •
    (ContinuousLinearMap.proj i : V n →L[ℂ] ℂ)),?_⟩
  exact hasStrictFDerivAt_pi.mpr (fun i => ((hasStrictFDerivAt_apply (𝕜 := ℂ) i x).sub_const
    (a i)).pow D)

def family (g : V n → V n) (p : ℂ × V n) : ℂ × V n :=
  (p.1,g p.2 - p.1 • dir D a p.2)

variable {g : V n → V n} {x : V n} {L : V n →L[ℂ] V n}

theorem local_map (hg : HasStrictFDerivAt g L x) (hi : Function.Injective L) :
    Filter.map (family D a g) (𝓝 (0,x)) = 𝓝 (0,g x) := by
  obtain ⟨A,hA⟩ := dir_diff D a x
  have hs := hasStrictFDerivAt_snd (𝕜 := ℂ) (p := ((0:ℂ),x))
  have hf := hasStrictFDerivAt_fst (𝕜 := ℂ) (p := ((0:ℂ),x))
  have hd := hf.prodMk ((hg.comp _ hs).sub (hf.smul (hA.comp _ hs)))
  have he : family D a g (0,x) = (0,g x) := by simp [family]
  rw [← he]
  apply hd.map_nhds_eq_of_surj
  apply LinearMap.range_eq_top.mpr
  apply LinearMap.surjective_of_injective
  intro p q h
  change (p.1, L p.2 - ((0:ℂ) • A p.2 + p.1 • dir D a x)) =
      (q.1, L q.2 - ((0:ℂ) • A q.2 + q.1 • dir D a x)) at h
  simp only [zero_smul,zero_add,Prod.mk.injEq] at h
  obtain ⟨h1,h2⟩ := h
  rw [h1] at h2
  exact Prod.ext h1 (hi (sub_left_inj.mp h2))

theorem persists {u : Set (V n)} (hroot : g x = 0) (hg : HasStrictFDerivAt g L x)
    (hi : Function.Injective L) (hu : u ∈ 𝓝 x) :
    ∀ᶠ t : ℂ in 𝓝 0, ∃ y ∈ u, g y = t • dir D a y := by
  have hU : Prod.snd ⁻¹' u ∈ 𝓝 ((0:ℂ),x) := continuous_snd.continuousAt hu
  have hv := Filter.image_mem_map (m := family D a g) hU
  rw [local_map D a hg hi,hroot] at hv
  have hc : Continuous (fun t : ℂ => (t,(0:V n))) := continuous_id.prodMk continuous_const
  filter_upwards [(hc.continuousAt (x := 0)) hv] with t ht
  rcases ht with ⟨⟨s,y⟩,hy,he⟩
  simp only [family,Prod.mk.injEq, sub_eq_zero] at he
  exact ⟨y,hy,he.1 ▸ he.2⟩

theorem many {u : Fin k → V n} (hin : Function.Injective u) (hne : ∀ i, u i ≠ a)
    (hz : ∀ i, g (u i) = 0)
    (hreg : ∀ i, ∃ J : V n →L[ℂ] V n, HasStrictFDerivAt g J (u i) ∧ Function.Injective J) :
    ∀ᶠ t : ℂ in 𝓝 0, ∃ y : Fin k → V n, Function.Injective y ∧
      (∀ i, y i ≠ a) ∧ ∀ i, g (y i) = t • dir D a (y i) := by
  obtain ⟨U,hu,hd⟩ := (Set.finite_range u).t2_separation
  have h : ∀ᶠ t : ℂ in 𝓝 0, ∀ i, ∃ y ∈ U (u i) ∩ {a}ᶜ, g y = t • dir D a y := by
    apply eventually_all.mpr
    intro i
    obtain ⟨J,hJ,hI⟩ := hreg i
    exact persists D a (hz i) hJ hI (inter_mem ((hu _).2.mem_nhds (hu _).1)
      (isClosed_singleton.isOpen_compl.mem_nhds (hne i)))
  filter_upwards [h] with t ht
  choose y hy he using ht
  refine ⟨y,?_,fun i => (hy i).2,he⟩
  intro i j hij
  apply hin
  apply hd.elim (Set.mem_range_self i) (Set.mem_range_self j)
  exact fun hdis => Set.disjoint_left.mp hdis (hy i).1 (hij.symm ▸ (hy j).1)

end Deform
end Arnold1983_5
