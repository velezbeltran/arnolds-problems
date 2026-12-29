# [2001-1](../../../catalog/2001/2001-1.json) · Nine isolated Hessian points · 2026-12-29

**Candidate proof.** The maximum number of compact components for quintics odd about some center up to an affine summand is nine. There is such a quintic with nine isolated ordinary double points and no other real Hessian zeros. Allowing even perturbations gives exactly \(j\) isolated points and \(9-j\) unnested smooth ovals, the isolated points exterior, for **every** \(0\le j\le9\). One can also omit any of the eight noncentral components, so all nonempty mixtures with at most nine components occur. This extends the [earlier examples](08-mixtures.md). The first open step for this approach is to control additional components when both the quadratic and quartic parts are allowed.

## Upper bound for the odd family

Translate the center to zero. Write \(f=F_3+F_5\) with homogeneous summands, ignoring affine terms. For unit \(w\) and \(r>0\), put \(t=r^2\). The determinant \(H=\det D^2f\) satisfies
\[
 H(rw)/r^2=A(w)+B(w)t+C(w)t^2
\]
with binary forms of degrees 2, 4, 6. At most one compact component contains zero. Project every other compact component to the unit circle by radial projection. If a component projects onto the whole circle, no other such component can project onto a proper arc or point. Indeed an endpoint of that image must have a multiple positive root, by implicit continuation. An identically zero fiber would connect to the origin. A multiple root is the only positive root of its quadratic, so the two components would intersect. At most two components can project onto the entire circle.

Otherwise each proper projected arc has two distinct endpoints, and a singleton counts as two coincident endpoints. Each endpoint requires a double positive root, hence \(C\ne0\) and \(D=B^2-4AC=0\). Distinct components cannot use the same endpoint. At a singleton the discriminant must vanish at least twice since a simple zero admits nearby real roots connected to the double root by the quadratic formula. If \(D\equiv0\), any double positive root continues locally by \(-B/(2C)\), ruling out endpoints altogether. Otherwise \(D\) is a binary octic, giving at most sixteen zeros on the unit circle counted with multiplicity. This allows at most eight compact components avoiding zero. This proof also covers degeneracies at the center and infinity.

## Short integer proof of all mixtures

This proof is independent of the interval calculation below. For a binary form list its coefficients in order of increasing exponent of \(y\), starting at \(x^k\) in degree \(k\). Set \(f=f_3+f_5\) with
\[
 f_3=(-901,7584,-15033,1517),\qquad
 f_5=(-24333,77845,6540,-4790,5240,-881).
\]
These integers were obtained by changing coordinates and scaling the construction below at \(s^2=4/5\). Only the following identities are needed. Evaluate the radial forms from the upper bound at \((1,t)\), so
\[
 H(r,rt)=r^2(A+B r^2+C r^4).
\]
By multiplication,
\[
 \begin{aligned}
 A&=1647108(-41+247t-465t^2),\\
 B&=1830120(2795-7993t+5343t^2-366t^3+495t^4),\\
 4AC-B^2&=219614400\,p^2,\\
 p&=89141-484459t-898563t^2+392040t^3+6075t^4 .
 \end{aligned}
\]
For a quick way to check, use \(M_j=D^2f_j(1,t)\). The coefficients of its three entries at \(t^i\) are \((j-i)(j-i-1)f_{j,i}\), \((j-i-1)(i+1)f_{j,i+1}\), \((i+2)(i+1)f_{j,i+2}\). Take \(A=\det M_3,\ C=\det M_5,\ B=\operatorname{tr}(\operatorname{adj}(M_3)M_5)\).

The signs of \(p\) at \(-\infty,-1,0,1/4,2,+\infty\) are \(+,-,+,-,-,+\). This gives four distinct simple roots. At each, \(B>0\). For negative \(t\) this follows termwise. On \([0,1/4]\) the constant alone dominates the two negative terms, and for \(t\ge2\) the quadratic and quartic dominate the linear and cubic, respectively. Also \(A<0\) by its discriminant. Thus \(C<0\) everywhere, including the omitted direction by homogenization since the leading coefficient of \(p\) is nonzero.

