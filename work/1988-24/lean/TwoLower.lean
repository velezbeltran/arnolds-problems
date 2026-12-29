module

public import TwoLinear
public import SpectrumTwo
public import Mathlib.Topology.Instances.Matrix
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity

/-!
# Lower bound in size two

Fixing the lower diagonal entry to zero leaves one real diagonal
coordinate and one free scalar. The spectral discriminant is positive
on every nonzero matrix in this linear family.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24

variable {F : Type*} [NormedDivisionRing F] [NormedAlgebra ℝ F]
    [StarRing F] [SpectralField F]

private def twoFamily : (F × ℝ) →ₗ[ℝ] Matrix (Fin 2) (Fin 2) F where
  toFun p := hermTwo p.2 0 p.1
  map_add' p q := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hermTwo]
  map_smul' r p := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [hermTwo, Algebra.smul_def, SpectralField.star_real]
    exact (Algebra.commutes r (star p.1)).symm

theorem two_lower [FiniteDimensional ℝ F] {m : ℕ}
    (h : FormalSOS (fun (A : Matrix (Fin 2) (Fin 2) F) d =>
      A.IsHermitian ∧ ∃ l, Spectral A l ∧ d = disc l) 1 m) :
    Module.finrank ℝ F + 1 ≤ m := by
  rw [← Module.finrank_self ℝ, ← Module.finrank_prod]
  refine rank_lower h twoFamily ?_
  rintro ⟨u,r⟩ hne
  obtain ⟨l,hs,hd⟩ := hermTwo_spectral r 0 u
  refine ⟨_, ⟨hermTwo_hermitian r 0 u, l, hs, hd.symm⟩, ?_⟩
  by_cases hu : u = 0
  · have hr : r ≠ 0 := fun hr => hne (Prod.ext hu hr)
    rw [sub_zero]
    positivity
  · have hpos := norm_pos_iff.mpr hu
    positivity

end Arnold1988_24
