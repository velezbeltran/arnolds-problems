# [2001-1](../../../catalog/2001/2001-1.json) · Counting signs in bands of degrees · 29 December 2026 UTC

**Candidate quantitative refinement.** For real polynomials of degree $d$ on the affine plane the maximum number of smooth compact Hessian ovals is at least
$$
  2d^2-8d^{3/2}-O(d^{5/4}).
$$
This is a construction, without a claim that the error term is sharp. The remaining issue is whether one can improve its order, even within this class of triangulations. I use the [sign separation](06-asymptotic.md) and [long basis](07-asymptotic.md) developed by the team. The three refinements are an exact test for an equal pair of leading monomials, counting each edge on its own, and varying the lattice basis with total degree.

## The two-term test

For mixed exponents $p=(i,j)$ and $q=(k,l)$, all coordinates positive integers, put
$$
 V_p=\begin{pmatrix}i(i-1)&ij\\ij&j(j-1)\end{pmatrix}.
$$
For $f=\sum c_p x^i y^j$ and $xy\ne0$, the sign of the Hessian determinant is the sign of $\det\sum_p c_p x^iy^jV_p$, by congruence with the matrix $\operatorname{diag}(x,y)$. Each $\det V_p=-ij(i+j-1)<0$.

Assume the two totals are at most $D$, with $q-p=(w,\delta-w)$ for $\delta=1,2$. Write $A=i+k$, $B=j+l$, $T=A+B$, $z=A/T$ and $L=Tw-\delta A$. Then
$$
 4\det(V_p+V_q)=(1-2/T)L^2-2AB(T-2+\delta^2/T).
$$
Indeed $4(il-jk)^2=L^2$, while expanding the determinant subtracts $4[A(j^2+l^2)+B(i^2+k^2)-AB]$. Use $A(w-\delta)^2+Bw^2=(L^2+AB\delta^2)/T$. Thus a positive determinant is equivalent to
$$
 (w-\delta z)^2>2\left(T+\frac{\delta^2}{T-2}\right)z(1-z).
$$
Since $T\ge4+\delta$ and $T\le 2D-\delta$, the right side is strictly below $D$. It suffices that $w-\delta\ge\sqrt D$. In particular this holds for all three steps
$$
 s=(m,1-m),\quad q_*=(m+1,-m),\quad s+q_*=(2m+1,1-2m),\qquad m=1+\lceil\sqrt D\rceil .
$$
For such a pair the mixed coefficient $\det(V_p+V_q)-\det V_p-\det V_q$ is positive. For a triple with the property on each pair the determinant of the sum is also strictly positive, by summing the three pair values and subtracting the sum of the single values.

## A single global polynomial

Use all $p=(i,j)$ with $i,j\ge1$ and $r=i+j\le d$. Split the actual totals $2,\ldots,d$ into nonempty bands
$$
 b^4\le r<(b+1)^4,\qquad b=1,2,\ldots,\qquad D_b=\min(d,(b+1)^4-1).
$$
Within each band take the preceding basis with $D=D_b$. In coordinates $p=us+v q_*$ use height $h_b(p)=u^2-uv+v^2$. The unit squares of the $(u,v)$-lattice split along $(1,1)$ into strict lower triangles. For the triangle at $(0,0),(1,0),(1,1)$ the gap is $(v-u/2)^2+3u^2/4-u$, positive on the remaining lattice points, and the second triangle follows by exchange. Translations change only the affine part.

To preserve every such triangle contained in one band, take a convex piecewise linear $g(r)$ with positive slope jumps precisely at the intervening half-integers $b^4-1/2$. For instance sum the positive parts of $2r-2b^4+1$ over the breaks. Set $h(p)=h_b(p)+K g(r)$. The affine extension of $g$ from any band is strictly lower at each integer of the other bands. Finitely many strict inequalities thus hold simultaneously for all the indicated triangles once the positive integer $K$ is large enough. Use
$$
 f_\lambda=\sum_{p=(i,j)}\lambda^{-h(p)}x^i y^j
$$
for sufficiently large $\lambda>1$, chosen after $d$ and $K$.

