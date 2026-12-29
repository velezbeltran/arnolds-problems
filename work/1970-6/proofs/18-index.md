# [1970-6](../../../catalog/1970/1970-6.json) · From harmonic inequalities to all finite endpoints

29 December 2026. **Independent conditional audit.** For the square torus of periods \(2\pi\), \(H=\cos x+\cos y,\ U=X_H=(-H_y,H_x),\ L=U\cdot\nabla\), the sufficient hypothesis is
\[
 \|\nabla h\|_2^2-\operatorname{Re}\langle h,Lf\rangle\ge0,\qquad
 h=(i\omega+L)f
 \tag{1}
\]
for smooth complex mean-zero \(f\) and almost every real \(\omega\), with a common exceptional null set. Under (1) no two distinct times along this geodesic are conjugate. I find no functional-analytic gap in this implication. Checking the component inequalities, in particular the [odd finite-dimensional test](../attempts/20-trace.md), is a separate obligation. This argument does not require strict inequalities on every frequency or a uniform spectral gap.

## Harmonic accounting

Use probability area \(dx\,dy/(4\pi^2)\) for integration, keeping the bracket from ordinary Euclidean area. Set \(p=\pi/2,\ a=|H|/2,\ K\) the quarter period, \(E=-aK_a,\ g=p/K\). In each cell use flow time \(\tau\) and \(\theta=g\tau\). Then \(dx\,dy=2|da|\,d\tau\). Relative to angular average each cell has radial measure
\[
 \frac{Ka}{2p^2 E}dK=\frac{Ka}{2p^2}d(-\log a)=\frac{dI}{2\pi},
\]
where \(2\pi I\) is enclosed physical area. Normalizing just one cell to one doubles this measure. In \(s=(x+y)/2,\ t=(x-y)/2\) physical gradient squared is \((|h_s|^2+|h_t|^2)/2\). These conventions reconcile [17-seam](../attempts/17-seam.md), [20-disk](../attempts/20-disk.md) and [19-odd-low](../attempts/19-odd-low.md).

With angular modes \(e^{-in\theta}\), \(h_n=i(\omega-ng)f_n\). Hence the subtracted term in (1) integrates the sum of \(ng|h_n|^2/(ng-\omega)\). Equivalently from \(Q_1(h)\) subtract \(K|h_n|^2/(np/\omega-K)\) for \(\omega\ne0\), **including** \(n=0\) where this multiplier is \(-1\). In the original expression the \(n=0\) potential vanishes. Ordinary resonances \(K_n=np/\omega>p\) are measure zero and \(h_n(K_n)=0\). Smooth inputs give absolute integrability by Cauchy on \(h,Lf\) before cancellation. At \(\omega=0\) use \(Q_1(Lf)\ge0\). Simultaneous conjugation of input and output changes the frequency sign and reverses angular indices, explaining the alternate convention in 20-disk.

For the stronger \(H^1\) output formulation the same series is absolutely integrable at each fixed \(\omega\ne0\) under all regular resonant zeros. Indeed each coefficient is \(H^1_{\rm loc}\) for \(p<K<\infty\) by smooth charts, so the trace is defined. Use estimates (1)–(3) of [16-symmetric](../attempts/16-symmetric.md). For \(|K-K_n|\ge1/2\) the absolute multiplier is at most \(1+2K\), integrable against \(|h|^2\) with the stated measure. On the two sides of the remaining poles with \(K_n>p+1\), one-dimensional Hardy and bounded radial density ratios bound the sum of squared multipliers times \(|h_n|^2\) in integral by a constant times the integral of \(K^2|\partial_K h|^2\) there, using Parseval. This is finite by the coordinate estimate. The finitely many remaining interior poles use small regular charts. A center resonance \(K_n=p\) has \(n\ne0\) and is covered by \(\int_p^{p+1}\sum n^2|h_n|^2/(K-p)\,dK\lesssim\|\nabla h\|_2^2\) from the angular estimate. No point trace at the center is needed. The separatrix has zero area, but the two sides must have matching Sobolev traces wherever a global symmetry or integration by parts is used. No assertion that every such output lies in the range is needed.

The global rotation \((x,y)\mapsto(y,-x)\) commutes with \(L\) and preserves the gradient pairing. Its character projections are orthogonal for both terms. A rotation moves forward one quarter-period on the positive cell and backward on the negative one, so residues switch sign. The odd characters together form the inversion-odd subspace. The two reflections in [19-odd-low](../attempts/19-odd-low.md) commute with \(L\) and have product inversion. Their parity projections preserve the form and all zeros. Interchange of \(s,t\) combined with conjugation preserves the form as a real quadratic form, as does conjugated single-axis reflection. A conjugate-linear isometric involution preserving the Hermitian form allows splitting into its fixed part and \(i\) times a fixed part since their real cross term vanishes.

The intended coverage at positive frequencies is as follows.

