# 1999-9 · Small intervals for the limiting proportion

**Candidate proof, 2026-12-29 UTC.** [Record](../../../catalog/1999/1999-9.json), [statement p. 129](../../../book/arnolds-problems.pdf#page=144). Fix \(d=n-1\ge2\). Use the row lattice notation, uniform primitive box model and bounded Lipschitz estimate of [the frame argument](02-effective-law.md). This addendum combines that estimate with [the shear calculation](03-shear.md), transposed for row lattices. The quantitative slicing step needs independent checking. Its purpose is a rate for actual threshold probabilities, beyond convergence of moments. No sharp exponent or shrinking-domain result is claimed.

For \(L\) unimodular with invariant probability \(\mu\), write \(r=1-m/h\), with \(m=A_L,h=D_L\) the mean and supremum of minimum nonnegative coordinate sum. Then
\[
 \sup_{t\in\mathbb R}\mu\{|r-t|\le u\}\ll_d u^\alpha,
 \qquad \alpha=\frac1{2d^2(d+1)},\qquad 0<u<1.
\]
In particular for the sampled proportion \(R\) in \([M,2M)^n\),
\[
 \sup_{t\in\mathbb R}|\Pr(R\le t)-\mu\{r\le t\}|
 \ll_d\big(M^{-1/d}\log(2M)\big)^{1/(2d^2(d+1)+1)}.
\]
One comparison is H. Li, [Effective limit distribution of the Frobenius numbers](https://li-han.weebly.com/uploads/5/1/3/3/51338781/frobenius.pdf), Theorem 1.4, which concerns the covering-radius marginal. Here a new small-interval estimate is needed for the ratio.

## Cusp cutoff and a finite arrangement

For \(0<\delta<1\), the lattices with shortest length \(<\delta\) have probability \(O_d(\delta^d)\). Indeed apply the short-vector count of the frame argument, §4 with \(g=1\), then use weak convergence for open sets in the lattice space. For clarity, the latter convergence follows by using a bounded Lipschitz function of shortest length in the frame argument, replacing the special test \(f(r)\) by the same test of \(\lambda(\mathbb Z^d G)\) in (9)–(11). The length changes by relative \(O(\|V-I\|)\) under \(L\mapsto LV\), and shortest length is bounded above on unimodular lattices (two points of a cube of volume \(>1\) agree modulo the lattice). Thus the same argument applies. In (9) no right multiplication by the \(v\)-dependent matrix is needed, and for \(s\in[1,2]\) shortest lengths of \(\mathbb Z^dG\) and \(\mathbb Z^d C\) differ by at most \(2^{1/d}\).

For the complementary event one can upper bound probability by a constant times the ordinary \(d^2\)-dimensional volume of real bases \(A\) of positive determinant between 1 and 2, with
\[
 \|A\|<B=C_d\delta^{1-d},\qquad
 \|A^{-1}\|<C_d/\delta .
\]
Indeed (4) of the frame argument and the adjugate formula give such a representative at every scale in this determinant interval when \(C_d\) is sufficiently large. Integrate \(dA=s^{d-1}ds\,dH\) as in (3) and count representatives by summation on each orbit. Both \(r\) and the event \(|r-t|\le u\) are invariant under positive scaling.

On this region \(h\le C'_d B\) by translating a bounded fundamental parallelepiped into the positive orthant. Explicitly, any target is within \(O_d(B)\) of a lattice point by rounding its basis coefficients. Approximate a point sufficiently far in the positive diagonal direction on that scale. The directed cell is
\[
 D=\{x\ge0:x\not\ge kA\text{ for all }k\in\mathbb Z^d\text{ with }\ell(kA)>0\},
 \qquad \ell(x)=\sum_i x_i .
\]
This is the set of minimizing representatives since precisely these subtractions would lower the cost. It is a lower ideal. On the cube \([0,2C'_d B]^d\) it suffices to use \(\|k\|_\infty\le K=C''_d\delta^{-d}\), because a vector of positive sum bounded above in each coordinate has all its negative coordinates bounded in magnitude by the sum of its positive ones. Multiply by \(A^{-1}\) to bound \(k\). These finitely many inequalities also suffice everywhere. The truncated ideal cannot reach the upper face of that cube since it agrees with \(D\) there. This proof permits an open neighborhood of the basis region by enlarging constants.

Use the hyperplanes given by all nonzero integral linear forms in the \(d^2\) entries of \(A\) with coefficients of magnitude at most \(2\lceil K\rceil\). There are \(O_d(K^{d^2})\). They control the signs of sums, order of all candidate coordinate walls including zero, and comparisons of sums at arbitrary box corners. Off the hyperplanes the pattern of \(D\) as a union of half-open boxes is determined by these signs. There are no unbounded occupied boxes. Distinct minimizing representatives of the same coset would differ by a zero-sum vector with label of norm \(\ll_d B/\delta\), excluded on increasing \(C''_d\). Hence \(D\) is fundamental. Each occupied box has positive widths. The supremum \(h\) equals a fixed linear form on each chamber, from the largest corner sum. Its coefficients are integers bounded by \(\lceil K\rceil\). On that same chamber
\[
 P=2\det(A)m=2\int_D\ell(x)\,dx,\qquad Q=2\det(A)h
\]
are homogeneous polynomials of degree \(d+1\) with integer coefficients, with those of \(Q\) bounded by \(O_d(K)\). This follows by integration of the coordinate functions over the boxes. The same polynomials work for all parts of the chamber inside the basis region, even when these parts are disconnected.

## Nonproportionality and slicing

On any occupied full-dimensional chamber, \(P,Q\) are not proportional. To recall the key point of the shear argument, suppose \(m=c h\) on an open set. Rescale each coordinate separately by factors near one. Since the box pattern and maximizing corner \(p\) stay fixed in labels, coefficient comparison gives \(m_j=c p_j\) there for each centroid coordinate. At a generic basis in that open set shear physical coordinate \(i\) by coordinate \(j\ne i\). The maximizing \(p_j\) stays fixed while \(m_j\) has strictly positive derivative, as proved in [03-shear, A shear identity](03-shear.md). The transposition only changes the side of the matrix on which the shear acts. This argument uses local chamber stability along the shear and a generic starting basis. It requires no lower bound for the derivative.

For each real \(t\), at least one coefficient of \(P-(1-t)Q\) has size \(\gg_d K^{-1}\). In fact the two integer coefficient vectors have a nonzero two-by-two minor, of magnitude at least 1, and subtracting any real multiple of the second leaves that minor unchanged. By finite-dimensional interpolation there is a direction \(e\) from a fixed finite list of unit vectors, depending only on \(d\), on which the value of the homogeneous polynomial is \(\gg_d K^{-1}\) in absolute value. One can normalize all nonzero vectors of the grid \(\{0,\ldots,d+1\}^{d^2}\), since evaluation on the grid determines a polynomial of degree at most \(d+1\) by successive univariate interpolation. The norm comparison then follows by compactness of the coefficient unit sphere.

Assign each chamber one such direction. For a fixed direction, almost every parallel line meets \(O_d(K^{d^2})\) chamber intervals. Each assigned interval has leading coefficient \(\gg_d K^{-1}\) in absolute value in the line parameter, by homogeneity. The desired points satisfy \(|P-(1-t)Q|\le u|Q|\ll_d uB\). Factoring the univariate polynomial over \(\mathbb C\) bounds the total sublevel length for that polynomial by \(O_d((uBK)^{1/(d+1)})\), since one root must be this close. Integrate over a transverse ball of radius \(B\) and sum over the finite list of directions. With the discarded cusp, the result is
\[
 \mu\{|r-t|\le u\}\ll_d\delta^d+
 B^{d^2-1}K^{d^2}(uBK)^{1/(d+1)}.
\]
The exponent of \(\delta^{-1}\) in the second term is
\((d-1)(d^2-1)+d^3+(2d-1)/(d+1)\le 2d^3-d\).
Taking \(\delta=u^{1/(2d^3(d+1))}\) proves the first bound.

Finally bracket \(\mathbf1_{(-\infty,t]}\) by continuous ramps of width \(u\) with Lipschitz constant \(1/u\). The error is \(O_d(u^\alpha+M^{-1/d}\log(2M)/u)\) by (1) of the frame argument. Balance the two terms to obtain the claimed uniform bound.
