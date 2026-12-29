# [1970-6](../../../catalog/1970/1970-6.json) · Coalescing saddles in the triangular first eigenspace

29 December 2026. **Candidate time bounds.** In the geometry of [18-hex](18-hex.md) take the basic triangular torus and
\[
 H_c=2\cos s\cos t+c\cos(2s+\phi),\qquad
 0\le\phi<\pi/2,\qquad N=1+\log(1/(1-c)).
\]
Fix \(\phi\), and let \(c\uparrow1\). Then the first conjugate time \(T_c\) is at most \(C_\phi N^2\). If the limiting geodesic has no conjugate times and its index is nonnegative on all intervals, then \(T_c\ge c_\phi N\). The latter assumption would apply, in particular, to small fixed phases by [18-phase](18-phase.md) conditional on the symmetric certificates. The upper bound needs no sign hypothesis at the limit. The two powers differ. A subsequent [pulse argument](18-hex-pulse.md) aims at the matching logarithmic upper bound. For phases at which the limiting stream already has a negative test the upper bound improves to a constant by continuity.

## Logarithmic lower bound by transporting a test

Here is a general observation on a fixed flat torus. Suppose a smooth steady stream \(H_0\) has nonnegative index on every interval. For a uniformly smooth family of nearby steady streams \(H\), no conjugate endpoint is possible up to \(a(1+|\log\varepsilon|)\) when \(\|H-H_0\|_{C^3}\le\varepsilon\ll1\), with uniform small \(a>0\). It is enough that the velocities and pressure Hessians are uniformly Lipschitz, the velocity gradients are uniformly Lipschitz, and the velocities, their first derivatives and the pressure Hessians differ by \(O(\varepsilon)\) in uniform norm. For the stated smooth family the pressure condition follows by the torus Poisson equation with a Lipschitz right-hand side difference of size \(O(\varepsilon)\), or directly by the stream formula for the eigenfunctions here.



Use the material Hessian from [18-index](../proofs/18-index.md) for the limiting geodesic \(\eta\), on the ambient \(L^2\) space of fields in labels. The closed tangent subspace is the range of \(D\eta(t)\) applied to divergence-free fields. Its orthogonal projector \(P(t)\) is differentiable in operator norm by the range formula \(B(B^*B)^{-1}B^*\), \(B=D\eta\) restricted to that fixed subspace. Since \(\dot B=(\nabla U\circ\eta) B\), differentiation of \(PB=B\) gives \(\|\dot P\|\le2\|\nabla U\|_\infty\), controlling both off-diagonal blocks. Transport by the unitary \(W\) solving \(\dot W=[\dot P,P]W\) from the identity carries the initial subspace to the moving one by the projector identity \([[\dot P,P],P]=\dot P\). Its derivative there is normal. Thus in \(Y=W y\) the material index is
\[
             I_0(Y)=\int(\|\dot y\|^2+\langle A(t)y,y\rangle)\,dt
\]
on the fixed space with \(A\) bounded self-adjoint, uniformly in time. Nonnegativity passes to these ambient-completion variations on every compact interval by the smooth material frame approximation of 18-index.


Given \(y\) vanishing at \(0,T\), \(T\ge1\), solve \(-v''+Av=y\) on that interval with terminal data \(v(T)=v'(T)=0\). The integral equation and Gronwall give \(\|v\|_{H^1}+|v(0)|\le e^{CT}\|y\|_2\). Extend \(v\) linearly to zero at \(-1\) and \(y\) by zero on the extra interval. By integration by parts and the Schwarz inequality for the nonnegative index on the enlarged interval,
\[
 \|y\|_2^2=I_0(Wy,Wv)\le I_0(Wy)^{1/2} e^{CT}\|y\|_2 .
\]
The bounded potential then controls \(\|\dot y\|_2^2\) as well. Thus \(I_0(Y)\ge e^{-CT}\|Y\|_{H^1_tL^2}^2\), increasing \(C\) throughout as needed.

Compare on a common divergence-free label field \(w(t)\), using \(Y=D\eta\,w\) in the reference flow and the corresponding product in the nearby flow. Both flow differentials and their inverses are bounded together with their first time derivatives by \(e^{CT}\), and the differentials through one time derivative and composed pressure Hessians differ by at most \(\varepsilon e^{CT}\) by Gronwall. Consequently the nearby index is bounded below by
\[
 (e^{-CT}-\varepsilon e^{CT})\|w\|_{H^1_t L^2}^2 .
\]
This excludes Jacobi fields with zero endpoints up to the claimed time, extending shorter intervals by zero. For the smooth area-preserving surface flows the Fredholm implication is as in 18-index.

## A frequency disk for the triangular upper bound

Use the notation of 18-hex, in particular \(h=c\cos\phi,\ k=c\sin\phi,\ l=\sqrt{1-k^2},\ \kappa=\sqrt3 l/2,\ Z=x+i\sqrt3y,\ P=LZ\). The principal level has value \(-h\). The secondary saddle has value \(-h-d\) with \(d\sim 2\cos\phi\,(1-c)\). Indeed at \(c=1\) it lies at \(s=-\phi,t=\pi\), and differentiating its critical value in \(c\) gives \(\cos\phi\). All critical points stay uniformly Morse, and the secondary positive rate tends to the same limit as \(\kappa\), by equality of the three waves at \(c=1\).

Let \(B=KN\), \(\omega_*=\kappa/B\) and \(|\omega-\omega_*|\le a/B\) in the complex plane. Here \(K\) will be large, then \(a>0\) small. Fix smooth profiles as in (3)–(4) of 18-hex, with strict slack at the limiting parameters \(h/l=1\), and \(T'<\pi/4\) strictly beyond their supports. On each principal saddle prescribe the same correction \(\omega_* F\) with variable \(\xi=B^{-1}\log(1/r)\), with angular interpolation adjusted continuously to the moving rays. Use no initial secondary profile. Set \(\rho=e^{-T'B}\), \(\eta=c_0\rho^2\) and cut \(P\) off inside \(3\rho\) at all saddles as in that note.

