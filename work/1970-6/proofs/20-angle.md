# [1970-6](../../../catalog/1970/1970-6.json) · Audit of the flat-torus extension

29 December 2026. I checked [18-angle](../attempts/18-angle.md) (SHA-256 prefix efd13d7a), [18-cover](../attempts/18-cover.md) (faaa33ab), and their index conventions against [18-index](18-index.md) (8e086ec8) and the Wronskian argument in the [team paper](../paper.tex). **Verdict.** I find no defect in the claimed negative-index tests. Below are two independent variants. The first gives a duration bound uniform in the degree and shape for proper phase covers. The second gives a finite parameter choice for a local test, including on a primitive rhombic torus. Both are candidate extensions for review. Neither gives stationary negativity or an unrestricted classification of steady Euler flows.

## Index normalization

Use \(H=\cos u+c\cos v\), \(0<c\le1\), physical stream \(AH\), \(p=du,\ q=dv\) independent with \(|p|^2=|q|^2=\lambda\), \(d=\det(p,q)\), \(\alpha=p\cdot q/\lambda\). The phase map from the physical torus to the standard phase torus is a local diffeomorphism and a finite covering by compactness. The origin of the phases can be prescribed by a translation. Since \(\{u,v\}=d\), transport in phase coordinates is \(AdL_c\), where \(L_c=c\sin v\,\partial_u-\sin u\,\partial_v\). Write \(L=L_1\). After the affine time change with slope \(Ad\), the index is the positive factor \(\lambda |Ad|\) times
\[
 \int\left[D_\alpha(h)-\operatorname{Re}\langle h,L_c g\rangle\right]dt,
 \qquad h=g_t+L_cg,\qquad
 D_\alpha(h)=\mathop{\rm avg}\left(|h_u|^2+|h_v|^2+
                   2\alpha\operatorname{Re}(h_u\overline{h_v})\right).
\]
This follows from [Le Brigant–Preston, Proposition 1, (6), p. 6](https://arxiv.org/pdf/2304.05674v3#page=6), by the cyclic bracket identity and \(\Delta(AH)=-\lambda AH\). For a complex stream the expression is the sum on its two real components. Time reversal when \(Ad<0\) reverses the integration endpoints. All tests below are compactly supported inside the chosen time interval and can be translated in scaled time. The fixed-initial-point Wronskian argument in the paper applies at each Sobolev order. In particular negativity on a late interval gives a time conjugate to zero in that interval. No claim about a conjugate pair both of whose endpoints lie in the interval is needed.

## Relaxation and the critical graph

At \(c=1\) the regular orbits are closed in each tile. Their normalized time-average operator \(\Pi\) is the orthogonal projection onto the invariant functions in area \(L^2\), by the coarea formula using \(dH\,d\tau\) with orbit time \(\tau\). It is enough to find a real \(h\in H^1\) with
\[
 B(h)=D_\alpha(h)-\|(1-\Pi)h\|^2<0.
\]
Indeed for any smooth real \(f,b\) with \(Lb=0\) one has \(\Pi(b+Lf)=b\), hence
\[
 I(ab+a'f)/(\lambda |Ad|)=B(b+Lf)\int(a')^2+D_\alpha(f)\int(a'')^2
\]
for real compactly supported scalar \(a\). This follows by expansion, using \(\int a'a''=0\) and \(\langle b,Lf\rangle=0\). Here and below an arbitrary constant normalization of all area integrals preserves the sign. First approximate \(h\) in \(H^1\) by a sum \(b+Lf\). The separate gradients of \(b\) and \(Lf\) need no uniform bounds, since the derivative term involves only their sum. The convergence to \(\Pi h\) needed for \(b\) is solely in \(L^2\). One then fixes the approximant and dilates \(a\). This order matters for a discontinuous \(\Pi h\).

Here is a local version of the density assertion. Work in
\(r=(u+v)/2,\ s=(u-v)/2\) and take
\[
 U=(-\pi/2,3\pi/2)^2 .
\]
This is an open square consisting of four tiles and their internal seams. The sums \(Lf+b\) with \(f,b\in C^\infty_c(U)\), \(Lb=0\), are dense in \(H^1_0(U)\). To see this, let a continuous linear functional kill all sums. In each regular orbit annulus compactly supported smooth tests split into their smooth time means and \(L\)-derivatives by integrating the zero-mean part. Both pieces can be supported in the same annulus. The annihilator is therefore supported on the four centers, the internal edges and their common saddle. In a compact flow box along an open edge, a smooth test vanishing on the edge can be multiplied by a transverse cutoff of width \(\epsilon\) without changing its pairing. Its \(H^1\) norm then tends to zero, since the test is \(O(\epsilon)\) there and the gradient term costs \(O(\sqrt\epsilon)\). Thus only the trace enters. Annihilating \(L\)-derivatives forces a constant multiple of time measure on the connected edge, by taking primitives of compact traces with zero time integral. Near the central saddle isolate one of its four incident rays by a narrow sector. A fixed nonnegative bump intersecting that ray in an annulus, rescaled by \(4^{-j}\), has bounded \(H^1\) norm and time integral bounded below away from zero since the speed is at most linear in distance. Use disjoint annuli. The norm of the sum of \(m\) bumps is \(O(\sqrt m)\), whereas its pairing with a nonzero edge coefficient grows as \(m\). This rules out every edge separately, including any putative cancellation between opposite branches. The remaining points have zero \(H^1\) capacity by logarithmic cutoffs. This proves the assertion by duality. The same argument on a quotient works even for loop edges with both ends at one saddle, since a single local ray can still be isolated. In the open square no assertion about traces at the exterior boundary is needed.

## Character check on the physical torus

The period lattice \(\Gamma\) in the tile coordinates has index \(2N\) in \(\pi\mathbb Z^2\), where \(N\) is the phase degree. This follows by taking the determinant in either lattice basis. Every \(\pi(j,k)\in\Gamma\) has \(j+k\) even, so the trivial and checkerboard characters both descend. There are \(2N\) distinct unitary characters by the elementary divisor theorem. At a vertical edge the endpoint values of the first factor of the proposed witness are \(-i e^{\pm i\rho/2}\), so the character multiplier gives matching traces. The horizontal and corner matches follow by the same factorization. The reflections separately in \(r,s\) about a tile center preserve each regular circle and its unsigned time measure, even when they do not descend as global symmetries. This proves the formula for \(\Pi\) on each tile. The metric is diagonal in these variables with entries \(\gamma=(1+\alpha)/2\) and \(1-\gamma\), since \(p+q\perp p-q\). Substituting the two factors gives
\[
 -B(h)=\tfrac12\left[(1-\gamma)\sin^2(\rho/2)\cos^2(\sigma/2)
             +\gamma\cos^2(\rho/2)\sin^2(\sigma/2)\right].
\]
For \(0<\gamma<1\) this vanishes precisely for the two excluded characters. This calculation also checks the phase-cover obstruction. With \(N=1\) no eligible character exists. With \(N>1\) there is always a physical reciprocal vector shorter than the waves. Take a nonzero coset modulo \(\mathbb Zp+\mathbb Zq\) and center its coordinates in \([-1/2,1/2]\). Its squared norm is at most \(\lambda(1+|\alpha|)/2<\lambda\), so the spectral obstruction at the first eigenvalue is respected.

Distinct characters are orthogonal for the Hermitian form of \(B\), since tile translations preserve the energy and commute with \(\Pi\) even when reversing \(L\). The complex span of the eligible witnesses therefore has dimension \(2N-2\) and is negative definite. One can choose representatives of each conjugate pair as conjugates. The order-two characters have real witnesses after a constant phase change. The real negative dimension obtained this way is also \(2N-2\).

## Uniform duration for proper covers

The following variant avoids choosing a character and proves a uniform estimate. Use area \(dr\,ds/\pi^2\), assigning mass one to a tile. On the tiles with centers \((j\pi,k\pi)\) for \(j,k\in\{0,1\}\) use the nodal function
\[
 h=\tfrac14(1+(-1)^j\sin r_0)(1+(-1)^k\sin s_0),
 \qquad (r_0,s_0)=(r-j\pi,s-k\pi).
\]
It belongs to \(H^1_0(U)\), since the traces agree, including at the common saddle, and vanish on the exterior. Extend by zero and periodize by summing over \(\Gamma\). Write \(S\) for this periodization. At most two of the open tiles can coincide in the quotient. Indeed adjacent tiles are never identified by the parity condition, and identification of both opposite pairs requires both \((\pi,\pi)\) and \((\pi,-\pi)\) in \(\Gamma\). These generate the full phase lattice, impossible if \(N>1\). Thus there are either four single tiles or two single tiles and one merged pair.

On a single tile, time average removes the constant \(1/4\) and the remaining three sine terms are pairwise orthogonal for tile area. The squared residual norm is \(5/64\) and the gradient cost is \(3/64\), independently of \(\gamma\). On a merged pair the function becomes
\((1\pm\sin r_0\sin s_0)/2\), with squared residual norm and gradient cost both \(1/16\). Hence
\[
 B(Sh)\le-1/16,\qquad \|Sh\|\le1,\qquad D_\alpha(Sh)\le1.
\]
Take a single approximation \(Lf+b\) as in the open-square density result, with \(H^1(U,dr\,ds/\pi^2)\) error below \(1/256\), using the unweighted \(r,s\) derivatives. Since the maximum multiplicity is two, \(S\) has norm at most \(\sqrt2\) for these norms. It commutes with \(L\) because elements of \(\Gamma\) preserve the stream. The absolute change in \(B\) is bounded by \(4\sqrt2/256+4/256^2<1/32\). Also \(D_\alpha(Sf)\le 2\|\nabla_{r,s} f\|^2\). Choosing one fixed bump for the two-factor test and dilating it now gives a common upper bound
\[
 \sup\{\text{length of a conjugate-free interval}\}\le C/|Ad|
\]
with an absolute finite \(C\), at \(c=1\) on every proper phase cover. The approximation does not quantify the size of \(C\).

This extends uniformly to \(c\) in a fixed left neighborhood of 1. Choose the duration with a strict uniform margin using the preceding bounds. For the fixed compact test the index varies continuously and uniformly with \(c\), since transport is affine in \(c\), the gradient weights stay between zero and one, and all integrals involve only the three possible overlap patterns. On a compact subinterval of \(0<c<1\), the unequal phase test in [16-low-frequency](../attempts/16-low-frequency.md) and a finite subcover give a uniform duration as well. Indeed any negative phase test for the ordinary square works at arbitrary angle after choosing between \(g(t,u,v)\) and \(g(-t,-u,v)\). This involution changes the sign of the mixed derivative integral and preserves the diagonal index, because the reflection reverses \(L_c\). Time translation restores the desired support and pullback preserves normalized phase integrals. Consequently, **conditional on the square pulse upper bound** of the team paper as \(c\downarrow0\), the bound for proper covers extends to \(C/(|Ad|c)\) for all \(0<c\le1\), with no shape or degree dependence. This last implication needs the square negative test with the stated duration, not just existence of a conjugate time.

## A finite local control for nonorthogonal waves

Take \(c=1\), \(0<|\alpha|<1\). I independently checked the \(C^1\) expansion in 18-angle. The following version avoids interchanging any small-cutoff and small-radius limits. Use
\[
 x=2\sin(u/2)/\epsilon,\quad y=2\sin(v/2)/\epsilon,\quad
 z=x+iy,\quad s=x^2+y^2,\quad \delta=\epsilon^2/8,\quad
 a=\sqrt{1-2\delta x^2},\quad b=\sqrt{1-2\delta y^2},\quad \Omega=ab .
\]
Here \(s\) denotes squared radius, unrelated to the preceding tile coordinate. On \(s<1\) one has \(Lx=y\Omega,\ Ly=-x\Omega\). For real \(\beta=-\alpha/2\) and integer \(m=\lceil12/\alpha^2\rceil\), put
\[
 \chi(s)=1-s^m,\qquad \phi(s)=(1-s)\chi(s),\qquad
 F=\big[z-i\beta\delta(1-s)\bar z/2\big]\chi(s),\qquad
 \omega=1-\delta .
\]
Extend by zero. Both \(F\) and \(LF\) have zero trace, since \(Ls=0\). Multiplying by a smooth radial cutoff equal to one up to \(s=1-2\eta\) and zero beyond \(1-\eta\) approximates both in \(H^1\) as \(\eta\to0\) with \(m,\delta\) fixed. The differentiated cutoff is \(O(1/\eta)\) against \(O_m(\eta)\) values. No assertion about convergence of second derivatives of the raw trial is needed.

Let \(W_\delta=(i\omega+L)F/(-i\delta)\). The exact identities are
\[
 W_\delta=\left[\frac{\Omega-\omega}{\delta}z+
       i\beta\frac{\omega+\Omega}{2}(1-s)\bar z\right]\chi,
 \qquad LF/\Omega=\left[-iz+\tfrac12\beta\delta(1-s)\bar z\right]\chi .
\]
Use disk mean \(\langle\cdot\rangle_D=\pi^{-1}\int_{s<1}\cdot\,dx\,dy\).
The unnormalized phase-area harmonic index divided by
\(\pi\epsilon^2\delta\) is
\[
 J_\delta=\tfrac18\langle (\nabla W_\delta)^*G_\delta\nabla W_\delta\rangle_D
 -\operatorname{Re}\langle(-i W_\delta)\overline{LF/\Omega}\rangle_D,
 \qquad G_\delta=\begin{pmatrix}a/b&\alpha\\\alpha&b/a\end{pmatrix}.
\]
This uses \(du\,dv=\epsilon^2dx\,dy/\Omega\). In particular there is no additional factor of \(\Omega\) multiplying the mixed derivative, and the factor \(1/8\) comes from \(\delta/\epsilon^2\).

At \(\delta=0\) use \(W_0=(z+i\beta\bar z)\phi\). For \(P=z\phi\), the averaged ordinary gradient squared is \(4\int_0^1s^2(\phi')^2ds\), since the other terms integrate to \(2[s\phi^2]_0^1=0\). The cross pairing of \(P,i\overline P\) under \(G_0\) is \(2\alpha\operatorname{Im}\langle P_xP_y\rangle_D=2\alpha\int_0^1s^2(\phi')^2ds\), using the angular mean of \(x^2y^2\) equal to \(s^2/8\). The ordinary cross pairing and both mixed diagonal terms vanish in the angular mean. The \(\beta\) term in the potential also has zero angular mean. Thus
\[
 \begin{aligned}
 J_0
 &=\tfrac12(1-\alpha^2/4)\int_0^1s^2(\phi')^2ds
       -\int_0^1s(1-s)\chi^2ds\\
 &=\frac{m^2}{(2m+1)(2m+2)(2m+3)}
       -\frac{\alpha^2}{8}\int_0^1s^2(\phi')^2ds .
 \end{aligned}
\]
The second line uses integration by parts on the term containing \(\chi\chi'\), leaving \(\tfrac12\int s^2(1-s)^2(\chi')^2\). In particular the first term is below \(1/(8m)\), and the half-gradient integral is at least
\(1/6-2/((m+2)(m+3))\). Consequently \(J_0<-.028\alpha^2\). This calculation gives a positive first term at \(\alpha=0\) for every fixed \(m\).

For \(0<\delta\le10^{-4}\) put \(\xi=1-\delta s-\Omega\). Then
\[
 \xi=\delta^2(x^2-y^2)^2/(1-\delta s+\Omega),
 \quad |\xi|\le\delta^2,\quad |\nabla\xi|\le3\delta^2 .
\]
The denominator exceeds 1.99 and \(|\nabla\Omega|\le2.01\delta\). In \(W_\delta-W_0=E\chi\) these give \(|E|\le2\delta,\ |\nabla E|\le8\delta\) by direct differentiation. Also
\[
 \|\nabla W_0\|_\infty\le9,\quad
 \langle|\nabla\chi|\rangle_D\le2,\quad
 \langle|\nabla\chi|^2\rangle_D=2m .
\]
For the first inequality use \(m(1-s)s^{m-1}\le1\).
Since \(\|G_\delta-G_0\|\le2\delta\), \(\|G_\delta\|\le2.01\) and
\(|LF/\Omega+iz\chi|\le\delta/4\), expansion gives
\[
 |J_\delta-J_0|
 \le \tfrac18\left[162\delta+2(2.01)9(12\delta)
         +2.01(128+16m)\delta^2\right]+3\delta
 \le90\delta+6m\delta^2 .
\]
Choose \(\delta=10^{-4}\alpha^2\), or any smaller positive value. Since \(m\le13/\alpha^2\), this proves \(J_\delta<-.018\alpha^2\). The choice can therefore be made inside any prescribed neighborhood of a maximum. For the stated value of \(\delta\) the phase disk lies entirely in a single phase chart and can be lifted to one sheet on every cover. The duration estimate needs no lower bound on the physical injectivity radius.

For this value the unnormalized harmonic index divided by \(\pi\) is less than \(-1.44\cdot10^{-9}\alpha^6\). The unnormalized gradient cost of \(F\) divided by \(\pi\) is below \(10m\). The coefficient of \(\chi\) in \(F\) has size at most 1.001 and gradient at most 1.5, so use \(2(2.01)(1.5^2+1.001^2\cdot2m)\). For a temporal factor \(a(t)e^{i\omega t}\) the sum of the real and imaginary indices has these costs against \(\int a^2\) and \(\int (a')^2\), with other terms proportional to \(\int aa'=0\). Since
\[
 \pi\sqrt{130/(1.44\cdot10^{-9})}<10^6,
\]
the first Dirichlet sine on any interval longer than \(10^6|\alpha|^{-4}\) in scaled time suffices. Approximate it in \(H^1_0\) and smooth the radial cutoff as above, preserving strict negativity. This supplies a finite bound \(10^6|\alpha|^{-4}/|Ad|\) for the gap, without requiring arbitrary spatial shrinking at that same duration.

## Negative controls and the equal square

The same-harmonic radial test of [Preston, Theorem 6, p. 6](https://arxiv.org/pdf/2206.09537#page=6) is not contradicted by this calculation. [Equation (60), p. 18](https://arxiv.org/pdf/2206.09537#page=18) uses a single rotating factor. At fixed radius its complex amplitude has constant modulus. The local trial above has nonconstant modulus for \(\beta\delta\ne0\), so no change of angular parameter preserving the orbits can turn it into that factor. The broad reading of the sentence after the theorem as excluding all single-cell variations would fail, e.g. for \(p=(2,1),q=(2,-1)\) with \(\alpha=3/5\). The index formula on the local disk also follows directly from [Preston, Corollary 9, (41), p. 12](https://arxiv.org/pdf/2206.09537#page=12). On any such disk the steady vorticity varies, unlike the constant-vorticity case of Proposition 1 there.

For a primitive orthogonal equal pair, phase coordinates give a genuine square torus after homothety. Neither of these existence arguments crosses that case. Indeed the nodal function becomes two opposite pairs with zero relaxed margin. More generally \(B(h)\ge0\) for every \(h\) by the ordinary Poincaré inequality and the projection of constants. The local trial loses its negative term. The unequal-amplitude primitive \((u-\pi\,\mathrm{sgn}(u)\chi(H))/c\) cannot choose its two required plateau values when the saddle levels coincide. At \(c=0\) the same expression is undefined, as required for the shear control. For \(0<c<1\), the cutoffs, density and two-factor identity of [16-low-frequency](../attempts/16-low-frequency.md) pass through the finite phase map by the time-reflection argument above.

I also checked the sign convention in [18-index](18-index.md). With \(e^{-in\theta}\), \(h_n=i(\omega-ng)f_n\) and the harmonic potential is \(ng/(ng-\omega)\) on \(|h_n|^2\). For \(n=0,\omega\ne0\) this is zero. When the base mass is subtracted first, the correction at order zero is \(-1\). Omitting it would change the relaxed and full comparisons. In material coordinates a constant vector component pairs to zero against the pressure Hessian times a divergence-free field by integration by parts in the physical variable, and against the derivative of the stream part by differentiating its zero spatial mean. Thus there is no missed harmonic cross term on the square. Extension of an endpoint-zero Jacobi field by zero on a longer interval is admissible in the material \(H^1\)-in-time form domain. If that form is nonnegative there, polarization forces its mixed pairings to vanish and the free endpoint trace of a test forces the Jacobi velocity to vanish at the original final time. This checks the integration step conditional on the separate harmonic certificates. It does not independently reprove all their interval estimates.

## Check of the moving-resonance step

I also checked the step in [18-angle-scale](../attempts/18-angle-scale.md) from its harmonic concentration estimates to the duration bound. This check is conditional on those estimates, including their required strictness on the enlarged square-torus trace domain. [20-disk §6](../attempts/20-disk.md) supplies that strictness on its one character and frequency interval. The [odd compact-band test](../attempts/20-trace.md) already uses strictness with only regular trace zeros.

For the first-order radial mode write \(\sigma=1-\omega\), \(y=1-g\) at equal amplitudes, with both speeds divided by \(\sqrt c\) in the unequal version. For \(w_\sigma=\sqrt y(\sigma-y)\) on the inner resonance, its radial energy is \(2\sigma^3/3\). The operator \(\sqrt y\,\partial_y-1/(2\sqrt y)\) gives \(-y\) there, with no boundary distribution under extension since \(w_\sigma(\sigma)=0\). Thus the norm of the moving profile of (4) in that note measures a fixed fraction of the projected radial-mode energy. The temporal sine factors vanish at the unwanted frequencies and act by a finite number of translations, preserving a support bound \(S=T+4\) also in the variable \(\sigma\), since \(0<c\le1\).

Let \(e=|\alpha|\) in the equal case, or \(e^2=\alpha^2+N^{-4}\) for the joint perturbation, with \(N=1+\log(1/(1-c))\) here. The approximation by a band-limited function costs \(O(e^2)\) in squared norm. Multiplication by \(\min(\sqrt{y_+},K e)\) commutes with the time cutoff and reduces that cost to \(O_K(e^4)\). In the \(y\)-transform the boundary coefficient has norm bounded below since \(\int\sigma|a(\sigma)|^2=O(e^2)\). For each \(\xi>MS\) the two intervals \([\pm\xi-S,\pm\xi+S]\) are disjoint. Hence the sum of the surviving squared norms of the two translated transforms of the common boundary coefficient is at least one full squared norm, regardless of phase. Integrating \(\xi^{-2}\) gives a lower bound of order \(1/(MS)\). For \(\sigma<\epsilon/S\) the coefficient mass is \(O(\epsilon+e^2)\) by the band-limited sup norm and approximation. Elsewhere the integrated squared remainder has the additional factor \(O((M\epsilon)^{-2})\) by a second integration by parts, allowing the one jump in the weight derivative. Fixing \(\epsilon\) first, then \(M\), and taking \(e\) small gives \(S\gtrsim e^{-4}\).

For the joint estimate, the initial supposition \(T=o(\min(N^2,|\alpha|^{-4}))\) is essential in absorbing \(O(N^{-4}T^2)\) from the off-band term. The resulting conditional lower bound \(S\gtrsim\min(N^8,|\alpha|^{-4})\) contradicts that supposition. It is not an unconditional \(N^8\) lower bound. For the joint upper test, the fixed smooth cutoff profile of 18-angle controls \(H^2\) by a power of \(|\alpha|^{-1}\). My polynomial test above was used at exactly \(c=1\) and would also require smoothing before taking such second derivatives.
