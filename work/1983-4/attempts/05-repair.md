# [1983-4](../../../catalog/1983/1983-4.json) · A neighborhood excluded for the 106-line triangle change

29 December 2026 UTC. **Candidate local obstruction.** Consider the
integer arrangement in [01-106.py](../experiments/01-106.py)
and its proposed [single triangle change](01-106.md). Keep the
labels and oriented equations of the integer example.
The goal is to preserve the signs of the three-row determinants,
reversing only the sign on $(18,41,49)$ (zero-based).

Write $u_i=(a_i,b_i)$ for the original normal and $J(a,b)=(-b,a)$.
There is no such realization whose normals on the 26 labels appearing
in `TRIPLES` of [05-repair.py](../experiments/05-repair.py) can be
written, up to positive scaling, as
\[
             u_i+t_i Ju_i,\qquad |t_i|\le 1/250 .
\]
This permits independent angular changes through
$\arctan(1/250)$, about $0.229$ degrees, with arbitrary offsets.
The same restriction applies after any common nonsingular linear
map on the normals. Indeed this preserves the target signs up to
a common sign, which can also be reversed by negating all offsets.
The restriction uses only 55 triple signs. In particular it requires
no parallelism conditions for the remaining lines.

The first 53 rows alone give a two-sided estimate. Let $r$ be the
infimum of the maximum $|t_i|$ on those rows over realizations
of the prescribed triple signs that also preserve all pairwise
normal orientation signs there. The integer witness `INNER` gives

$$ 1/250 \le r < 1/205 . $$

The verifier compares the 1,378 pair signs and all 23,426 triple
signs. For new normals $v_i$ it checks
$205|\det(u_i,v_i)| < u_i\cdot v_i$, equivalent to the stated
strict upper bound and positive scaling. I found this witness
by varying directions and offsets by damped least squares, with
a separate scale for the innermost group, then rounding.

This rules out a local repair by straight lines in the indicated
neighborhood. Larger displacements and other combinatorial types
remain possible. The conclusion leaves the bounds on $M(106)$
unchanged.

## Certificate

Let $D_{ij}=\det(u_i,u_j)$ and $Q_{ij}=u_i\cdot u_j$. The two
anchors 24 and 49 remain nonparallel by
$(1-T^2)|D_{ij}|>2T|Q_{ij}|$ with $T=1/250$. Translate their
intersection to the origin, so their offsets vanish. Write $x_k$
for each remaining offset. In every selected triple the determinant,
multiplied by the target sign $s$, has to be positive. Its coefficient
of $x_k$ for a cyclic ordering $(i,j,k)$ is
\[
 s\big(D_{ij}+(t_j-t_i)Q_{ij}+t_it_jD_{ij}\big).
\]

To account for correlated offsets make a fixed change of basis.
Let $a=10$ and let $\beta_k$ be the entries of `SHEAR` divided by
1000 in increasing free-label order, so $\beta_a=1$. Set $x_a=y_a$
and $x_k=y_k+\beta_k y_a$ for other free labels. This is invertible.

For each free label $p$ and sign $\epsilon=\pm1$ the checker
forms a nonnegative linear combination of 24 such inequalities.
The masks select the equations. Rational Gaussian elimination finds
the multipliers giving coefficient vector $\epsilon e_p$ at $t=0$
in the 24 variables $y$. Hence for all allowed perturbations
\[
             \epsilon y_p + \sum_k E_{p,\epsilon,k}(t)y_k > 0 .
\]
For each coefficient error, sum the absolute values of the linear
coefficients times $T$, after collecting equal variables. Add
$T^2$ times the sum of absolute quadratic coefficients. For the
coefficient of $y_a$
these quadratic bounds are added with weights $|\beta_k|$. Call the
result $B_{p,\epsilon,k}$. The last check finds positive integers
$d_k$ for which both signs give
$\sum_k B_{p,\epsilon,k}d_k < d_p$ for every $p$.

The all-zero vector is excluded by strict positivity. Take $p$
maximizing $|y_p|/d_p$ and choose $\epsilon$ opposite to the sign
of $y_p$. The error sum then has magnitude strictly less than
$|y_p|$, a contradiction.

From the repository root run

    python3 work/1983-4/experiments/05-repair.py

This ran successfully with verifier SHA-256 `61ccc5a52ad1` (prefix)
and input `2041420b4c05`. The masks were located by fitting the
flipped signs with fixed directions, extracting a small set of
active inequalities and solving numerical linear programs for the
multipliers. The proof uses only the exact checks.
