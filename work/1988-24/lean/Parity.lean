module

public import Mathlib.Data.List.Perm.Subperm
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Card

/-!
# Mod-two cochains on lists of vertices

No orientation or chosen triangulation is required for these identities.
A face omits one position, even when some vertices coincide.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
namespace ModTwo
open List
variable {V W : Type}

abbrev Bit := ZMod 2
abbrev Co (V : Type) := List V → Bit

def cob (f : Co V) (l : List V) : Bit :=
  ∑ i ∈ Finset.range l.length, f (l.eraseIdx i)

@[simp] theorem cob_nil (f : Co V) : cob f [] = 0 := by simp [cob]

theorem cob_cons (f : Co V) (x : V) (l : List V) :
    cob f (x :: l) = f l + cob (f ∘ List.cons x) l := by
  simp only [cob, length_cons, Finset.sum_range_succ', eraseIdx_cons_succ, eraseIdx_cons_zero,
    Function.comp_apply]
  rw [add_comm]

theorem cob_congr (l : List V) {f g : Co V} (h : ∀ s ⊆ l, f s = g s) :
    cob f l = cob g l :=
  Finset.sum_congr rfl fun _ _ => h _ eraseIdx_subset

theorem cob_plus (f g : Co V) (l : List V) :
    cob (fun s => f s + g s) l = cob f l + cob g l := Finset.sum_add_distrib

theorem cob_map (a : V → W) (f : Co W) (l : List V) :
    cob f (l.map a) = cob (fun s => f (s.map a)) l := by
  simp only [cob, length_map, eraseIdx_map]

theorem cob_cob (f : Co V) (l : List V) : cob (cob f) l = 0 := by
  induction l generalizing f with
  | nil => simp
  | cons x l ih =>
    rw [cob_cons]
    have h : cob f ∘ List.cons x = fun s => f s + cob (f ∘ List.cons x) s :=
      funext (cob_cons f x)
    rw [h, cob_plus, ih, add_zero, CharTwo.add_self_eq_zero]

def Symm (f : Co V) := ∀ {l k}, List.Perm l k → f l = f k

theorem Symm.prepend {f : Co V} (hf : Symm f) (x : V) : Symm (f ∘ List.cons x) :=
  fun p => hf (p.cons x)

theorem Symm.coboundary {f : Co V} (hf : Symm f) : Symm (cob f) := by
  intro l k h
  induction h generalizing f with
  | nil => rfl
  | cons x p ih => rw [cob_cons, cob_cons, hf p, ih (hf.prepend x)]
  | swap x y l =>
    rw [cob_cons, cob_cons, cob_cons, cob_cons]
    have hs : (f ∘ List.cons y) ∘ List.cons x = (f ∘ List.cons x) ∘ List.cons y :=
      funext fun s => hf (.swap x y s)
    rw [hs]
    simp only [Function.comp_apply]
    ac_rfl
  | trans _ _ ih ik => exact (ih hf).trans (ik hf)

/-- Alternation over the field of two elements still requires vanishing
on repeated entries. -/
def Alt (f : Co V) := Symm f ∧ ∀ l, ¬l.Nodup → f l = 0

private theorem repeat_first [DecidableEq V] (l : List V) (hl : ¬l.Nodup) :
    ∃ x s, l.Perm (x :: x :: s) := by
  induction l with
  | nil => simp at hl
  | cons a l ih =>
    by_cases h : a ∈ l
    · exact ⟨a, l.erase a, (perm_cons_erase h).cons a⟩
    obtain ⟨x,s,p⟩ := ih (fun h' => hl (nodup_cons.mpr ⟨h,h'⟩))
    exact ⟨x, a :: s, (p.cons a).trans ((Perm.swap x a _).trans ((Perm.swap x a s).cons x))⟩

theorem Alt.coboundary {f : Co V} (hf : Alt f) : Alt (cob f) := by
  classical
  refine ⟨Symm.coboundary hf.1, fun l hl => ?_⟩
  obtain ⟨x,s,p⟩ := repeat_first l hl
  rw [Symm.coboundary hf.1 p, cob_cons, cob_cons]
  simp only [Function.comp_apply, ← add_assoc, CharTwo.add_self_eq_zero, zero_add]
  exact Finset.sum_eq_zero fun _ _ => hf.2 (x :: x :: _) (by simp)

