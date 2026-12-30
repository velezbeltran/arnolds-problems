module
public import Polys
public import Sampling
public import SignPatterns

/-! # Which signs occur on a real line?

Only the sign vectors of the polynomials matter. We construct all the
respective truth values at once, using integer polynomial tests in the
remaining parameters.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Panel
open Arnold1983_4 Sampling Polynomial
open scoped Classical
variable {α ι : Type} [Fintype ι]

def weight (p : ι → Param α) (e : ι → Fin 3) : Param α :=
  ∏ i, (p i) ^ (e i).val

def rootTable (p : ι → Param α) (g : Param α) : Panel α ((ι → Trit) → Bool) :=
  (seq fun e => query g (weight p e)).map fun z s =>
    decide (0 < signCount (fun i => valSign (s i)) z)

variable (x : α → ℝ) (p : ι → Param α)

theorem eval_rootTable (g : Param α) (hg : g.map (atPoint x) ≠ 0) (s : ι → Trit) :
    (rootTable p g).eval x s = true ↔
      ∃ y ∈ (g.map (atPoint x)).roots.toFinset,
        ∀ i, sgn (((p i).map (atPoint x)).eval y) = valSign (s i) := by
  simp only [rootTable,eval_map,eval_seq,eval_query x g _ hg,decide_eq_true_eq,weight,
    Polynomial.map_prod,Polynomial.map_pow]
  exact signCount_pos_iff (fun i => (p i).map (atPoint x)) _ _ (fun i => valSign_range (s i))

def cap : ℕ := ∑ i, (p i).natDegree

def samplingPoly (z : ι → Bool) : Param α :=
  sample (cap p) (∏ i, if z i then 1 else p i)

def table : Panel α ((ι → Trit) → Bool) :=
  (seq fun i => isZero (p i)).bind fun z => rootTable p (samplingPoly p z)

def specialized : ι → ℝ[X] := fun i => (p i).map (atPoint x)

theorem map_samplingPoly :
    (samplingPoly p (fun i => (isZero (p i)).eval x)).map (atPoint x) =
      sample (cap p) (prodNZ (specialized x p)) := by
  rw [samplingPoly,map_sample, Polynomial.map_prod,prodNZ]
  simp only [apply_ite (fun q => Polynomial.map (atPoint x) q), Polynomial.map_one,
    eval_isZero,specialized]
  rfl

theorem cap_bound : (prodNZ (specialized x p)).natDegree ≤ cap p :=
  (natDegree_prodNZ_le _).trans (Finset.sum_le_sum fun _ _ => natDegree_map_le)

theorem eval_table (s : ι → Trit) :
    (table p).eval x s = true ↔
      ∃ y : ℝ, ∀ i, sgn (((p i).map (atPoint x)).eval y) = valSign (s i) := by
  have hg : (samplingPoly p (fun i => (isZero (p i)).eval x)).map (atPoint x) ≠ 0 := by
    rw [map_samplingPoly]
    exact sample_ne_zero _ (prodNZ_ne_zero _) (cap_bound x p)
  rw [table, eval_bind,eval_seq,eval_rootTable _ _ _ hg]
  constructor
  · rintro ⟨y,_,h⟩
    exact ⟨y,h⟩
  · rintro ⟨y,h⟩
    obtain ⟨z,hz,he⟩ := sample_exists _ _ (cap_bound x p) y
    refine ⟨z,?_,fun i => (he i).trans (h i)⟩
    rw [Multiset.mem_toFinset,mem_roots hg,IsRoot,map_samplingPoly]
    exact hz

end Arnold1983_5.Panel
