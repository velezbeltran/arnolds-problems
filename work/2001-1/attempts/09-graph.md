# Exact count for positive mixed patchworks · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json) · **Candidate theorem for a restricted class.** This identifies when the [complex cut bound](09-placing-barrier.md) is sharp. The remaining difficulty even within this class is optimizing the combinatorics of the lower triangulation.

Use the notation $n=d-2\ge1$, $S=n\Delta\cap\mathbb Z^2$, $m_p$, $V_p$ and $B$ of that note, with fixed strictly positive coefficients and a strict full primitive lower triangulation. Write $B_{pq}=B(V_p,V_q)$ and $D_{pq}=B_{pp}B_{qq}-B_{pq}^2$. Suppose that on **internal** edges

* $D_{pq}\ne0$,
* $D_{pq}<0$ implies $B_{pq}>0$.

Call the latter edges crossings. Let $D$ be the graph with all $n^2$ triangles as vertices, joined only across crossings. Let $r$ be the rank of the graph of all other internal edges on the primal lattice, identifying the entire boundary to one root. Rank means the size of a maximal forest. For every sufficiently small $t>0$, after an arbitrarily small generic quadratic perturbation of the potential at fixed $t$, the number of regular compact Hessian components is exactly
$$
 n^2+2b_1(D)=(2n-1)(2n-2)/2+1-2r .
$$
The second expression is an upper bound even with arbitrary fixed nonzero coefficient signs and arbitrary sufficiently small perturbations at fixed $t$, by the local bypass argument with no exceptional interior vertices. Only the lower bound needs to be shown.

## The sign hypothesis

It holds whenever every displacement has coordinate product nonpositive, in particular for the same-sign linear lifts of [the obstruction](09-placing-barrier.md). Indeed write the actual exponents as $(i,j),(k,l)$ with $i\le k$, $j\ge l$. Opposite crossing sign would make $V_p-cV_q$ definite for some $c>0$, by maximizing the quadratic $B_{pp}-2cB_{pq}+c^2B_{qq}$. This is impossible. Write $F_p(z)=(iz-j)^2-iz^2-j$ for evaluation on $(z,-1)$. For $0<c<1$ the second diagonal of the difference is nonnegative. At $z=j/i$, $F_p<0$ and
$$
 F_q-F_p=((k-i)z+j-l)^2-(k-i)z^2+j-l\ge0,
$$
using integrality. Thus $F_p-cF_q<0$. For $c>1$ the first diagonal is nonpositive. At $z=l/k$, $F_q<0$ and
$$
 F_p-F_q=((k-i)z+j-l)^2+(k-i)z^2-(j-l)\ge0 .
$$
Thus $F_p-cF_q>0$. At $c=1$ the two diagonal entries have weakly opposite signs.

## Triangle pieces

Every row pair is independent as in the complex cut argument. Top boundary edges have positive minor by the slope minus one formula, and the other two boundaries have zero minors. Each triangle has at least one edge of nonzero minor. If the rows are dependent, they therefore span a nondegenerate plane. In the indefinite case all pairs would be crossings. Rescale the three rows by positive factors to make the diagonal $-1$. The three off-diagonal entries $a,b,c$ would then exceed one, giving determinant $-1+a^2+b^2+c^2+2abc>0$, impossible. Thus the dependent case is a negative definite plane, giving one isolated point with all coordinates nonzero. Its resolution is addressed below.

For an independent triple normalize the symmetric matrix $V=\sum m_p V_p$ by
$$
 L(V)=V_{11}+V_{22}+V_{12}=1 .
$$
This functional is positive on each row, even at the origin of $S$, and strictly positive on every nonzero positive semidefinite matrix. Thus the determinant conic is an ellipse bounding a convex disk, and the three normalized rows are finite points outside the disk. The barycentric coordinates in their triangle are $m_p L(V_p)$.

