module
public import PlaneTileAngular
public import PlaneWedge
public import PlaneTri
public import PlaneHeightLift

/-! # The three faces in one increment of the angular degree -/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane.Pair
open Wedge
variable {d j g : ℕ} {a b : ℝ}

/-- On row d−2, shift the base by an even number of lattice steps. -/
def base (d g : ℕ) : Vertex := (2*(g:ℤ),(d:ℤ)-2-2*g)

def mid (d j g : ℕ) : Vertex := ((j:ℤ)+g+1,(d:ℤ)-2-j-g)

def cell (d j g : ℕ) : Finset Vertex :=
  {base d g, mid d j g, r d j, s d j, r d (j+1)}

theorem different (d : ℕ) (hj : g < j) :
    base d g ≠ mid d j g ∧ base d g ≠ r d j ∧ base d g ≠ s d j ∧ base d g ≠ r d (j+1) ∧
    mid d j g ≠ r d j ∧ mid d j g ≠ s d j ∧ mid d j g ≠ r d (j+1) ∧
    r d j ≠ s d j ∧ r d j ≠ r d (j+1) ∧ s d j ≠ r d (j+1) := by
  simp only [base,mid,r,s,ne_eq,Prod.mk.injEq]
  omega

theorem five (d : ℕ) (hj : g < j) : (cell d j g).card = 5 := by
  obtain ⟨pq,pr,ps,pe,qr,qs,qe,rs,re,se⟩ := different d hj
  simp [cell,pq,pr,ps,pe,qr,qs,qe,rs,re,se]

/-- Give the base height one and all other terms height zero. The horizontal
face contains four terms. The two lower triangles meet at the base and mid. -/
def heights (d g : ℕ) (w : Vertex) : ℚ := if base d g = w then 1 else 0

