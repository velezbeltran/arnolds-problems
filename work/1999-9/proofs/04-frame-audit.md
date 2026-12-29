# [1999-9](../../../catalog/1999/1999-9.json) · Checking the effective estimate

**Proof audit and candidate refinement, 2026-12-29 UTC.** With \(d\ge2,\ n=d+1,\ T=M^{1/d}\), sample ordered primitive tuples uniformly in \(M[1,2)^n\). I checked the argument of [02-effective-law](../attempts/02-effective-law.md), using its notation and equation numbers. I found no breakdown in the stated Lipschitz-test estimate. Retaining exact index factors gives an apparent rate \(O_d(\log(2T)/T)\) for tests of bounded Lipschitz norm at most one. Independent checking of that refinement remains pending. No numerical tests enter the proof.

## Initial sieve and parametrization

In the [starting sieve](../attempts/02-primitive-frames.md), the large-prime induction uses only the first \(d-1\) rows **of the square block** \(B\), a \((d-1)\)-by-\(d\) rectangle. If \(B\) loses at least two ranks modulo some \(p>T\), this rectangle loses rank at that prime. Filling the other \(2d\) entries after induction gives \(O(T^{(d-1)d-1+2d})=O(T^{N-1})\). For a nonsingular \(B\) and rank loss one, \(p\mid\det B\) leaves boundedly many choices with \(p>T\), and the last column must lie in one proper linear hyperplane mod \(p\). Each line in a transverse coordinate contributes \(O(1)\) points, including for translated bounded boxes. For \(d=1\) the same divisibility argument works with \(B\ne0\). Rationally singular square blocks already have the required bound. Small-prime products and the \(O(1/P)\) normalized middle tail therefore justify the qualitative sieve.

At fixed \(C\) the substitution \(b=Cv\) has Jacobian \(s\), and \(t=(sv,s)\) has Jacobian \(s^d\) relative to \(dv\,ds\). This cancels \(s^{d-1}\) from the disintegration of \(dC\). As a check, multiplying the frame by \(T\) scales the tuple by \(T^d\), giving \(T^N=M^n\). An index-\(g\) sublattice of \(\Lambda_a\) yields exactly one positive-orientation orbit, with forced integral last column. Accounting for negative orientations a second time would give a factor-of-two error. The determinant in (4) must stay away from infinity for its norm conclusion, which holds on the enlarged compact \(t\)-box. In (6) the exponent of \(\ell\) after summation is \(J/2-(d+1/2)d^2-3/2>0\). On the quotient the inverse-norm moment follows from the short-vector count since \(d>3/2\).

## Index tail and logarithmic refinement

Write \(N_d(g)=g^{d-1}H_d(g)\). The lifting recurrence of §4 gives
\[
 H_1=1,\qquad H_d(g)=\sum_{m\mid g}m^{1-d}H_{d-1}(g/m).
\]
Indeed use the convolution of the functions \(a\mapsto a^{-j}\), \(0\le j<d\), obtained by normalizing that recurrence, and reorder the factors. In particular \(H_d(g)\le\sigma_{-1}(g)\prod_{j=2}^{d-1}\zeta(j)\), with \(\sigma_{-1}(g)=\sum_{m\mid g}1/m\). Thus (7) costs \(T^N g^{-2}H_d(g)\) up to a dimension constant, even if \(M/g\in[1/2,1]\).

