# 1997-6 · Outside review of the global oval and variants

29 December 2026. I reviewed the complete [paper](../paper.tex) at
SHA-256 ed510c8298d696c48d6c9767bf5a0a0441060a6fddb9ea0d9775e4b95dcde860.
**Verdict: pass for the stated claims.** This is an internal mathematical
review. I did not establish priority, an explicit optimal polynomial
degree or any global single-oval theorem for polynomials.

## Statement and signs

I checked [the record](../../../catalog/1997/1997-6.json) and the
English scan, PDF 134, 603–604 (printed 119, 589–590), against
book/locations.csv. Panov uses the index of the lifted field, with
elliptic including both a node and a focus. A sole focus on the
boundary answers both the interpretation allowing additional saddles
and the stronger one excluding them. Aicardi's two positive points
and one negative already answer the inequality question. I checked
the attribution after Theorem 6 in [Panov, p. 276](https://www.mathnet.ru/eng/tm647),
the reduced index convention in [Arnold, Theorems 6–8](https://www.mathnet.ru/eng/faa488)
and the connectedness and infinity hypotheses in
[Guadarrama-García, Corollary 1 and Theorem 2](https://www.researchgate.net/publication/403277208_On_the_non-existence_of_certain_real_algebraic_surfaces)
and [preprint](https://arxiv.org/pdf/2510.04025v1).
None of these global polynomial restrictions applies merely from
having a selected oval, or from having a smooth nonproper gradient.

In the adapted slope chart, \(Q_y=a\), \(Q_x=Q_p=0\) at the origin.
Solving for y introduces no linear term. The two coefficients of
the p equation are \(-b\) and \(-2a-a\), so the determinant is
\(2(cb-3a^2)\). The same sign follows from subtracting the
parabolic curvature \((2a^2-cb)/(ca)\) from the kernel slope
derivative \(-a/c\), since the inward determinant derivative is
positive. The strict type tests survive smooth nonzero time
rescaling and diffeomorphisms of the plane preserving the binary
form up to scale. The projective change in the appendix has the
needed Hessian transformation, checked below.

## Appendix A

* With \(u=Y/b\) and \(t=X+ba\), the mixed entry is \(a't+d\).
  Multiplying the determinant by b leaves
  \(t(a''t^2/2+Xd'+K''-2ba'd)-bd^2\).
  Substitution of \(K''\), then \(X=t-ba\) and \(bd^2=BL\),
  gives the displayed factorization including B equal to zero.
  On the root graph with \(B>0\), subtracting its slope from
  \(-(a'B+d)/B\) cancels the entire \(a'\) term.
* The order of choices is consistent. Choose d and a first, then
  M, \(\eta,\chi,G\), and C. The B interpolation uses C and b,
  with no derivative of B in the determinant estimate. Through the
  initial decrease of B, a is positive and \(b\le B\le1\).
  Until B drops below b, \(a<1/4\), and on the smaller-B range
  \(a=-e\). Thus \(0<q<1\) even in the flat tails.
* For a positive point the first bracket has a strictly positive
  \(d'\)-contribution at zero because \(k/2>1\); at a flat point
  of the increasing absolute profile its \(bd^2\) term is positive.
  The saddle uses \(d^2+d't\), with \(t\ge be\), so there is no
  lost zero at \(X=0,u=0\). In the B drop the bracket is \(b/B\).
  On the final d transition \(C>4\sup|d'|\) covers \(0\le X\le3\).
* Between \(2\delta\) and \(7\delta\) the crossing stays below
  \(\eta\). On the a transition the adverse term up to \(2\eta\)
  is at most \(6M\eta^2<1/2\) in absolute value, uniformly for
  sufficiently small b. Above \(2\eta\) it is covered by \(G''\);
  where \(G''\) becomes negative one already has \(L=C\).
  On \(X\ge\eta\) the correction leaves the XX entry above
  \(\eta/2\), the mixed entry uniformly bounded and b times
  the YY entry above \(1/4\), hence strict definiteness for small b.
  The correction never acts on the crossing graph.
* \(K''-C\) before the tail adjustment is uniformly bounded and
  supported in a fixed interval. A broad fixed bump on the zero-B,
  zero-d tail can cancel the integral without lowering L below
  \(C/2\). Evenness fixes both linear terms at infinity and one
  integration constant fixes both constant terms. The choice of U
  is thus independent of b. No higher derivative bound uniform
  in b is required in the final projective limit.
* At \(2\le X\le3\) the central determinant bracket is bounded
  below by a fixed multiple of b even in the positive-point case
  where \(d'\) vanishes. The uniform positive Schur lower bound
  follows since \(t-B\ge1/2\). The XX and XY cutoff errors have
  orders \(b\) and \(\sqrt{1-\zeta}\), respectively. The latter is
  absorbed by half the available \((1-\zeta)C/b\) plus a constant
  times b. The resulting convex combination has a strictly positive
  uniform lower bound for small b. For \(X\ge3\) the background
  alone is positive definite.
* B zero forces d zero and gives the transverse horizontal kernel.
  For positive u with B positive, the relative slope is positive
  for a node or focus. For a saddle the only possibly adverse B
  derivatives occur where \(1/B\ge1/b\) or where
  \(d/B=C/(bd)\), both dominating the fixed derivative bounds.
  Negative u follows by oddness. At zero the direct derivative is
  \(A=(d'+B(0)a'')/b\), equal to the printed expression because
  either \(B(0)=1\) or \(a''=0\). This intermediate factor is worth
  making explicit. I checked the fourth derivative independently.
  With \(s=d'(0)\) and \(c=B(0)\), the coefficient of \(u^2\)
  in \(K''\) is \(bs^2/c-5bks^2/2\). Differentiating the resulting
  fourth jet gives the lifted determinant and discriminant, divided
  by \((s/b)^2\), as \((4,-12),(18,9),(-2,9)\) for \(k=3,10,0\).
  I also reproduced these three values by exact rational polynomial
  expansion at \(b=10^{-6}\), a jet check only.
* For \(v=1/r\), the radial derivative is \(V-vV'\).
  Its second derivative in the radial Hessian is \(v^3(v-be)\).
  The positive constant \(C/(b\lambda^2)\) dominates all bounded
  terms in the first derivative on \(0<v\le4\) for small \(\lambda\).
  The inner extension can be prescribed by a positive second
  derivative of the specified integral and is quadratic near zero.
  The empty word uses just this construction.
* In a sector \(xX=1\) and \(xY=y/\lambda\) are affine. Their
  vanishing second derivatives cancel all terms besides
  \(xJ^t(\Hess\widetilde F)J\) in the product Hessian. On finite
  points \(x>0\) this is an invertible congruence up to positive
  scale. Writing \(S=\sqrt{1+\lambda^2Y^2}\), the constant in V
  contributes \(C(S-1)/(b\lambda^2)=CY^2/(b(S+1))\) after
  subtraction. The cubic contributes \((X-beS)^3/(6S^2)\).
  For fixed b both converge with four derivatives on the entire
  compact rectangle, including its infinity edge. The strict graph
  inequalities and simple tangency persist by compactness. The
  change to physical coordinates requires invertibility only at
  finite points, since the graph is uniformly away from \(X=0\)
  after b is fixed.
* Sectors can be chosen disjoint for every finite cyclic word by
  taking \(\lambda\) last. The original radial root lies inside the
  rectangle on every affected ray, and angular collars match the
  original radial graph exactly. Thus no second parabolic component
  occurs beyond the selected graph. For \(f=x\widetilde F\) the
  derivatives are \(\widetilde F-X\widetilde F_X-Y\widetilde F_Y\)
  and \(\widetilde F_Y/\lambda\); boundedness follows for each
  fixed construction. Pointwise shrinking tolerances in the fine
  topology preserve the exterior strict sign. Compact-open control
  alone suffices only for the selected disk.

## Earlier constructions and obstruction

The denominator in the rational construction cannot vanish since
on R zero, A positive or B positive is guaranteed. The identity
\(vB-P^4A=4RL^2\) gives the determinant cancellation, and the factor
F has order at least four at the contacts. The total correction has
order at least six. The determinant error near a contact is a small
multiple of R after shrinking its neighborhood. Elsewhere on the
boundary the positive \(FA(1-K'')\) term dominates errors bounded by
a constant times \(\epsilon\min(R/\epsilon,1)\). This covers the
empty word and is compatible with the isolated interior estimate.
The fourth jet argument has the required three independent conditions
in each bad case. The multiplier \(R^5\) preserves the boundary jets,
and the geometric denominator expansion converges with four derivatives
on the compact collar. The added harmonic leading term does not imply
that the entire polynomial parabolic locus is connected.

For the prescribed boundary the choices of \(\lambda\) distinguish
the saddle and the two positive types by the signs of
\(-2\lambda(\lambda+\kappa)\) and \(\lambda(9\lambda+8\kappa)\).
The plateau and two vanishing moments for the compactly supported
primitive are compatible. On its central interval \(P_w'=x\),
and outside it \(|P_w'|\le|x|\). The vertical cutoff and the
remaining h terms have the claimed bounds since h starts in degree
four. The collar coefficient extends smoothly by zero across each
marked point and vanishes with its gradient on the closed arcs.
Off the arcs one can take the collar thin before making the small
parameter smaller. This treats arbitrary fixed smooth disk boundaries
under the stated negative curvature requirement on the positive marks.

Finally the winding proof uses a proper gradient only in the added
obstruction. Its large level is compact and regular. The chosen outer
circle maps to the target circle with negative covering degree because
the gradient reverses orientation and preserves the sublevel side.
The conjugate term in the complex Hessian action dominates the trace
on the indefinite annulus, giving \(P_+-P_-=-d-1\). The bounded
gradient in the appendix avoids that properness hypothesis, as needed.