Every crossing line meets the ellipse twice in the interior of its side segment, since the ratio of its two monomials has two positive roots. The other lines miss or are tangent. If there is at least one crossing, each crossing side has one open exterior arc on its far side. These arcs are disjoint. Indeed the endpoints for every other crossing lie strictly inside the half-plane of this side, and conversely, which precludes overlap of the two exterior intervals on the circle. Any noncrossing side has the whole circle in its closed inner half-plane since it contains a crossing point strictly on that side of the line. The remaining arcs join the endpoints in triangle boundary order. To see this, intersect the disk with the triangle. This convex set has interior, since each crossing segment contains disk-interior points away from the other sides. Its boundary replaces the exterior arcs by their chords. The chords occur in the order of the triangle sides, oriented as those sides. This also gives the single remaining arc when just one side crosses. A triangle without crossings contributes its whole circle, or the isolated point above.

## Seams and count

Use the triangle and edge charts from [07-forest](07-forest.md) and [the complex cuts](09-placing-barrier.md). On a compact portion off all sides, the normalized equation converges smoothly in the two free ratios. At an axis boundary tangency the same holds across the side. In ratios $R$ along the edge and $U$ towards the opposite vertex, omitted monomials have nonnegative integer powers of $U$, Laurent powers of $R$ and positive height gaps. The exponent of $U$ is distance from the axis in lattice units. Because the edge step is a coordinate unit and the opposite height is one, these ratios are valid real local coordinates even at $U=0$, $R\ne0$. Thus an arc through a tangency persists uncut by the implicit function theorem. The side at infinity is missed altogether.

Across a crossing with shared vertices $a,b$ and opposite vertices $p,q$, take $R=m_b/m_a$, $U=m_p/m_a$, $W=m_q/m_a$. We have $UW=Ct^\eta R^k$ with $C,\eta>0$. At each simple positive root the two signs of $U$ are therefore joined to the same signs of $W$. More explicitly, the edge graph over $t^\eta/\delta\le |U|\le\delta$ for fixed small $\delta$ is real and unique near that root by the simple-root argument of the complex cuts. Its ends limit to transverse sections $U=\pm\delta$ and $W=\pm C\delta R^k$ in the adjacent triangles. The latter are transverse for small $\delta$ by simplicity at $W=0$. The arc continuations agree on overlaps by uniqueness. Unrelated pieces stay disjoint by their distinct limiting monomial supports or disjoint compact subarcs on the same limiting curve. On both sides $m_a$ is positive at the root in the normalization $L=1$. Hence the two exterior arcs join to each other at both ends, yielding one circle per crossing. The other arcs join in the order of the two points on the shared segment, since both triangles use the same ratio $R$ and the same normalization there.

These latter joins give precisely the boundary of a planar regular neighborhood of $D$. Take one disk per triangle and attach a strip through each crossing side, identifying the ends of its chord in their actual order along the common side. The cyclic orders and the endpoint match just proved are exactly this construction, including a disk without strips for each isolated vertex.

At an isolated singular point use [07-long-chain](07-long-chain.md), last section. In the torus chart divide by a nonvanishing base monomial. The limiting matrix map to the negative plane has derivative of rank two, since the remaining two rows are independent. Project along a fixed positive vector onto this plane. The projected zero persists for small $t$ and small perturbations at fixed $t$. Avoid simultaneous affine zeros of the three Hessian entries by one arbitrarily small constant symmetric shift, possible since the image of the plane in three-space has measure zero. The scaled matrix remains nonzero at a projected zero since the chart scaling is invertible on the torus. The determinant there is positive, and strict concavity and negative boundary of the normalized determinant on a small disk persist. This supplies one regular oval at each such isolated vertex while preserving the other circles.

For $E$ crossing edges and $C$ components of $D$, the planar neighborhood has $2C-n^2+E$ boundary circles by Euler characteristic. Adding the $E$ exterior circles gives $n^2+2b_1(D)$. Finally the full triangular dual has one bounded face per interior lattice point, with all boundary points on the exterior face. Its binary cycle space has the bounded face boundaries as a basis. A cycle avoids every deleted edge exactly when its two adjacent face coefficients agree, taking the exterior coefficient zero. These equations have rank $r$ by the spanning forest description. Therefore $b_1(D)=(n-1)(n-2)/2-r$, as claimed.

**Check.** For the [degree twelve example](../proofs/09-cycle.md) the full dual has 36 bounded faces, and the crossing graph has one independent cycle. The formula gives 102 ovals and excludes more for any coefficient signs on this triangulation. The [arc audit](../experiments/09-cycle.py) computes 102 independently by sorting rank-one directions, without using the planar neighborhood formula.
