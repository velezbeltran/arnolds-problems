# [1983-4](../../../catalog/1983/1983-4.json) · Realizing the changed triangle at 106 lines

29 December 2026 UTC. **Candidate exact example.** In
[01-106.py](../experiments/01-106.py) the projective triangle
on lines 18, 41 and 49 (zero-based) suggested a way to increase the
affine imbalance. The [local obstruction](05-repair.md) limits
how close a realization can be to those directions.

The full changed projective sign pattern admits a straight realization
with 24 of the original 26 parallel pairs. The affine difference is
again 1878. This gives a second pairing count attaining that value
and leaves the 25- and 26-pair targets undecided.

Run from the repository root with assertions enabled

    python3 work/1983-4/experiments/05-repaired.py

The [verifier](../experiments/05-repaired.py) multiplies each three-row
determinant by its counterpart in the original and checks strict
positivity except for the specified negative product. It checks the
parallel pairs are exactly $(j,j+26)$ for $54\le j\le77$.
The sign-vector count and the sweep in
[05-count.py](../experiments/05-count.py) each give 1885 and 3763.
Verifier SHA-256 prefix at this run was `4e251db03cdb`.

The search used three offset scales. For the outer 53 lines write the
dual affine points $V_i=(a_i/c_i,b_i/c_i)$. As the inner offsets
shrink, triples consisting of one inner normal $u$ and two outer
points are governed by $\det(u,V_i-V_j)$ up to the offset signs.
Optimizing the projection orders together with the inner signs
and relaxing selected outer pair equations $\det(V_i,V_j)=0$
gave the numerical seed. Only the rounded integer checks enter the claim.

## Consequence with restricted parallelism

For each integer $0\le t\le24$ the largest imbalance of 106 lines
with exactly $t$ directions of even multiplicity is $1854+t$.
The same holds if one specifies instead exactly $t$ unordered pairs
of parallel lines. Indeed the projective inequality in the
[draft](../paper.tex) gives the upper bound in either case, even
allowing finite concurrences. The witness above attains equality at
$t=24$, so its projective difference is 1854 and all its double
contacts at infinity have majority flanks. Rotate one line in each
of any $24-t$ selected pairs sufficiently little to break those pairs
without introducing parallels or changing any projective triple sign.
The projective count is unchanged, and the signs at each retained
contact are unchanged. The new single contacts contribute zero.
Thus the affine difference is $1854+t$.