* Above .74 use [16-axis](../attempts/16-axis.md). Below it, residue 0 uses the pointwise diagonal bound and [19-reduced](../attempts/19-reduced.md) for all nonzero orders in this class, keeping the radial energy at order zero. A piecewise cell constant in global \(H^1\) must agree across regular edges, hence vanishes under mean normalization.
* Residue 2 uses [18-wedge](../attempts/18-wedge.md) through .40, then [16-pair](../attempts/16-pair.md).
* The odd classes use [19-odd-low](../attempts/19-odd-low.md) through \(\pi/48\), then [20-trace](../attempts/20-trace.md) through .40 since \(3.9269<\pi/.8\). Use [16-four](../attempts/16-four.md) for .40–.52 and 20-disk with 16-pair for .52–.74, respecting opposite cell orders.

## All tangent fields and the endpoint argument

I checked [Preston, Lemma 7, (29), pp. 9–10 and Corollary 9, (41), p. 12](https://arxiv.org/pdf/2206.09537) against [Le Brigant–Preston, §2.3, Proposition 1, (6), p. 6](https://arxiv.org/pdf/2304.05674v3#page=6). The former corollary assumes simple connectivity for a stream representation. On a flat torus write a smooth tangent field along the volume-preserving flow \(\eta\) as
\(Y=(b(t)+X_{q(t)})\circ\eta\), with \(b\) spatially constant and \(q\) periodic of zero spatial mean, by Fourier expansion of the divergence-free field. Endpoint zeros hold separately. The full index is
\[
 I(Y,Y)=\int_0^T |b'|^2\,dt+
 \int_0^T(\|\nabla w\|_2^2-\langle w,Lq\rangle)\,dt,\qquad w=q_t+Lq .
\]
Indeed the material Hessian is the time integral of
\(\|Y_t\|_2^2-\langle(\nabla^2 P\circ\eta)Y,Y\rangle\), with pressure \(P\). Subtracting the pressure integral leaves the constrained action unchanged up to a constant and makes the unconstrained action stationary. The harmonic kinetic cross term vanishes by differentiating the zero material mean. For every divergence-free \(V\), \(\int\nabla^2P\,V=0\) componentwise by parts, so the pressure terms involving \(b\) vanish. On the exact component apply Preston's general (29) with \(Z=X_w\). The vorticity term integrates to \(\int\Delta H\{q,w\}=-\int wLq\), verifying (6) directly for global periodic streams.

Extend an endpoint-zero \(q\) by zero in time. This lies in \(H^1(\mathbb R;H^m)\) for every fixed spatial order \(m\) for a smooth field, with no boundary delta. Plancherel with \(e^{-i\omega t}\) and factor \(1/(2\pi)\) gives the integral of (1) for \(f=\widehat q(\omega)\). In particular the full index is nonnegative on every finite interval. Equivalently one may first prove this on compactly supported smooth fields and use continuity.

For clarity about the weak metric, [Ebin–Misiołek–Preston, Theorems 1–2, pp. 2–3, §2 (2.3)–(2.5)](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Singularities.pdf) give the smooth Jacobi evolution on \(H^k\), \(k\ge3\) integer, and index-zero Fredholmness of the exponential differential on this closed surface. Nonnegativity extends to piecewise smooth endpoint-zero \(H^k\) fields by density. Explicitly, use the smooth material tangent frame \(Y=D\eta\,v\), \(v\) divergence free in label coordinates. This is a bounded change of frame with bounded inverse on the compact time interval, and differentiation in time only differentiates the smooth coefficient and \(v\). Approximate \(v\) in \(H^1_0([0,T];H^k)\) by smooth fields using label Fourier truncation and temporal approximation. The material index is continuous even for the corresponding \(H^1\)-in-time \(L^2\)-in-space norm. This avoids differentiating right translation in the \(H^k\) operator topology.

If a Jacobi field \(J\) vanishes at 0 and \(T\), append zero on \([T,T+1]\). Its index is zero by Jacobi integration by parts. Nonnegativity on the longer interval forces its mixed index with every endpoint-zero test to vanish by polarization. Integration by parts on \([0,T]\) now yields \(\langle D_tJ(T),Y(T)\rangle=0\) for every such test. All tangent values are available by the material frame, so \(D_tJ(T)=0\). Uniqueness backwards gives \(J=0\). This argument uses only the Jacobi-to-null implication and bypasses the unrestricted converse stated ahead of (6) in Le Brigant–Preston.

Injectivity gives surjectivity by Fredholm index zero. At a smooth endpoint the differential on the \(L^2\) completion in Theorem 2 is also onto by density and closed range, hence one-to-one by index zero. Compatible unique inverses at all integer orders preserve smooth data. There is no appeal to a nonlinear exponential map on \(L^2\). Right translation and autonomy treat any starting time, and phases, signs and a nonzero common amplitude reduce by translations and affine time change.