Use the identity
\[
 4A(A+B r^2+C r^4)=(2A+B r^2)^2+219614400\,p^2 r^4.
\]
Besides the origin the only zeros are the two opposite points \(r=\pm\sqrt{-2A/B}\) at each of the four roots. They are strict ordinary maxima with negative definite second derivative because the two squared quantities have independent differentials in \((t,r)\). At zero the same conclusion follows from \(A\).

To vary the eight noncentral critical values, put \(M=B M_3-2A M_5\). For \(k=4,5\) and \(j=0,1,2,3\) reduce the following polynomial modulo \(p\):
\[
 \operatorname{tr}\big(\operatorname{adj}(M)D^2(x^{k-j}y^j)(1,t)\big).
\]
The rows of remainder coefficients, constant first, reduced further modulo 7, are respectively
\[
 \begin{pmatrix}
 6&0&0&5\\6&6&1&3\\5&3&3&0\\6&1&5&4
 \end{pmatrix},\qquad
 \begin{pmatrix}
 3&0&0&6\\6&5&2&3\\4&1&5&6\\4&1&4&1
 \end{pmatrix}.
\]
Their determinants modulo 7 are 1 and 2. Polynomial division commutes with this reduction because \(6075\not\equiv0\pmod7\). Hence the rational remainder matrices are invertible. Evaluation at the four real roots of \(p\) is invertible on remainders of degree below four.

At a noncentral point the Hessian matrix of \(f\) is \(rM/B\). Thus the first variation of the critical value for the indicated monomial is the evaluated remainder times \(r^{k-1}/B\), since the point is stationary. Degree four controls the four differences on opposite pairs and degree five the four sums. Apply the implicit function theorem to these eight coefficients, treating an added \(\eta(x^2+y^2)/2\) as a free parameter. The maxima persist uniquely near their original sites, and one may set each of the eight critical values independently negative, zero or positive and arbitrarily small. The origin stays an isolated maximum at zero when \(\eta=0\), while for \(\eta\ne0\) the determinant there is \(\eta^2>0\). Throughout a sufficiently small perturbation the nine disjoint small closed disks retain strict concavity and negative boundary, and the projective complement retains strict negativity by compactness. Each disk therefore contributes nothing, one isolated point or one regular oval according to the sign of its maximum. For a positive maximum the unique zero on every ray to the boundary is simple by strict concavity.

Reviewer 06 independently verified the integer identity by interpolation and both modular determinants.

## Harmonic construction and classification

Write \(z=x+iy\) and put
\[
 s=\sqrt3/2,\qquad Q=5/\sqrt7,\qquad
 d=\frac{77+i\sqrt{24071}}{100\sqrt3},\qquad
 L=-i Q(sd^2+d)/3.
\]
Here \(|d|=1\), \(Q^2|s+d|^2=9\) and \(|L|=1\). Set
\[
 b=-Qd/4,\qquad c=-Q(s+d)/6,\qquad
 a=L\big(12L\bar c-2i(2sd+Q^2)\big)/40.
\]
Take
\[
 f=\operatorname{Re}(Lz^3/12)+F_5,\qquad
 F_5=\operatorname{Re}(a z^5+b z^4\bar z+c z^3\bar z^2).
\]
For any polynomial \(g\) write \(T_g=\Delta g\), \(Z_g=g_{xx}-g_{yy}+2i g_{xy}\), so \(4\det D^2g=T_g^2-|Z_g|^2\). On the unit circle define
\[
 T=T_{F_5}(w)=16\operatorname{Re}(bw^3)+24\operatorname{Re}(cw),\qquad
 U+iV=LwZ_{F_5}(w)=L(40\bar a w^{-2}+24\bar b+12\bar c w^2+4cw^4).
\]
These follow by \(T_g=4\partial_z\partial_{\bar z}g,\ Z_g=4\partial_{\bar z}^2g\).

