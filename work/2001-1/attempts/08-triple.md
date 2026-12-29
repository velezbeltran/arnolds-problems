# [2001-1](../../../catalog/2001/2001-1.json) · Triple-root limits · 29 December 2026

**Candidate sharpening of [08-compact](08-compact.md).** Keep \(A=y^2-1\) in the family \(f=A x^3+B(y)x^2+C(y)x+D(y)\). Suppose \(B=0\) in a limit and
\[
 P=C'=c(y-e)^3,\qquad W=D''=(y-e)^2 w(y),\qquad
 c\ne0,\quad e\in\mathbb R,\quad e^2\ne1,\quad \deg w\le1.
\]
There is a coefficient neighborhood within the family, allowing arbitrary small \(B\), with at most **nine compact affine Hessian components**. The same conclusion holds with varying split quadratic \(A\) by continuous normalization. Hence for a genuine cubic \(P\), a possible ten-component sequence approaching a divisible limit still needs a common double root of \(P,W\) at one of the two roots of \(A\). The case of vanishing leading cubic coefficient is also unresolved.

## Horizontal discriminant

Suppose the assertion fails. By the maximal projective count in [08-compact](08-compact.md) the point at horizontal infinity is an ordinary isolated node, all other real points lie in the affine chart, and each other component is a smooth oval or an ordinary solitary point. We may work with ten smooth bounded ovals for the nearby horizontal quartics \(F=-\det D^2 f\). Indeed perturb \(F\) as an equation by a sufficiently small affine polynomial of degree at most three, with signs at the affine solitary points chosen opposite to the surrounding signs. These values interpolate independently by [06-singular](06-singular.md), and the perturbation leaves the highest form and the quadratic term of the horizontal node unchanged. Each solitary point gives a small oval, the smooth ovals persist, and there are no other real affine points by compactness away from the node. All perturbations can tend to zero. A further generic such perturbation makes the horizontal projection simply branched with distinct critical values away from the two fixed complex zeros of the quartic leading coefficient. Indeed at a fixed finite fiber with nonzero leading term, coefficients of the cubic perturbation give arbitrary lower coefficients of the quartic. A triple root or two repeated roots cost two conditions, as does a repeated root with vanishing base derivative after allowing the root to vary. Only the real extrema and a fixed complex disk around \(e\) will need genericity.

For a horizontal quartic of a sextic its discriminant is a binary form of degree 24 in the base, since the coefficient of \(x^i\) has degree at most \(6-i\) and the root differences scale with weight one. Write \(h=y-e,\ L=3-y^2-2ey,\ a=12(2y^2+1)\). At the limit,
\[
 F=a x^4+6c h^2 L x^2-6A h^2 w x+c^2 h^6.
\]
Denote its horizontal discriminant by \(\Delta\). For \(a x^4+b x^2+d x+r\) use
\[
 \Delta=16ar(b^2-4ar)^2+4ab(36ar-b^2)d^2-27 a^2 d^4.
\]
In particular \(\Delta\) is divisible by \(a A^2 h^8\), since \(36 L^2-4a h^2\) vanishes at \(y=\pm1\).

It is nonzero. For \(w(e)\ne0\) the order at \(e\) is eight. If \(w=0\) identically the first summand is nonzero as a polynomial. If \(w=n h,\ n\ne0\), use \(x=h z\) and divide the quartic by \(h^4\). Its coefficients after the leading one are \(0,6cL,-6An,c^2h^2\). Identical vanishing of its discriminant divided by \(a\), evaluated at \(y=i/\sqrt2\), would require \(2c^3 L h^2=3A^2 n^2\). The imaginary part requires \(e(e^2+3)=0\), hence \(e=0,\ n^2=-14c^3/27\). But at \(y=0\) a repeated root of \(z(12z^3+18cz+6n)\) requires \(n^2=-2c^3\).

## The local covering bound

Let \(d_0\) be the order of \(\Delta\) at \(e\). We show all \(22-d_0\) roots outside \(e\) and the two roots of \(a\) must be real, with collisions involving real \(x\) in the fibers at \(\pm1\).

