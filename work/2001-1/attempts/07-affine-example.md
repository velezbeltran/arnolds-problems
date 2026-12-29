# Four points at infinity and seven compact quintic components

[2001-1(b)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate lower bound, 2026-12-29 UTC.** Here “four” counts points removed from a projective curve, yielding four unbounded affine components and eight affine ends. The target is the maximum number of all real affine components, without a compactness requirement on the entire curve. This argument gives eleven at degree five. For quintics a [second construction](07-twelve.md) now gives twelve. Whether thirteen can occur is the next gap, with an upper bound of fourteen in [the companion argument](07-affine-bound.md).

[Ortiz-Rodríguez and Sottile, Figures 3–4](https://arxiv.org/pdf/math/0504040#page=6) report quintics with eight compact components or six compact and four unbounded. [Bertrand and Brugallé, Theorem 1.1](https://arxiv.org/pdf/0904.4652) target the compact count. This construction uses their idea of triangular Hessian patchworks, with a different subdivision, two added pure powers and a separate perturbation analysis at singular limiting conics. No claim of priority is made.

## Statement

Fix \(n=d-2\ge2\) and \(0<t\ll1\), and set
\[
 f=xy\sum_{u,v\ge0,\ u+v\le n} t^{u^2+uv+v^2}x^u y^v
       +t^{n^2+n-1}(x^{n+2}+y^{n+2}).
\]
Then the degree-\(2n\) homogenization of its affine Hessian has precisely \(n^2\) smooth real projective circles. Two each meet the line at infinity transversely at two points, and the remaining \(n^2-2\) are affine ovals. The total affine count is \(n^2+2\). The assertion concerns smoothness of the real locus. There is no assertion that the complex projective curve is nonsingular.

## Triangles

Use translated exponents \(a=(u,v)\), with \(h(u,v)=u^2+uv+v^2\). Write \(e=(1,0),p=(0,1)\). Take all triangles fitting the mixed support
\[
 U_a=(a,a+e,a+p),\qquad D_a=(a+e,a+p,a+e+p).
\]
Relative to the point \(a\), the height gaps above their interpolating planes at offset \((b,c)\) are \(h(b,c)-b-c\) and \(h(b,c)-2b-2c+1\). The first vanishes exactly at the U vertices, the second exactly at the D vertices, and both are otherwise positive on the lattice. For D the gap-one offsets are exactly \((0,0),(2,0),(0,2)\). These checks follow by fixing \(b+c\) and using \(h(b,c)\ge3(b+c)^2/4\). The triangles are primitive and cover the support.

For the pure \(x\)-power take \(P=(n+1,-1)\). Its height is \(h(P)-2\). Put \(l=n-u-v\). Its gaps above U and D are respectively
\[
    l^2-1+v(l+2+v),\qquad l(l-1)+v(l+2+v).
\]
Here \(l\ge1\) for U and \(l\ge2\) for D. Thus equality occurs only at \(U_{(n-1,0)}\) and the D gaps are at least two. Exchange coordinates for the pure \(y\)-power.

## Local and global charts

In homogeneous coordinates \([x:y:z]\) use
\(m_{uv}=t^{h(u,v)}x^uy^vz^{n-u-v}\).
Twice the homogenized Hessian from the mixed terms is the quadratic form on these monomials whose entries are
\[
 B_{ab}=i(i-1)L(L-1)+j(j-1)K(K-1)-2ijKL,
\]
where \((i,j)=a+(1,1)\), \((K,L)=b+(1,1)\). This follows by differentiating. As in the [primitive patchwork argument](07-forest.md), each pure contribution with exponent sum \(P+Q\) has midpoint in a primitive triangle, so it is a constant times a nonnegative power of \(t\) times the product of two vertex monomials. Indeed twice the midpoint is the sum of two vertices of that triangle. The nonnegative power is the sum of the two gaps at \(P,Q\). This applies verbatim for every \(n\).

On the U or D projective coordinate plane the limiting quadratic is therefore the corresponding three by three block of \(B\), except at the two corner U triangles just identified. At \(U_{(n-1,0)}\) the only added leading term comes from pairing the pure power with the mixed point \((n-1,1)\). It adds \(4(n+2)(n+1)\) to the diagonal at \((n,0)\), moving that entry from \(-2(n+1)^2\) to \(2(n+1)(n+3)\). The other corner has the symmetric change.

All interior edges are negative definite. Indeed their endpoint pairs are horizontal, vertical or of slope minus one, and the three corresponding minors in [the degree calculation](07-general-degree.md) are positive away from the two coordinate sides. The two modified vertices belong only to the corner triangles. No coordinate vertex is a zero. For the ordinary U cells the matrix has positive determinant \(2(2ij(i+j))^2\), negative diagonal and a negative definite pair, so its real projective conic is a smooth circle. Its top boundary edge, if any, is strict. The two modified U cells have a positive entry and the opposite edge negative definite, hence signature \((1,2)\) by completing the square. Their top edge restrictions have opposite diagonal signs and therefore precisely two distinct simple projective zeros each.

Here is why these data count actual components. Normalize the \(m\)'s by the largest absolute entry. Any limit as \(t\to0\) lies on one triangle: otherwise the average height of its nonzero support is strictly greater than the interpolated height at its mean exponent, and comparing the weighted products of monomial magnitudes forces that average product to vanish. The identity persists at coordinate lines by continuity. Since all shared edges are negative definite and no vertex is a zero, the limiting zero sets lie in pairwise disjoint compact regions of their triangle planes away from all shared edges and vertices. Locally, dividing by one nonzero vertex monomial, the two other ratios are coordinates because the exponent matrix is unimodular. At a boundary edge a coordinate along the edge stays nonzero and a transverse coordinate can vanish, since the lattice height of the triangle there is one. Its zero line corresponds to the appropriate homogeneous coordinate line, including infinity. Every omitted ratio is a Laurent monomial times a positive power of \(t\) with no negative power in a vanishing coordinate. Consequently the forms converge smoothly in these charts. The local graphs in monomial space are unique above the ratio coordinates and agree on overlaps. These are the chart arguments of [07-forest](07-forest.md) with no edge gluings needed. Compactness and the implicit function theorem therefore preserve each U circle and its transverse intersections with infinity, and no other components can occur away from the D limits.

## Resolving the D cells

Take \(D_a\) with \((i,j)=(u+1,v+1)\). Its three actual exponent pairs are \((i+1,j),(i,j+1),(i+1,j+1)\). Denote the corresponding row vectors
\[
 V(k,l)=(k(k-1),l(l-1),kl)
\]
by \(A,B,C\), respectively. For a vector \((a',b',z')\), put \(Q=a'b'-z'^2\) and
\[
 L=z'-\frac{j+1}{2i}a'-\frac{i+1}{2j}b'.
\]
The independent rows \(A,B\) span \(L=0\), where \(Q\) is negative definite because \((j+1)(i+1)>ij\). Further
\[
 C=\frac{j+1}{i+j}A+\frac{i+1}{i+j}B.
\]
Let \(s=2u+v+2,r=u+2v+2\) be the plane slopes, \(m\) its intercept and \(X=t^s x,Y=t^r y\) in the affine chart. The Hessian is \(Q\) of the sum of the weighted rows, including the pure powers, since \(Q((x/y)f_{xx},(y/x)f_{yy},f_{xy})=H\). Divide this sum by \(t^mX^uY^v\) near the nonzero coordinates in question. The resulting vector is
\[
  W=XA+YB+XYC+
  t\big(V(i,j)+X^2V(i+2,j)+Y^2 V(i,j+2)\big)+O(t^2).
\]
This holds with all spatial derivatives in a compact torus chart. The limiting projective conic is a single point because of negative definiteness on the row span. Its coordinates are
\[
 X_0=-(i+j)/(i+1),\qquad Y_0=-(i+j)/(j+1).
\]
The two coefficients of \(A,B\) in the leading vector have invertible Jacobian there, with both diagonal entries zero and nonzero off-diagonal entries. The order-one correction in \(t\), evaluated by \(L\) there, is
\[
 1-(i+j+1)(X_0^2/i+Y_0^2/j)<0.
\]
Indeed both absolute coordinates are at least one. Choose a complementary vector with \(Q>0\), for example \((1,1,0)\), and project onto the row span along it. By the implicit function theorem there is a nearby point where this projection of \(W\) is zero. The displayed nonzero first-order value of \(L\) implies \(W\ne0\) there for small positive \(t\). Thus \(Q(W)>0\) at that point. At \(t=0\) the scalar function has a strictly negative definite Hessian at the limiting point. Consequently on a fixed small disk \(Q(W)\) stays strictly concave, with negative boundary and positive interior maximum for all sufficiently small \(t>0\). Every ray from its maximum meets the zero set once and transversely. This gives exactly one smooth compact oval on each D cell.

There are \(n(n+1)/2\) U and \(n(n-1)/2\) D cells. Only the two corner U circles meet infinity. Removing two points from each gives four unbounded components, as claimed.

**Checks.** The gap and vector identities were first checked on the quintic cells by integer substitution and then derived for general degree above. The initial asymmetric height in [07-patchwork](07-patchwork.md) would fail here: adding \(t^6 y^5\) there touches the triangle \((02,11,03)\), which lacks \(12\), so it does not flip the top corner. The symmetric subdivision avoids this failure. This is a candidate proof, with no numerical threshold claimed.