The key equality is
\[
 V-T=P(w)^2,\qquad P(w)=s+2\operatorname{Re}(Qw+dw^2).
\]
Indeed in the convention \(h=h_0+2\operatorname{Re}\sum h_j w^j\), the constant of \(V\) is \(2Q^2(1+s\operatorname{Re}d)=s^2+2Q^2+2\), and its coefficients of orders two and four are \(2sd+Q^2\) and \(d^2\), using \(Lc=i d^2/2\). The coefficients of \(-T\) at orders one and three are \(2Q(s+d)\) and \(2Qd\). These are exactly the five coefficients of the square. As \(T\) is odd and \(V\) even, \(V+T=P(-w)^2\). The cubic part has zero trace and \(Z_{F_3}(w)=\bar L\bar w\). Thus
\[
 \boxed{-4 H(rw)=r^2\big[(1+r^2U(w))^2+r^4P(w)^2P(-w)^2\big].}
\]

## Four roots and eight noncentral points

Run the standard-library check with assertions enabled.

```sh
python3 work/2001-1/experiments/08-nine.py
```

[08-nine.py](../experiments/08-nine.py) uses \(w=(1-t^2+2it)/(1+t^2)\). The numerator of \(P\) after multiplication by \((1+t^2)^2\) has degree at most four. There are opposite signs at the endpoints \(n/10^9,(n+1)/10^9\) for each
\[
 n=-996870615,\quad932286803,\quad1249006394,\quad2355213909 .
\]
Hence the four roots are simple and exhaust the circle, since the degree is four and \(w=-1\) is not a root. On each entire interval the script checks \(P(-w)\ne0\) and \(U<-1/250\). It uses rational interval operations and integer square roots enclosing each radical to width \(10^{-20}\). For the radial check one may combine harmonics as
\[
 U=-2Q^2s\operatorname{Im}d+\operatorname{Re}\left[(24L\bar c-2i(2sd+Q^2))w^2+2i d^2 w^4\right].
\]
In particular the leading determinant is strictly negative everywhere on the unit circle.

For each root \(w_i\), let \(r_i=(-U(w_i))^{-1/2}\). The identity now gives precisely \(0\) and \(\pm r_i w_i\) as zeros. At zero the quadratic part of \(H\) is \(-|z|^2/4\). At each other zero the two squared quantities inside the brackets have independent differentials, by the nonzero radial derivative of the first and the simple angular zero of the second. All nine points are therefore ordinary isolated maxima. At the eight noncentral points \(T\ne0\) by the two identities for \(V\pm T\), so the Hessian matrix there has rank one.

## Independent choices of small ovals

At each noncentral maximum the critical point continues uniquely under small coefficient variations by the implicit function theorem. Its critical value has the same first variation as evaluation at the original point. For homogeneous variation \(g\) of degree \(k\), at \(r_i w_i\) this is
\[
 \frac{r_i^{k+1} T(w_i)}{2}
 \left[T_g(w_i)-\operatorname{Im}\big(Lw_i Z_g(w_i)\big)\right].
\]
Indeed \(Lw_i Z_f(r_iw_i)=i r_i^3 T(w_i)\). At the opposite point the first variation gains factor \((-1)^{k-1}\) by parity. For each \(k=4,5\) form the four-by-four matrix of bracketed expressions at the four roots, columns \(g=x^{k-j}y^j\) for \(j=0,1,2,3\). The interval script expands its determinant on the root intervals, obtaining negative and positive signs respectively. Thus the eight variations span the eight critical values, by taking differences and sums on opposite pairs.

