# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · Candidate conjugacy proof for the unequal first modes

**Exact claim.** On the square \(2\pi\)-torus, take \(\psi=\cos x+c\cos y\), \(0<c<1\), and let \(L=c\sin y\,\partial_x-\sin x\,\partial_y\). Every sufficiently long positive-time interval contains a time conjugate to zero along the Euler geodesic with stream \(\psi\). Phase shifts, interchange of coordinates, and time scaling give this for all pairs of first modes with distinct nonzero absolute amplitudes. This addresses one question in [Le Brigant–Preston §6](https://arxiv.org/pdf/2304.05674v3#page=16). The first unresolved case of this argument is equality \(c=1\).

**Idea.** The time-independent test \(Q(Lf)\), where \(Q(w)=\|\nabla w\|_2^2-\|w\|_2^2\), is nonnegative since \(Lf\) has zero mean. An exact null direction coming from a nonconstant eigenfunction allows a second, time-dependent, spatial correction. The only density needed is density of range plus kernel, with no bound on the size of the preimages.

## A density fact

For this \(L\),
\[
 LC^\infty+\{b\in C^\infty: Lb=0\}
 \quad\text{is dense in real } H^1 .
\]
Indeed, suppose \(D\in H^{-1}\) annihilates this sum. On an open annulus of regular levels with periodic orbits, use coordinates \((h,\theta)\) with \(h=\psi\), normalized time angle \(\theta\), so \(L=\Omega(h)\partial_\theta\) with \(\Omega\) smooth and nonzero. Such annuli exist locally around any regular level circle by flowing transversely along \(\nabla\psi/|\nabla\psi|^2\), then using orbit time from a section. Every smooth function compactly supported there splits as its angular average plus a derivative under \(L\), by integrating the remainder divided by \(\Omega\) in \(\theta\). Both pieces and the primitive can be taken supported in that annulus. Thus \(D\) is supported on critical levels.

Apart from isolated extrema, these consist of saddle points and open arcs ending at saddles. Indeed at \(h=1-c\) one has \(\sin^2(x/2)=c\cos^2(y/2)\), with the other saddle level obtained by translation through \((\pi,\pi)\). In flow coordinates \((s,t)\) with an arc \(s=0\) and \(L=\partial_t\), a compactly supported smooth test that vanishes along \(s=0\) has zero pairing with \(D\). To see this multiply it by a cutoff supported on \(|s|<2\epsilon\), equal to one on \(|s|\le\epsilon\), with derivative bounded by \(C/\epsilon\). The pairing is unchanged but the resulting \(H^1\) norm is \(O(\sqrt\epsilon)\) by vanishing of the test on the arc. Thus only the trace matters. Since \(D\) kills \(L\)-derivatives, on each connected arc \(D\) is a constant times orbit time measure. Indeed every compactly supported function of \(t\) of integral zero has a compactly supported primitive there.

Near a saddle the four rays have distinct tangents. Dilate a nonnegative smooth bump in a small cone about one tangent ray, supported in \(1<r<2\), equal to one on a smaller cone with \(5/4\le r\le7/4\), to scales \(4^{-j}\) for large \(j\). Only that ray is met. Each bump has bounded \(H^1\) norm and its time integral is bounded below by a positive constant, since speed is \(O(r)\). The sum of \(N\) bumps has norm \(O(\sqrt N)\) by disjoint supports. Any nonzero arc coefficient would pair with this sum with absolute value at least a constant times \(N\), impossible. Finally, tests supported away from finitely many points are dense in \(H^1\) by logarithmic cutoffs. For each point, interpolate from zero at radius \(\epsilon^2\) to one at radius \(\epsilon\) by a fixed smooth step in normalized log-radius. The squared gradient integral is \(O(1/|\log\epsilon|)\), and multiplication by these cutoffs approximates every smooth test. Thus \(D=0\), proving density.

## A negative test

Use the [exact primitive from 18](18-fundamental.md). Take a smooth \(\chi(h)\) equal to zero near and above \(1-c\) and one near and below \(c-1\). On \(-\pi<x<\pi\) set
\[
 f_*=(x-\pi\operatorname{sgn}(x)\chi(\psi))/c.
\]
It is smooth at zero since \(\chi=0\) there and smooth across the seam since \(\chi=1\) near the seam. It satisfies \(Lf_*=\sin y\). By density we may choose smooth real \(f=f_*+b\), \(Lb=0\), and smooth real \(z\) with \(w=f-Lz\) arbitrarily small in \(H^1\). In contrast
\[
 \|f\|_2\|L\sin y\|_2\ge |\langle f,L\sin y\rangle|=\|\sin y\|_2^2
\]
by divergence freedom. Thus we can fix \(f,z\) so that \(\|\nabla w\|_2^2-\|Lz\|_2^2<0\).

Take a smooth compactly supported real temporal factor \(a\), and use the stream \(g=af-a'z\). Set \(h=g_t+Lg=a\sin y+a'w-a''z\). The index identity of [Le Brigant–Preston §2.3, (6)](https://arxiv.org/pdf/2304.05674v3#page=6), integrated by parts spatially, gives
\[
 I=\int(\|\nabla h\|_2^2-\langle h,Lg\rangle)\,dt
 =(\|\nabla w\|_2^2-\|Lz\|_2^2)\int(a')^2\,dt
 +\|\nabla z\|_2^2\int(a'')^2\,dt .
\]
Indeed the coefficient of \(\int a^2\) is \(Q(\sin y)=0\). Terms with odd total temporal derivative order integrate to zero. The mixed \(aa''\) coefficient is \(-2\langle\nabla\sin y,\nabla z\rangle+\langle z,\sin y\rangle=-\langle z,\sin y\rangle\). After integration by parts this adds \(\langle z,\sin y\rangle=-\langle f,Lz\rangle\) to \(\|\nabla w\|_2^2+\langle w,Lz\rangle\), as asserted.

Replace \(a(t)\) by \(a((t-t_0)/T)\) for any nonzero fixed bump on \((0,1)\). The negative term scales as \(T^{-1}\), the other as \(T^{-3}\). Thus any sufficiently long interval supports a negative test. Apply the Wronskian and Sobolev argument in [the paper](../paper.tex), section “From brackets to conjugate times”, to obtain the claim. Real Fourier polynomials approximating both fixed smooth generators in \(H^2\) preserve negativity once \(T\) is fixed.

**Verification and limitations.** Hand derivation by 16. The null primitive is due to 18, who checked the density argument and low-frequency sign. Reviewer 20 independently found the same slow-time criterion and a different approach to choosing the primitive. No numerical assumptions. At \(c=1\) the two saddle levels merge and the exact primitive fails. A limiting null direction alone supplies no comparison between its error and the cost of the second generator.
