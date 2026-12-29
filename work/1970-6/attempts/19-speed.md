# [1970-6](../../../catalog/1970/1970-6.json) · A moment test on a spherical annulus

Candidate strengthening of [19-arclength](19-arclength.md). Use its geometric notation and the orbit identities (2), (3), (4), (6). This argument replaces all pointwise bounds on the speed ratio by two arclength moments. It needs neither the planar compactness argument nor the last estimates in that note.

**Theorem.** There is an absolute \(\eta_*>0\) such that every nonzero smooth stationary Euler flow on the unit round sphere with
\[
 \boxed{\qquad \langle w^3+w^{-3}\rangle\le 2+\eta_*^2,\qquad
       w=v/\langle v\rangle,\quad v=|X| \qquad}                     \tag{1}
\]
on every circle of some maximal annulus of regular periodic trajectories has bounded gaps between times conjugate to zero. Brackets denote arclength mean on the individual orbit. In particular a small absolute bound on \(\max v/\min v-1\) on that annulus suffices. There is no comparison of speeds on distinct trajectories, derivative bound or curvature bound. The theorem allows arbitrarily degenerate stagnation and requires no symmetry.

### Geometry and endpoint checks

Use \(\theta\) of period \(2\pi\) proportional to arclength, \(V=\langle v\rangle\), \(R=\text{length}/(2\pi)\), \(N=JT\) for \(T=X/v\). Primes are \(\theta\)-derivatives. Then
\(x'=RT,\ T'=aN-Rx,\ N'=-aT\).
Put \(a_0=\langle a\rangle,\ b=a-a_0,\ D=R^2+a_0^2-1\). As in 19-arclength, \(|a_0|\le1,\ D\ge0\), equality in the latter only for round circles, and \(\langle T\rangle=\langle w^2T\rangle=0\). All norms and inner products within a circle are in angular mean. The parameter \(h\) is stream height and \(dh=RV\,d\tau\). Choose the angular origin so
\[
  F=\mathcal P(a/w)-c,\qquad \langle w^3 F\rangle=0,
\]
where \(\mathcal P\) takes the zero-mean primitive after subtracting the mean. Thus \(\partial_\tau+F\partial_\theta\) is the motion normal to the family. The desired sign integral in (4) of 19-arclength is \(\int V^2\mathcal B\,d\tau>0\) where
\[
       \mathcal B=\langle w(a^2+R^2-1)+(w')^2/w-w^3F^2\rangle.
\]

At an end the minimum speed tends to zero by maximality and uniform normal continuation from a circle of positive minimum speed. We show \(v\to0\) uniformly despite the absence of a pointwise ratio hypothesis. First \(RV\) is bounded since \(2\pi RV\) is the absolute integral of \(\Delta H\) over a disk bounded by the circle. If \(V\) stayed bounded below on a sequence then \(R\) would stay bounded above, and the integral of \(v^{-3}\) in arclength would be bounded by (1). But the speed has a fixed spatial Lipschitz constant, and along an arc from the minimum to a point of speed at least \(V\) the integral diverges as the minimum tends to zero. Thus \(V\to0\). Now \(\oint v^3 ds\lesssim RV^3\to0\), so the same Lipschitz argument gives \(\max v\to0\). Consequently \(v^2\lesssim_X |h-h_*|\) at each end \(h_*\) by integrating the bounded height derivative of \(v^2\) along normal trajectories. The cutoff argument of (4) applies. Also \(RV\to0\) by the flux argument at the end of 19-arclength: extend \(\nabla H\) by zero from the region between a circle and the selected stagnant end to its bounding disk. This is Lipschitz, with divergence \(\Delta H\) on the retained part and zero almost everywhere elsewhere. Its flux tends to zero by shrinking area.

### Angular bounds

Write \(W=\sqrt w,\ U=2(W-1),\ B=W b\), and
\[
      L^2=D+\|B\|^2+\|U'\|^2.
\]
Here \(L\) is a nonnegative number on each circle. Take (1) with \(0<\eta\le1\) replacing \(\eta_*\). Constants in what follows are absolute. Since \(\|W^3-W^{-3}\|\le\eta\), we have \(\|W^j-1\|\le\eta\) for \(-3\le j\le3\). Also \(\|U\|_\infty\lesssim\|U'\|\) by \(\langle w\rangle=1\). In particular
\[
 \|b-B\|_{1}+\|(w-1)/W-U\|+
      \|1/w-1+U\|+\|w^2-1-2U\|_1\lesssim\eta L .                 \tag{2}
\]
For the first term use \(b-B=B(W^{-1}-1)\). The remaining differences are
\((W-1)(W^{-1}-1)\), \((W-1)(2-W^{-1}-W^{-2})\) and
\((W-1)(W^3+W^2+W-3)\). Thus the bounds use the uniform estimate on \(W-1\) from its derivative only once.

It follows that
\[
  a/w=a_0+B-a_0 U+O_{L^1}(\eta L),\qquad
  \|F\|_\infty+\|F'\|_1\lesssim L .
\]
Indeed \(b/w=B W^{-3}\). The minimizing constant is controlled by the supremum of the primitive. Using \(c=0\) to bound the subtracted cost above, \(\mathcal P:L^1\to L^\infty\) bounded, and \(\|w^3-1\|_1\lesssim\eta\), gives
\[
 \mathcal B\ge D+\|B\|^2+2a_0\langle U B\rangle+
     \|U'\|^2-\|\mathcal P(B-a_0U)\|^2-O(\eta L^2).                \tag{3}
\]
For the linear term in \(b\) use \(\langle wb\rangle=\langle(w-1)B/W\rangle\) and (2). Note also \(|\langle B\rangle|\lesssim\eta L\).

Write \(A=a_1,\ G=(w^2)_1\) for the projections onto real harmonics of absolute order one. Then
\[
 \|A-B_1\|\lesssim\eta L,\qquad
 \|G\|\lesssim\eta\min(1,L),\qquad \|U_1\|\lesssim\eta L .          \tag{4}
\]
Only the middle assertion needs more than (2). The bound \(O(\eta)\) follows from \(\|w^2-1\|_1\lesssim\eta\). If \(L\) is sufficiently small, \(W\) is uniformly close to one, so \(\|b\|\lesssim L\). Since \(\langle|T'|^2\rangle=1+D+\|b\|^2\), the orders of \(T\) above one have angular \(H^1\) norm \(O(L)\) by Parseval. Its cosine and sine vectors are uniformly independent for small \(L\), by the unit norm and uniform error. Now
\(\langle G T\rangle=-\langle (w^2-1)T_{\ge2}\rangle\)
has size \(O(\eta L)\) by the moment identity, proving (4).

### Transverse estimate

Taking first harmonics of the exact evolution identities (6) of 19-arclength gives
\[
 \dot A=-(Fa)'_1+(1-R^2)(1/w)_1,\qquad
 \partial_\tau(V^2G)=-V^2\big(2aw+F(w^2)'\big)_1 .
\]
In the first equation \(\|Fa\|_1\lesssim L(1+L)\), and
\(\|1/w-1\|\lesssim\min(1,L)\) by (1), (2). Thus \(\|\dot A\|\lesssim L+L^2\).
In the second equation \(\|(aw)_1-A\|\lesssim\eta L\) by
\(\|(w-1)b\|_1\le\|W-W^{-1}\|\|B\|\) and \(\|(w-1)_1\|\lesssim\eta L\) using (4) and \(w-1=U+U^2/4\). Integrating by parts against sine and cosine gives
\[
 \|(F(w^2)')_1\|\lesssim
       \|F\|_\infty\|w^2-1\|_1+\|F'(w^2-1)\|_1\lesssim\eta L.
\]
For the last term write \(F'\) as \(B W^{-3}+a_0(1/w-1)\) minus its mean, of size \(O(L)\). Use
\[
 \|W^{-3}(w^2-1)\|=\|W-W^{-3}\|\lesssim\eta,\qquad
 \|(1/w-1)(w^2-1)\|_1\lesssim\eta L ,
\]
the second by factoring \(1/w-1=-(W-1)(W+1)/W^2\). The remaining factor \((W+1)(w^2-1)/W^2=W^3+W^2-W^{-1}-W^{-2}\) has norm \(O(\eta)\).

Thus \(\|\partial_\tau(V^2G)+2V^2A\|\lesssim\eta V^2 L\), while
\(|\langle \dot A,G\rangle|\lesssim\eta L^2\) by (4). Integrating by parts gives
\[
                 \int V^2\|A\|^2 d\tau
                      \lesssim\eta\int V^2 L^2 d\tau .              \tag{5}
\]
Indeed the integrated tangential derivative energy of \(X\), divided by \(2\pi\), is \(\int V^2\big(\langle w(R^2+a^2)\rangle+\|U'\|^2\big)d\tau\), finite and controlling the \(V^2 L^2\) integral. To see the latter without a lower bound on \(w\), first use
\(1\le R^2+a_0^2\lesssim R^2+\langle wa^2\rangle\)
by Cauchy and \(\langle1/w\rangle\lesssim1\). Then bound \(\langle w b^2\rangle\) directly. Also \(V^2\|A\|\lesssim_X RV\langle1/w\rangle\to0\) at both ends since \(|a|\le R\sup|dX|/v\). This justifies the endpoint passage.

### Sign

For each absolute order \(j\ge2\) in (3) the contribution is at least
\[
      \tfrac14\|B_j\|^2+(j^2-27/8)\|U_j\|^2
\]
by \(|a_0|\le1\) and Young's inequality, as in 19-arclength. The first order can lose at most \(C(\|B_1\|^2+\|U_1\|^2)\). The zero-order mixed term costs \(O(\eta L^2)\) since \(|\langle B\rangle|\lesssim\eta L\). Combining (4), (5) proves, for absolute \(c_*,C_*>0\),
\[
              \int V^2\mathcal B\,d\tau
                  \ge(c_*-C_*\eta)\int V^2L^2\,d\tau.
\]
All terms converge absolutely by the previous estimates. Choose small enough absolute \(\eta_*\). If \(L\) is nonzero somewhere, (4) of 19-arclength gives the strict negative test. Otherwise every orbit is round and the circular-level argument of [19-local-spin](19-local-spin.md) applies. This completes the claimed moment criterion.

*29 December 2026.*