For (8) it matters that the content of a shortest vector be taken **in \(\Lambda_a\)**. For example \(a=(3,4,5)\) has \((5,0)\) primitive in the modular kernel despite content five in the coordinate lattice. The lift \((5,0,-3)\) is primitive. In general a divisor of all lifted entries would divide inside the kernel. Taking a shortest vector \(mh\) in the index-\(g\) sublattice ensures that \(m\) equals the order of \(h\) modulo it. The lifted \(h\) has height \(O_d(\delta T/m)\) and the normals have size \(A=M/g\ge T\) for \(g\le T\). For each height \(l\), primitivity permits an onto congruence mod \(l\), even when no single coefficient is a unit. The \(O_d(A^d/l)\) count therefore applies. Summing over heights and over compatible lifts gives the short-vector bound
\[
 \ll_d A^d(\delta T)^d\sum_{m\mid g}m^{-d}m^{d-1}N_{d-1}(g/m)
 =\delta^d T^N g^{-2} H_d(g)
\]
up to the constant. Dyadic integration of (6) proves the corresponding (8). Trying to extend the height argument indiscriminately to \(g>T\) can fail. For \(d=2,\ g=M,\ a=(1,1,1)\) and \(h=(l,-l+1,-1)\) the normal \(a\) is counted for all \(l\) whereas \(A^d/l=1/l\). The proof correctly switches to (7).

In (10), integration of each cube carries the factor \(k^{-N}\) because its volume is \((k/T)^N\). For each residue class the cubes tile all space. A good pair is controlled from either endpoint using multiplicative comparability of the inverse norms and weights. The geometry in (11) uses distance to the boundary in tuple coordinates, so the strip is of measure \(O_d(u\|G^{-1}\|)\) at fixed \(G\), including when this upper bound exceeds one. Singular bad centers contribute zero. For bad centers over \(\Omega\) with \(g\le T\) use (8) and \(1\ll_d(k/T)\|C^{-1}\|\). For \(g>T\) the orbit weights sum to one independently of any inverse norm. This separation also controls the omitted Möbius tail, since at most \(\tau(g)\) squarefree divisors occur.

To total the errors use
\[
 \sum_{g\le X}\sigma_{-1}(g)^2\ll X,\qquad
 \sum_{g\le X}\tau(g)\sigma_{-1}(g)\ll X\log(2X).
\]
The first follows by expanding both sums of divisors and bounding by \(X\sum_{r,s}1/(rs\,\mathrm{lcm}(r,s))\), finite after separating their gcd. The second follows from \(\tau(rs)\le\tau(r)\tau(s)\), summing \(\tau(s)\) up to \(X/r\) and using \(\sum_r\tau(r)/r^2=\zeta(2)^2\). For squarefree \(k\),
\(\beta(k)\le k^{-2}\prod_{p\mid k}(1-1/p)^{-1}\le\zeta(2)k^{-2}\sigma_{-1}(k)\).
Consequently the integrated errors and small-index bad centers cost at most a constant times
\[
 T^{-1}\sum_{k\le T} k\beta(k)+
 T^{-1}\sum_{g\le T}g^{-1}\sigma_{-1}(g)^2\ll T^{-1}\log(2T).
\]
The other tails are bounded by a constant times \(\sum_{g>T}g^{-2}\tau(g)\sigma_{-1}(g)\ll T^{-1}\log(2T)\) by dyadic summation. The exact conductor correction is \(O_d(T^{-1})\). This yields the proposed improvement for Lipschitz tests. An indicator of a threshold still requires a separate concentration bound.

## Optional removal of the preliminary sieve

For a direct normalization, first restrict the nonnegative function \(\mathbf1_{t\in\Omega} W(C)(1+\|C^{-1}\|)\) to frames of norm at most \(B\). On this bounded set its nonzero part has determinant at least one, bounded inverse norm, and piecewise continuous integrand with null discontinuity set. Ordinary Riemann sums over **all** frames tend to its integral at each fixed \(B\). By (7)–(8) the \(g\le T\) contribution is uniformly bounded independently of \(B\). The \(g>T\) contribution tends to zero for each fixed \(B\) by (7) with a constant depending on \(B\). Monotone convergence therefore proves the needed integrability. The same works on the enlarged positive box, or use (3) and comparability there. Orbit summation now gives finite invariant quotient mass. Apply (10) and Möbius summation with \(f=1\) to identify its normalization by the elementary count of primitive tuples. This avoids any separate homogeneous-space tightness or qualitative sieve assumption.