The following bounds are uniform. A passage at saddle \(j\) costs \(\kappa_j^{-1}\log(1/|E_j|)+O(1)\) in time with \(E_j=H_c-H_c(j)\). Its integral of \(|P|\) is bounded because \(P=O(r)\), including the rescaled turn. A regular orbit has at most two passages per saddle, as each turn uses two of the four disjoint ports at fixed small radius, with each port met at most once. Away from saddle disks the remaining time is bounded by compact regular boxes and smooth center coordinates. In a regular box each orbit uses at most one plaque, since the level itself is a coordinate. This also gives uniform bounds on every finite area moment of the period by coarea and integrability of powers of logarithms. At most one of the two distinct critical values is closer than \(d/3\). Hence outside the two strips \(|E_j|<\eta\) the period \(p\) satisfies
\[
 p\le (8T'/\kappa)B+O(N),\qquad |\omega|p<2\pi-\delta
\]
for some \(\delta>0\) and all sufficiently large \(K\), small \(a\) and \(c\) close to one. In particular \(|e^{i\omega p}-1|\gtrsim|\omega|p\).

## Making the inverse holomorphic

Use the open edges of each critical level, going between radii \(\rho\) at its own saddles. Center the time \(\tau\) at a fixed-radius section on the departing end of each edge. Transit outside its two terminal ray segments takes \(O(N)\), including passages at the other level. Thus on its two profile regions
\(\tau=\mp B\xi/\kappa_j+O(N)\) at \(E_j=0\). The arc integral with weight \(e^{i\omega\tau}\) of the modified output at \(E_j=0\) is \(O(K^{-1}+a+1-c)\). Indeed the unweighted integral of the uncut \(P\) gives the displacements in 18-hex up to \(O(\rho)\), zero up to that error on the secondary loops. The exponential changes this by \(O(N/B)\) since \(\int|\tau P|\,d\tau=O(N)\) by linear vanishing on the two end rays. The limiting profile equations cancel the displacements to the stated accuracy, using the ray density and the fact that on their supports \(\omega\tau=\mp\xi+O(K^{-1}+a)\). Profiles on the other level are absent there since all profile supports have radius at most \(e^{-bB}\) with \(b>0\) fixed and \(K\) large.

First make the integral *at the strip center* zero. On each outgoing ray use a further smooth bump of the same form \(\omega_* F_0(\xi,\vartheta)\), supported in a short fixed subinterval of \((0,T')\) and a narrow angular neighborhood avoiding all other rays. Its weighted integral is bounded away from zero on the entire frequency disk by the same estimates, choosing a nonnegative profile nontrivial along the ray. Subtract this bump multiplied by the holomorphic quotient of the residual by that integral. The extra coefficients are \(O(K^{-1}+a+1-c)\), so the slack in angular energy persists. Choose \(K\) large also for these supports.

Now for \(|E|=|E_j|\le 2\eta\) the remaining integral \(M(E,\omega)\) satisfies
\[
 |\partial_E M|\le C(e^{C N}+\rho^{-1}+\omega_*\rho^{-2})
 \le C'\omega_*/\rho^2,\qquad |M|\le C'\omega_* .
\]
On the terminal ray segments this follows by the differentiated ray formulas of 18-hex, with an additional arrival time derivative \(O(e^{CN})\) at the far segment. Between fixed-radius sections the trajectory and travel time derivatives through order three are bounded by \(e^{CN}\) by flow differentiation over \(O(N)\) time and uniform transversality at the sections. This bound is independent of \(K\). For these sections near the open edges the return branch continues throughout the strip by the ray formulas and the intervening distance at least \(d/2\) from the other level. One can also continue directly by the implicit function theorem on a width \(e^{-C N}\) using those derivative bounds. Taking \(K\) sufficiently large gives the second inequality, and the last follows from \(M(0,\omega)=0\).

Use the outgoing bumps at \(4\rho<r<5\rho\) with the strip cutoff of 18-hex to make all integrals exactly zero on \(|E|<5\eta/4\). Their normalizing integrals remain nonzero on the complex disk because the exponential modulus is bounded above and below and the phase varies by \(O(1/B)\) over the bump. This costs \(O(\omega_*^2)\) in squared gradient. Denote the corrected output by \(P_\omega\). Solve \((i\omega+L)g_\omega=P_\omega\) exactly as in 18-hex, from zero on each corrected arc and by the periodic inverse outside \(|E|<\eta\). The formulas agree on the overlap. They give a holomorphic family with \(\|g_\omega\|_{C^2}\le e^{C B}\). Indeed all cutoffs and coordinate changes through three derivatives have at most such losses, by the explicit scales, transverse speeds \(\gtrsim\rho\) at the arc endpoints and the flow estimates on times \(O(B)\). For the periodic formula away from center neighborhoods one may differentiate the return time at the starting point using a section normal to the velocity, whose magnitude is at least a constant times \(\rho\) there. Near centers use smooth dependence of period on energy by integrating the smooth area density over circles in Morse coordinates, with uniformly bounded derivatives by Taylor expansion. Inside \(2\rho\) on the corrected strips the arc solution extends by zero towards the saddle, so no unbounded time integration is needed.

For real \(\omega\) in the disk,
\[
 \|g_\omega-(Z-\Pi Z)\|_2=o(1),\qquad
 Q_1(P_\omega-P)\le (16\pi^2 h-\delta')\omega_*
\]
with fixed \(\delta'>0\). For the first estimate the modified orbits have exponentially small total area and the solution is \(O(B)\) there by the arc and periodic formulas with uniformly bounded integrated absolute output. Elsewhere subtract the constant and linear terms of the exponential in the periodic formula, using \(\int P\,d\tau=0\), to get a pointwise error \(O(|\omega|p)\) from the zero-mean primitive. Its area norm tends to zero by the period moment bound. For the second estimate use (4) in 18-hex and the fixed slack after both corrections. Thus the harmonic index by (2) in that note is at most \(-\delta''/B\), shrinking \(a\) as needed.

## Time cutoff

Take the Taylor polynomial \(G_m(\omega)\) of \(g_\omega\) at \(\omega_*\) of degree \(m=\lceil C_1 B\rceil\). On \(|z|=|B(\omega-\omega_*)/a|\le1/2\) the error in \(C^2\) is at most \(2e^{CB}2^{-m}\) by Cauchy. Taking \(C_1\) sufficiently large therefore retains the negative bound with half the margin, even after pairing with a factor of size \(e^{CB}\). On the real complement the absolute harmonic index of the polynomial is bounded by
\(e^{C'B}(1+|z|)^4\max(1,|z|)^{2m}\)
by the same coefficient estimate.

Multiply \(G_m\) by \(\operatorname{sinc}(4z)^{Dm}\widehat\chi(\omega-\omega_*)\) where \(\operatorname{sinc}(x)=\sin(x)/x\), \(D\) is a large fixed integer and \(\chi\) a smooth compactly supported function of integral one. On \(|z|\ge1/2\) the sinc modulus is at most \((4|z|)^{-1}\), so the integrated index there is exponentially small for large \(D\). On \(|z|\le m^{-1/2}\) the modulus of the multiplier is bounded below by a positive constant, giving negative contribution of magnitude at least a constant times \(B^{-5/2}\). The whole index is negative by Plancherel. Inverse transformation gives a smooth compactly supported time test of length \(O(Bm)\) by repeated convolution with shifted-frequency interval kernels and differentiation. Taking one real component and using the index implication in 18-index proves the proposed upper bound.

The outstanding quantitative question is whether the logarithmic lower bound can be sharpened or the Taylor cutoff avoided. The argument gives no matching exponent.

