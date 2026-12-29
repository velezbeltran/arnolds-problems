# 2001-1 · A residue obstruction uniform in all quadratic terms

**29 December 2026 · candidate partial theorem.** This uses [the Wronskian test](10-wronskian.md) and [the pocket argument](10-pocket.md) to obstruct the last two possible affine totals, including singular examples. Put
\[
 F=\tfrac{67}{16}x^5+5x^4y+5xy^4+y^5,
 \qquad L=-3x^2y-15xy^2.
\]
There is a coefficient neighborhood of \((F,0,L)\) in homogeneous degrees \((5,4,3)\) such that **every quadratic and lower part** gives at most **twelve affine components** of the Hessian curve. This includes small quartic terms with no restriction on their translation class. The leading Hessian has four simple real directions throughout a sufficiently small neighborhood. The approach has no general exclusion for leading and cubic pairs failing the signed test below.

## The residue test

In the notation of 10-wronskian let \(D=A^3-B^2\), with \(A,B\) of degrees eight and twelve. Suppose the cubic matrix is generic and has eleven projective determinant ovals, with precisely twenty real direction roots. For any binary quartic \(P\),
\[
 \sum_{D(v)=0}P(v)\frac{A(v)}{B(v)}=0
\]
over the twenty-four complex projective roots. Indeed choose a chart avoiding roots at infinity, and take the sum of the residues of
\[
 \frac{P(2AB'-3A'B)}{D}\,dt .
\]
Its numerator has degree at most twenty-two. At each simple root its residue is \(-PA/B\) by differentiation. The summands are homogeneous of degree zero, giving the stated invariant identity.

The twenty real roots consist of ten pairs with matching signs of \(B\), with at most two cyclic sign switches by 10-wronskian. Thus a real quadratic \(S\) has the sign of \(A/B\) at each real root, by placing one linear factor in each switch gap, or using a signed definite quadratic if no switch occurs. We may reverse every sign by replacing \(A/B\) with a fixed nonzero real multiple \(\mu\) of it. Take \(P=S(s^2+t^2)\) in homogeneous direction coordinates \((s,t)\). All real terms are strictly positive.

Here is a limiting test. Suppose at a base matrix the discriminant is nonzero as a polynomial and has eight specified distinct roots, four real and four nonreal, with \(AB\ne0\) at all eight. Assume \(\mu<0\) at the four real ones. For a quadratic \(S\) put
\[
 T(S)=\sum_{\text{eight}}(s^2+t^2)\mu(v)S(v).
\]
If \(T\) is a strictly negative combination of the four real evaluations, there is **no** sequence of nearby generic matrices with eleven ovals. Indeed they need at least twenty real direction roots and can have no more by the four nonreal roots. Each real specified root therefore receives at least one real root of the sequence, even in case of multiplicity. Select one at each, and the four nonreal roots. Normalize the separating quadratics to coefficient norm one and take a convergent subsequence. The limit is nonpositive at each specified real root, and cannot vanish at all four. Hence the selected eight summands have strictly positive limiting sum. Each remaining summand is positive, a contradiction. This proof needs no assumption on the signs or separation of the other limiting roots.

## Eight distinguished roots

Fix an arbitrary quadratic term \(C\) and work at \(F+L+C\). In the chart \(v=(1,t)\) write \(q_v=D_v^2 C\). The directional cubic with homogenizing variable \(Z\) is
\[
 20(aX^3+3X^2Y+3cXY^2+dY^3)
 +6Z^2((-2t-5t^2)X+(-1-10t)Y)+q_v Z^3,
\]
where \(a=67/16+2t,\ c=t^2,\ d=2t+t^2\).
The leading Hessian is negative at the coordinate axes and positive at both \((1,1),(1,-1)\), so has exactly four simple real directions by [10-affine](10-affine.md). The binary cubic discriminant in direction is proportional to
\[
 a^2d^2-6acd+4ac^3+4d-3c^2
 =8t(t+2)(t+1/8)E(t),
\quad
 E=t^4+\tfrac{15}{32}t^3+\tfrac{345}{256}t^2+\tfrac{393}{128}t+4 .
\]
The eighth root is infinity. These roots are all distinct, with \(E\) supplying four nonreal ones by 10-affine. Each gives a singularity at \(Z=0\).

At a finite nonzero distinguished direction the spatial double root is \((1,u)\) with
\[
 u=\frac{c-ad}{2(d-c^2)}.
\]
This follows from eliminating \(u^2\) in the two partials. Put
\[
 k=c+du,\quad l=-2t-5t^2+(-1-10t)u.
\]
In the basis \(((1,u),(0,1))\), with new coordinates \((U,V)\), the terms involving \(U\) are \(U(60kV^2+6l Z^2)\). At the two coordinate directions choose the double root as first basis vector, the other coordinate axis as second, obtaining the same formula with \((k,l)=(1,-1),(1,-5)\), respectively.

