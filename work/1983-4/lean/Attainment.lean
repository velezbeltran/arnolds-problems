module
public import Axes
public import MomentTable

/-!
# The extremal value from the signature tables

For each direction map the stationary equations realize every attainable
combination of crossing signs off the walls. The geometric and algebraic
bounds work in both directions, so the integer returned by the moment
calculation is itself attained.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_4
open MvPolynomial
namespace Stationary
variable {n : ℕ}

def signs (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) (e : Fin n × Fin n) : ℤ :=
  sgn (aeval x (p c e))

def score (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) :=
  momentScore (initialSign n) (edges c) (signs c x)

theorem score_eq {c : Fin n → Fin n} {x : Fin (2*n) → ℝ} (hx : aeval x (h c) ≠ 0) :
    score c x = (excess (slopes c x) (intercepts x)).natAbs := by
  obtain ⟨hd,ht,he⟩ := (h_ne_iff c x).mp hx
  have hi : Finset.univ.filter (fun e : Fin n × Fin n =>
      e.1 < e.2 ∧ slopes c x e.1 ≠ slopes c x e.2) = edges c := by
    ext e
    simp [he]
  rw [signed_score hd ht,hi]
  unfold score momentScore
  congr 2
  apply Finset.sum_congr rfl
  intro e _
  rw [signs,aeval_p]
  rfl

theorem legal (c : Fin n → Fin n) (x : Fin (2*n) → ℝ) (hx : x ∈ samples c) :
    score c x ∈ possible n := by
  have hguard := (mem_samples.mp hx).1
  rw [score_eq hguard]
  exact graph_possible ((h_ne_iff c x).mp hguard).1

private theorem equal_sign {u v : ℝ} (h : 0 < u*v) : sgn u = sgn v := by
  rcases mul_pos_iff.mp h with ⟨ha,hb⟩|⟨ha,hb⟩
  · rw [sgn_pos ha,sgn_pos hb]
  · rw [sgn_neg ha,sgn_neg hb]

theorem cover (k : ℕ) (hk : k ∈ possible n) :
    ∃ c : Fin n → Fin n, ∃ x ∈ samples c, k ≤ score c x := by
  obtain ⟨m,b,hd,ht,hge⟩ := reduce_to_graph hk
  obtain ⟨c,y,hg,rfl,rfl⟩ := representation m b hd ht
  obtain ⟨x,hx,hs,he⟩ := sample_exists c y hg
  refine ⟨c,x,mem_samples.mpr ⟨hx,he⟩,?_⟩
  rw [← score_eq hg] at hge
  have heq : score c x = score c y := by
    unfold score momentScore
    congr 2
    exact Finset.sum_congr rfl fun e hem => equal_sign (hs e hem)
  rwa [heq]

theorem greatest_from_tables (n : ℕ) :
    IsGreatest (possible n) (momentAnswer n (initialSign n) edges tables) := by
  apply momentAnswer_isGreatest (samples := samples) (H := H) (signs := signs)
  · unfold initialSign
    split <;> decide
  · exact edges_card_le
  · exact fun c x hx _ he => sgn_unit (p_ne (mem_samples.mp hx).1 he)
  · exact fun c J _ => tables_eq c J
  · exact H_le
  · exact samples_card_le
  · exact possible_nonempty n
  · exact legal
  · exact cover

end Stationary
end Arnold1983_4
