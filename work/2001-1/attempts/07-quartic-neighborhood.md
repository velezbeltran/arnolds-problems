# A neighborhood obstruction around quartic plus quintic forms

[2001-1(a)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate theorem, 2026-12-29 UTC.** Let \(G,A\) be real homogeneous binary forms of degrees five and four. Suppose \(H_G=\det D^2G\) is strictly negative off the origin and \(H_A\) is squarefree over the complex numbers. Then all quintics in some coefficient neighborhood of \(G+A\) have at most nine regular compact Hessian ovals. In particular this applies when \(H_A\) has four simple real directions, including singular inner limits and nonsimple radial discriminants.

The proof extends [07-two-scale](07-two-scale.md), using the quartic conic argument of [07-quartic](07-quartic.md). For quartics with no real Hessian direction see also [10-quartic](10-quartic.md). The first remaining regimes include repeated \(H_A\), or lower terms of comparable normalized size.

## An analytic reduction of matrix germs

Let \(Q=D^2A\). The three entries of \(Q\) span the binary quadratics. Otherwise a nonzero constant second-order differential operator annihilates \(A\). Over the complex numbers its symbol factors. In coordinates it can be taken to be \(\partial_x\partial_y\) or \(\partial_x^2\). The respective quartic forms are sums of pure fourth powers or combinations of \(xy^3,y^4\), both incompatible with squarefree Hessian.

Every symmetric matrix of homogeneous cubics has the form
\[
             DQ[\psi]+U^T Q+QU
\]
for a quadratic vector field \(\psi\) and a traceless two-by-two matrix \(U\) of linear forms. Indeed the derivative of the determinant maps the first summand onto all binary quintics by \(\nabla H_A\cdot\psi\). The two partial cubics are coprime by squarefreeness, hence there is no syzygy with quadratic coefficients, and both spaces have dimension six. The second summand maps to zero under the determinant derivative and has dimension six as \(U\) varies. To see injectivity, a zero summand would make \(QU\) skew-symmetric. Multiplying it by \(\operatorname{adj} Q\) shows that \(H_A\) divides the scalar skew entry times each entry of \(Q\). The entries have no common factor, so the cubic skew entry vanishes and \(U=0\). The two six-dimensional pieces exhaust dimension twelve.

We use the following consequence. On any fixed closed disk in \(\mathbb R^2\), any sequence of symmetric cubic polynomial matrices converging coefficientwise to \(Q+Q_1+Q_0\), with \(Q_j\) homogeneous of degree \(j\), is eventually equivalent there to quadratic polynomial matrices converging to the same limit. Equivalence means
\[
                    M(X)=V(X)^T P(\phi(X))V(X)
\]
with \(P\) quadratic, \(V\) close to identity and \(\phi\) a near-identity diffeomorphism onto its image. Here and below a degree bound permits lower degrees.

To prove this, use a real Banach algebra of power series with summable absolute coefficients, with product norm inequality given by convolution. The derivative at \((Q,0,0)\) of
\[
       (P,\psi,U)\longmapsto
       (I+U)^T P(X+\psi)(I+U)
\]
has a bounded linear right inverse. Indeed take the Taylor terms through degree two as the polynomial variation. For each higher monomial choose a cubic divisor and multiply its fixed cubic solution above by the remaining monomial. This is bounded in the coefficient norm since there are finitely many cubic choices, and yields \(\psi,U\) of orders at least two and one respectively. Polynomial substitution here has finite degree in the power series variables, so the map is smooth. At every nearby base \((P_*,0,0)\) the derivative still has a bounded right inverse by a Neumann series. Restrict the derivative to the closed image of that right inverse and apply the Banach inverse function theorem on the corresponding affine slice. Nearby output matrices thus have representations tending to \((P_*,0,0)\) as the output tends to \(P_*\). On the half-unit disk, series norm convergence implies \(C^1\) convergence by the convergent derivative bounds, so the asserted invertibility and injectivity hold. Finally replace \(X\) by \(R X\) and divide matrices by \(R^2\) for a fixed sufficiently large \(R\). The prescribed disk is carried into the half-unit disk, and \(P_*=Q+Q_1/R+Q_0/R^2\) is as close to \(Q\) as needed. Undo this fixed scaling to obtain the consequence.

## Stability of the quartic bound

For \(k=4\) simple real roots of \(H_A\), normalize \(A=x^4-6a x^2y^2+y^4\), \(0<a<1/3\), as in [07-quartic](07-quartic.md). Fix a homogeneous cubic \(B\) with its pure coefficients zero and a quadratic \(C\), not both zero. The determinant of **any sufficiently nearby symmetric quadratic matrix** to
\(D^2(A+B+C)\) has at most two regular compact affine ovals. The perturbing matrix need not itself be a Hessian.

Suppose otherwise and perturb a sequence further to be generic, retaining three selected regular compact ovals and four simple infinity points. We may assume the matrices are nowhere zero and the directional conic determinant \(R\) is squarefree, as in [07-quartic](07-quartic.md). These are dense conditions: matrix evaluation is surjective for fixed projective points, so generic triples have no common real zero by dimension, and squarefreeness holds off a proper algebraic subset by the Hessian examples of the genericity argument there. Also avoid a common root of the directional conic determinant and the determinant of its homogeneous quadratic block. At each of the four simple roots of the latter, this excludes just one linear condition on the affine linear terms, namely zero pairing against the block kernel. Thus every real saddle lies in an open negative interval. Each curve is a regular projective quartic with four ovals, one carrying all four infinity points. By the conic Euler calculation all six roots of \(R\) are real saddles. They lie in the two intervals where the direction-dependent homogeneous quadratic part is indefinite. The two intervals have endpoints converging to those of the original negative intervals.

As before, saddles in both intervals would yield two projective line factors separating the positive infinity arcs. Here is why that argument survives the general matrix perturbation. Both the spatial and directional leading matrices have strictly positive trace on unit directions at the limit and hence nearby. For spatial \(w\) and directional \(v\) in the closure of the same limiting negative interval, the value \(v^T Q(w)v\) is strictly positive on normalized representatives by the same-gap calculation in [07-quartic](07-quartic.md). Compactness preserves it for the corresponding nearby closed intervals. Thus a line factor with a null spatial direction for a saddle must point into the opposite closed spatial interval. The two-line contradiction needs no other symmetry of the tensor.

Consequently all six roots lie in one directional interval. The limiting sextic \(R\) is nonzero: its four endpoint evaluations from [07-quartic](07-quartic.md) force the two mixed cubic coefficients to vanish if it is identically zero, then the quadratic part vanishes as well. So all six limiting roots must be in one **closed** negative interval, by continuity of roots with multiplicities. After a coordinate exchange this is \([-\alpha,\alpha]\). If the cubic is zero, the factor \(h\) of \(R\) already has roots outside that interval. Otherwise the endpoint inequalities from [07-quartic](07-quartic.md) hold with weak inequalities, which still contradict the strict coefficient comparison after summation. This proves stability.

For \(k=0,2\) we only need the corresponding bounds four and three on compact regular components of nearby matrices. These follow immediately from Harnack after a small generic perturbation, since in the second case some oval intersects infinity.

## Inner disk and intervening region

Suppose there is a sequence tending to \(G+A\) with at least ten regular compact Hessian ovals. We may perturb so the entire real locus is regular, keeping the selected ovals and strict negative leading determinant. This uses the elementary jet-dimension argument of [06-asymptotic](06-asymptotic.md). Translate by vectors tending to zero so the cubic term lies in a fixed complement of \(\{D_u A\}\) in binary cubics. This is possible by the implicit function theorem since the translation derivative at the limit is that injective map. For \(k=4\) take the complement spanned by the two mixed cubics, valid in the normalized coordinates. Dropping affine terms, write the sequence as
\[
 G_j+A_j+t_j B_j+t_j^2 C_j,\qquad
 t_j=\max(\|\text{cubic}\|,\|\text{quadratic}\|^{1/2})\longrightarrow0.
\]
Here \(G_j,A_j\) tend to the indicated forms and along a subsequence \(B_j,C_j\) converge to \(B,C\), not both zero. The scale is positive because otherwise the affine origin has zero Hessian matrix and the determinant curve is singular.

In the inner coordinates obtained by dividing spatial coordinates by \(t_j\), the normalized Hessian is that of
\(t_jG_j+A_j+B_j+C_j\). On any fixed large disk the analytic reduction and stability bound show that the number of circles wholly inside the disk is at most \(4,3,2\) respectively for \(k=0,2,4\). A compact regular circle maps into a whole regular compact component of the nearby quadratic determinant, since the equivalence holds on a neighborhood of the disk.

As in [07-two-scale](07-two-scale.md), write the physical point as \(rX\) for a unit direction \(X\), with \((X,r)\) and \((-X,-r)\) identified. Put \(s=t_j/r\). The determinant, divided by \(r^4\), is
\[
 W_j=\det\left(D^2 A_j(X)+r D^2G_j(X)
                 +s D^2B_j(X)+s^2D^2 C_j\right).
\]
On \(|r|\le c\), \(|s|\le1/R\) with \(c\) small and \(R\) large, all its zeros lie on \(k\) unique smooth direction graphs in local charts by simplicity of the zeros of \(H_A\). Use a fixed such \(R\) for the inner disk. Thus the inner circle of radius \(R\) has \(2k\) transverse endpoints, giving \(k\) inner arcs between them, and these endpoints continue without new components through the intervening region.

## The outer locus without a simplicity assumption

Modify \(W_j\) on \(|r|<c\) by multiplying the two terms containing \(s\) inside the determinant by a smooth even cutoff equal to zero on \(|r|\le c/2\) and one on \(|r|\ge c\). Denote the resulting smooth function, including at \(r=0\), by \(\widehat W_j\). It has the same \(k\) simple direction graphs on the small collar, now continued to \(r=0\). Its zero locus is regular, by these graphs and agreement with the original curve outside. It converges with all derivatives on compact sets to
\[
 W=H_A+rL+r^2 H_G,\qquad J=L^2-4H_A H_G .
\]
All zeros of the modified locus are at bounded \(|r|\), uniformly, since \(H_G<0\). On a sufficiently large fixed radial interval containing them, \(\widehat W_j\) is strictly concave in \(r\) with negative endpoint values and unique interior maximum, by uniform convergence of the first two derivatives. Thus
\[
      J_j(X)=-4H_G(X)\max_r \widehat W_j(X,r)
\]
is smooth on the direction circle, converges to \(J\) with all derivatives, and its real zeros are simple by regularity. As in the quadratic case the outer locus has one circle over each positive interval of \(J_j\) if roots occur, and at most two circles otherwise.

The binary decimic \(J\) cannot vanish identically. Indeed the quadratic \(U(X,v)=v^TD^2 A(X)v\) is irreducible over \(\mathbb C(X)\) in the projective direction variable because its discriminant is a nonzero multiple of squarefree \(H_A\). A vanishing quadratic resultant would imply \(D^2G=\ell(X)D^2A\), with \(\ell\) a linear form since the three entries of \(Q\) are relatively prime. Equality of the mixed third derivatives would force the two rows of \(Q\) to be dependent if \(\ell\ne0\), impossible. By repeated Rolle in disjoint neighborhoods of the real zeros of \(J\), the functions \(J_j\) therefore have at most ten real zeros. Five outer circles require exactly ten.

When \(k=4\), the four marked points on the outer locus cannot all lie on one of five circles. Indeed \(J_j>0\) wherever \(H_{A_j}>0\) by taking \(r=0\), and at the endpoints \(J_j\ge0\). Both positive spatial intervals, with endpoints, would have to project into the same closed positive interval of \(J_j\). This confines all ten roots to a single closed negative interval of \(H_{A_j}\). Passing to the limit and again using Rolle, all ten roots of \(J\) counted with multiplicity would be in one closed negative interval of \(H_A\).

The [Bernstein certificate](07-two-scale.md) rules this out also with multiplicities. To justify the resultant step, the complex curve \(U=0\) in the product of the two direction lines is smooth and projects two-to-one with simple branching to **each** line, by squarefreeness of the discriminant and symmetry in the two variable pairs. Neither projection has a whole fiber. The order of vanishing of either resultant at a point of its base is the sum of the zero orders of \(v^TD^2G(X)v\) restricted to this curve above the point. Indeed in an affine chart containing the two fiber points, the resultant is the product of the two evaluations times a unit. At a branch point use a local variable \(u\) with base coordinate \(u^2\). The two evaluations at \(u,-u\) contribute twice the order in \(u\), hence the original order in the base coordinate. This proves the assertion in both directions, including at infinity. All intersections above the supposed closed negative interval are real by the quadratic formula. Their opposite coordinates are in the opposite closed interval by the same-gap inequality. The transformed coefficients are still strictly positive since the certificate uses a strictly enlarged interval. The contradiction is unchanged.

Finally cut the modified outer circles at the \(k\) marks and join the resulting ends to the inner arcs via the intervening graphs. Each newly assembled circle uses at least one inner arc, so there are at most \(k\) of them. The unmarked outer counts are at most \(5,4,3\) for \(k=0,2,4\) respectively. Together with the inner counts this gives \(4+5=3+4+2=2+3+4=9\). This proves the proposed neighborhood obstruction.

**Verification status.** The underlying quartic calculations and the two resultant certificate have independent checks. Reviewer 10 checked the analytic equivalence and endpoint limit argument, and suggested the explicit generic exclusion of conic singularities at infinity included above. The combined proof remains a candidate for further review.
