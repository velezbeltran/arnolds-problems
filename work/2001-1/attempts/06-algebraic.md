# [2001-1](../../../catalog/2001/2001-1.json), printed p. 138 · Singular equations for global graphs

**29 December 2026. Candidate bound.** On a global real \(C^2\) graph \(z=g(x,y)\) satisfying some nonzero polynomial equation of total degree at most \(d\ge2\), the number of connected components of the full affine zero set of the Hessian determinant \(H_g\) is at most
\[
 d(4d-4)(5d-4).
\]
The order \(d^3\) matches the lower construction in [07-algebraic](07-algebraic.md). The optimal constant and finite maxima remain unresolved. The upper argument here sharpens that note's Milnor estimate by working only on the curves that meet a regular locus. It allows a graph passing through singular points of a reducible implicit equation, without a separate semialgebraicity assumption. It does not count surfaces over arbitrary chosen open subdomains.

## Reducing to two levels

As in [07-algebraic](07-algebraic.md), use a squarefree equation \(F=0\) with all factors depending on \(z\). The omitted factors independent of \(z\) vanish on a proper plane algebraic set and continuity extends the reduced equation. Write \(B\) for the bordered Hessian determinant of \(F\), the determinant with blocks \(D^2F,\nabla F,(\nabla F)^T,0\). On the graph,
\[
 B=-F_z^4 H_g,\qquad \nabla F=F_z(-g_x,-g_y,1).
\]
For the first identity change the ordered basis to the two graph tangent vectors followed by the vertical unit vector. The top tangent block is \(-F_z D^2g\) and the border first two entries are zero. Note \(\deg B\le4d-6\).

Unless \(H_g\equiv0\), take one representative of each of any finite selection of components of its zero set. In a closed disk also containing a point with \(H_g\ne0\) in its interior, disjoint relatively open neighborhoods separate these representatives with no zeros on their relative boundaries. For completeness partition the compact zero set in the disk by finite chains of steps shorter than \(1/j\) in that set. There are only finitely many classes for each \(j\), separated by at least \(1/j\). The nested classes of any point have connected intersection, since a disconnection would give two separated neighborhoods containing every sufficiently late class and both meeting it. Thus a single sufficiently large \(j\) separates the selected representatives. Thicken the classes slightly inside the disk, keeping closures disjoint and avoiding a neighborhood of the chosen nonzero point.

For every sufficiently small \(\epsilon>0\) both levels \(H_g=\pm\epsilon\) avoid these relative boundaries. Each selected neighborhood has an interior witness on one of those levels with \(F_z\ne0\). Indeed follow the segment from the representative to a point near the specified nonzero point avoiding the zero set of the nonzero polynomial \(\operatorname{Res}_z(F,F_z)\) at its far end. Up to the first exit from the neighborhood, after the last zero of \(H_g\), an open initial interval avoids the resultant because the segment has only finitely many resultant zeros. Continuity gives every sufficiently small level of the appropriate sign in that interval. The original disk contains the representatives in its interior.

By Sard choose such an \(\epsilon\) for which both signs are regular values of \(-B/F_z^4\) on the smooth real affine surface \(F=0,\ F_z\ne0\). This is a smooth rational map there even if \(g\) is only \(C^2\). Choose a slightly smaller common disk still containing all witnesses, meeting both regular level curves transversally over its circle, by Sard for the squared radius. The levels on this smaller disk still cannot join distinct representatives' neighborhoods within the graph.

## A polar count that charges the missing endpoints