Over a small closed complex disk centered at \(e\) missing all other discriminant roots and the zeros of \(a\), the nearby smooth four-sheeted cover has Euler characteristic \(4-d_0\) by branch counting. The number \(k\) of boundary circles and their real involution are unchanged from the limit since the boundary is unbranched. The cover is connected. Otherwise group sheets into two disjoint unions corresponding to separated components, passing to a subsequence to fix the grouping at a boundary base point. Their monic factor resultant is nonzero throughout the disk, but on the boundary it tends to a function with positive winding. Indeed in the limit the grouping is monodromy invariant on the punctured disk, and its two factors extend over the center by boundedness of roots. All four roots coincide there so the resultant vanishes there alone. This proves the contradiction. Thus after capping the boundary the genus is \(g=(D-k-2)/2\) with \(D=d_0\).

Let \(r\le k\) denote the number of boundary circles fixed as sets by conjugation. Each has exactly two fixed points by orientation reversal on the circle. The real locus in the disk therefore consists of \(r\) arcs and some number \(u\) of complete circles. Capping equivariantly gives \(u\le g\) if \(r>0\), and \(u\le g+1\) otherwise. Indeed the arcs give at least one more real circle in the first case, and a connected closed orientable genus-\(g\) surface with an orientation-reversing involution has at most \(g+1\) fixed circles. Its quotient has Euler characteristic \(1-g\) and has those circles for boundary.

For \(r>0\), at most \(u+r\) of the ten ovals meet the disk. Outside it the \(r\) remaining arcs have endpoints on the same side of the real base interval, since all ovals are bounded. They each require an extremum. Hence the number of extrema outside is at least
\[
 2(10-u-r)+r\ \ge\ 22-d_0+k-r.
\]
For \(r=0\) the analogous bound is \(20-d_0+k\), and \(k\ge2\) since the boundaries come in conjugate pairs. In both cases at least \(22-d_0\) roots must be used. The limit discriminant already loses two roots to \(a\), so all remaining roots must arise from real extrema by continuity with multiplicities, including at infinity in the binary form. In particular the roots at \(y=\pm1\) must come from real collisions, since \(x\) stays bounded there. The fibers are \((6 y x^2+c h^3)^2\), forcing
\[
                         |e|<1,\qquad c<0 .
\]
Scale \(x\) by \(\sqrt{-c}\) and divide the equation by \(c^2\) to take \(c=-1\), renaming the rescaled linear polynomial \(w\).

## Two threshold functions

Write
\[
 T_\pm=\frac{L\pm\sqrt{L^2+a h^2/3}}a,\quad z=\sqrt{T_+},\qquad
 g(y)=\frac{2 h z(a T_+-3L)}{3A}.
\]
Here \(T_+>0\) and \(T_-<0\) except that \(T_-=0\) at \(e\). The singularities of \(g\) at the two simple zeros of \(A\) are removable since \(L>0\) there and \(a h^2=9L^2\). The degree-ten binary quotient satisfies
\[
 \frac{\Delta}{a A^2 h^8}=-27\cdot6^4 a\,
   (w^2-g^2)\left[A^2w^2-\frac49 h^2 T_-(aT_--3L)^2\right].
\]
This follows by expansion, or by solving the double-root equations after \(x=h z\), which give \(3aT^2-6LT-h^2=0\) for \(T=z^2\). The bracket is positive except possibly at \(e\) and where \(w=0,\ aT_-=3L\). At the latter points with \(T_-<0\) the repeated quartic roots would be nonreal. They cannot account for any of the required real extrema, since the depressed quartic would be a square with no real roots there. At \(e\) the bracket has order zero for \(w(e)\ne0\), order two for \(w\) a nonzero multiple of \(h\), and order four for \(w=0\) identically. At infinity the bracket divided by \(y^6\) has positive limit by \(T_-\to-1/6\).

