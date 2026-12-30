module
public import PlaneSlice
public import PlaneTransfer
public import PlaneCount

/-!
# A dimension bound from a signed sum of squares

On weights annihilating every monomial below degree m, only bidegree
(m,m) can contribute to a quadratic pairing of total degree at most 2m.
The positive part of this middle block supplies the remaining rows.
-/

@[expose] public section
noncomputable section
namespace Arnold1983_5.Plane
open MvPolynomial
variable {k m l r : ℕ}

def pair (z : Fin k → ℝ) (P : Fin k → Fin k → ℝ) :=
  ∑ i, ∑ j, z i * z j * P i j

theorem pair_sum {ι : Type*} (z : Fin k → ℝ) (S : Finset ι)
    (P : ι → Fin k → Fin k → ℝ) :
    pair z (fun i j => ∑ a ∈ S, P a i j) = ∑ a ∈ S, pair z (P a) := by
  simp only [pair,Finset.mul_sum]
  rw [Finset.sum_comm (s := S)]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm

theorem pair_prod (z u v : Fin k → ℝ) (c : ℝ) :
    pair z (fun i j => c * u i * v j) =
      c * (∑ i, z i * u i) * ∑ j, z j * v j := by
  rw [pair, mul_assoc c, Finset.sum_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by ring

theorem pair_squares (z : Fin k → ℝ) (A : Fin l → Fin k → ℝ) :
    pair z (fun i j => ∑ a, A a i * A a j) = ∑ a, (∑ i, z i * A a i)^2 := by
  rw [pair_sum z Finset.univ (fun a i j => A a i * A a j)]
  exact Finset.sum_congr rfl fun i _ => by simpa only [one_mul,sq] using pair_prod z (A i) (A i) 1

private theorem twice_mid (m : ℕ) (p : PairPoly) (x y : Pt) :
    twice (middle m p) m x y = ∑ e ∈ p.support,
      (if m = ldeg e ∧ m = rdeg e then p.coeff e else 0) *
        (x 0 ^ e (.inl 0) * x 1 ^ e (.inl 1)) * (y 0 ^ e (.inr 0) * y 1 ^ e (.inr 1)) := by
  let c := fun e => if m = ldeg e ∧ m = rdeg e then p.coeff e else 0
  have h : middle m p = fun t s => ∑ e ∈ p.support, c e * t ^ e (.inl 0) * s ^ e (.inr 0) := by
    funext t s
    rw [middle_eq]
    apply Finset.sum_congr rfl
    intro e _
    simp only [c,ite_mul,zero_mul]
  rw [h, twice_monomials p.support c (fun e => e (.inl 0)) (fun e => e (.inr 0))]
  apply Finset.sum_congr rfl
  intro e _
  by_cases he : m = ldeg e ∧ m = rdeg e
  · rw [liftEval_pow m x _ _ he.1,liftEval_pow m y _ _ he.2]
  · simp [c,he]

theorem pair_middle (x : Fin k → Pt) (z : Fin k → ℝ) (P : PairPoly)
    (hd : P.totalDegree ≤ m+m)
    (hz : ∀ a b : ℕ, a+b < m → ∑ i, z i * (x i 0 ^ a * x i 1 ^ b) = 0) :
    pair z (fun i j => eval (Sum.elim (x i) (x j)) P) =
    pair z (fun i j => twice (middle m P) m (x i) (x j)) := by
  let L := fun (e : Pow4) (i : Fin k) => (x i 0 ^ e (.inl 0) * x i 1 ^ e (.inl 1))
  let R := fun (e : Pow4) (i : Fin k) => (x i 0 ^ e (.inr 0) * x i 1 ^ e (.inr 1))
  let U := fun (c : Pow4 → ℝ) e i j => c e * L e i * R e j
  let c := fun e => if m = ldeg e ∧ m = rdeg e then P.coeff e else 0
  simp only [eval_pair,twice_mid]
  rw [pair_sum z P.support (U P.coeff), pair_sum z P.support (U c)]
  apply Finset.sum_congr rfl
  intro e he
  have h : ldeg e + rdeg e ≤ m + m := by
    rw [← deg_sum]
    exact (le_totalDegree he).trans hd
  unfold U
  rw [pair_prod,pair_prod]
  rcases lt_or_ge (ldeg e) m with hl|hl
  · have : ∑ i, z i * L e i = 0 := hz _ _ hl
    rw [this]; ring
  rcases lt_or_ge (rdeg e) m with hr|hr
  · have : ∑ i, z i * R e i = 0 := hz _ _ hr
    rw [this]; ring
  have : c e = P.coeff e := by
    unfold c
    split <;> first | rfl | omega
  rw [this]

private theorem pair_sub (z : Fin k → ℝ) (A B : Fin k → Fin k → ℝ) :
    pair z (fun i j => A i j - B i j) = pair z A - pair z B := by
  simp only [pair,mul_sub,Finset.sum_sub_distrib]

private theorem pair_diag (z : Fin k → ℝ) (A : Fin k → Fin k → ℝ)
    (hp : ∀ i, 0 < A i i) (ho : ∀ i j, i ≠ j → A i j = 0)
    (hle : pair z A ≤ 0) : z = 0 := by
  have he : pair z A = ∑ i, z i ^ 2 * A i i := by
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_eq_single i, sq]
    · intro j _ hj
      rw [ho i j (Ne.symm hj),mul_zero]
    · simp
  rw [he] at hle
  funext i
  change z i = 0
  by_contra h
  have hn := Finset.single_le_sum (f := fun j => z j ^ 2 * A j j)
    (fun j _ => mul_nonneg (sq_nonneg _) (hp j).le) (Finset.mem_univ i)
  exact (not_lt_of_ge hle) (lt_of_lt_of_le (mul_pos (sq_pos_of_ne_zero h) (hp i)) hn)

theorem signed_bound (x : Fin k → Pt) (P : PairPoly) (hd : P.totalDegree ≤ m+m)
    (hp : ∀ i, 0 < eval (Sum.elim (x i) (x i)) P)
    (ho : ∀ i j, i ≠ j → eval (Sum.elim (x i) (x j)) P = 0)
    {a : Fin l → ℝ → ℝ} {b : Fin r → ℝ → ℝ}
    (hg : ∀ t s, middle m P t s = (∑ i, a i t * a i s) - ∑ i, b i t * b i s) :
    k ≤ m*(m+1)/2 + l := by
  let A := fun i j => liftEval m (x j) (a i)
  let B := fun i j => liftEval m (x j) (b i)
  apply moment_bound x A
  intro z hz hA
  apply pair_diag z (fun i j => eval (Sum.elim (x i) (x j)) P) hp ho
  rw [pair_middle x z P hd hz]
  simp only [twice_gram hg]
  rw [pair_sub z (fun i j => ∑ a, A a i * A a j) (fun i j => ∑ b, B b i * B b j),
    pair_squares, pair_squares]
  simp only [hA,zero_pow (by decide : (2:ℕ) ≠ 0),Finset.sum_const_zero]
  exact sub_nonpos.mpr (Finset.sum_nonneg fun _ _ => sq_nonneg _)

end Arnold1983_5.Plane
