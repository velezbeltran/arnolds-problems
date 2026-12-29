module

public import Axis

/-!
# The discriminant and the square-count obstruction in every size ≥ 3

All admissible values come from real eigenvalues in an invertible
eigenbasis over the original scalar division ring. The proof uses a
coordinate reindexing to work with any finite matrix index type.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix
open scoped Matrix.Norms.Elementwise

variable {ι κ F : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  [NormedDivisionRing F] [NormedAlgebra ℝ F] [StarRing F]

def HasDisc (A : Matrix ι ι F) (d : ℝ) : Prop :=
  A.IsHermitian ∧ ∃ l, Spectral A l ∧ d = disc l

theorem HasDisc.unique {A : Matrix ι ι F} {a b : ℝ}
    (ha : HasDisc A a) (hb : HasDisc A b) : a = b := by
  obtain ⟨_,l,h,rfl⟩ := ha
  obtain ⟨_,m,g,rfl⟩ := hb
  exact h.disc_eq g

theorem HasDisc.smul [SpectralField F] (A : Matrix ι ι F) (d : ℝ)
    (h : HasDisc A d) (s : ℝ) : HasDisc (s • A) (s^(2*(Fintype.card ι).choose 2)*d) := by
  obtain ⟨ha,l,hl,rfl⟩ := h
  exact ⟨hermitian_smul ha s, s • l, hl.smul s, (disc_smul l s).symm⟩

theorem HasDisc.reindex {A : Matrix ι ι F} {d : ℝ} (h : HasDisc A d) (e : ι ≃ κ) :
    HasDisc (Matrix.reindex e e A) d := by
  obtain ⟨ha,l,⟨U,hu,hU⟩,rfl⟩ := h
  let φ := Matrix.reindexRingEquiv F e
  refine ⟨ha.reindex e, l ∘ e.symm, ⟨φ U,hu.map φ,?_⟩,?_⟩
  · have eq : φ (diagonal fun i => algebraMap ℝ F (l i)) =
        diagonal (fun i => algebraMap ℝ F ((l ∘ e.symm) i)) := by
      ext i j
      change (diagonal (fun i => algebraMap ℝ F (l i))) (e.symm i) (e.symm j) = _
      simp [diagonal_apply]
    rw [← eq]
    exact (map_mul φ A U).symm.trans ((congrArg φ hU).trans (map_mul φ U _))
  · unfold disc
    symm
    have g : ∀ i j, (if i = j then 1 else |(l ∘ e.symm) i - (l ∘ e.symm) j|) =
        if e.symm i = e.symm j then 1 else |l (e.symm i) - l (e.symm j)| := by
      intro i j
      simp
    simp_rw [g]
    rw [← e.symm.prod_comp (fun i => ∏ j, if i = j then 1 else |l i - l j|)]
    exact Finset.prod_congr rfl fun i _ =>
      e.symm.prod_comp (fun j => if e.symm i = j then 1 else |l (e.symm i) - l j|)

variable [SpectralField F] [FiniteDimensional ℝ F] {m : ℕ}

theorem polynomial_lower (hn : 3 ≤ Fintype.card ι)
    (h : PolynomialSOS (HasDisc (ι := ι) (F := F)) m) :
    2 * Module.finrank ℝ F < m := by
  let k := Fintype.card ι - 3
  have hcard : Fintype.card (Idx k) = Fintype.card ι := by
    simp only [Idx,Fintype.card_sum,Fintype.card_fin,k]
    omega
  let e := Fintype.equivOfCardEq hcard
  let L := LinearMap.toContinuousLinearMap (Matrix.reindexLinearEquiv ℝ F e e).toLinearMap
  obtain ⟨p,hp,he⟩ := h
  refine arrow_bound (fun i => p i ∘ L) (fun i => (hp i).comp_linearMap L) ?_
  intro x t s
  have hm : (base k F + s • (arrowMap k x + t • corner k F)).IsHermitian := by
    rw [arrow_ray]
    exact fullArrow_hermitian _ _ _ _
  have ha : HasDisc _ _ := ⟨hm,_,ray_spectral k x t s,rfl⟩
  exact he _ _ (ha.reindex e)

theorem formal_lower (hn : 3 ≤ Fintype.card ι)
    (h : FormalSOS (HasDisc (ι := ι) (F := F)) ((Fintype.card ι).choose 2) m) :
    2 * Module.finrank ℝ F < m := polynomial_lower hn h.toPolynomial

end Arnold1988_24
