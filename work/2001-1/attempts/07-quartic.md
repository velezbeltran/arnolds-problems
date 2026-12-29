# Six affine components for quartic Hessians

[2001-1(b)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate sharp bound in degree four, 2026-12-29 UTC.** For a real polynomial of degree at most four, the zero set in the real affine plane of its Hessian determinant has at most six connected components, including isolated points. Six is attained. This leaves the corresponding degree-five bound unresolved. The proof needs independent review.

[Ortiz-Rodríguez and Sottile, pp. 5–6, Figure 2(b)](https://arxiv.org/pdf/math/0504040#page=5) give a quartic with two ovals and four unbounded components and report that a search over 150 million quartics did not find three ovals and four unbounded components. An independent lower-bound proof follows by taking \(n=2\) in [07-affine-example](07-affine-example.md). The proof below uses the directional fibration of [10-fibration](10-fibration.md) in its conic version. No priority claim is made.

## Reduction to the smooth case

Write \(H=\det D^2 f\). By the normalization argument in [07-affine-bound](07-affine-bound.md), seven affine components require a geometrically irreducible quartic with four distinct points at infinity. Indeed a lower-degree or reducible polynomial has at most five components, and a real irreducible quartic splitting into a conjugate pair has at most four. A geometrically irreducible quartic with \(k\) distinct real points at infinity has at most \(4+\max(0,k-1)\). Thus infinity is transverse and smooth in the case of interest.

Suppose seven occur. Put \(\delta=3-g\), where \(g\) is the normalization genus. The real normalization has at most \(4-\delta\) circles and loses four points at infinity, so its affine image has at most \(7-\delta\) components. Each missing affine point has at least two conjugate branches and uses at least one unit of \(\delta\). Thus there are precisely \(\delta\) such points, with no other singularities, and they are isolated on the real locus by compactness of the projective normalization. All four points at infinity are on one real normalization circle, since otherwise the increase on deleting them is at most two. The other circles are compact smooth affine ovals.

One can perturb the potential to replace each isolated point by at least one compact component. There are at most three isolated points and no three collinear by Bézout. Arbitrary symmetric Hessian values can be prescribed there by a polynomial of degree at most four. To see this, complete to a noncollinear triple if necessary and use affine coordinates sending it to \((0,0),(1,0),(0,1)\). A quadratic sets the first matrix. The terms \(xy^2,x^2y\) then set the \(yy\) entry at \((1,0)\) and the \(xx\) entry at \((0,1)\), respectively. The four monomials \(x^4,x^3y,xy^3,y^4\) set the remaining entries independently. Affine transformations act on Hessians by invertible congruences.

At each isolated point choose a Hessian perturbation so the determinant there has sign opposite to its sign on a small surrounding circle for all sufficiently small positive perturbation parameters. This is possible by the nonzero first differential of the determinant at rank one, or by choosing either sign of determinant for the perturbation at rank zero. The circles can be disjoint and away from the old smooth components. Their boundary signs persist, so each contains a new component. The old smooth projective circles persist by compactness, including the four transverse intersections with infinity. A further arbitrarily small generic perturbation preserves these sign inequalities and circles. Hence it suffices to exclude seven in the generic case, with four projective ovals and all four points at infinity on just one. Smooth projective quartics have at most four components by Harnack. Genericity for the Hessians used here is justified below.

## Leading form and direction matrix

Let \(F\) be the degree-four part. We have four distinct simple projective roots of \(\det D^2 F\). Thus \(F\) has no repeated linear factor, since such a factor divides this determinant to order at least two. It cannot have four real factors, since then the Hessian determinant is strictly negative by logarithmic differentiation and strict Cauchy–Schwarz, also negative at each simple root. Indeed off the roots in a univariate chart the sign is that of \(4gg''-3g'^2\), where \(g(t)=F(t,1)\). One can choose the chart with all roots finite.

If there are exactly two real factors, move them to the axes and scale to obtain \(xy(x^2+bxy+y^2)\), \(|b|<2\). Its determinant at \((t,1)\) divided by \(t^2\) equals
\[
 -9u^2-12bu+36-12b^2,\qquad u=t+t^{-1}.
\]
Neither axis is a root. This quadratic is monotone on each of the rays \(|u|\ge2\), and its values at \(\pm2\) are \(-12b^2\mp24b\), so there are at most two real directions.

Thus up to sign \(F\) is a product of two positive definite quadratics. Simultaneous diagonalization followed by rescaling gives \(x^4+C x^2 y^2+y^4\) with \(C\ge2\). Its Hessian determinant is \(24C(x^4+y^4)+(144-12C^2)x^2y^2\), which forces \(C>6\). Substituting \((x+y,x-y)\) and rescaling yields
\[
 F=x^4-6a x^2y^2+y^4,\qquad 0<a=(C-6)/(3(C+2))<1/3 .
\]
Translate to kill the pure cubic terms, then homogenize the entries of \(D^2 f/12\) to obtain the matrix
\[
 M=\begin{pmatrix}
 x^2-a y^2+b yz+pz^2 & -2a xy+b xz+c yz+qz^2\\
 -2a xy+b xz+c yz+qz^2 & y^2-a x^2+c xz+rz^2
 \end{pmatrix}.
\]
For a direction \(v=(t,1)\), the ternary quadratic \(G_v=v^T M v\) has symmetric matrix
\[
 T(t)=\begin{pmatrix}Q(t)&L(t)\\ L(t)^T&P(t)\end{pmatrix},\quad
 Q=\begin{pmatrix}t^2-a&-2at\\-2at&1-a t^2\end{pmatrix},\quad
 L=\binom{bt+c/2}{bt^2/2+ct},\quad P=pt^2+2qt+r.
\]
Let \(h=\det Q=-a t^4+(1-3a^2)t^2-a\). This is also \(\det M(t,1,0)\). Its roots are \(\pm\alpha,\pm1/\alpha\) for \(0<\alpha<1\), with \(h(1)>0\). There are two direction intervals where \(h<0\), namely \(|t|<\alpha\) and \(|t|>1/\alpha\) including infinity. In the remaining intervals \(Q\) is positive definite since its trace is positive.

Put \(R=\det T=hP-L^T\operatorname{adj}(Q)L\), viewed as a binary sextic. We can assume \(R\) squarefree and nonvanishing at all four zeros of \(h\), and \(M\) nowhere zero as a matrix on the real projective plane. Indeed at each zero of \(h\), the condition on \(L\) excludes one proper linear condition on \(b,c\), as the endpoint formula below also shows. Elsewhere \(P\) can vary the value and derivative of \(R\) independently at any given direction. Thus multiple roots are avoided generically, for instance by first ensuring a nonzero leading coefficient using \(p\), then varying \(r\) away from the finitely many critical values of the nonconstant rational function \(R/h\) at \(r=0\) with signs reversed. Finally \(M\) cannot vanish at infinity by the positive trace, and affine vanishing excludes just the image of a smooth map from the plane to the three coefficients \(p,q,r\), of measure zero by Sard's theorem.

## All six singular conics are saddles

For completeness consider the real surface
\[
 Y=\{(X,v)\in\mathbb{RP}^2\times\mathbb{RP}^1:G_v(X)=0\}.
\]
At each real zero of \(R\), simplicity implies that \(T\) has rank two. Its adjugate is a nonzero multiple of \(XX^T\) for a kernel generator \(X\). The determinant derivative therefore says that the direction derivative of \(G_v(X)\) is nonzero. Thus \(Y\) is smooth, and projection to directions has a single Morse critical point at that fiber, with index sign given by the determinant sign of \(Q\), since \(h\ne0\) and the singular point is affine. There are no other critical points. Write \(N\) for the number with \(h<0\) and \(P_+\) for the number with \(h>0\). The dual vector field of the pullback of an angular form gives
\(\chi(Y)=P_+-N\) by Poincaré–Hopf, as in [10-fibration](10-fibration.md).

The other projection has two points over \(\det M<0\), none over \(\det M>0\) and one on the curve. At a rank-one matrix the local equation in the direction coordinate completes to a square plus a nonzero smooth multiple of \(\det M\). Smoothness of \(Y\) therefore gives regularity of the curve, and the branch circles have Euler characteristic zero. Thus \(\chi(Y)\) is twice the Euler characteristic of the closed negative region. Equivalently remove a thin collar of the branch circles and use multiplicativity on the two-sheeted covering.

Four projective components of a regular quartic must be four unnested ovals. Indeed nontrivial mod-two homology classes occur in pairs for an even-degree curve and cannot be disjoint. A line through an inner disk and a third disk would violate Bézout in the nested case. One may also perturb to a smooth complex quartic preserving the real scheme. If the exterior were positive then the four disks would be negative, giving \(\chi(Y)=8\), impossible since \(R\) has degree six. Thus the exterior is negative, giving \(\chi(Y)=2(1-4)=-6\). This forces six distinct real saddle roots of \(R\), all where \(h<0\).

## The roots must occur in both direction intervals

Suppose all six are in \(|t|<\alpha\), after interchanging coordinates if necessary. Write them as \(t_i\) and put \(\rho=2\alpha/(1+\alpha^2)\). For either sign, each ratio
\[
 \frac{|\pm\alpha-t_i|}{|\pm1-\alpha t_i|}<\rho
\]
by monotonicity on the interval. Multiplication gives
\[
 |R(\pm\alpha)|<\rho^6\alpha^6 |R(\pm1/\alpha)|.
\]
But at the endpoints, completing the rank-one adjugate square gives, with \(B=(1+3a\alpha^2)/2\),
\[
 -(1-a\alpha^2)R(\pm\alpha)=(\pm b\alpha+c B)^2,\qquad
 -(1-a\alpha^2)\alpha^6 R(\pm1/\alpha)=(\pm c\alpha+b B)^2.
\]
The second identity follows also by coordinate exchange. Summing the two strict inequalities yields
\[
 b^2\alpha^2+c^2 B^2<\rho^6(c^2\alpha^2+b^2 B^2).
\]
This is impossible. Indeed \(\alpha/B>\rho\) since \(3a<1\), and \(B>\alpha\). For the latter inequality, immediate if \(\alpha\le1/2\), the root equation gives \(U(a)=0\) for
\[
 U(z)=3z^2+(\alpha^2+\alpha^{-2})z-1.
\]
This polynomial is strictly increasing on the positive half-line and
\[
 U((2\alpha-1)/(3\alpha^2))=
 \frac{2(\alpha-1)^3(\alpha+1)}{3\alpha^3}<0.
\]
Thus both coefficients on the left strictly dominate the corresponding coefficients on the right.

## Separation at infinity

In each negative interval choose a saddle root. Its singular conic is a pair of real projective lines through an affine point because its quadratic part is indefinite. Select one line from each pair.

Every null direction \(w\) of \(Q(v)\) lies in the closure of the opposite negative interval of the spatial line at infinity. Indeed \(w^T Q(v)w=v^T Q(w)v\) in homogeneous notation. Hence \(Q(w)\) cannot be positive definite. Two members of the same closed small interval, one interior, cannot pair to zero because for \(v=(t,1),w=(s,1)\),
\[
 w^T Q(v)w=1+s^2t^2-a(s^2+t^2+4st)>0.
\]
To see this, at \(a=0\) the expression is positive and at \(a=1/3\) its triple is \(2(1-st)^2+(1-s^2)(1-t^2)>0\). The same conclusion in the large interval follows by interchanging coordinates.

The two lines thus meet infinity in the closures of distinct negative intervals, separating the two positive arcs of \(h\) there. Their complement in the projective plane has two components, distinguished by the sign of the product of their linear equations, and the two positive arcs lie in opposite components. If all four infinity points belonged to a single oval, both positive arcs would lie in its open disk since the exterior is negative. The matrix \(M\) is positive definite throughout that disk by connectedness and positive trace at infinity. Consequently the disk avoids both lines, contradicting separation.


**Verification status.** Reviewer 10 independently checked the outline and supplied the short \(U\)-polynomial calculation and the simplification using lines of the singular conics. Reviewers 09 and 10 checked the interpolation argument and identified a reversed ordering, corrected above. This is a candidate proof pending further review.