/-- Dual prism operator. The two copies of a vertex are consecutive. -/
def prism (a b : V → W) (f : Co W) : List V → Bit
  | [] => 0
  | x :: l => f (a x :: b x :: l.map b) + prism a b (f ∘ List.cons (a x)) l

theorem prism_congr (a b : V → W) (l : List V) {f g : Co W}
    (h : ∀ s : List W, s.length = l.length + 1 → s ⊆ l.map a ++ l.map b → f s = g s) :
    prism a b f l = prism a b g l := by
  induction l generalizing f g with
  | nil => rfl
  | cons x l ih =>
    rw [prism, prism, h _ (by simp) (by simp [List.subset_def]; grind)]
    congr 1
    exact ih fun s hs hp => h (a x :: s) (by simp [hs])
      (by simp [List.subset_def] at hp ⊢; grind)

theorem prism_zero (a b : V → W) (l : List V) : prism a b (fun _ => 0) l = 0 := by
  induction l with
  | nil => rfl
  | cons x l ih => simpa [prism, Function.comp_def] using ih

theorem prism_plus (a b : V → W) (f g : Co W) (l : List V) :
    prism a b (fun s => f s + g s) l = prism a b f l + prism a b g l := by
  induction l generalizing f g with
  | nil => simp [prism]
  | cons x l ih =>
    rw [prism,prism,prism]
    have eq := ih (f ∘ List.cons (a x)) (g ∘ List.cons (a x))
    simp only [Function.comp_def] at *
    rw [eq]
    ac_rfl

private theorem cancellation (p q r s u v : Bit) :
    p + (q + r) + (s + (u + q) + (p + v)) = (r + v) + u + s := by
  rw [show p + (q + r) + (s + (u + q) + (p + v)) =
    (p+p) + (q+q) + ((r+v)+u+s) from by ac_rfl]
  simp [CharTwo.add_self_eq_zero]

theorem prism_boundary (a b : V → W) (f : Co W) (l : List V) :
    cob (prism a b f) l + prism a b (cob f) l = f (l.map a) + f (l.map b) := by
  induction l generalizing f with
  | nil => simp [prism, CharTwo.add_self_eq_zero]
  | cons x l ih =>
    let g := f ∘ List.cons (a x)
    have h : prism a b f ∘ List.cons x =
        fun s => (g ∘ List.cons (b x)) (s.map b) + prism a b g s :=
      funext fun s => by simp [prism,g]
    have k : cob f ∘ List.cons (a x) = fun s => f s + cob g s :=
      funext (cob_cons f (a x))
    rw [cob_cons, h, cob_plus, ← cob_map, prism, k, prism_plus, cob_cons]
    change prism a b f l + (cob (g ∘ cons (b x)) (map b l) + cob (prism a b g) l) +
      (f (b x :: map b l) + cob g (b x :: map b l) + (prism a b f l + prism a b (cob g) l)) = _
    rw [cob_cons, cancellation, ih, add_assoc (g _) (g _) (g _), CharTwo.add_self_eq_zero, add_zero]
    rfl

/-- A vertex of the cross-polytope, encoded by an axis and a sign. -/
abbrev Label (n : ℕ) := Fin n × Bit
variable {n : ℕ}

def turn (x : Label n) : Label n := (x.1, x.2 + 1)

def Good (l : List (Label n)) : Prop :=
  ∀ x ∈ l, ∀ y ∈ l, x.1 = y.1 → x = y

theorem Good.mono {l k : List (Label n)} (h : Good l) (hk : k ⊆ l) : Good k :=
  fun x hx y hy => h x (hk hx) y (hk hy)

/-- Pick the sign on a chosen occupied axis. Choose the axis using just
the set of axes, so the choice is unaffected by signs or permutations. -/
def mark (l : List (Label n)) : Bit :=
  if h : (l.map Prod.fst).toFinset.Nonempty then
    if (h.choose, (1 : Bit)) ∈ l then 1 else 0
  else 0

theorem mark_symm : Symm (mark (n := n)) := by
  intro l k h
  have e : (l.map Prod.fst).toFinset = (k.map Prod.fst).toFinset := by
    ext a
    simp only [mem_toFinset, (h.map Prod.fst).mem_iff]
  unfold mark
  simp only [e,h.mem_iff]

