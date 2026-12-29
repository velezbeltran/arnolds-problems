# [2001-1](../../../catalog/2001/2001-1.json) · A compact bound from nesting · 29 December 2026

**Candidate partial theorem.** Suppose a real quintic has degree at most three in one variable, after an affine change. Write
\[
 f=A(y)x^3+B(y)x^2+C(y)x+D(y).
\]
If \(\deg A<2\), or if \(\deg A=2\) and \(A\mid B\), the affine Hessian curve has at most **nine compact connected components**, counting isolated points. There is no parity or smoothness hypothesis. This is the divisible class from [08-double](08-double.md), with the more degenerate leading forms included. Here the proof is much shorter because the extra point at infinity would force a maximal projective sextic. General \(B\) remains unresolved. For the strengthened neighborhood result combining three further cases, see [08-endpoint](08-endpoint.md).

## A compulsory nest

Suppose there are ten compact components. The homogenized Hessian determinant \(H\) defines a geometrically irreducible sextic, by the lower-degree and reducible counts of [06-singular](06-singular.md). The point \(p=[1:0:0]\) is singular since the degree in \(x\) is at most four. Thus the projective count is at least eleven. Indeed each compact affine component is a separate projective component, since the other finitely many components have closures missing it.

If \(s\) counts real points missed by the real normalization, they are isolated singular points. With \(g\) the normalization genus the projective count is at most
\[
 s+g+1=11+s-\sum_P\delta_P\le11 .
\]
Hence equality holds and every singularity is an isolated real point of delta one. They are ordinary solitary nodes. Indeed multiplicity three or more would cost at least three units, and a singularity with just one complex branch has a real preimage by conjugation. Two smooth branches with delta one have distinct tangents. In particular \(p\) is isolated and no other real point lies on the infinity line. Every component besides the nodes is a smooth affine oval.

The determinant is negative in the exterior. Near the line at infinity this follows since the eigenvalues of a definite real symmetric matrix have the same sign and the homogenized second derivatives change sign between antipodes. More explicitly, choose a real projective line close to the infinity line missing the curve. This is possible since \(p\) is isolated and everything else is compact in the affine plane. On a lift from a unit vector to its antipode the trace must vanish somewhere. The determinant there is strictly negative. Continuity gives the exterior sign.