## Local sign regions

In logarithmic coordinates $Z=(\log_\lambda|x|,\log_\lambda|y|)$ the winners maximize $p\cdot Z-h(p)$. A full six-triangle star gives a bounded polygon of dominance with six neighbors, since the inequalities from those neighbors bound the translated hexagon $|U|,|V|,|U+V|\le1$ in the two basis coordinates. The six incident supporting planes certify its vertices. Any edge of two retained triangles also has a dual closed segment, even if neither endpoint of the primal edge has a full star. Indeed on the line equating its two scores, the inequalities from the two opposite vertices give exactly that segment, and the remaining strict inequalities hold by interpolation from its endpoints.

In the positive quadrant each star polygon has a negative value at its center, by single-term dominance. The boundary is positive for large $\lambda$. To check uniformity take any sequence of boundary points and pass to a limiting point in the polygon. After normalizing all monomials by their largest magnitude, only winners at that limit can contribute, and there are at least two tied at magnitude one along a subsequence. Two equal leading terms have positive determinant. If there is a third with weight in $[0,1]$, concavity in its weight reduces the bound to the pair and triple tests above.

For each edge choose the unique nontrivial sign quadrant where its two endpoint monomials have the same sign. The other vertex in either incident triangle has opposite sign by unimodularity. A small fixed closed tube around the dual segment has positive determinant at the midpoint for sufficiently large $\lambda$, and negative determinant on its entire boundary. Indeed it can be chosen so that the only other ties near the segment are the outgoing pairs from the two endpoint triangles. On the boundary, the limiting winners are either a single label or an opposite-sign pair. Both give strict negativity for any relative magnitude, including zero, by the negative diagonals and positive mixed coefficient. Compactness gives uniformity. Within each quadrant these selected segments are disjoint, since only one pair can have equal sign in a primitive triangle for a nontrivial quadrant. There are finitely many segments for fixed $d$, so the tubes can also be made disjoint. No truncation or gluing assertion about the remaining polygons is needed.

The signs survive arbitrarily small perturbations. As in [06-asymptotic](06-asymptotic.md), at a fixed point the zero Hessian matrix imposes three conditions. At a rank-one singular determinant, fixing the kernel direction imposes two independent second-jet and two independent third-jet conditions. Varying the point and direction cannot fill an open set of coefficients, by the smooth parameterizations of dimension strictly less than the coefficient space. We may therefore keep degree $d$ and make the affine determinant regular. Each sign test traps at least one entire smooth oval in the interior of its compact region. The sign quadrants are disjoint.

## Count

Use only layers $r$ for which $r-2,\ldots,r+2$ belong to the same band of allowed totals. For fixed $r$ let $a=(i-1,j-1)$, so its nonnegative coordinates sum to $r-2$. The table gives the two lower bounds on those coordinates. Each edge is counted from its lower total endpoint, avoiding duplication.

| Object | Other required offsets from $p$ | Minimum $i-1$ | Minimum $j-1$ |
| --- | --- | ---: | ---: |
| Star | $\pm s,\pm q_*,\pm(s+q_*)$ | $2m+1$ | $2m-1$ |
| Edge $s$ | $s,s+q_*,-q_*$ | $m+1$ | $2m-1$ |
| Edge $q_*$ | $q_*,s+q_*,-s$ | $m$ | $2m-1$ |
| Edge $s+q_*$ | $s+q_*,s,q_*$ | $0$ | $2m-1$ |

For minima $u,v$ the number available is $\max(0,r-1-u-v)$. Summing the four rows gives at least $4r-12m-2$. At most four layers per band are omitted, so losing their $4r$ terms costs $O(d^{5/4})$. For $r$ in band $b$, $m\le1+(b+1)^2\le\sqrt r+2b+2$. Hence the loss from $12m$ summed over all layers is at most $8d^{3/2}+O(d^{5/4})$. This proves the displayed estimate.

The sign argument is independent of numerical root finding. The [arithmetic check](../experiments/00-bands.py) tests the identity, indexing, and finite counts on small samples. It does not justify the asymptotic passage.
