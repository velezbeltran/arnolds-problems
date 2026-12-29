# A family with three extra affine components

[2001-1(b)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate lower bound, 2026-12-29 UTC.** Take \(n=d-2\ge3\). There exists a real polynomial of degree \(d\) whose Hessian has \(n^2-1\) regular compact ovals and four unbounded components. The total is \(n^2+3\). This generalizes the [quintic construction](07-twelve.md). This does not determine the maximum.

The underlying triangular method comes from [Bertrand–Brugallé, §§2–3](https://arxiv.org/pdf/0904.4652). We use the projective charts and notation of [07-forest](07-forest.md). In particular \(m_a=c_a t^{h(a)} x^u y^v z^{n-u-v}\) for a mixed point \(a=(u,v)\), representing the monomial of translated exponent \((u,v)\), i.e. actual exponents \((u+1,v+1)\). Initially take \(|c_a|=1\). The pure terms below are separate. The Hessian matrices refer to twice the homogenized determinant in these monomial coordinates.

## Subdivision

Write \(O=(0,0), P_j=(j,1), P=P_{n-1}\). Use heights
\[
 h(x,y)=
 \begin{cases}
 (x-1)^2+(x-1)(y-1)+(y-1)^2,&x,y\ge1,\\
 (x+y)^2+2n(x+y),&xy=0.
 \end{cases}
\]
The following triangles form a chain from the lower right corner to its reflection across \(x=y\).

1. The fan from \(P\) to all bottom segments, starting with the rightmost.
2. The triangles \(O P_j P_{j-1}\) in decreasing order \(n-1\ge j\ge2\).
3. The reflections of the preceding triangles in reverse order.

The rest is the inner triangle \(x,y\ge1, x+y\le n\), triangulated by the horizontal, vertical and slope minus one unit lattice edges. Its triangles are denoted U and D as in [07-affine-example](07-affine-example.md).

All triangles are primitive and have strictly supporting planes. Here are details. The plane on the bottom segment starting at \((j,0)\) has slopes
\[
 s=2n+2j+1,\qquad r=(n-2)^2-s(n-1)+j(j+1),
 \qquad m=-j(j+1)
\]
with intercept \(m\). On the bottom the height gap is \((x-j)(x-j-1)\). On \(y=1\) the plane touches \(P\) and is strictly lower than the other heights since \(s>2n\). The slope \(r<0\), whereas heights at fixed \(x\ge1\) increase above that row. The left boundary above the origin is also strict. On \(O P_j P_{j-1}\) the slopes are \(2j-3,-j^2+j+1\), with intercept zero. The same comparisons hold using the strictly convex row \(y=1\), and the bottom slope is smaller than \(2n\). Inner triangles satisfy strict support by the lattice gap computation of [07-affine-example](07-affine-example.md) after shifting the origin to \((1,1)\). On an axis the quadratic extension of the inner heights is \(x^2-3x+3\), smaller than the boundary height for \(x\ge1\). At \(O\), each inner plane is strictly negative because its slopes are positive and its value at \((1,1)\) is at most zero.

## Pure powers

Write \(A_i=(i-1,0)\) for \(1\le i\le n+1\), so \(A_1=O\). For
\[
 i>(n+1)/2
\]
allow a pure term of translated exponent \(W_i=2A_i-P=(2i-n-1,-1)\) and height \(2h(A_i)-h(P)\). Its ordinary exponent lies between 2 and \(d\). Include the reflected terms as well.

These heights touch only the planes of the bottom fan containing \(A_i\), and the reflected analogues. Indeed every bottom fan plane takes value \(h(P)\) at \(P\), so this follows from the strict gaps on the bottom. A reflected fan plane is negative at \(W_i\), and the other planes there are at most \(2n(2i-n-1)+n^2\). For the triangles at \(O\) this follows directly from the slopes, and for the inner triangles it follows from nonpositive intercept and both slopes in \((0,2n]\). The chosen height exceeds this bound by \(2(i-1)^2+2n-4>0\).

The midpoint rewrite of [07-forest](07-forest.md) now shows that the only change in the limiting quadratic on a fan triangle is to the diagonal at the chosen \(A_i\)'s. Indeed the only possible partner for a pure term on these planes is \(P\), since both bottom vertices have actual \(y\)-exponent one. Products between the two axes of pure powers do not touch any common plane. Each desired change is possible independently because the coefficient multiplying the pure coefficient in that diagonal is nonzero. The symmetric statement holds on the other fan.

We can also adjust an off-diagonal entry on a bottom edge \(A_i A_{i+1}\) with \(i>n/2\) and \(i\le n\). Add the pure term of translated exponent
\[
 W'_i=A_i+A_{i+1}-P=(2i-n,-1)
\]
with height \(h(A_i)+h(A_{i+1})-h(P)\). Its ordinary exponent lies between 2 and \(n+1\) and has parity opposite to those of the diagonal adjustments. Only the one fan triangle on that edge touches its height. Indeed its height gap is the average of the preceding gap formulas for \(W_i,W_{i+1}\). These remain valid as numerical inequalities even for \(i=(n+1)/2\) when the first point's horizontal coordinate is zero and we use no corresponding diagonal term. Pairing with \(P\) adjusts just the chosen off-diagonal entry and its transpose by any prescribed amount.

## Choosing the diagonal entries

Put \(K=2n(n+1),\ u_i=2n-i+1\). On \(A_i,A_{i+1},P\), divide the limiting matrix by \(-2\) and scale rows and columns by \(1/i,1/(i+1),1\), respectively. The resulting matrix is
\[
 \begin{pmatrix}
 a_i&1&u_i\\1&a_{i+1}&u_{i+1}\\u_i&u_{i+1}&K
 \end{pmatrix}.
\]
Indeed the row for \(A_i\) in the Hessian formula is \((i(i-1),0,i)\), that for \(P\) is \((n(n-1),2,2n)\), and the unmodified values of all \(a_i\) are 1. Set
\[
 D_i=u_i^2/K-a_i .
\]
Here the adjacent off-diagonal entries are written before the optional adjustment. We need \(D_i>0\) for every \(i\le n\), so the corresponding shared edge has negative minor. Keep all nonadjustable values \(a_i=1\). They satisfy this inequality since \(u_i\ge (3n+1)/2>\sqrt K\). Set \(a_{n+1}=-1\) and choose all remaining \(D_i\) positive and sufficiently small, so \(a_i>0\) for \(i\le n\). If \(u_i u_{i+1}=K\), replace the two off-diagonal entries equal to 1 by zero. This is permitted since for \(i\le n/2\) we would have \(u_i u_{i+1}\ge (3n/2+1)3n/2>K\). Put \(b_i=0\) for this exceptional pair and \(b_i=1\) otherwise. By the Schur complement the determinant of the adjusted matrix is
\[
 K\left[D_iD_{i+1}-(b_i-u_i u_{i+1}/K)^2\right].
\]
It is negative for every pair. Indeed the squared term is nonzero by construction, and for pairs with both values nonadjustable we have \(u_i u_{i+1}>K\) and the determinant is \(-(u_i-u_{i+1})^2\) by direct expansion. Reverting the scaling, each original conic has signature \((1,2)\) and is smooth. Both corner vertices have positive diagonal in the original matrices while every other vertex has negative diagonal.

The matrices at \(O P_j P_{j-1}\) are unchanged. Their three exponent rows are independent, since the row at \(O\) is \((0,0,1)\), and the other two have second entry 2 and different first entries. Thus the conics have signature \((1,2)\). The shared edges \(O P_j\), including \(j=1\), have minors \(-8(j+1)j<0\). The edges \(P_jP_{j-1}\) are negative definite by the horizontal minor formula in [07-general-degree](07-general-degree.md). Hence only consecutive chain triangles have a shared edge meeting the conics, always in two simple points. Both infinity edges at the ends of the chain have two simple points because of the opposite diagonal signs. All other infinity edges are strict by the slope minus one formula. We mark the four points at infinity.

## Transporting all marks onto one circle

Each chain conic meets its preceding and following edges in two points each, using the marked edge in place of a missing neighbor. The two pairs cannot alternate on the conic. In fact the two edge lines intersect at a vertex of negative diagonal, outside the positive disk. In a projective chart making the conic a Euclidean circle, the two chords therefore have disjoint interiors, precluding alternation.

For two consecutive conics let \(a,b\) denote the shared edge and \(p,q\) their respective third vertices. The two roots of the edge form in \(R=m_b/m_a\) have the same sign, since both diagonal entries are negative. The rule in [07-twelve](07-twelve.md) therefore gives the same pairing of arcs at both roots. Specifically choose a positive vector on the shared edge and use its polar linear functional for each matrix to label the arcs by the sign of the third coordinate divided by that functional. The product of labels on paired arcs is the sign of
\[
 c_p c_q R^k/(c_a^{2-k}c_b^k),\qquad
 p+q=(2-k)a+kb.
\]
The limiting matrices have already been fixed, so the labels of the two arcs carrying the previous and next cuts are fixed. Moving along the chain, the vertex \(q\) introduced by the next triangle has never appeared earlier. Thus choose its coefficient sign to realize exactly the desired pairing at each step. Choose the pure coefficients to give the prescribed diagonals after fixing all signs.

The induction of [07-twelve](07-twelve.md) now applies. Each gluing replaces two circles by two circles and puts the prior marks and the next cuts on the same circle. The resulting chain has as many circles as triangles, with all four marks on one circle.

## Completing the inner triangle

On the remaining U and D triangles all edge restrictions are negative definite. Each U contributes one circle by the determinant computation of [07-affine-example](07-affine-example.md). The D limits are isolated negative maxima at torus points. A small generic quadratic perturbation of the polynomial for each sufficiently small fixed \(t\) ensures that they each produce a smooth oval. Here are the details avoiding any assumption on the signs of the perturbative height terms.

In the rescaled torus chart at such a point, write the determinant up to a smooth positive factor as \(Q(W)\), where \(Q(X,Y,Z)=XY-Z^2\) and \(W\) is the vector of scaled second derivatives from [07-affine-example](07-affine-example.md). Its limit is the sum of the three scaled exponent rows times signed monomial coordinates. The signs merely rescale the two ratio coordinates. The limiting image lies in a negative plane, and the derivative at its zero has rank two. Indeed divide by one nonzero vertex monomial and the remaining coefficients are independent ratio coordinates multiplying two independent rows. Project onto this negative plane along a fixed positive vector. For small \(t\), the projection of \(W\) still has a zero nearby by the implicit function theorem. This remains true under a sufficiently small perturbation at fixed \(t\). Choose a single arbitrarily small perturbation of the constant Hessian matrix avoiding any simultaneous affine zero of all three entries, possible by Sard's theorem applied to the original three-entry map from the plane. Then \(W\) is nonzero at the projected zeros, so \(Q(W)>0\) there. Strict concavity on each sufficiently small disk and negative boundary persist, producing precisely one smooth oval by radial projection.

The monomial compactness, chart convergence and edge gluing computations of [07-forest](07-forest.md) require only primitive triangles, the supporting-plane inequalities and the stated local conic properties. They apply to this larger support verbatim. In particular away from the small D disks all chain and U circles persist, with their transverse marks, under the further sufficiently small perturbation at fixed \(t\). The complement of their neighborhoods and the D disks has no zeros by compactness. Thus the total number of circles equals the number of primitive triangles, \(n^2\). Removing the four points from a single circle gives the asserted affine count.

**Checks.** The mixed and diagonal pure plane inequalities were tested on all integer \(3\le n\le34\) and derived above. The sign transport and remaining algebra are candidate arguments for independent review. The existence argument need not give a single fixed coefficient choice valid for all sufficiently small parameters after the quadratic perturbation.
