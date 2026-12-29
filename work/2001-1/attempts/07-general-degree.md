# Repair of the triangular construction in arbitrary degree

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate proof of a partial result, 2026-12-29 UTC.** For fixed \(d\ge 3\), this proves a family realizing the previously reported lower bound and describes its arrangement. The first unresolved step for the record is to exceed this count or to prove a matching upper bound without the special support and height assumptions.

This is a continuation of the [quantitative quintic calculation](07-patchwork.md), with the same notation for matrices and coordinate ratios. The provenance of the bound and triangle types is [Bertrand–Brugallé, Theorem 1.1, Proposition 2.1 and §3](https://arxiv.org/pdf/0904.4652). The proof here allows the boundary indices omitted in that version and verifies axis tangencies directly. It gives exact counts in this construction, with no genericity assumption on the signs, and does not assert a new numerical lower bound.

## Claim

Set \(n=d-2\), \(S=\{(u,v)\in\mathbb Z_{\ge0}^2:u+v\le n\}\), \(h(u,v)=3u^2+3uv+v^2\). Fix arbitrary nonzero real coefficients \(c_a\). Then
\[
 f_t=xy\sum_{a=(u,v)\in S} c_a t^{h(a)}x^uy^v
\]
has exactly \(n^2\) connected components of \(H=0\) for every sufficiently small positive \(t\). They are smooth ovals bounding disjoint disks. Each coordinate axis is tangent to exactly \(n\) of them, and only one oval touches both axes. The conclusions hold with an arbitrary height function inducing the same strict lower faces.

## Lower faces

Take the A, B, C triples of [the quintic calculation](07-patchwork.md) with all vertices in the new \(S\). There are \(n\) triangles A and \(n(n-1)/2\) each of B and C. Each has determinant of absolute value one, so together they account for the full area if they are lower faces. Translating a quadratic changes only affine terms. In local lattice coordinates \((a,b)\) measured from \((u,0)\) for A or \((u,v)\) for B,C, the height gaps above the interpolating planes are respectively
\[
 h(a,b)-3a-b,\qquad h(a,b)-5a-3b+2,\qquad h(a,b)-7a-4b+4.
\]
The first is \(3a(a-1)\) for \(b=0\). For \(b\ge1\) it equals \(3(a+(b-1)/2)^2+(b-1)(b+3)/4\). The second and third equal
\[
 (b+(3a-3)/2)^2+(3a^2-2a-1)/4,\qquad
 (b+(3a-4)/2)^2+(3a^2-4a)/4.
\]
For these last two, only \(a=0,1\) require checking. All gaps are nonnegative on the relevant lattice, with zeros exactly at the indicated vertices.

## Local conics

Use actual exponents \((i,j)=(u+1,v+1)\), so A has \(j=1\). For a triple of actual exponents \((k,l)\) let \(M\) have corresponding rows \((k(k-1),l(l-1),kl)\). The matrix \(B_T\) for twice the normalized Hessian is \(MJM^T\), where \(J_{12}=J_{21}=1, J_{33}=-2\), all other entries zero. Thus \(\det B_T=2(\det M)^2\). Direct expansion for the three ordered triples gives, respectively,
\[
 2ij(i+j),\quad 2i(i+j)(i+j+1),\quad 2i(i+1)(i+j+1)
\]
for \(\det M\). Its square is always positive. All diagonal entries of \(B_T\) are negative. The two by two principal minors are as follows, using the lower exponents common to the two vertices as \((i,j)\) in each row.

|Endpoints|Minor|
|---|---|
|\((i,j),(i+1,j)\)|\(4ij^2(j-1)(i+j)\)|
|\((i,j),(i,j+1)\)|\(4ji^2(i-1)(i+j)\)|
|\((i+1,j),(i,j+1)\)|\(4ij(i+j)^2(i+j+1)\)|
|\((i+1,j),(i,j+2)\)|\(4i[j^2(j+1)(j+2)+i(5j^3+9j^2+2j-1)+i^2(8j^2+6j-2)+i^3(4j-1)]\)|

These polynomial identities follow by expanding the entries of \(MJM^T\). For example for rows \((x,y,z),(X,Y,Z)\) the minor is \(4(xZ-zX)(zY-yZ)-(xY-yX)^2\). Only edges on the bottom and left of the translated support give zero minors. The pair of vertices other than the base in each triple is always strict. Hence the affine quadratic \(E=(1,U,V)B_T(1,U,V)^T\) has negative definite quadratic part, and its positive determinant makes its maximum positive by completing the square. The closed disk \(E\ge0\) touches the corresponding coordinate axis precisely for a zero minor on the opposite edge. The contact is quadratic because on the edge one has a negative multiple of a square, and the conic is regular.

For a lower face interpolated by \(su+rv+m\), write \(X=t^s x,Y=t^r y\). After multiplying coordinates by the fixed coefficient ratios, the charts \((U,V)\) are \((X,Y),(X/Y,Y),(Y^2/X,Y)\) respectively. Base monomials in these scaled variables have exponents \((u,0),(u,v+1),(u+1,v)\). In the last case \(U,V\) are both nonzero on the disk. In B, \(V\ne0\), and \(U=0\) can occur only at \(u=0\). In A, \(U=0\) can occur only at \(u=0\). Thus the charts are diffeomorphisms on slightly larger compact disks \(E\ge-\epsilon\) and the corresponding base monomials never vanish there. Every omitted term divided by the base monomial is a smooth function of these coordinates times a strictly positive power of \(t\), with bounded first derivatives on that disk. The normalized Hessian therefore converges in \(C^1\) to \(E\). As in the radial argument of [the quintic calculation](07-patchwork.md), each such disk contains a unique regular oval for small positive \(t\).

## Global count and arrangement

For sufficiently small \(\epsilon\), each disk has the following property. At every point of the disk the nonzero coordinates among \((1,U,V)\) correspond either to the full triple or to a boundary edge belonging to no other triangle. Indeed all zero-coordinate lines except those at tangency are avoided, and the origin in the \((U,V)\)-plane is avoided because \(E(0,0)<0\). Normalizing all monomial values by the largest absolute value, any limit on one chart disk thus has nonzero coordinates uniquely determining that chart. By compactness and the vanishing of omitted ratios, the nine disks in degree five, or \(n^2\) disks in general, must be pairwise disjoint for all sufficiently small \(t\).

Suppose zeros escaped along \(t\to0^+\). Pass to a subsequence where all normalized monomial values \(p_a\) converge. The set \(I\) of nonzero limiting entries is contained in one lower triangle. To see this, take the arithmetic mean of the exponents in \(I\) and a lower triangle containing it. If any member lies outside that triangle, the average height of \(I\) is strictly greater than the interpolated height of its mean. Express the same mean in barycentric coordinates on that triangle. The two weighted products of absolute monomial values have identical spatial powers and normalization. The first equals the second times a fixed positive coefficient and a strictly positive power of \(t\). This identity holds also on the axes by continuity, omitting factors with zero weights. The product on \(I\) then tends to zero, a contradiction.

The limiting quadratic satisfies \(p^TBp=0\). It cannot be supported on a singleton or on a strict edge, since their restrictions are negative definite. For the remaining alternatives the base vertex belongs to \(I\). The two ratios relative to it are therefore defined and converge to a point on \(E=0\). The chart conditions above put the sequence in the corresponding larger disk for all sufficiently small \(t\), the required contradiction.

Finally \(H(0,y)=-f_{xy}(0,y)^2\), and similarly on the other axis. On each boundary-edge chart the normalized restriction of \(f_{xy}\) is a linear function of the remaining ratio with a simple real root, plus a perturbation tending to zero in \(C^1\). Thus a tangency persists on each such chart. There are \(n\) edges per side, and the restricted polynomial has degree \(n\), so these are all the intersections. Only A at \(u=0\) carries two such edges.

**Checks.** Determinant identities were derived by polynomial expansion with finite-difference interpolation used to identify factors, then reduced to the displayed elementary matrix calculations. The quintic instance additionally has a separate exact rational certificate. This argument is a candidate for independent verification.