theorem mark_turn {l : List (Label n)} (hl : Good l) (hne : l ≠ []) :
    mark l + mark (l.map turn) = 1 := by
  have h : (l.map Prod.fst).toFinset.Nonempty := by
    obtain ⟨x,t,rfl⟩ := List.exists_cons_of_ne_nil hne
    exact ⟨x.1, by simp⟩
  have hm : (l.map turn).map Prod.fst = l.map Prod.fst := by simp [turn,Function.comp_def]
  unfold mark
  simp only [hm,dite_eq_left h]
  obtain ⟨x,hx,he⟩ := List.mem_map.mp (List.mem_toFinset.mp h.choose_spec)
  rw [← he]
  have hm1 : (x.1,(1 : Bit)) ∈ l ↔ x.2 = 1 := by
    constructor
    · intro h1
      exact congrArg Prod.snd (hl x hx _ h1 rfl)
    · intro e
      rwa [← e, Prod.mk.eta]
  have hm2 : (x.1,(1 : Bit)) ∈ l.map turn ↔ x.2 + 1 = 1 := by
    constructor
    · intro h1
      obtain ⟨y,hy,ey⟩ := List.mem_map.mp h1
      have eq : y = x := hl y hy _ hx (show (turn y).1 = (x.1, (1:Bit)).1 from congrArg Prod.fst ey)
      subst y
      exact congrArg Prod.snd ey
    · intro e
      exact List.mem_map.mpr ⟨x,hx,Prod.ext rfl e⟩
  rw [if_congr hm1 rfl rfl,if_congr hm2 rfl rfl]
  exact (show ∀ v : Bit, (if v = 1 then 1 else 0) + (if v + 1 = 1 then 1 else 0) =
    (1 : Bit) by decide) x.2

def test : ℕ → Co (Label n)
  | 0 => cob (fun l => if l.length = 0 then 1 else 0)
  | i+1 => cob (fun l => mark l * test i l)

theorem test_closed (i : ℕ) (l : List (Label n)) : cob (test i) l = 0 := by
  cases i <;> rw [test,cob_cob]

theorem test_empty (i : ℕ) : test i ([] : List (Label n)) = 0 := by
  cases i <;> rw [test,cob_nil]


theorem test_alt (i : ℕ) : Alt (test (n := n) i) := by
  induction i with
  | zero =>
    rw [test]
    apply Alt.coboundary
    constructor
    · intro l k h
      simp only [h.length_eq]
    · intro l hl
      cases l with
      | nil => simp at hl
      | cons => simp
  | succ i ih =>
    rw [test]
    apply Alt.coboundary
    exact ⟨fun h => congrArg₂ (· * ·) (mark_symm h) (ih.1 h),
      fun l h => by simp [ih.2 l h]⟩

theorem test_mark (i : ℕ) {l : List (Label n)} (hl : Good l) :
    mark l * test i l + mark (l.map turn) * test i (l.map turn) = test i l := by
  induction i generalizing l with
  | zero =>
    by_cases h : l = []
    · simp [h,test_empty]
    have h0 : test 0 (l.map turn) = test 0 l := by
      rw [test,cob_map]
      simp only [List.length_map,cob]
    rw [h0, ← add_mul, mark_turn hl h, one_mul]
  | succ i ih =>
    by_cases h : l = []
    · simp [h,test_empty]
    have ht : test (i+1) (l.map turn) + test (i+1) l = 0 := by
      rw [test,cob_map, ← cob_plus, ← test_closed i l]
      exact cob_congr l fun s hs => (add_comm _ _).trans (ih (hl.mono hs))
    have he : test (i+1) (l.map turn) = test (i+1) l :=
      add_right_cancel (ht.trans (CharTwo.add_self_eq_zero _).symm)
    rw [he, ← add_mul, mark_turn hl h, one_mul]

theorem test_vanish (i : ℕ) {l : List (Label n)} (hl : Good l) (hlen : n < l.length) :
    test i l = 0 := by
  apply (test_alt i).2
  intro hd
  have h := (hd.map_on (f := Prod.fst) hl).length_le_card
  simp only [List.length_map,Fintype.card_fin] at h
  exact hlen.not_ge h

end ModTwo
end Arnold1988_24