Below we check that \(g'>0\) and \(g''\) has at most three real zeros counted with multiplicity. Consequently one of \(g-w,g+w\) is strictly increasing with everywhere positive derivative, and the other has at most five finite zeros with multiplicity by Rolle. In the chart at infinity use \(g/y,w/y\). Direct expansion gives
\[
 \frac{g(y)}{y}=\frac{1}{3\sqrt3}
 \left[5-\frac{8e}{y}+\frac{3/4+3e^2/2}{y^2}+O(y^{-3})\right].
\]
Thus at most two additional orders occur at infinity on the second factor, and none on the increasing factor chosen with nonnegative added slope. In case of two orders the second factor before division tends to zero on both tails. If it has finite zeros, the two extra derivative zeros beyond the outermost ones improve its finite bound to three. Hence at most seven orders in all occur in \(w^2-g^2\), counting infinity. This leaves the total strictly below ten even if the bracket contributes two orders. If \(w=0\) identically, \(g\) has just one simple real zero and the total is at most six. This contradiction proves the claimed exclusion.

## Derivative verification

Here is an exact integer check of the remaining univariate assertions. Reflect \(y,e\) together to assume \(0\le e<1\). Primes in this section mean differentiation in \(y\). With \(T=T_+\) one obtains
\[
 \begin{aligned}
 \alpha&=a(10A-4h A')+a'hA,\qquad
 \beta=6[L(4A-2hA')+L'hA],\\
 g'&=\frac{z}{6 A^2}(\alpha T-\beta).
 \end{aligned}
\]
For example write \(g=h(a z^3-6L z+h^2/z)/(6A)\). Its partial derivative in \(z\) vanishes by the equation for \(T\). For the next derivative put
\[
 \begin{aligned}
 U&=A\alpha'-2A'\alpha,\quad V=A\beta'-2A'\beta,\\
 E(T)&=12T(aT-L)(UT-V)+A(3\alpha T-\beta)(2h+6L'T-3a'T^2).
 \end{aligned}
\]
Then \(g''=z E(T)/(72 A^3 T(aT-L))\). Write \(XT+Z\) for the linear remainder of \((3a)^2 E(T)\) modulo \(3a T^2-6LT-h^2\), and define
\[
 \mathcal N(X,Z)=3a Z^2+6L XZ-h^2 X^2
               =3a(XT_++Z)(XT_-+Z).
\]
Use primitive integer parts, removing only positive content, of the polynomials
\[
 N_1=\frac{\mathcal N(\alpha,-\beta)}{A^2},
 \qquad
 N_2=\frac{\mathcal N(X,Z)}{A^3(2y^2+1)^2h}.
\]
Zeros of the derivatives on the positive sheet are counted with their multiplicities by these polynomials. In fact the factors on this sheet after division by \(A^2,A^3\) extend analytically by the derivative formulas. The extra division by \(h\) is on the negative sheet because \(T_-(e)=0\) and \(E(T_-)\) vanishes there. Thus the positive and complementary factors are real analytic in both parameters, with the indicated removable factors assigned even at the special fibers.

Run from the repository root with assertions enabled:
~~~sh
python3 work/2001-1/experiments/08-inflections.py
~~~

[The script](../experiments/08-inflections.py) constructs both polynomials and computes the Sylvester determinants of \(N_i,\partial_y N_i\) by integer evaluation and interpolation in \(e\). For bidegrees \((m,d)\) the determinant degree is at most \((2m-1)d\), so the prescribed forward differences recover it exactly. After removing powers of \(e^2-1\), substituting \(e=t/(1+t)\) and clearing the denominator gives respectively 25 positive coefficients, and 82 positive followed by 5 negative coefficients in ascending powers. The leading coefficients of \(N_1,N_2\) in \(y\) are \(-10,-72-234e^2-180e^4\). Hence no root goes to infinity. By Descartes the first family has no multiple root and the second has precisely one exceptional parameter in \(0<e<1\), a simple resultant zero by the opposite end signs. Neither resultant vanishes at zero.

At \(e=0\) these primitive polynomials are
\[
 54+38 y^2+74 y^4-10 y^6,\qquad
 y(216+208 y^2-224 y^4-128 y^6-72 y^8).
\]
The first has just two real roots, both with \(y^2>5\), where \(\alpha>0,\ \beta<0\), so both are on the complementary sheet. Neither can transfer to the positive sheet without a multiple root. Thus \(g'\) never vanishes and its sign is positive by the expansion at infinity.

The second starts with three real roots by the same rule of signs. At the unique exceptional parameter the polynomial has exactly one double root and all others simple, since two collisions or a triple root give Sylvester corank at least two. This corank bound follows by divisibility of the image polynomials by the common factor. At \(e=19/20\) the script checks alternating signs at
\[
               -3,\ 0,\ 1/4,\ 11/10,\ 6/5,\ 5/4 .
\]
There are therefore five real roots after the exceptional parameter. The two on \((11/10,5/4)\) are on the complementary sheet, since both \(X,Z\) are positive throughout this interval, checked by mapping it to the positive half-line and verifying positive coefficients. Every simple real root stays on its assigned sheet, giving at most three positive-sheet roots before and after the collision. At the collision itself, positive-sheet multiplicity is bounded by its count on the five-real-root side. Indeed the roots there are all real near the double root and analytic factor zeros persist over the complex numbers with multiplicities. This proves the required bound for \(g''\).
