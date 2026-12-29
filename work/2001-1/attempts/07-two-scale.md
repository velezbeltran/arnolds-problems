# Two homogeneous layers and an obstruction to ten quintic ovals

[2001-1(a)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate partial upper bound, 2026-12-29 UTC.** Let \(F_j\) be fixed real binary forms of degree \(j\) and
\[
 f_t=F_5+F_4+tF_3+t^2F_2 .
\]
Write \(H_j=\det D^2 F_j\) and define \(L,J\) by
\[
 \det(D^2 F_4+rD^2 F_5)=H_4+r L+r^2H_5,
 \qquad J=L^2-4H_4 H_5 .
\]
Suppose \(H_4\) and \(J\) are nonzero and squarefree, \(J\) has no common real projective zero with \(H_4\), and the real affine Hessian curve of \(F_4+F_3+F_2\) is regular. Then the real projective Hessian of \(f_t\) has at most **nine circles** for all sufficiently small \(t>0\). The same bound applies to compact affine components. No sign condition on \(H_5\) is needed. Unresolved cases include singular limiting layers and general quintics at finite parameter.

This is complementary to [10-quartic](10-quartic.md), which gives a neighborhood result when \(H_4\) has no real roots and \(F_5\) is squarefree. The main obstruction below is a finite integer certificate for the case of four simple real roots of \(H_4\). It uses the [quartic affine bound](07-quartic.md), the degree-four problem highlighted by [Ortiz-Rodríguez and Sottile, pp. 5–6](https://arxiv.org/pdf/math/0504040#page=5).

## Counting the two layers

Use a local representative \(X\) of a direction in \(\mathbb{RP}^1\), with point \(rX\) in the plane and \(s=t/r\). After dividing the Hessian matrix by \(r^2\) it is
\[
 D^2 F_4(X)+rD^2 F_5(X)+sD^2 F_3(X)+s^2D^2 F_2,
 \qquad rs=t .
\]
At \(t=0\) this gives two real loci to join. The inner one in the chart scaled by \(t\) is the projective Hessian curve of \(F_4+F_3+F_2\), with its \(k\) points at infinity marked, where \(k\) is the number of real zeros of \(H_4\). The outer one, including \(r=\infty\), is the binary quadratic in the projective radial variable
\[
                    H_4(X)+r L(X)+r^2 H_5(X)=0 .
\]
When the sign of the representative reverses the radial coordinates reverse as well. The marked points on the outer locus are its points at \(r=0\). No fiber equation vanishes identically, since that would give a multiple root of \(J\). This curve is smooth. Projection to the direction line has two points over \(J>0\), none over \(J<0\), and a simple fold at each real root of \(J\), by completing the square in either affine radial chart. Hence there are at most five circles: each positive interval contributes one, and with no real roots there are at most two. Five requires ten distinct real roots of \(J\).

For precision, compact subsets away from the marks on each locus persist by smooth convergence. On the inner part one uses the coordinates \((x,y)/t\) and divides the determinant by \(t^4\), so the perturbation of the inner polynomial before differentiation is \(t F_5\). On the outer part one uses ordinary projective coordinates away from the origin. In the intervening region \(r,s\to0\), the determinant can be solved uniquely for the direction near each simple zero of \(H_4\) by the implicit function theorem. This leaves the hyperbola \(rs=t\), pairing arc ends across the two loci. No other zeros can escape these charts: normalize \(X\) to unit length and take subsequences of the point and its \(t\)-rescaling in the two compact projective planes. Either the outer point stays away from the origin, the inner point stays finite, or both \(r,s\) tend to zero. Thus each unmarked circle persists and the arcs from marked circles contribute at most \(k\) circles, since each new circle uses at least one inner arc and there are \(k\) such arcs.

For \(k=0\), the bound follows from four inner and five outer circles. For \(k=2\) at most three inner and four outer circles are unmarked, yielding \(3+4+2=9\). For \(k=4\) there are at most two unmarked inner circles by the quartic affine bound, since the four cuts supply four unbounded components. Hence the only way to exceed nine requires five outer circles with **all four marks on one**.

On the two positive intervals of \(H_4\), its matrix is definite. There \(J\ge0\) by simultaneous diagonalization with the other symmetric matrix, and \(J>0\) by simplicity. Also \(J>0\) at the four endpoints by hypothesis. If all marks were on one of five circles, both closed positive intervals of \(H_4\) would be contained in the same positive interval of \(J\). Thus all ten simple roots of \(J\) would lie in a single negative interval of \(H_4\). The next argument excludes precisely this.

## Two resultants

By the leading-form reduction of [07-quartic](07-quartic.md), normalize \(F_4\) to a multiple of \(x^4+2a x^2y^2+y^4\) with \(-1<a<0\). We can ignore nonzero scalar factors on the two Hessian matrices, which only rescale \(J\) by a positive constant. Write \(x\) for the first coordinate in the direction chart \((x,1)\), and \(v\) for a second direction \((v,1)\). After rescaling, their quadratic evaluations are
\[
 \begin{aligned}
 U(x,v)&=A(x)v^2+2B(x)v+D(x),\\
 (A,B,D)&=(3x^2+a,\ 2ax,\ ax^2+3),\\
 V(x,v)&=P(x)v^2+2Q(x)v+R(x),\\
 P&=b x^3+3c x^2+3d x+e,\\
 Q&=c x^3+3d x^2+3e x+f,\\
 R&=d x^3+3e x^2+3f x+g .
 \end{aligned}
\]
The six coefficients of the quintic here are in binomial normalization. The first matrix has positive trace and determinant
\[
 h(x)=3[a(x^4+1)+(3-a^2)x^2]
\]
with roots \(\pm\alpha,\pm 1/\alpha\), \(0<\alpha<1\). Interchanging coordinates if necessary, suppose that all ten simple roots of \(J\) lie in \(|x|<\alpha\).

By the quadratic resultant identity,
\[
 J(x)=\operatorname{Res}_v(U,V)
 =(AR+DP-2BQ)^2-4(AD-B^2)(PR-Q^2).
\]
Each root thus gives a real common null direction, since \(U(x,\cdot)\) is indefinite there. Furthermore \(U(x,v)=U(v,x)\), so \(h(v)\le0\), using homogeneous charts at infinity. The null direction must lie in \(|v|\ge1/\alpha\): two arguments of magnitude at most \(\alpha\) cannot have \(U=0\). Indeed at \(a=0\) the value is positive, and at \(a=-1\) it is \(2(1-xv)^2+(1-x^2)(1-v^2)>0\).

Consider the reversed resultant
\[
 E(w)=w^{10}\operatorname{Res}_x(U(x,1/w),V(x,1/w)).
\]
All resultants here are homogeneous in the eliminated direction, so a vanishing leading coefficient is permitted. The second resultant cannot be identically zero. Otherwise infinitely many \(v\) would have to pair with the finitely many roots of \(J\), forcing an identically zero \(U(x,\cdot)\) at one of them, impossible by positive trace. The degree is ten in homogeneous direction coordinates, by the Sylvester determinant. At a fixed \(v\), distinct common \(x\)'s contribute at least their number to the order of vanishing. Indeed evaluations at those distinct points give independent annihilators of the image of the Sylvester map on binary quartics, so the matrix has at least that corank. There are at most two such points since \(U\) is a nonzero quadratic. This works also at \(v=\infty\). Consequently all ten roots of \(E\), counted with multiplicity, are in \(|w|\le\alpha\). Both \(J(1)\) and \(E(1)\) are positive: at that argument the quadratic has positive leading coefficient and conjugate nonreal roots, and no common zero occurs.

## The certificate

Put \(a=y^2-1\) with \(0<y<1\), and \(r^2=1-9y/10\) with \(r>0\). Then \(\alpha<r<1\). Indeed
\[
 \frac{100 h(r)}{3y^2}=319-360y-19y^2+90y^3
\]
decreases on \([0,1]\) and ends at 30. For either \(T=J,E\), every coefficient of
\[
              (1-z)^{10}T\left(r\frac{1+z}{1-z}\right)
\]
must be strictly positive. Each root \(u\in(-r,r)\) gives a factor \((r-u)+(r+u)z\), and the original leading coefficient is positive by the value at 1.

For \(k=1,\ldots,5\) take the average of coefficients \(k,10-k\) in this transform, first for \(J\) and then \(E\), and multiply by \(10^5\). These ten quantities are quadratic forms in \((b,c,d,e,f,g)\). Denote the ten symmetric matrices, scaled by another common factor 4, by \(G_j(y)\). We use the following finite assertion.

**Integer certificate.** There are nonnegative continuous piecewise linear weights \(w_j(y)\), not all zero, for which \(\sum_j w_j(y)G_j(y)\) is negative definite throughout \(0<y\le1\).

The explicit integer weights at thirteen dyadic knots and the full verification are in [07-two-scale.py](../experiments/07-two-scale.py). Run from the repository root with assertions enabled.

```sh
python3 work/2001-1/experiments/07-two-scale.py
```

Here is the verification logic. Pairing reciprocal coefficients cancels the odd powers of the argument. The even coefficients are block diagonal in the two triples \((b,d,f),(c,e,g)\), since changing the sign of the spatial and null coordinates together only reverses one triple of coefficients. Each entry is polynomial in \(y\) of degree at most 11: there are at most three quartic-matrix factors of degree two in \(y\) and at most five factors of \(r^2\). The script expands both resultants by multiplication of univariate coefficient lists. In particular for the second it uses the ordinary resultant of \(Ax^2+Bx+D\) and \(Sx^3+Rx^2+Qx+P\), with the linear coefficient now including the factor two. The matrix entries are obtained by evaluating on sums and differences of coordinate vectors and subtracting.

Values at the twelve integers 0 through 11 determine each polynomial. Newton forward differences give its monomial coefficients using falling factorials. The degree-11 Bernstein controls for the monomial \(y^i\) are \(\binom ji/\binom{11}i\) at indices \(j\ge i\) and zero elsewhere by the binomial theorem. Exact midpoint subdivision by successive averaging gives the controls on each dyadic interval. All common denominators are cleared by positive factors. For a degree-11 matrix polynomial with controls \(G_i\), combining with linear weights at the interval endpoints \(w_L,w_R\) gives degree-12 controls proportional to
\[
                (12-i)G_i w_L+iG_{i-1}w_R,
\]
omitting zero terms and contracting the ten-weight index. This follows directly by multiplying the Bernstein basis by \(1-y\) or \(y\) in local interval coordinates. Sylvester's criterion on the two three-by-three blocks gives negative definiteness for 155 of the 156 controls and zero for the first control at \(y=0\). A convex combination with Bernstein weights is therefore negative definite for all \(0<y\le1\).

This contradicts positivity of all ten forms. Thus the exceptional ten-root concentration is impossible and the two-layer bound follows.

**Verification status.** Nonnegative weights were found numerically by optimizing the largest eigenvalue at sample parameters. The final test uses integers only and has passed locally. Reviewer 09 independently checked the geometry and recovered all controls by full Sylvester determinants, Lagrange interpolation and direct interval substitutions in [09-two-scale.py](../experiments/09-two-scale.py). The [neighborhood argument](07-quartic-neighborhood.md) treats singular layers when the leading quintic Hessian is strictly negative.