Fix one sign, \(P=B\pm\epsilon F_z^4\), of degree at most \(e=4d-4\). Retain just the complex projective closures of irreducible curve components of \(F=P=0\) meeting the real transverse locus \(F_z\ne0\). Transversality means independence of the two gradients. These components have total degree at most \(de\) by Bézout, even if common surface factors occur elsewhere. In fact divide out the common factors first, since none can vanish at a transverse point. Each retained component is real by smoothness at a real point. Pass to the disjoint normalizations. Their real loci are compact one-manifolds and above the transverse affine points normalization is one-to-one and locally an isomorphism. The general normalization facts used here are the same as in the article, e.g. [Stacks, Section 53.2](https://stacks.math.columbia.edu/tag/0BY4).

Choose a generic linear form with constant gradient \(v\) in three variables, nonconstant on each retained curve. Then
\[
 J=(\nabla F\times\nabla P)\cdot v
\]
vanishes identically on none of them, since it differentiates the form along a nonzero tangent. On the normalizations its homogenization has at most \(de(d+e-2)\) zeros with multiplicity by Bézout (degree of the pulled back hyperplane bundle equals the degree of the curve). Count only circles and open arcs lying on the graph over the **open** smaller disk, with \(F_z\ne0\). This is an open subset of the normalized real transverse locus, by the implicit function theorem. Its closure maps to finite affine points since the graph over the closed disk is compact. The graph is closed there, so any limiting point over the open disk with \(F_z\ne0\) is still transverse by choice of \(\epsilon\) and belongs to the counted open subset.

* Each complete circle costs two distinct zeros of \(J\) by the extrema of the chosen linear form.
* At an arc end over \(F_z=0\), the gradient of \(F\) vanishes by the graph identity. The gradient of \(P\) vanishes too because every term in \(B\) has two gradient factors. Thus \(J\) vanishes to order at least two on each such normalized branch, enough for both possible real ends on that branch, even if both ends belong to the same arc.
* Every other arc end lies over the disk boundary. There are at most \(2de\) of these by Bézout with the cylinder and transversality. If a retained curve lies entirely on the cylinder it contributes no part over the open disk and can be omitted before counting. At a transverse boundary point only one real side lies inside.

Thus twice the number of these components is at most \(de(d+e-2)+2de=de(d+e)\). Each witness belongs to one such component and disjoint neighborhoods require distinct components. Summing over both signs proves the stated bound. When \(H_g\equiv0\) the whole plane gives just one component.

**Remaining check.** The endpoint multiplicities are counted on the smooth normalizations of only the specified curves, so the argument never needs a finite polar intersection on the entire singular locus. Reviewers 09 and 10 independently checked this reduction.

## The rational and odd-root subclasses

**Candidate bounds with global \(C^2\) extensions.** For rational functions \(g=P/Q\), require \(\deg P,\deg Q\le d\), \(Q\not\equiv0\), and a global \(C^2\) extension across any denominator zeros. For odd roots \(g=P^{1/m}\), require \(\deg P\le d\) and odd \(m\ge1\), and assume \(g\) is \(C^2\) everywhere. The maximum number of compact components and the maximum total count are both of order \(d^2\) in either class. The lower estimate for both is \(2d^2-O(d^{5/4})\) regular ovals, uniform even if \(m\) varies with \(d\). The upper estimates for all components are \((25/2)d^2+O(d)\) and \((9/2)d^2+O(d)\), respectively. The estimates hold also when the implicit graph equation must have total degree at most \(d\), with \(m\le d\) for the latter. They leave the leading constants undetermined.

For the rational case let \(U=Q\nabla P-P\nabla Q\). Off \(Q=0\),
\[
 Q^3D^2g=Q(QD^2P-PD^2Q)-U(\nabla Q)^T-(\nabla Q)U^T .
\]
Modulo \(Q\) the right side is \(2P\nabla Q(\nabla Q)^T\), so its determinant is divisible by \(Q\). Thus \(Q^5 H_g=A\) for a polynomial \(A\) of degree at most \(2\deg P+3\deg Q-4\le5d-4\) for nonzero \(P\), since each matrix entry before taking the determinant has degree at most \(\deg P+2\deg Q-2\). For odd roots with \(P\not\equiv0\), off \(P=0\) differentiation gives
\[
 m^2 P^{3-2/m} H_g=A=P H_P-(1-1/m)(\nabla P)^T\operatorname{adj}(D^2P)\nabla P ,
\]
where the power uses the real odd root and \(\deg A\le 3d-4\).

If \(A\equiv0\) or the odd-root radicand is identically zero, continuity gives the entire plane. Otherwise write \(|H_g|\) on the dense complement of all factors as a positive constant times the product of absolute values of distinct irreducible real polynomials with nonzero rational exponents by combining equal factors. Let \(N,D\) be the products of the distinct factors with positive and negative exponents respectively, each factor used once, empty products one. Then \(\deg N\le\deg A\). Every real zero of \(D\) lies on \(N=0\) since otherwise \(|H_g|\) would diverge nearby. By coprimality this exceptional set is finite (Bézout). Off \(D=0\), the zero set of \(H_g\) is exactly \(N=0\) by continuity. Each nonisolated real point of \(N=0\) in the exceptional set is a limit of such zeros, hence also a zero. Deleting some isolated singleton components can only decrease the count. The normalization bound in the paper applied to each factor of \(N\) gives at most \((\deg N)^2/2+O(\deg N)\) components, proving both estimates.

For the lower estimates use the article's ordered-height construction at the largest even degree \(r\le d\), first with a polynomial of degree \(r-2\). Add a sufficiently small positive multiple of \((x^2+y^2)^{r/2}\), retaining all the selected regular compact ovals by persistence. Call the resulting polynomial \(p\), which is bounded below. For any fixed \(m\) and \(\epsilon\to0^+\),
\[
 \frac{m}{\epsilon}\big((1+\epsilon p)^{1/m}-1\big)\longrightarrow p
\]
smoothly on compact subsets. Since \(1+\epsilon p>0\) globally for sufficiently small \(\epsilon\), the odd root is globally smooth. The affine rescaling in the dependent variable does not change Hessian zeros, so this gives the lower estimate, with \(\epsilon\) allowed to depend on \(d,m\). For the rational case \(p/(1+\epsilon(x^2+y^2))\) tends smoothly to \(p\) on compact sets and has everywhere positive denominator. Avoiding finitely many choices of \(\epsilon\) prevents cancellation of the irreducible quadratic denominator. For \(d\ge3\) the displayed equations for both examples obey the claimed total-degree cap when \(m\le d\).
