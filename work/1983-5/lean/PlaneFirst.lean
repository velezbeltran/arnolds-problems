module
public import PlaneWedgeAll
public import PlaneOddSeeds
public import PlaneLift

/-! # Attainment in degrees congruent to one modulo four -/
@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open Wedge OddFan

theorem odd_sizes {d : ℕ} (hd : 5 ≤ d) (ho : d%2=1) :
    (d-1)*(d-3) + 2*(d-1) = (d-1)^2 ∧
    (d-1)*(d-3)/2 + (d-1) = target d ∧
    (d-1)^2/2 = target d := by
  have h := show (d-1)*(d-3) + 2*(d-1) = (d-1)^2 by
    rw [mul_comm 2,← Nat.left_distrib,show d-3+2=d-1 by omega,pow_two]
  have he : (d-1)^2 = 2*(2*(d/2)^2) := by
    rw [show d-1 = 2*(d/2) by omega]
    ring
  unfold target
  split <;> omega

private theorem fan_edge {d : ℕ} (hd : 5 ≤ d) (ho : d%2=1) :
    ∀ w ∈ S d, 0 ≤ side d (d/2) w ∧ (side d (d/2) w = 0 → w = p d ∨ w = r d (d/2)) := by
  intro w hw
  obtain ⟨hx,_,hh⟩ := (mem_S d w).mp hw
  rw [side,show 2*((d/2:ℕ):ℤ)+1=(d:ℤ) by omega]
  rcases hh with hh|⟨hh,hi⟩|hh
  · have h₀ : w.1+w.2-((d:ℤ)-2) ≤ 0 := by omega
    rcases h₀.eq_or_lt with h|h
    · rw [h,mul_zero]
      simp only [p,Prod.ext_iff]
      omega
    have hneg := mul_neg_of_pos_of_neg (by omega : 0 < (d:ℤ)) h
    omega
  · rw [show w.1+w.2-((d:ℤ)-2) = 1 by omega,mul_one]
    omega
  subst w
  simp only [E,r,Prod.ext_iff]
  ring_nf
  omega

theorem one_mod_four_witness {d : ℕ} (hd : 5 ≤ d) (he : d%4=1) :
    witnessTarget 2 d (target d) true := by
  have ho : d%2=1 := by omega
  let j := d/2
  have er : r d j = E d := by simp only [r,j,E,Prod.ext_iff]; omega
  have lp : p d ∈ S d := by
    rw [mem_S]; simp only [p]; omega
  have hr : r d j ∈ S d := by
    rw [er,mem_S]; simp [E]
  obtain ⟨U,c,b⟩ := blocks (j := j) hd ho (by unfold j; omega) (by unfold j; omega)
  have hp : 0 < c (p d) := by
    rw [b.cl]
    have : (2:ℝ) < d := by exact_mod_cast (show 2 < d by omega)
    positivity
  obtain ⟨_,m,k⟩ := seeds (by omega : 5 ≤ d) he hp b.ch
  have hp' : p d = Q d 0 := by simp [p,Q]
  have ne : E d ≠ Q d 0 := by simp [E,Q]; omega
  obtain ⟨g,hg,_,_⟩ := Mesh.join (x := p d) (y := r d j) (by simp [p,r])
    (1-2*(j:ℤ)) (-(2*(j:ℤ)+1)) ((2*(j:ℤ)+1)*((d:ℤ)-2))
    b.faces (Mesh.of_seeds m k) b.low b.high lp hr
    (by simp [color,palette,hp']) (by simp [color,palette,er,ne])
    (by simpa only [side_eq] using b.edge) (by simpa only [side_eq] using fan_edge hd ho)
  have h : ∀ w ∈ U ∪ S d, InDegree d w := by
    intro w hw
    rcases Finset.mem_union.mp hw with hw|hw
    · exact b.deg w hw
    obtain ⟨hx,hy,hw⟩ := (mem_S d w).mp hw
    refine ⟨hx,hy,?_⟩
    rcases hw with h|h|h
    · omega
    · omega
    · rw [h]; simp [E]
  obtain ⟨h₁,h₂,_⟩ := odd_sizes hd ho
  rw [show 2*j + (d-1)*(d-3)/2 = target d by unfold j; omega,
    show 4*j + (d-1)*(d-3) = (d-1)^2 by unfold j; omega] at hg
  exact hg.witness (by omega) h

end Arnold1983_5.Plane
