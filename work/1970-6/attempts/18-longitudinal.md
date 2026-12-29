# [1970-6](../../../catalog/1970/1970-6.json) · Shear limit when every shorter wave is longitudinal

29 December 2026. **Candidate extension of [18-first-scale](18-first-scale.md).** For the stream \(A(\cos u+c\cos v)\) with independent equal-length waves \(p,q\) on a fixed flat torus, let \(\lambda=|p|^2\), \(d=|p\cdot q|/\lambda\), choose the sign of \(q\) to make its dot product nonnegative, and write \(T_1\) for the first time conjugate to zero. Suppose every nonzero reciprocal vector shorter than \(p\) is parallel to \(p\), including the possibility that there is none. Except when \(p,q\) form a basis and \(d=1/2\), I obtain
\[
 |A\det(p,q)| T_1\asymp c^{-1}\qquad(c\downarrow0).
\]
The constants may depend on the fixed torus and waves. This uses the upper construction of [18-pulse](18-pulse.md) and [17-pulse](17-pulse.md). The excluded case requires a different leading angular estimate.

## Geometry

For a reciprocal vector \(k=a p+\tau q\) with \(\tau\notin\mathbb Z\), subtract integral multiples of \(p,q\) so both coefficients have absolute value at most \(1/2\). This would give a nonlongitudinal vector with squared length at most \((1+d)\lambda/2<\lambda\). Thus \(\tau\) is always integral, and the reciprocal lattice has basis \(p/g,q\) for some positive integer \(g\), by choosing the primitive vector on the first line. Consequently the phase rectangle has periods \(2\pi g,2\pi\). Testing \(q-p/g\) shows \(d\le1/(2g)\). Conversely this condition precludes shorter transverse waves, by the norm formula for \(\tau=\pm1\) and the perpendicular component for \(|\tau|\ge2\). Among modes not constant in \(v\), equality occurs for \(\pm q\), and also \(\pm(q-p/g)\) at \(d=1/(2g)\).

Use the rescaling of [18-shear](18-shear.md), \(\varepsilon=\sqrt c\), scaled time \(|A\det(p,q)|\varepsilon\) times physical time with reversal as needed, \(X=(\sin u/\varepsilon)\partial_v-\varepsilon\sin v\,\partial_u\). Relative to phase probability measure the index has positive factor times
\[
 \int D_d(h)-\operatorname{Re}\langle h,Xf\rangle\,dt,\qquad
 h=(\partial_t+X)f,\quad D_d(h)=\int(|h_u|^2+|h_v|^2+2d\operatorname{Re}(h_u\overline{h_v})) .
\]
The upper bound follows by lifting the orthogonal pulse from the standard phase torus. The test reflected in the \(u\) coordinate with simultaneous time reversal has the same index with the cross term negated, so at least one is negative.

## Changes in the lower proof

Suppose \(1\le L=o(\varepsilon^{-1})\) in scaled time. Use the sharper addendum in 18-first-scale, including the normalization, the averaged splitting into high and low temporal families, and the cutoff \(\Omega=\varepsilon^{-2\beta}\) there. The high-family estimates and comparison (1) there apply directly. Indeed [18-shear](18-shear.md) already includes \(d\) in the localization identity, the fast rotation inequality and the boundary calculation. Its rectangular cover can have common period \(2\pi g\), with repetition in \(v\), or use the physical phase rectangle. There are a fixed \(2g\) layers, with identical estimates. The potential estimates near the saddles, rotations and centers depend on the transport only. We spell out the changes for the low family. In frequency notation write \(H=\widehat h=P+R\), with \(P\) the projection onto the transverse equal-length modes listed above.

### Angular constants and longitudinal modes