Add an optional parameter \(\eta(x^2+y^2)/2\). By the implicit function theorem in the eight coefficients, for all sufficiently small \(\eta\) one can prescribe arbitrarily small critical values at the noncentral maxima, independently negative, zero or positive. The origin remains a zero of rank zero if \(\eta=0\) and has positive determinant \(\eta^2\) otherwise. On small disjoint closed disks about the original nine points the determinant remains strictly concave with negative boundary for all sufficiently small perturbations. A negative maximum removes that component, a zero maximum yields just an isolated point, and a positive maximum yields just one regular oval by strict concavity along rays from that maximum. Outside the disks strict negativity persists by compactness after homogenizing the determinant, including the line at infinity. This proves the asserted independent choices. In particular, taking one negative and seven zero noncentral critical values with the center unchanged gives exactly eight isolated points and no ovals.

Reviewer 09 independently checked the Fourier coefficients, simple-zero argument, variation formula and determinant enclosures. The [paper](../paper.tex) and [10-indefinite-center](10-indefinite-center.md) already use radial tangencies to treat perturbations of odd quintics. The short upper argument here is for the odd family itself.

## Why five real leading roots lower the bound

**Refinement.** Suppose both homogeneous determinants are strictly negative off zero, and the leading quintic has five real projective roots. Then at most **seven** compact components are possible in the odd family. For this assertion the symbols \(a,b,c,L\) now refer to general coefficients. Indeed any binary cubic with negative definite Hessian determinant is linearly equivalent to \(\operatorname{Re}(Lz^3)/12\) with \(|L|=1\). Its three real factors can be moved to three prescribed distinct lines by a real projectivity. To see there are three, move one factor to \(x\) and complete the square in the quadratic factor. A repeated factor makes the Hessian singular on that line, and \(x(x^2+y^2)\) has indefinite Hessian determinant. Every real binary quintic has the displayed complex expansion.

Use the same \(U+iV=LwZ_{F_5}(w)\) and \(T\), without assuming the square identity. The radial equation is
\[
 -4 H(rw)/r^2=(1+r^2U)^2-r^4 D_*(w),\qquad D_*=T^2-V^2 .
\]
Here \(D_*\) extends to a binary octic by multiplying \(T^2\) by \(|w|^2\). Strict leading negativity says \(U^2>D_*\). Thus \(U\ne0\) wherever \(D_*\ge0\), and a double positive root requires \(D_*=0,U<0\).

By [the winding computation](08-nodes.md), \(Z_{F_5}\) winds \(2-5=-3\) times and \(U+iV\) winds \(-2\) times. In particular it reaches the positive real axis. There \(U>0\) and \(D_*\ge0\). If any positive radial root exists, it requires \(U<0,D_*\ge0\). The two signs of \(U\) must be separated on the projective circle by open intervals where \(D_*<0\). The component of \(D_*\ge0\) through the positive-axis hit therefore uses at least two projective zeros counted with multiplicity, including if it is a singleton. Neither is available for positive radial endpoints. This leaves at most twelve oriented endpoints, giving the claimed bound by the first argument.

## Necessity of the square construction for nine isolated points

Suppose an odd quintic has nine isolated points. The center must be one. The other eight give four opposite pairs in distinct projective directions, since the radial quadratic has a double positive root on each. Its binary discriminant \(D\) from the opening section exhausts degree eight at four double zeros, and \(D<0\) everywhere else since the four points in projective directions are isolated. Neither \(A\) nor \(C\) can vanish anywhere. Their vanishing would give \(D\ge0\), but each of the four double positive roots requires both coefficients nonzero. They have the same sign, necessarily negative since a nonsingular definite matrix of binary cubic forms could not reverse sign at antipodes on a connected circle. Thus both strict assumptions just used follow automatically.