At these directions \(A/B\) is a fixed nonzero real multiple of \(1/(kl)\) whenever \(kl\ne0\). To check this, scale \((V,Z)\) by a common scalar and divide the cubic by its square. The invariant weights in [Fisher, Theorem 4.4](https://arxiv.org/pdf/math/0610318#page=9) leave the two invariants unchanged. Taking the scalar to zero leaves just the displayed terms involving \(U\). Separate scalings of \(V,Z\) give the proportionality. The invariants for \(U(V^2+Z^2)\) are nonzero, for instance by direct substitution in the Hessian-pencil identity in Fisher §7.2, which gives \(H=4U(V^2+Z^2)\), \(c_4=16,c_6=64\). All basis determinants were ±1. Normalize \(\mu\) to be \(1/(kl)\) at the distinguished directions.

The four real products in order \(0,\infty,-2,-1/8\) are
\[
 -1,\quad-5,\quad-147/2,\quad-651/4096.
\]
Thus all four real nodes at infinity have indefinite quadratic term. The remaining calculation can be done in \(\mathbb Q[t]/(E)\). In particular \(2(d-c^2)\) and \(kl\) are units there. For \(j=0,1,2\), take the trace of multiplication by \(t^j(1+t^2)/(kl)\) and add the real contributions. The resulting values on \((s^2,st,t^2)\) are
\[
 \frac{1}{43250764578385}
 (-317980395126080,\quad31824038540800,\quad -51724363236032).
\]
This is a strictly negative combination of evaluations at the indicated four real directions. Indeed use coefficient \(-2\) at \(-1/8\), solve the middle entry for the coefficient at \(-2\), and the two remaining coefficients at the axes are strictly negative. The [exact check](../experiments/10-residues.py) performs the arithmetic with fractions.

## Nonvanishing for every quadratic

If \(D\) vanished identically, at every distinguished real direction there would have to be another singularity besides the one at infinity. Otherwise the ordinary node persists as the unique candidate locally for a singularity by compactness and the implicit function theorem on the spatial gradient. Its critical value has nonzero direction derivative by the simplicity of the binary discriminant, so singularity cannot persist. The remaining singularity would be affine, since a nonzero binary cubic has at most one multiple root.

In the coordinates above the affine equation has the form
\[
 U(60kV^2+6l)+bV^3+eV+q_v=0.
\]
An affine singularity therefore forces \(V^2=-l/(10k)\) and \(q_v=-bV^3-eV\). In particular all four \(q_v^2\) would be rational. At the first three directions the corresponding values of \(q_v\), up to sign, would be
\[
 \frac{2(67/16)}{\sqrt{10}},\qquad
 \frac{10}{\sqrt2},\qquad 114\sqrt{147/320}.
\]
For the last of these use \(V=Y+X/8, U=X\). The three numbers are nonzero rational multiples of \(\sqrt{10},\sqrt2,\sqrt{15}\), respectively. Evaluation of a quadratic at \(-1/8\) is a rational linear combination of the three preceding evaluations with every coefficient nonzero. Its square therefore has three nonzero irrational terms with distinct squarefree parts \(5,6,30\), impossible by linear independence of the multiquadratic basis. This proves nonvanishing.

## From projective to affine and uniformity

For this fixed \(C\), the limiting residue test excludes eleven projective ovals on nearby generic matrices. Suppose there were thirteen affine components arbitrarily nearby. By the irreducibility and interpolation argument of [06-singular](06-singular.md) and [10-affine](10-affine.md), one can smooth to generic cubic matrices retaining at least nine compact components and four unbounded ones. The infinity points are transverse and retain the matched matrix signs. Hence all four must lie on one oval, since otherwise the projective count would be at least eleven.

Use the missing direction and the real lift over the pocket from [10-pocket](10-pocket.md). Its hypotheses persist because at the limit the directional discriminant is nonzero and a split directional cubic with three roots in the outer gap can be chosen smooth. At the two boundary extrema the limiting normal derivative vanishes and the full limiting angle function has a saddle. Indeed both points are among the four indefinite nodes just computed. The boundary restriction is Morse there. Consequently at the maximum there are points on **either** side of the boundary with strictly larger lifted angle nearby, and at the minimum there are points on either side with strictly smaller angle. This follows from the indefinite Hessian and a transverse vector of the opposite sign to the tangential second derivative. These strict comparisons persist in both collars for nearby matrices. The comparisons use only a local lift at each fold and the boundary lift missing the chosen direction. They do not require a limiting smooth pocket. The two extrema on the nearby pocket surface therefore occur in the interior, costing at least twenty-two real direction roots as in 10-pocket. Only twenty are available. This contradiction proves the local affine bound.

Finally if the quadratic coefficients are unbounded along a proposed counterexample sequence, rescale space by \(r=\|C\|^{1/3}\) and divide the potential by \(r^5\). After taking a subsequence the limit is \(F+C_*\) with unit quadratic norm. Its directional discriminant is a nonzero multiple of \(\Delta^2 q_*^4\), where \(\Delta\) is the binary cubic discriminant above. Indeed the directional cubic is split into a binary part and a pure \(Z^3\) term. Taking the resultant of the three partials first extracts the fourth power of the pure coefficient and then the square of the binary resultant by multiplicativity in \(Z^2\). This leaves at most sixteen real roots, contradicting the eighteen needed for thirteen by 06-singular. Bounded quadratic coefficients have a convergent subsequence covered by the fixed-\(C\) proof. This establishes the asserted uniform neighborhood.
