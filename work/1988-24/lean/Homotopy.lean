module

public import Obstruction
public import Hemisphere

/-!
# Why neighboring compatible signs preclude an odd-to-even homotopy

Subdivide the sphere at the scale of the labels. The mod-two degree
of a labeling stays constant over sufficiently short steps in time.
The endpoint conditions would make it both one and zero.
-/

@[expose] public section
noncomputable section
namespace Arnold1988_24
open ModTwo

private theorem chain_time {ε : ℝ} (hε : 0 < ε) (d : ℝ → Bit)
    (h : ∀ s ∈ Set.Icc (0 : ℝ) 1, ∀ t ∈ Set.Icc (0 : ℝ) 1, dist s t < ε → d s = d t) :
    d 0 = d 1 := by
  obtain ⟨k,hk⟩ := exists_nat_one_div_lt hε
  let t (i : ℕ) := (i : ℝ) / (k + 1)
  have hp : 0 < (k : ℝ) + 1 := by positivity
  have ht (i : ℕ) (hi : i ≤ k+1) : t i ∈ Set.Icc (0 : ℝ) 1 := by
    refine ⟨div_nonneg (Nat.cast_nonneg i) hp.le, (div_le_one hp).mpr ?_⟩
    simpa using (Nat.cast_le (α := ℝ)).mpr hi
  have hd (i : ℕ) : dist (t i) (t (i+1)) < ε := by
    rw [dist_comm, Real.dist_eq, show t (i+1) - t i = 1 / (k + 1) by
      unfold t
      rw [← sub_div, Nat.cast_add, Nat.cast_one, add_sub_cancel_left],
      abs_of_pos (one_div_pos.mpr hp)]
    exact hk
  have hall (i : ℕ) (hi : i ≤ k+1) : d 0 = d (t i) := by
    induction i with
    | zero => simp [t]
    | succ i ih =>
      exact (ih (by omega)).trans (h _ (ht i (by omega)) _ (ht (i+1) hi) (hd i))
  simpa [t,hp.ne'] using hall (k+1) le_rfl

private theorem hemisphere_cycle {V : Type} [InvolutiveNeg V] {n : ℕ}
    (H : ℕ → Chain V) (x : V) (h0 : H 0 = Finsupp.single [x] 1)
    (hb : ∀ i, i+1 < n → boundary (H (i+1)) = H i + antipode (H i))
    (i : ℕ) (hi : i < n) : boundary (whole (H i)) = 0 := by
  apply whole_cycle
  cases i with
  | zero => simp [h0, faces_cons, faces_nil]
  | succ i => rw [hb i hi, map_add, antipode_twice, add_comm]

private theorem reflect_mesh {n : ℕ} {ε : ℝ} {c : Chain (Fin n → ℝ)}
    (hc : ∀ l ∈ c.support, l.length = n ∧
      (∀ y ∈ l, ∑ j, |y j| = 1) ∧ ∀ y ∈ l, ∀ z ∈ l, dist y z < ε) :
    ∀ l ∈ (whole c).support, l.length = n ∧
      (∀ y ∈ l, ∑ j, |y j| = 1) ∧ ∀ y ∈ l, ∀ z ∈ l, dist y z < ε := by
  classical
  intro l hl
  unfold whole at hl
  rcases Finset.mem_union.mp (Finsupp.support_add hl) with h|h
  · exact hc l h
  obtain ⟨b,hb,rfl⟩ := Hemispheres.antipode_support h
  obtain ⟨hlen,habs,hm⟩ := hc b hb
  refine ⟨by rw [List.length_map, hlen], ?_, ?_⟩
  · intro y hy
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    simpa using habs z hz
  · intro x hx y hy
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hx
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hy
    simpa using hm v hv w hw

/-- A homotopy of labels on the ℓ¹ unit sphere cannot be simultaneously
odd at time zero, even at time one, and compatible throughout any fixed
positive space-time scale. -/
theorem no_labels {n : ℕ} (hn : 0 < n) (a : (Fin n → ℝ) → ℝ → Label n)
    (ε : ℝ) (hε : 0 < ε)
    (ho : ∀ x, (∑ j, |x j|) = 1 → a (-x) 0 = turn (a x 0))
    (he : ∀ x, a (-x) 1 = a x 1)
    (hg : ∀ x y, (∑ j, |x j|) = 1 → (∑ j, |y j|) = 1 → dist x y < ε →
      ∀ s ∈ Set.Icc (0 : ℝ) 1, ∀ t ∈ Set.Icc (0 : ℝ) 1, dist s t < ε →
        (a x s).1 = (a y t).1 → a x s = a y t) : False := by
  obtain ⟨H,x,h0,hb,hm⟩ := fine_hemispheres hn hε
  let A (t : ℝ) (u : Fin n → ℝ) := a u t
  let i := n - 1
  have hi : i < n := by unfold i; omega
  have hodd : degree i (H i) (A 0) = 1 := by
    refine degree_odd H x _ h0 hb ?_ i hi
    intro j hj l hl
    obtain ⟨_,hl₁,hl₂⟩ := hm j hj l hl
    refine ⟨?_, fun y hy => ho y (hl₁ y hy)⟩
    intro b hb c hc
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hb
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hc
    have hz : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_rfl,zero_le_one⟩
    exact hg u v (hl₁ u hu) (hl₁ v hv) (hl₂ u hu v hv) 0 hz 0 hz (by simpa using hε)
  have hev : degree i (H i) (A 1) = 0 := degree_even _ _ _ he
  have hcycle := hemisphere_cycle H x h0 hb i hi
  have hw := reflect_mesh (ε := ε) (c := H i) (by
    simpa only [show i + 1 = n by unfold i; omega] using hm i hi)
  have hsame : degree i (H i) (A 0) = degree i (H i) (A 1) := by
    apply chain_time hε (fun t => degree i (H i) (A t))
    intro s hs t ht hst
    refine degree_same _ _ _ _ hcycle ?_
    intro l hl
    obtain ⟨hlen,hl₁,hl₂⟩ := hw l hl
    refine ⟨hlen, ?_⟩
    intro b hb c hc
    rcases List.mem_append.mp hb with hb | hb <;>
      rcases List.mem_append.mp hc with hc | hc <;>
      obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hb <;>
      obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hc <;>
      have h := hg u v (hl₁ u hu) (hl₁ v hv) (hl₂ u hu v hv)
    · exact h s hs s hs (by simpa using hε)
    · exact h s hs t ht hst
    · exact h t ht s hs (by rwa [dist_comm])
    · exact h t ht t ht (by simpa using hε)
  exact one_ne_zero (hodd.symm.trans (hsame.trans hev))

end Arnold1988_24