Normalize the cubic as above. In the normalized coordinates \(D_*\le0\) with equality only at the four admissible directions. Hence \(U+iV\) misses the entire positive real ray. Its winding is zero, giving exactly three projective roots of \(F_5\). By the isolated-point index formula in [08-nodes](08-nodes.md), the center is the only point of rank zero. The formula applies because each angular zero of \(D_*\) is exactly double, so the radial identity gives a negative definite quadratic part there, and the center is ordinary as well. In particular \(V\) never vanishes. Otherwise \(T=V=0\) at an admissible direction, giving a noncentral zero of rank zero. Reflect coordinates to take \(V>0\).

Consequently \(V-T\) is a nonnegative trigonometric polynomial of degree at most four with exactly four double zeros, one per opposite pair. It is a square of a real trigonometric polynomial of degree two. Indeed a product of the four half-angle sines centered at those roots is a periodic trigonometric polynomial of degree two. Its square and \(V-T\), multiplied by \(w^4\), are degree-eight polynomials proportional by their roots and multiplicities, with a positive proportionality constant.

After rescaling and rotating one can therefore write
\[
 V-T=(s+2\operatorname{Re}(Qw+dw^2))^2,\qquad s\ge0,\quad Q\ge0,\quad |d|=1 .
\]
To normalize the last modulus, dilate variables by a positive scalar and renormalize the cubic by the inverse cube. This scales the quintic by the square of that scalar. Rotation acts on \(LwZ_{F_5}\) by rotating its argument, with \(L\) adjusted to the rotated cubic. Choose the sign of the square root for the constant and rotate the first harmonic to be nonnegative real.

Equating orders one, three and four gives \(c=-Q(s+d)/6,\ b=-Qd/4,\ Lc=i d^2/2\). This forces \(Q>0\), \(Q^2|s+d|^2=9\) and the formula for \(L\) in the example. Order two gives its formula for \(a\). The constant term forces \(2Q^2s\operatorname{Re}d=s^2+2\), hence \(s>0\). Altogether all examples reduce to **one real parameter and a sign**,
\[
 0<s^2<7,\qquad Q^2=\frac{7-s^2}{1+s^2},\qquad
 \operatorname{Re}d=\frac{s^2+2}{2Q^2s},\qquad |d|=1.
\]
The remaining exact tests for this parametrization are existence of \(d\), four simple circle roots of \(P\) without antipodes, and \(U<0\) on those roots. These tests are sufficient by the boxed identity.

There is also an automatic factorization into two real cubic squares. Put \(R=P(w)P(-w)\). In Fourier order four the coefficients of \(U\) and \(R\) are respectively \(2Lc=i d^2\) and \(d^2\). Hence
\[
 K(rw)=rw\left(1+r^2(U-iR)\right)
\]
is an ordinary complex-valued polynomial of degree three in \(x,y\), since the only frequencies in its cubic part are \(-3,-1,1,3\). The identity gives \(-4H=(\operatorname{Re}K)^2+(\operatorname{Im}K)^2\), with transverse intersection at all nine points by negative definiteness of the Hessian of \(H\) there.

## Exact parameter range

The remaining tests reduce to
\[
 x_0<x=s^2<1,\qquad \operatorname{Im}d>0,
\]
where \(x_0\in(.66,.665)\) is the unique positive root of
\(F(x)=3x^4+26x^3+124x^2-54x-27\), by signs and Descartes' rule. Thus the earlier numerical choice \(x=3/4\) is interior.

Write \(q=Q^2=(7-x)/(1+x)\), \(sd=m+in\), so \(m=(x+2)/(2q)\), \(n^2=x-m^2\). The real case \(n=0\) cannot work, since \(P\) then respects conjugation and \(U\) reverses sign under conjugation. At \(x=1\), \(P(i)=P(-i)=0\), also excluded. For the remaining parameters write \(w=s(\xi+i\eta)/(2Q)\). The equations for a root on the unit circle give
\[
 \xi^2+\eta^2=4q/x,\qquad n\xi\eta=N(\xi)=q(1+\xi)+m(\xi^2-2q/x).
\]
Here \(N(0)=-2(x-1)^2/(x(1+x))\ne0\). Consequently the circle roots correspond bijectively to real roots of
\[
 A(\xi)=N(\xi)^2-n^2\xi^2(4q/x-\xi^2),
\]
with leading coefficient \(x\). No two circle roots can be antipodes since their difference in the \(P\) test would force \(\xi=0\).