At least one affine oval contains a further component in its disk. Otherwise smooth each solitary node to a small oval and retain all other ovals. For precision, the homogeneous sextic
\[
 H+\epsilon (x^2+y^2+z^2)^3
\]
does this for sufficiently small \(\epsilon>0\) if there is no nesting. On the unit sphere the nodes are nondegenerate maxima and the other zeros regular. Compactness and the local normal forms give the stated isotopy, also in disjoint disks at the nodes. An arbitrarily small further perturbation makes the complex curve smooth and preserves these ovals. Eleven unnested ovals are impossible by the mod-four congruence of Arnold for smooth real plane \(M\)-curves of degree \(2k\), which gives \(p_{\rm even}-p_{\rm odd}\equiv k^2\bmod4\). Here \(11\not\equiv9\bmod4\). See [Degtyarev and Kharlamov, §1, p. 2](https://arxiv.org/pdf/math/0004134#page=2) for the congruence and its history.

## The horizontal quartic

The coefficient of \(x^4\) in \(H\) is \(6AA''-9(A')^2\). Homogenized as a quadratic in \(y,z\), it is negative definite by the ordinary solitary point at \(p\). This already excludes \(\deg A<2\). The quadratic \(A\) has distinct real roots by evaluation at its vertex. Under the divisibility hypothesis, a shear in \(x\) by an affine function of \(y\) kills \(B\). Then
\[
 -H=(9(A')^2-6AA'')x^4+6(A'C'-A C'')x^2-6A D''x+(C')^2 .
\]

Take an outermost oval enclosing another component. A collar immediately inside it has \(H>0\) by the exterior sign and transversality. Its entire open disk is on one side of \(x=0\), since otherwise the axis would enter the disk and meet the collar, impossible by \(H(0,y)\le0\). Choose a horizontal line through an interior component, through the enclosed disk if that component is another oval. It gives two distinct intersections with the outer boundary and at least two more roots counting multiplicity in the interior, since an isolated point contributes at least two. All four roots have the same weak sign and at least one has that sign strictly. This contradicts the missing cubic coefficient.

## Stability without exact divisibility

Fix the normalized leading coefficient \(A=y^2-1\) and take a limit potential with \(B=0\). Continue to write \(P=C',\ W=D''\), homogenized to degree three, allowing missing top powers. In the family with this \(A\), if quintics with ten compact Hessian components converge to that potential, there is necessarily a real projective point \(e\) of the \(y\)-line with
\[
                 P(e)=P'(e)=W(e)=0,\qquad A(e)W'(e)=0.             \tag{1}
\]
Here the primes at infinity use the local polynomials \(v^3 P(1/v),v^3 W(1/v)\) at \(v=0\). Thus absence of these simultaneous zeros gives a whole coefficient neighborhood with at most nine compact components, allowing arbitrary small \(B\). The same holds locally with any split quadratic \(A\) and \(A\mid B\) at the limit, by continuous affine normalization and shear. The degree bound in \(x\) remains in force.

For the proof, in every member of the proposed sequence choose an outermost oval as above and an enclosed component. There cannot be a third level of nesting because a generic horizontal line through it would require six roots of the quartic. Let \(K_j\) be the selected inner component together with its interior if it is an oval. Write \(F_j=-H_j\). Then \(F_j\ge0\) on \(K_j\) and is negative immediately outside its boundary. In each case it has a local maximum in \(K_j\), including the case of a solitary point.

For any horizontal line meeting \(K_j\) there are exactly four real roots with multiplicities. The middle two are the endpoints of its intersection with \(K_j\), equal for a tangency or a solitary point. Indeed there must also be at least two roots on the outer boundary. For \(A(y)\ne0\) all four roots lie weakly on the same side of
\[
                        x_{0,j}=-B_j(y)/(3A(y)).
\]
This follows because \(f_{j,xx}=0\) is forbidden throughout the open collar immediately inside the outer oval. Its horizontal zero cannot be inside the disk either. Otherwise its continuous graph on the interval of \(A\ne0\) meets that collar on leaving the bounded disk. At a removable endpoint where \(B_j\) also vanishes, the entire endpoint fiber has \(f_{j,xx}=0\), and that line cannot enter the disk. Equivalently every component of this zero set is unbounded.

Use the affine \(x,y\) chart near finite \(y\), and \(X=x/y,\ v=1/y\) at infinity, with equation
\[
                         v^6 F_j(X/v,1/v)=0 .
\]
The leading quartic coefficient is uniformly positive locally in either chart, hence roots are uniformly bounded and the ordered real roots vary continuously with the limiting coefficients. Whenever a sequence of such lines tends to \(e\) with \(A(e)\ne0\), the barrier tends to zero in the appropriate chart. So does the mean of the four roots, since the limiting quartic has zero cubic coefficient. All four roots therefore converge to zero. In particular \(P(e)=W(e)=0\), by the constant and linear coefficients of the limiting quartic.

Unless \(P=W=0\) identically, when (1) already holds, the possible limit values of the \(y\)-projections form a finite set, including at most the two extra roots of \(A\). The projections of \(K_j\) are connected, so after taking a subsequence they converge to one point \(e\). The sets \(K_j\) themselves concentrate at one point in the corresponding chart, since the limiting quartic has finitely many roots and the sets are connected. If \(A(e)=0\), the limiting quartic is \((3A'(e)x^2+P(e))^2\). Its two middle roots have to coincide by this concentration. Hence \(P(e)=0\) here as well and the point is again on the zero section.

Take local maxima as above, using the scaled polynomial in the infinity chart. This works because scaling is positive throughout each finite \(K_j\) in that chart and the boundary value is zero. The limiting polynomial has negative semidefinite Hessian at the concentration point. Its restriction to the zero section is \(P^2\), so the second derivative along that section is \(2P'(e)^2\), forcing \(P'(e)=0\). The mixed derivative must now vanish as well. In either chart it is \(-6(AW)'(e)\), forcing \(W(e)=0\) at the simple roots of \(A\), and \(W'(e)=0\) elsewhere. This proves (1).

## Extra derivatives at finite fibers

At a finite \(e\) as above necessarily \(W'(e)=0\) even if \(A(e)=0\). When \(A(e)\ne0\), also \(P''(e)=0\). In particular a divisible limit with \(P\) a genuine cubic having no triple root and no double root at a root of \(A\) has a whole neighborhood as above regardless of \(W\).

Indeed choose the sign of \(D^2 f_j\) so it is positive definite in a connected exterior collar of \(K_j\), using a punctured disk for an isolated point. The least eigenvalue of this signed matrix is positive there but nonpositive on \(K_j\). It therefore has a local minimum on \(K_j\). At the minimizing point take a unit eigenvector for the least eigenvalue. The signed directional cubic with this fixed vector has a local minimum too, by the Rayleigh quotient. Along a subsequence the sign is fixed and the vectors converge to \((u,v)\). Consequently
\[
 G=u^2 f_{xx}+2uv f_{xy}+v^2 f_{yy}
\]
for the limit has zero gradient and semidefinite Hessian at \((0,e)\).

Since \(P=P'=W=0\) there, the gradient conditions read
\[
 6A(e)u^2=0,\qquad W'(e)v^2=0 .
\]
If \(A(e)=0\), then \(v=0\) is impossible because \(D^2 f_{xx}\) has off-diagonal entry \(6A'(e)\ne0\) and zero first diagonal entry. If \(A(e)\ne0\), we already have \(u=0\). Hence always \(W'(e)=0\). In the latter case \(D^2 f_{yy}\) has zero first diagonal entry and off-diagonal entry \(P''(e)\), giving the additional vanishing.

At a root of \(A\), write \(L=6A'(e)\), \(J=P''(e)\), \(K=W''(e)\). Semidefiniteness gives
\[
 0\le\det D^2G
      =-(Lu^2-Jv^2)^2+2LKuv^3 .
\]
For example if \(K=0\), a double but not triple root of \(P\) there requires \(LJ>0\).

## Allowing arbitrary quintic perturbations

Suppose the divisible limit, in the normalization above, has \(P\) of degree three with no triple root and no double root at \(\pm1\), and its leading Hessian is nonzero on every real direction except \(p\). In a whole neighborhood in **all quintic coefficients** the projective Hessian has at most ten components. Thus there are at most nine compact affine components in this neighborhood whenever there is a real Hessian point at infinity. This leaves the possibility of ten compact components and no points at infinity.

Indeed suppose eleven projective components occur along a convergent sequence. Genus equality again applies. At the limit \(p\) is a nondegenerate maximum in local projective coordinates. On a sufficiently small fixed disk about it the nearby equations remain strictly concave and strictly negative at the boundary. Thus at most one component is there, a tiny oval or a point. The remaining components lie in a fixed bounded affine box by compactness away from \(p\) and the condition on the leading determinant. Their oval interiors are bounded too. The component near \(p\), if present, shrinks to \(p\) and therefore misses those interiors. The exterior sign is negative by the same line argument, using a fixed line near infinity missing the limiting curve. The no-nesting contradiction therefore gives a nested pair entirely within the bounded box.

For sufficiently close potentials no connected component of \(f_{xx}=0\) stays within that box. Indeed on such a component its extreme \(x\) values occur at zeros of both \(f_{xx}\) and \(f_{xxy}\), allowing singular points as well. At the limit these conditions force \(x=0\). Its extreme \(y\) values likewise occur where \(f_{xx}=f_{xxx}=0\), forcing \(y=\pm1\) at the limit. Near each \((0,\pm1)\) the limiting zero set is a nondegenerate saddle. In a small fixed rectangle about it the perturbed zero set joins adjacent sides in pairs, or all four meet at the saddle. This follows by the Morse lemma with parameters at the saddle and stability on the regular parts of the four half-arcs up to their transverse boundary intersections. In particular every component entering the rectangle near the saddle reaches a vertical side. This contradicts convergence of both extreme \(x\) coordinates to zero, since a point attaining the maximum \(y\) tends to one of the saddles along a subsequence.

It follows that the zero set of \(f_{xx}\) cannot enter the outer disk. At each finite limiting \(y\) with \(A(y)\ne0\) it has a root converging to zero. The four horizontal intersections used above are still present with multiplicity inside the box. Their limits count with multiplicity in the limiting quartic by polynomial convergence, even though there may now be other roots outside the box. In particular along the sequence the bounded intersections through the chosen inner component eventually use exactly the four available places, since any fifth bounded root would give at least five in the limiting quartic. Thus the same four-root argument still gives concentration, and the local maximum and eigenvector arguments are unchanged. The necessary multiple root of \(P\) contradicts the hypotheses.
