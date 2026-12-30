module
public import Eliminate
public import EncodeSimple
public import EncodeComplex
public import BoundSharp

/-!
# Arnold's problem 1983-5

An exact finite formula for the maximum number of strict local maxima,
for every positive dimension and degree. The four versions make the
role of the critical point hypothesis explicit.
-/
@[expose] public section
noncomputable section
namespace Arnold1983_5

open Filter Topology MvPolynomial

inductive Mode
  | unrestricted
  | realCount
  | onlyReal
  | simple

variable {n d k : ℕ}

/-- The degree is exact. The critical-point conditions concern affine points. -/
def allowed (m : Mode) (d : ℕ) (f : MvPolynomial (Fin n) ℝ) : Prop :=
  f.totalDegree = d ∧ match m with
    | .unrestricted => True
    | .realCount => allReal d f
    | .onlyReal => allReal d f ∧ noNonreal f
    | .simple => allSimple d f

def maxima (f : MvPolynomial (Fin n) ℝ) : Set (Fin n → ℝ) :=
  {x | ∀ᶠ y in 𝓝 x, y ≠ x → eval y f < eval x f}

theorem maxima_finite (f : MvPolynomial (Fin n) ℝ) : (maxima f).Finite :=
  strict_max_finite f

def counts (m : Mode) (n d : ℕ) : Set ℕ :=
  {r | ∃ f : MvPolynomial (Fin n) ℝ, allowed m d f ∧ Nat.card (maxima f) = r}

def question (m : Mode) (n d k : ℕ) : Sentence Empty :=
  match m with
  | .unrestricted => encode n d k false
  | .realCount => encode n d k true
  | .onlyReal => encodeComplex n d k
  | .simple => encodeSimple n d k

/-- Counting positive thresholds, with no bound variables over ℝ in the computation. -/
def answer (m : Mode) (n d : ℕ) : ℕ :=
  ((Finset.range ((d-1)^n)).filter fun i => (question m n d (i+1)).check = true).card

theorem test_iff (m : Mode) (n d k : ℕ) :
    (question m n d k).check = true ↔
    ∃ f : MvPolynomial (Fin n) ℝ, allowed m d f ∧
      ∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧ ∀ i, x i ∈ maxima f := by
  rw [Sentence.check_iff]
  cases m
  · simp [question,encode_iff,feasible,allowed,maxima]
  · simp [question,encode_iff,feasible,allowed,maxima,and_assoc]
  · simp [question,encodeComplex_iff,feasibleComplex,allowed,maxima,and_assoc]
  · simp [question,encodeSimple_iff,feasibleSimple,allowed,maxima,and_assoc]

private theorem points_iff (f : MvPolynomial (Fin n) ℝ) (k : ℕ) :
    (∃ x : Fin k → Fin n → ℝ, Function.Injective x ∧ ∀ i, x i ∈ maxima f) ↔
        k ≤ Nat.card (maxima f) := by
  let := (maxima_finite f).fintype
  rw [Nat.card_eq_fintype_card]
  conv_rhs => lhs; rw [← Fintype.card_fin k]
  constructor
  · rintro ⟨x,hx,hm⟩
    exact Fintype.card_le_of_injective (fun i => (⟨x i,hm i⟩ : maxima f))
      (fun _ _ h => hx (congrArg Subtype.val h))
  · intro h
    obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
    exact ⟨fun i => e i,Subtype.val_injective.comp e.injective,fun i => (e i).property⟩

theorem check_iff (m : Mode) (n d k : ℕ) :
    (question m n d k).check = true ↔ ∃ r ∈ counts m n d, k ≤ r := by
  rw [test_iff]
  simp only [points_iff]
  constructor
  · rintro ⟨f,hf,h⟩
    exact ⟨_,⟨f,hf,rfl⟩,h⟩
  · rintro ⟨_,⟨f,hf,rfl⟩,h⟩
    exact ⟨f,hf,h⟩

theorem count_bound {m : Mode} (h : k ∈ counts m n d) : k ≤ (d-1)^n := by
  obtain ⟨f,hf,rfl⟩ := h
  obtain ⟨x,hx,hm⟩ := (points_iff f _).mpr le_rfl
  exact strict_max_bound_sharp hf.1.le hx hm

theorem counts_nonempty (m : Mode) (hn : 0 < n) (hd : 0 < d) :
    (counts m n d).Nonempty := by
  obtain ⟨e,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
  refine ⟨_,Grid.examplePoly n e,⟨Grid.exact_degree hn e,?_⟩,rfl⟩
  cases m
  · trivial
  · exact Grid.full_grid n e
  · exact ⟨Grid.full_grid n e,Grid.no_nonreal n e⟩
  · exact Grid.simple_grid n e

theorem answer_of_greatest {m : Mode} (h : IsGreatest (counts m n d) k) :
    answer m n d = k := by
  have hr : ((Finset.range ((d-1)^n)).filter fun i =>
      (question m n d (i+1)).check = true) = Finset.range k := by
    ext i
    rw [Finset.mem_filter,Finset.mem_range,Finset.mem_range,check_iff]
    constructor
    · rintro ⟨_,r,hr,hri⟩
      exact hri.trans (h.2 hr)
    · intro hi
      exact ⟨hi.trans_le (count_bound h.1),k,h.1,hi⟩
  rw [answer,hr,Finset.card_range]

/-- Arnold 1983-5. The formula bounds every admissible polynomial and is attained. -/
theorem arnold_1983_5 (m : Mode) (hn : 0 < n) (hd : 0 < d) :
    IsGreatest (counts m n d) (answer m n d) := by
  have hf : (counts m n d).Finite :=
    (Set.finite_Iic ((d-1)^n)).subset (fun _ h => count_bound h)
  have he : hf.toFinset.Nonempty := by
    obtain ⟨r,hr⟩ := counts_nonempty m hn hd
    exact ⟨r,hf.mem_toFinset.mpr hr⟩
  have hk : IsGreatest (counts m n d) (hf.toFinset.max' he) :=
    ⟨hf.mem_toFinset.mp (Finset.max'_mem _ _),
      fun i hi => Finset.le_max' _ i (hf.mem_toFinset.mpr hi)⟩
  rwa [answer_of_greatest hk]

theorem upper_bound {m : Mode} (hn : 0 < n) (hd : 0 < d)
    {f : MvPolynomial (Fin n) ℝ} (hf : allowed m d f) :
    Nat.card (maxima f) ≤ answer m n d :=
  (arnold_1983_5 m hn hd).2 ⟨f,hf,rfl⟩

theorem attained (m : Mode) (hn : 0 < n) (hd : 0 < d) :
    ∃ f : MvPolynomial (Fin n) ℝ, allowed m d f ∧ Nat.card (maxima f) = answer m n d :=
  (arnold_1983_5 m hn hd).1

/-- The particular case on p. 50, with every complex affine critical point real. -/
theorem plane_all_real (hd : 0 < d) :
    IsGreatest {r | ∃ f : MvPolynomial (Fin 2) ℝ, f.totalDegree = d ∧
      allReal d f ∧ noNonreal f ∧ Nat.card (maxima f) = r} (answer .onlyReal 2 d) := by
  simpa only [counts, allowed, and_assoc] using arnold_1983_5 .onlyReal (n := 2) (by decide) hd

end Arnold1983_5
