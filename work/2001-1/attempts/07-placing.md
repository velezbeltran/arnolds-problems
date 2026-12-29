# A smaller error term via a different lifting

[2001-1(a)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate quantitative strengthening, 2026-12-29 UTC.** The number of regular compact Hessian ovals realizable by a polynomial of degree \(d\) is at least
\[
                       2d^2-O(d^{5/4}).
\]
This uses the circle and gluing proof of [07-asymptotic](07-asymptotic.md), with a different strict lower triangulation. It leaves the true order of the deficit from the Harnack bound undetermined. For the original triangular method see [Bertrand–Brugallé, §§2–3](https://arxiv.org/pdf/0904.4652).

## A triangulation with narrow exceptional strips

Use \(n=d-2\), \(S=n\Delta\cap\mathbb Z^2\), and
\[
 K=\lceil d^{1/4}\rceil,\quad \theta=(\sqrt5-1)/2,
 \quad \lambda(u,v)=u+v+v/(K+\theta).
\]
The linear functional \(\lambda\) is injective on lattice points. Choose \(T>1\) large enough that the heights \(h(p)=T^{\lambda(p)}\) increase by a factor exceeding two at each step of the increasing \(\lambda\)-order on \(S\). We may further require no four lifted points with two-dimensional projected span to be coplanar. Indeed the associated determinant has a unique highest nonzero power among distinct real exponents, hence is nonzero for all sufficiently large \(T\). Every point is a strict lower vertex by the tangent line to the strictly convex exponential composed with \(\lambda\). Thus the lower faces give a triangulation using every point of \(S\), and every triangle is primitive by Pick's theorem.

For any edge with lower and higher endpoints \(L,H\) in the \(\lambda\)-order there is **no** integer vector \(v\) with
\[
 0<\lambda(v)<\lambda(H-L),\qquad L+v,H-v\in S.
 \tag{1}
\]
Indeed both new heights are less than \(h(H)/2\). Their sum is strictly smaller than \(h(L)+h(H)\), contradicting a supporting plane through the edge because the two pairs have the same midpoint.

Call an edge good if \(B_{pq}>\sqrt{B_{pp}B_{qq}}\), with the matrix entries of [07-asymptotic](07-asymptotic.md). We prove that whenever at least one endpoint \(p=(u,v)\) satisfies
\[
             u,v,n-u-v\ge 200K ,
 \tag{2}
\]
the edge is good for all sufficiently large \(d\). The constants are chosen for an asymptotic estimate.

### Non-good edges are short

Let \(q=p+(D,E)\) be the other endpoint. We first have \(|\lambda(q-p)|\le1\). Otherwise try the vector \((1,0)\) in (1). It works if the lower endpoint has room to increase its first coordinate and the higher one has positive first coordinate. If the lower endpoint is on the top side, the higher endpoint is \(p\). Use \((-1,1)\) since the lower endpoint cannot be \((0,n)\), the unique maximum. If the higher endpoint has zero first coordinate, the lower one is \(p\) and we again use \((-1,1)\), since the higher endpoint now has positive second coordinate.

Write \(i=u+1,j=v+1,k=i+D,l=j+E\), \(m=\min(i,j)\), \(R=\max(i+j,k+l)\), and \(M=\max(|D|,|E|)\). We have \(|D+E|\le1+M/K\). For \(K,M\ge4\) the displacements are opposite in sign with both magnitudes at least \(M/2\). Thus
\[
 |il-jk|=|iE-jD|=|kE-lD|\ge MR/2 .
\]
Also \(il+jk\le R(2m+M)\), by using the coordinate realizing \(m\) and its counterpart at the other endpoint. The subtracted terms in \(B_{pq}\) sum to at most \(2R^2(2m+M)\), and
\[
 \sqrt{B_{pp}B_{qq}}\le 2R^2\sqrt{m(m+M)}\le R^2(2m+M).
\]
Consequently on a non-good edge \(M^2\le12(2m+M)\), giving \(M\le16\sqrt m\). The latter bound holds also for \(M<4\).

### Short edges are impossible there

Set \(\delta=D+E\), \(z=\delta(K+\theta)+E\). Then
\[
  |\lambda(q-p)|=|z|/(K+\theta)>1/(8(K+M)).
 \tag{3}
\]
Indeed if \(|z|\ge1\) this is immediate. Otherwise the conjugate \(z'\) satisfies \(|z'|\le1+3|\delta|\), while \(zz'\) is a nonzero integer by \(\theta^2+\theta=1\). Use \(|\delta|\le1+M/(K+\theta)\) to obtain (3).

Put \(N=8(K+M)\). Among the fractional parts of \(j/(K+\theta)\), \(0\le j\le N\), two are in the same one of \(N\) equal subintervals. Thus there exist integers \(b\ne0\), \(|b|\le N\), and \(a\), with
\[
              0<\lambda(a,b)=a+b+b/(K+\theta)<1/N
\]
after changing both signs if needed. In particular \(|a+b|\le1+N/K\), and \(\max(|a|,|b|)\le 2N+1\).

If the edge were non-good, all four points \(p\pm(a,b), q\pm(a,b)\) would belong to \(S\) for large \(d\). To see this, the margins in the coordinate inequalities are at least \(m-1-M\), which exceeds \(2N+1\) as soon as \(m>16K+17M+2\). This holds uniformly for large \(K\) by \(m\ge200K\) and \(M\le16\sqrt m\). In the top inequality the margin at \(p\) is at least \(200K\). The combined displacement is bounded by
\[
 |D+E|+|a+b|\le10+9M/K\le10+144\sqrt d/K<200K .
\]
This proves the membership claim. By (3) we have found a vector forbidden by (1), proving that all edges incident with a point of (2) are good.

## From the edges to ovals

The triangulation has \(n^2\) triangles, \((3n^2-3n)/2\) internal edges and \((n-1)(n-2)/2\) interior vertices. Only \(O(nK)\) lattice points are outside (2). The graph induced by those exceptional points is simple and planar, hence has only \(O(nK)\) edges. Thus only \(O(nK)\) triangles contain a non-good edge. Discard them, and also any triangle incident with \((0,0)\), which has zero row trace. The latter are also \(O(nK)\): any incident edge to a point of (2) would violate \(|\lambda(q-p)|\le1\), and all remaining incident edges are in the same exceptional graph.

For \(t>0\) sufficiently small use \(f_t=xy\sum_{(u,v)\in S}t^{h(u,v)}x^uy^v\). Real heights cause no issue since the chart convergence uses only spatial derivatives and positive powers of \(t\). Every retained triangle has positive vertex traces and all three sides good, so its matrix has signature \((1,2)\), and its limiting circle has three interior and three exterior arcs exactly as in [07-asymptotic](07-asymptotic.md). That argument only uses positivity of the vertex traces and the three side inequalities. In particular it permits vertices on a coordinate side other than the origin. The six-neighbor count there is replaced by the full cyclic link of an arbitrary interior vertex.

We lose only \(O(nK)\) internal edges and interior vertices on requiring every incident triangle retained, because each discarded triangle removes at most three of each. Each remaining internal edge yields one exterior-arc oval and each remaining interior vertex yields one star oval. The resulting compact regular components are disjoint, regardless of the behavior on the discarded triangles. Their total is at least
\[
 (3n^2-3n)/2+(n-1)(n-2)/2-O(nK)=2d^2-O(d^{5/4}),
\]
as claimed.

**Checks and limits.** The arithmetic estimates are symbolic. This alternative lifting and its use of the local chart argument are candidate proofs awaiting independent review. The construction has no practical coefficient-size guarantee.