theorem left (d : ℕ) (hj : g < j) :
    Exposed (cell d j g) (heights d g) (base d g) (mid d j g) (r d j) := by
  obtain ⟨pq,pr,ps,pe,qr,qs,qe,rs,re,se⟩ := different d hj
  refine ⟨by simp [cell],by simp [cell],by simp [cell],
    (j:ℚ)-g-1,(j:ℚ)-g,1+2*(g:ℚ)-((j:ℚ)-g)*((d:ℚ)-2),?_⟩
  intro w hw
  simp only [cell,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl
  all_goals simp [heights,pq,pr,ps,pe,ps.symm,pe.symm,qs.symm,qe.symm,rs.symm,re.symm]
  all_goals simp only [base,mid,r,s]; push_cast; ring_nf; norm_num

theorem right (d : ℕ) (hj : g < j) :
    Exposed (cell d j g) (heights d g) (base d g) (mid d j g) (r d (j+1)) := by
  obtain ⟨pq,pr,ps,pe,qr,qs,qe,rs,re,se⟩ := different d hj
  refine ⟨by simp [cell],by simp [cell],by simp [cell],
    -(j:ℚ)+g-1,-(j:ℚ)+g-2,1-2*(g:ℚ)+((j:ℚ)-g+2)*((d:ℚ)-2),?_⟩
  intro w hw
  simp only [cell,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl
  all_goals simp [heights,pq,pr,ps,pe,ps.symm,pr.symm,qs.symm,qr.symm,se,re]
  all_goals simp only [base,mid,r,s]; push_cast; ring_nf; norm_num

theorem upper (d : ℕ) (hj : g < j) :
    Heights.Cuts (↑(cell d j g)) (heights d g)
      (↑({mid d j g,r d j,s d j,r d (j+1)} : Finset Vertex)) := by
  obtain ⟨pq,pr,ps,pe,_⟩ := different d hj
  refine ⟨0,0,0,?_⟩
  intro w hw
  simp only [cell,Finset.mem_coe,Finset.mem_insert,Finset.mem_singleton] at hw
  rcases hw with rfl|rfl|rfl|rfl|rfl <;> simp [heights,pq,pr,ps,pe]

def color (d j g : ℕ) (a b : ℝ) (w : Vertex) : ℝ :=
  if base d g = w then b
  else if mid d j g = w then 1
  else if r d j = w then a
  else if s d j = w then -2*a
  else a * beta (d-1) j g

theorem colors (d : ℕ) (hj : g < j) (a b : ℝ) :
    color d j g a b (base d g) = b ∧ color d j g a b (mid d j g) = 1 ∧
    color d j g a b (r d j) = a ∧ color d j g a b (s d j) = -2*a ∧
    color d j g a b (r d (j+1)) = a * beta (d-1) j g := by
  obtain ⟨pq,pr,ps,pe,qr,qs,qe,rs,re,se⟩ := different d hj
  simp [color,pq,pr,ps,pe,qr,qs,qe,rs,re,se]

theorem sign_left (hd : 5 ≤ d) (ho : d%2=1)
    (hj : g < j) (h : 2*j+3 ≤ d) (ha : 0 < a) (hb : 0 < b) :
    TriHyp (color d j g a b) (mid d j g) (r d j) (base d g) 1 True := by
  obtain ⟨hp,hq,hr,_,_⟩ := colors d hj a b
  have hd' : (5:ℤ) ≤ d := by omega
  have hj' : (g:ℤ)+1 ≤ j := by omega
  have h' : 2*(j:ℤ)+3 ≤ d := by omega
  have hmul := mul_nonneg (Int.natCast_nonneg d) (sub_nonneg.mpr hj')
  have hs : 0 < cross (r d j) (base d g) ∧ cross (base d g) (mid d j g) < 0 ∧
      cross (mid d j g) (r d j) < 0 := by
    simp only [cross,mid,r,base]
    constructor
    · nlinarith
    constructor <;> nlinarith
  refine ⟨?_,?_,⟨hs.1.ne',hs.2.1.ne,hs.2.2.ne⟩,?_,fun _ => hs,Or.inl ⟨rfl,fun _ => ?_⟩⟩
  · simp only [base,mid,r]; omega
  · rw [hp,hq,hr]
    exact ⟨one_ne_zero,ha.ne',hb.ne'⟩
  · simp only [cross,base,mid,r,Nat.cast_one]; ring
  · rw [hp,hq,hr]
    by_cases he : EvenV (mid d j g)
    · exact Or.inl ⟨he,one_pos⟩
    refine Or.inr (Or.inr (Or.inr ⟨?_,by positivity⟩))
    simp only [EvenV,Prod.fst_add,Prod.snd_add,base,mid,r] at he ⊢
    omega

theorem sign_right (hd : 5 ≤ d) (hj : g < j) (h : 2*j+3 ≤ d) (ha : 0 < a) (hb : 0 < b) :
    TriHyp (color d j g a b) (mid d j g) (base d g) (r d (j+1)) 1 False := by
  obtain ⟨hp,hq,_,_,he⟩ := colors d hj a b
  have hb' := beta_gt (n := d-1) (by omega) hj (by omega)
  have hd' : (5:ℤ) ≤ d := by omega
  have hj' : (g:ℤ)+1 ≤ j := by omega
  have h' : 2*(j:ℤ)+3 ≤ d := by omega
  have hmul := mul_nonneg (Int.natCast_nonneg d) (sub_nonneg.mpr hj')
  have hs : cross (base d g) (r d (j+1)) < 0 ∧ 0 < cross (r d (j+1)) (mid d j g) ∧
      0 < cross (mid d j g) (base d g) := by
    simp only [cross,mid,r,base,Nat.cast_add,Nat.cast_one]
    constructor
    · nlinarith
    constructor <;> nlinarith
  refine ⟨?_,?_,⟨hs.1.ne,hs.2.1.ne',hs.2.2.ne'⟩,?_,False.elim,Or.inl ⟨rfl,False.elim⟩⟩
  · simp only [base,mid,r]; omega
  · rw [hp,hq,he]
    exact ⟨one_ne_zero,hb.ne',by positivity⟩
  · simp only [cross,base,mid,r,Nat.cast_add,Nat.cast_one]; ring

end Arnold1983_5.Plane.Pair
