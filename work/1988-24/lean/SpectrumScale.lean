module
public import SpectrumBasic

/-! Homogeneity and independence of the choice of diagonalization.
When the spectrum is simple the two lists are permutations of one
another. If both lists have a repetition the two products vanish. -/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open Matrix

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem disc_smul (l : ι → ℝ) (s : ℝ) :
    disc (s • l) = s^(2*(Fintype.card ι).choose 2) * disc l := by
  have row (i : ι) :
      (∏ j, if i = j then (1 : ℝ) else |s|) = |s|^(Fintype.card ι - 1) := by
    rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
    simp only [↓reduceIte, mul_one]
    have he : (∏ j ∈ Finset.univ.erase i, if i = j then (1 : ℝ) else |s|) =
        ∏ _j ∈ Finset.univ.erase i, |s| :=
      Finset.prod_congr rfl fun j hj => ite_eq_right (Finset.mem_erase.mp hj).1.symm
    rw [he, Finset.prod_const, Finset.card_erase_of_mem (Finset.mem_univ _),
      Finset.card_univ]
  have term (i j : ι) :
      (if i = j then 1 else |(s • l) i - (s • l) j|) =
      (if i = j then 1 else |s|) * (if i = j then 1 else |l i - l j|) := by
    split <;> simp [← mul_sub, abs_mul]
  unfold disc
  simp only [term, Finset.prod_mul_distrib, row, Finset.prod_const, Finset.card_univ]
  rw [← pow_mul, Nat.mul_comm (_ - 1), ← Nat.two_mul_choose_two, pow_mul, pow_mul s, sq_abs]

theorem disc_equiv (l : ι → ℝ) (e : ι ≃ ι) : disc (l ∘ e) = disc l := by
  have g : ∀ i j, (if i = j then 1 else |(l ∘ e) i - (l ∘ e) j|) =
      if e i = e j then 1 else |l (e i) - l (e j)| := by
    intro i j
    simp
  unfold disc
  simp_rw [g]
  rw [← e.prod_comp (fun i => ∏ j, if i = j then 1 else |l i - l j|)]
  apply Finset.prod_congr rfl
  intro i _
  exact e.prod_comp (fun j => if e i = j then 1 else |l (e i) - l j|)

theorem disc_zero {l : ι → ℝ} (h : ¬Function.Injective l) : disc l = 0 := by
  unfold Function.Injective at h
  push Not at h
  obtain ⟨i,j,hij,hn⟩ := h
  apply Finset.prod_eq_zero (Finset.mem_univ i)
  apply Finset.prod_eq_zero (Finset.mem_univ j)
  simp [hn,hij]

variable {F : Type*} [NormedDivisionRing F] [NormedAlgebra ℝ F]
  {A : Matrix ι ι F} {l m : ι → ℝ}

theorem Spectral.match_value (h : Spectral A l) (g : Spectral A m) (i : ι) :
    ∃ j, l i = m j := by
  obtain ⟨U,hU,hu⟩ := h
  obtain ⟨V,hV,hv⟩ := g
  let W : Matrix ι ι F := (↑hU.unit⁻¹ : Matrix ι ι F) * V
  have hw : U * W = V := by simp [W, ← Matrix.mul_assoc]
  have hc : diagonal (fun j => algebraMap ℝ F (l j)) * W =
      W * diagonal (fun j => algebraMap ℝ F (m j)) := by
    apply hU.mul_left_cancel
    rw [← Matrix.mul_assoc, ← hu, Matrix.mul_assoc, hw, hv, ← Matrix.mul_assoc, hw]
  have huW : IsUnit W := (isUnit_of_mul_isUnit_right (x := U) (by rwa [hw]))
  obtain ⟨Y,hY⟩ := isUnit_iff_exists_inv.mp huW
  have he : ∃ j, W i j ≠ 0 := by
    by_contra! hn
    have eq := congrArg (fun Z => Z i i) hY
    simp [Matrix.mul_apply, hn] at eq
  obtain ⟨j,hij⟩ := he
  have heq := congrArg (fun Z => Z i j) hc
  rw [Matrix.diagonal_mul, Matrix.mul_diagonal, Algebra.commutes] at heq
  exact ⟨j, (algebraMap ℝ F).injective (mul_left_cancel₀ hij heq)⟩

private theorem disc_simple (h : Spectral A l) (g : Spectral A m) (hl : Function.Injective l) :
    disc l = disc m := by
  choose f hf using h.match_value g
  have hi : Function.Injective f := by
    intro i j hij
    apply hl
    rw [hf i, hf j, hij]
  let e := Equiv.ofBijective f ⟨hi, Finite.surjective_of_injective hi⟩
  have he : l = m ∘ e := funext hf
  rw [he, disc_equiv]

theorem Spectral.disc_eq (h : Spectral A l) (g : Spectral A m) : disc l = disc m := by
  by_cases hl : Function.Injective l
  · exact disc_simple h g hl
  by_cases hm : Function.Injective m
  · exact (disc_simple g h hm).symm
  rw [disc_zero hl, disc_zero hm]

end Arnold1988_24