At any such root, \(nU=J(\xi)\), a cubic given by
\[
 \begin{split}
 B_0&=8q(1+m)/3-6,\quad C_0=4q((1+m)^2-n^2)/3-6m-2q,\\
 J&=-2qn^2-\frac{x}{2q}
 \big[n^2(B_0-2\xi)(\xi^2-2q/x)+(C_0-2m\xi)N\big].
 \end{split}
\]
Indeed use \(24L\bar c=4iq(1+sd)^2/3\) and \(2\operatorname{Re}(dw^2)=-s(1+\xi)\) in the formula for \(U\), replacing \(\operatorname{Re}(2i d^2w^4)\) by \(2s(1+\xi)\operatorname{Im}(dw^2)\).

Let \(X\) denote multiplication by \(\xi\) modulo \(A\), and let \(e_2\) be the sum of principal minors of size two. Direct expansion gives
\[
 \begin{split}
 \det A'(X)&=\frac{256 n^4(7-x)^4(x-1)^6 F(x)}{x^6(1+x)^9},\\
 e_2(J(X))&=\frac{n^2(x-1)^3 G(x)}{9x(1+x)^3},\\
 \det J(X)&=\frac{16 n^4(x-1)^9 R(x)}{81x^2(1+x)^5},\\
 G(x)&=-624-3880x+856x^2+36x^3+16x^4-4x^5,\\
 R(x)&=19x^4+130x^3+243x^2-1276x+128 .
 \end{split}
\]
For reproducibility, `check_family` in the script verifies all three identities by exact specialization at the 401 integers from 8 through 408. This is a polynomial identity test. Treat \(x,1/x,q,1/q,m\) as generators, each having denominator \(x(1+x)(7-x)\) and numerator degree at most four. Since \(mq/x=1/2+1/x\), the coefficients of \(N,A,J\) have degree at most 1, 4, 8 in the generators, respectively. Thus the companion matrix has degree at most five, the cubic matrix evaluations at most 23, and the determinants at most 92. The right sides also have degree at most 92 using \(1/(1+x)=(1+q)/8\). Clearing the common denominator to power 92 gives degree at most 368. The rows computed in the script are successive reductions of \(\xi^j\) times the polynomial, i.e. the transposed multiplication matrices.

