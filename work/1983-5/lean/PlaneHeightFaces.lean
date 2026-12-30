module
public import PlaneHeightHex
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! # Faces of the refined hexagons -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Heights
open Filter


private theorem neg_table {p : Vertex} (hp : center p) (h : p.1 ≤ p.2) :
    ∃ t : ℚ, t ≤ -8 ∧ HexHeights p t (t-1) := by
  refine ⟨16*z p,?_,by simpa only [ite_eq_left h] using table p hp⟩
  have hq : (p.1:ℚ) ≤ p.2 := by exact_mod_cast h
  unfold z
  linarith

private theorem pos_table {p : Vertex} (hp : center p) (h : p.2 < p.1) :
    ∃ t : ℚ, 8 ≤ t ∧ HexHeights p t (-t-1) := by
  refine ⟨16*z p,?_,by simpa only [ite_eq_right (not_le.mpr h),neg_mul] using table p hp⟩
  have hq : (p.2:ℚ)+1 ≤ p.1 := by
    exact_mod_cast (show p.2 + 1 ≤ p.1 by omega)
  unfold z
  linarith

local macro "check_face" : tactic =>
  `(tactic| all_goals
    simp only [triSet, Set.mem_ofPred_eq, Prod.ext_iff, east,north,diag,
      Prod.fst_add,Prod.snd_add,Prod.fst_sub,Prod.snd_sub, and_true, true_and, true_or, or_true]
    first
    | exact le_rfl
    | constructor
      · linarith
      · constructor <;> intro h <;> first | trivial | omega | linarith)

theorem hex_PND {p : Vertex} (hp : center p) (h : p.1 ≤ p.2) :
    Cuts (hex p) skew (triSet p (p+north) (p+diag)) := by
  obtain ⟨t,ht,hh⟩ := neg_table hp h
  apply hh.check (2) (1) (t-1)
  check_face

theorem hex_PWD {p : Vertex} (hp : center p) (h : p.1 ≤ p.2) :
    Cuts (hex p) skew (triSet p (p-east) (p+diag)) := by
  obtain ⟨t,ht,hh⟩ := neg_table hp h
  apply hh.check (-1) (-2) (t-1)
  check_face

theorem hex_PWN {p : Vertex} (hp : center p) (h : p.1 ≤ p.2) :
    Cuts (hex p) skew (triSet p (p-east) (p+north)) := by
  obtain ⟨t,ht,hh⟩ := neg_table hp h
  apply hh.check (-1) (1) (t-1)
  check_face

theorem hex_END {p : Vertex} (hp : center p) (h : p.1 ≤ p.2) :
    Cuts (hex p) skew (triSet (p+east) (p+north) (p+diag)) := by
  obtain ⟨t,ht,hh⟩ := neg_table hp h
  apply hh.check (-4*t) (-2*t) (3*t)
  check_face

theorem hex_UWN {p : Vertex} (hp : center p) (h : p.1 ≤ p.2) :
    Cuts (hex p) skew (triSet (p-diag) (p-east) (p+north)) := by
  obtain ⟨t,ht,hh⟩ := neg_table hp h
  apply hh.check (2*t) (-2*t) (3*t)
  check_face

theorem hex_SWD {p : Vertex} (hp : center p) (h : p.1 ≤ p.2) :
    Cuts (hex p) skew (triSet (p-north) (p-east) (p+diag)) := by
  obtain ⟨t,ht,hh⟩ := neg_table hp h
  apply hh.check (2*t) (4*t) (3*t)
  check_face

theorem hex_PEU {p : Vertex} (hp : center p) (h : p.2 < p.1) :
    Cuts (hex p) skew (triSet p (p+east) (p-diag)) := by
  obtain ⟨t,ht,hh⟩ := pos_table hp h
  apply hh.check (1) (2) (-t-1)
  check_face

theorem hex_PSU {p : Vertex} (hp : center p) (h : p.2 < p.1) :
    Cuts (hex p) skew (triSet p (p-north) (p-diag)) := by
  obtain ⟨t,ht,hh⟩ := pos_table hp h
  apply hh.check (-2) (-1) (-t-1)
  check_face

theorem hex_PSE {p : Vertex} (hp : center p) (h : p.2 < p.1) :
    Cuts (hex p) skew (triSet p (p-north) (p+east)) := by
  obtain ⟨t,ht,hh⟩ := pos_table hp h
  apply hh.check (1) (-1) (-t-1)
  check_face

theorem hex_NEU {p : Vertex} (hp : center p) (h : p.2 < p.1) :
    Cuts (hex p) skew (triSet (p+north) (p+east) (p-diag)) := by
  obtain ⟨t,ht,hh⟩ := pos_table hp h
  apply hh.check (2*t) (4*t) (-3*t)
  check_face

theorem hex_DSE {p : Vertex} (hp : center p) (h : p.2 < p.1) :
    Cuts (hex p) skew (triSet (p+diag) (p-north) (p+east)) := by
  obtain ⟨t,ht,hh⟩ := pos_table hp h
  apply hh.check (2*t) (-2*t) (-3*t)
  check_face

theorem hex_WSU {p : Vertex} (hp : center p) (h : p.2 < p.1) :
    Cuts (hex p) skew (triSet (p-east) (p-north) (p-diag)) := by
  obtain ⟨t,ht,hh⟩ := pos_table hp h
  apply hh.check (-4*t) (-2*t) (-3*t)
  check_face

end Arnold1983_5.Plane.Heights