In the lower energy estimate retain the angular-average penalty on the whole fixed region \(B_\delta\) of exterior rotation angles with action coordinate \(p_*\) satisfying \(|\sin p_*|>\delta\), for a sufficiently small fixed \(\delta>0\). All these orbits stay away from the layers for small \(\varepsilon\), and the linear and quadratic multiplier estimates elsewhere are unaffected. With \(\Pi_\varepsilon\) denoting orbit average we have
\[
 D_d(H)-\|H\|^2+\|\Pi_\varepsilon H\|_{L^2(B_\delta)}^2
 \ge c_\delta\|R\|_{H^1}^2-C_\delta\varepsilon^4\|P\|^2 . \tag{1}
\]
Indeed let \(U\) be the \(v\)-average in ordinary phase coordinates, and put \(W=R-U\). Off the listed transverse modes the transverse Fourier gap controls \(\|W\|_{H^1}^2\). The longitudinal contribution is \(\|U'\|^2-\|U\|^2\). In action-angle coordinates on \(B_\delta\) the chart differs from the identity by \(O_\delta(\varepsilon^2)\) in \(C^1\) by expansion (4) of 18-shear. Thus the orbit average differs from \(U(p_*)\) in \(L^2\) by \(O_\delta(\varepsilon^2)\|H\|_{H^1}\), by interpolation along the straight coordinate displacement with bounded Jacobians. Its squared norm is at least \((1-\eta)\|U\|_{B_\delta}^2-C_{\eta,\delta}\varepsilon^4\|H\|_{H^1}^2\). Since \(U\) has zero global mean, \(\|U\|_\infty\le C_g\|U'\|_2\). Taking \(\delta,\eta\) sufficiently small absorbs the missed region and the \(\eta\) loss into \(\|U'\|^2\), giving (1).

### Resonant trace bounds

Translation \(u\mapsto u+2\pi\) commutes with \(X\) and is unitary for the gradient form. Split by its finitely many characters. If \(g\ge2\), the exceptional transverse pair belongs to characters different from those of \(\pm q\). A given sector therefore contains at most one pair of the form
\[
 P=A_1\sin(v-ku)+B_1\cos(v-ku),\qquad k=0\ \text{or}\ 1/g.
\]
This includes a sector containing only one exponential. On the two resonance graphs \(\pm u(v)\) of 18-first-scale, with \(u(v)\) positive and even, use \(\nu=|\omega|>0\), \(s'=[2(E+\cos v)-\varepsilon^2(E+\cos v)^2]^{-1/2}\) and \(\nu s(\pi)=\pi\). Adding the two resonant integrals kills the \(A_1\) term by inversion. The real part of the scalar multiplying \(B_1\) is
\(4\int_0^\pi\cos v\cos(ku(v))\cos(\nu s)s'\,dv\).
Subtracting kills \(B_1\). The imaginary part multiplying \(A_1\) has magnitude
\(4\int_0^\pi\sin v\cos(ku(v))\sin(\nu s)s'\,dv\).
These are lower bounds on the moduli of the respective multipliers even for complex \(A_1,B_1\). For \(\nu\le1\) the second is at least a fixed fraction of its \(k=0\) value as \(u(v)=O(\varepsilon)\). In the first, replacing \(\cos(ku)\) by 1 costs \(O(\varepsilon^2)\) since \(u^2\lesssim\varepsilon^2(E+\cos v)\). For \(1\le\nu\le\Omega\), \(s'\asymp1/\nu,\ u=O(\varepsilon\nu)\) and the corresponding absolute errors are \(o(1/\nu)\) uniformly. The original lower bounds and all estimates on the sum and difference of residual integrals survive. Summing over sectors gives
\[
 \|P\|\le C\max(1,\nu^{-3/2})\|R\|_{H^1} . \tag{2}
\]

### Cancellation and conclusion

The first-order multiplier \(P_{\rm orb}/n\) on nonconstant orbit modes of order \(n\), on the truncated region of 18-first-scale, changes sign under translation by \((\pi,\pi)\), which reverses transport. That region and the discarded saddle strips are invariant. Every complex exponential in the transverse list is an eigenvector of this translation, so every diagonal pairing vanishes. Cross terms between \(q\) and \(q-p/g\), including signs, vanish by the \(2\pi\) translation in \(u\). Between any exponential and its conjugate, the pairing is zero by skew symmetry for the **bilinear** integral, since the two opposite angular multipliers sum to zero. This also handles \(g=2\). Thus the linear term on \(P\) cancels exactly. Moreover \(\int P_{\rm orb}^2 |P|^2\le C\varepsilon\|P\|^2\) since the transverse list has bounded dimension.

Substitute (1) and (2) into the proof of (9) in 18-first-scale. For the low family this yields the same estimate \(\mathcal R\le C\varepsilon\sum\mathbb E\int_{|\omega|\le b_0/\log(1/\varepsilon)}\omega^2\|P\|^2\,d\omega+O(\varepsilon^4)\), where \(\mathcal R\) sums the integrated squared \(H^1\) norms of \(R\). The same normalization supplies total \(P\) mass bounded above and away from zero. The part with \(|\omega|\ge a/L\) is absorbed by (2) since \(\varepsilon L=o(1)\). Thus \(\mathcal R=O(\varepsilon L^{-2}+\varepsilon^4)\), and (2) gives mass \(o(1)\) above \(a/L\). Below it temporal support bounds the mass by \(Ca\) times the total for fixed small \(a>0\), a contradiction. This proves the proposed lower extension. For \(g=1,d=1/2\), the two pairs belong to the same sector, so both the separate trace estimates and the asserted cross cancellation require replacement.