For four distinct real roots, evaluation at the roots diagonalizes multiplication. Hence \(\det A'(X)>0\) by the six unordered pairs of roots. If all \(U<0\), also \(e_2(J(X))>0\). The condition \(n^2>0\) implies \(x<3\), since \(4(7-x)^2n^2=-x^4-2x^3-69x^2+184x-4\) is negative for \(x\ge3\). On \((0,3)\) we have \(G<0\) by \(856\cdot3+36\cdot9+16\cdot27<3880\). Thus \(x_0<x<1\) is necessary.

Throughout this interval \(n^2>0\) since \(m<1/2\) and \(x>.66\). Also \(R<0\) since the three positive higher terms sum to at most \(392x\). Neither determinant vanishes. Hence the four simple real roots at \(x=3/4\) remain simple and real throughout by continuity, and none of their values of \(J\) can change sign. Those values are negative at the example by the root certificate and \(n>0\). Since \(J\) depends only on \(n^2\), exactly the choice \(n>0\) works. This proves the parameter test.

## Recovering integer coefficients

Every rational \(x\) in the parameter range gives an integer example after changing coordinates and scaling. Indeed \(m\) and \(n^2\) are rational. Factoring out \(Q/s\) from \(L,a,b,c\), the remaining \(L\) has real part in \(n\mathbb Q\) and imaginary part in \(\mathbb Q\), while the three quintic coefficients have real part in \(\mathbb Q\) and imaginary part in \(n\mathbb Q\). These assertions follow directly from \(sd=m+in\) and \(12L\bar c=2iq(1+sd)^2/3\). Substitute
\[
 z=\sqrt n\,X+iY/\sqrt n
\]
and divide by \((Q/s)n^{5/2}\). Even and odd powers of \(Y\) now both have rational coefficients. Clear denominators and remove common integer factors separately in each degree, by positive scalars. Scaling the two homogeneous parts independently by positive constants can always be achieved by dilation of both variables and multiplication of the whole polynomial.

For \(x=4/5\) use the additional linear substitution \((X,Y)=(155x_1,-247x_1+930y_1)\) before these integer normalizations. This yields the short certificate above.

## What persists without odd symmetry

At the explicit example fix the rank-zero site at the origin and the cubic part, omit affine summands and keep the quadratic part zero. Within the resulting eleven coefficients of degrees four and five, the nearby quintics with nine isolated points are a smooth three-dimensional graph over the coefficients of \(y^4, xy^4, y^5\). Indeed the other eight coefficients are exactly those used in the implicit function theorem above. The origin stays isolated and the other eight sites retain nonzero trace by continuity. Thus the origin is the unique rank-zero point. Any center of odd symmetry up to affine terms would be a rank-zero point. Choosing any sufficiently small **nonzero** coefficient of \(y^4\) therefore gives a quintic outside the centrally odd family.

More generally consider the space of real ternary sextics strictly positive on the line at infinity, nonnegative everywhere and having precisely nine real zeros, all ordinary isolated points. In this space the subclass of sums of two real cubic squares is both open and closed. Closedness follows by evaluating the two cubics on a fixed set of ten points determining cubics. If their sums of squares converge, all those evaluations are bounded, allowing passage to a subsequence of both coefficient vectors.

For openness take \(A^2+B^2\) in this space. At each zero, \(A=B=0\) and the gradients in the affine chart are independent by the positive definite quadratic part. The two cubics are coprime. A common factor could not vanish at a zero because of gradient independence, and after removal the two coprime residual curves of degree at most two cannot have nine intersections by Bézout. Thus the derivative of the map \((A,B)\mapsto A^2+B^2\) has kernel exactly the scalar multiples of \((-B,A)\), by divisibility. Its rank is 19.

The nine critical values near the zeros have independent differentials as functions of the 28 sextic coefficients. These are just point evaluations. No line contains four zeros, since each has intersection multiplicity at least two and there is no real line component. For a chosen point group the eight others in order of the projective directions from it. Pair the first four with the last four respectively. Directions occur at most twice, so the product of the four joining lines misses the chosen point and vanishes at all the others. Multiply by the square of the homogenizing coordinate for interpolation in degree six. Thus the zero critical values cut out a smooth manifold of dimension 19. This describes the stated space locally by compactness and positive definite second derivatives. Nearby pairs of cubics stay in that manifold by persistence of the nine transverse intersections. Restricting the pair map to a slice transverse to its kernel and applying the inverse function theorem proves openness.

Consequently the cubic-square factorization continues throughout the connected component containing the explicit example, with the sign convention \(-4H\). This applies to the noncentrally odd deformations just obtained. Even at any coefficient limit of that component the sum of squares persists by the bounded-evaluation argument. Such a limit cannot acquire a tenth isolated point. Coprime cubics have at most nine intersections. A common factor of degree one contributes no isolated points and leaves at most four intersections. A common factor of degree two contributes at most one isolated point and leaves at most one intersection. A single nonzero real cubic, including the case of proportional cubics, has at most one isolated real point. Two would force their joining line to be a component by multiplicities. The zero polynomial has none. This obstruction concerns limits preserving the nine-point configuration up to the limit and gives no global upper bound for general quintics.

Reviewer 09 also checked the parameter reduction, the matrix identities with their specialization bound, and the local factorization argument.
