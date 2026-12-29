# [1999-9](../../../catalog/1999/1999-9.json) · A support bound from simplex slices

**Candidate proof, 2026-12-29 UTC.** With \(d=n-1\ge2\), I claim an explicit uniform gap above \(1/n\) for the probability functional in [the shear note](03-shear.md). It transfers to every primitive tuple in \([M,2M)^n\) for large \(M\). This gives an independent check of the nonconcentration conclusion. A strengthening to a uniform gap above 0.30 for four generators uses a recent unverified preprint. The first unresolved issue for that strengthening is independent verification of the tetrahedron covering bound or a substitute. No catalog status change is proposed.

## Upper ideals have large mean height

The following cap comparison already appears in [Svoray, Lemma 4.2, pp. 16–17](https://arxiv.org/pdf/2612.15621). I derived it independently and the lead located this antecedent. I give the argument to make the dependence on covering density explicit.

Use \(s(x)=\sum x_i\) on the positive orthant, \(\Delta_d=\{x\ge0:s(x)\le1\}\). Let \(D\subset\Delta_d\) be a lower ideal of positive volume, a finite union of half-open boxes. Put \(q=|D|/|\Delta_d|\). Then
\[
\frac1{|D|}\int_D(1-s(x))\,dx\ \ge\
B_d(q):=\frac{1-(1-q)^{1+1/d}}{(d+1)q}.
\]
This bound is strictly decreasing as a function of \(q\), since it is the average of \((1-t)^{1/d}/d\) over \(0\le t\le q\).

Indeed, take the complement \(E=\Delta_d\setminus D\), an upper ideal relative to the simplex. At level \(s(x)=r\), project away the last coordinate, giving \(E_r\subset r\Delta_{d-1}\). This change from \(x\) to \((x_1,\ldots,x_{d-1},r)\) has unit Jacobian. For \(0\le r<r+t\le1\),
\[
E_{r+t}\supset E_r+t\Delta_{d-1}.
\]
Adding any point of the latter simplex to the first coordinates increases the last coordinate by the remaining nonnegative part of \(t\). By the Brunn–Minkowski inequality, whenever \(E_r\) has positive measure,
\[
b(r+t)\ge b(r)+t,\quad b(r)=\bigl(|E_r|/|\Delta_{d-1}|\bigr)^{1/(d-1)}.
\]
Only finite unions of polytopes up to boundaries are needed. The applicable version for bounded measurable sets is [R. J. Gardner, The Brunn–Minkowski inequality, Corollary 5.3](https://faculty.gardner.wwu.edu/gorizia12.pdf).

Compare to \(E^*=c e_1+(1-c)\Delta_d\), where \(c=1-(1-q)^{1/d}\). It has the same volume as \(E\), and its slice profile is \(b^*(r)=(r-c)_+\). If \(b>b^*\) anywhere, this remains true at every larger level. Thus the difference of the slice measures is first nonpositive and then nonnegative. Its integral is zero. Multiplying the difference by the decreasing weight \(1-r\) gives a nonpositive integral, by subtracting the weight at the crossing before integrating. Consequently
\[
\int_E(1-s)\le\int_{E^*}(1-s)=\frac{|\Delta_d|}{d+1}(1-c)^{d+1}.
\]
Subtracting from the integral over the simplex proves the claim. The argument gives the stronger stochastic comparison for every bounded decreasing weight.

## A uniform strict gap with no tetrahedron theorem

Scale a generic lattice so that the covering radius for \(\Delta_d\) is 1. Its minimizing fundamental cell is such a \(D\), and the left side above equals \(P(L)\). Thus \(q\) is the reciprocal of the covering density. There is a dimension-only upper bound on \(q\) strictly less than one.

Put \(C=2^{-d}\binom{2d}{d}>1\). The body \((\Delta_d-\Delta_d)/2\) has volume \(C|\Delta_d|\). In each orthant with \(k\) positive coordinates the unscaled difference body is a product of unit simplices of dimensions \(k,d-k\), since the positive and negative parts must each sum to at most one. Summing these volumes gives the formula. The strict inequality follows from \(\binom{2d}{d}=\sum_k\binom{d}{k}^2>\sum_k\binom{d}{k}\).

For any \(C^{-1/d}<\lambda<1\), the body \(\lambda(\Delta_d-\Delta_d)/2\) has volume exceeding \(|D|\). Reduction modulo the lattice therefore identifies two distinct points. Their difference \(v\) lies in \(L\setminus\{0\}\) and has positive and negative parts of sums at most \(\lambda\). Orient it so that \(s(v)>0\), possible on the generic set. The simplex \(v_++(1-\lambda)\Delta_d\) is disjoint from \(D\) since all its points dominate \(v\). Letting \(\lambda\downarrow C^{-1/d}\) gives
\[
P(L)\ge B_d(q)\ge B_d\bigl(1-(1-C^{-1/d})^d\bigr)>1/(d+1).
\]
Continuity of the covering radius and mean extends the bound to all lattices. The same estimate with an additive \(O_d(M^{-1/d})\) error holds for each individual primitive tuple in the stated box, without invoking lattice equidistribution. It need not hold with that error for extremely unbalanced tuples.

## Four generators

The published bound of M. Fu, F. Xue and C. Zong, [Lower Bounds on Lattice Covering Densities of Simplices, Theorem 1.1](https://arxiv.org/pdf/2202.06025), gives \(q\le18/25\). The preprint of F. Xue, [A criterion for lattice coverings and the lattice covering density of a tetrahedron, Theorem 1.2, p. 2](https://arxiv.org/pdf/2611.40050), claims \(q\le63/125\). Conditional on the latter,
\[
P(L)\ge\frac{1-(62/125)^{4/3}}{4(63/125)}>3/10.
\]
For instance \((62/125)^{1/3}<159/200\) by cubing, and \((62/125)(159/200)<1-(6/5)(63/125)\). The margin is fixed, so eventually every admitted tuple in the box has \(R>0.30\). The weaker positive-probability claim follows independently from continuity and full support at the rectangular lattice.

## Prior results and limitations

Y. Svoray, [A proof of Wilf’s conjecture and its equality case for (almost) every numerical semigroup, Theorem C, pp. 4 and 20](https://arxiv.org/pdf/2612.15621), and T. Tanaka, [A Kernel-Verified Strict Asymptotic Gap in Wilf’s Density, Fixed-Dimension Finiteness, and Refutation of Zhai’s Equality Question, abstract](https://hexagonmath.org/pdf/2612.01240v1), are December 2026 preprints claiming deterministic positive gaps in greater generality. Their proofs have not been checked here. The present argument is specific to the limiting directed-cell functional and its approximation when the generator scales permit it. Svoray’s cap comparison is prior work. The additional step here is to use the simplex covering density for the directed torus cells. No automated proof or numerical evidence is used.
