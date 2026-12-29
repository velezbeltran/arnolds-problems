# [1970-6](../../../catalog/1970/1970-6.json) · Period and high frequencies for the equal triangular triple

29 December 2026. **Candidate reduction.** Use [18-hex-low](18-hex-low.md), in particular the basic phase torus and \(H=\sum\cos u_j\), with the three phases summing to \(-\phi,\ 0\le\phi<\pi/2\). For fixed phase I obtain strictly increasing period from the center of each polygon to its boundary, with nonzero derivative in energy, and
\[
 {\cal E}_\omega(f)\ \ge\ (1-C_\phi/|\omega|)\|\nabla (i\omega+L)f\|_2^2 . \tag{1}
\]
Thus for \(\tan\phi<C_*\) in that note, any negative harmonic test must be in some compact frequency band away from zero. This leaves the sign on that band unresolved.

At \(\phi=0\) the energy density for twice this Hamiltonian is the classical triangular lattice density of states. See [Kogan and Gumbs, §III (13), (26)–(28), pp. 2–3](https://arxiv.org/pdf/2008.05544v2#page=2). The sum of the periods at a regular level is the unnormalized area density by coarea. I derive the individual period formula below directly from the quartic, including nonzero phase. No novelty of the special functions is claimed.

## The elliptic integral

Take \(l=\cos\phi,\ k=\sin\phi,\ H=2\cos s\cos t+\cos(2s+\phi)\) as in [18-hex](18-hex.md). In this note \(E=H\) is the signed energy, \(q=E+l\), \(A=27/4\). Write \(P(E)\) for the period on one polygon. On an interval from a center to the graph \(q=0\), the formula when \(Eq>0\) is
\[
 P(E)=\frac{4\pi}{|E|}\,F(1-Aq/E^3),\quad
 F(v)=\frac{\int_0^1 t^{-1/3}(1-t)^{-2/3}(1-vt)^{-1/3}dt}
                {\int_0^1 t^{-1/3}(1-t)^{-2/3}dt} . \tag{2}
\]
It continues real analytically through \(E=0\) on the principal hexagon. In particular the two triangles have identical periods wherever both exist. This equality concerns time at fixed energy, without shifting each center to zero.

Indeed put \(x=\tan s\), single valued since \(\cos s=0\) implies \(q=0\). Using physical coordinates \(2s,2t/\sqrt3\), one obtains
\[
 (\dot x)^2=3Q(x)/16,\qquad
 Q=4(1+x^2)-(qx^2+2kx+E-l)^2 .
\]
Modulo the lattice take \(|s|<\pi/2\), with \(t\) defined modulo \(2\pi\). Each regular component is an interval of \(x\) with its two sheets joined at the endpoints. The period is \(4/\sqrt3\) times the oval integral of \(dx/\sqrt Q\). It depends analytically on regular energies by factoring the endpoint roots and using a cosine substitution.

Here are details verifying the differential equation for this integral. At a simple root \(x_0\), put \(\alpha=Q'(x_0)/4,\ \beta=Q''(x_0)/24\), \(X=\beta+\alpha/(x-x_0),\ Y=-\alpha\sqrt Q/(x-x_0)^2\). Direct expansion yields \(dx/\sqrt Q=dX/Y\) and
\[
 Y^2=4X^3-\tfrac43(E^4-6Eq)X+
      \tfrac8{27}(E^6-9E^3q+27q^2/2).
\]
For \(E\ne0\) set \(z=Aq/E^3,\ X=E^2(1-4v/3)/3\). Then \(Y^2=(64E^6/729)G\), where \(G=(z-3v)^2-4v^3\). Thus \(EP\) is locally a constant times a closed integral of \(dv/\sqrt G\). To differentiate one may first take a complex contour around the two simple endpoint roots in the original variable. Its integral agrees with the oval integral up to orientation by shrinking to the cut, using integrable inverse square roots. After transformation the contour can be held fixed for nearby parameters by deformation away from branch points on the chosen lifted curve. We only need this at simple-root energies with \(z\notin\{0,1\}\).

For \(U=G^{-1/2}\) one has the polynomially checkable identity
\[
 [z(1-z)\partial_z^2+(1-2z)\partial_z-2/9]U
 =\partial_v(NG^{-3/2}),
 \quad N=-16v^4/9+16v^3/3-(3+4z/3)v^2+(z-2z^2/9)v .
\]
The right side integrates to zero. The left equation is invariant under \(z\mapsto1-z\). Its bounded solution at \(z=1\), normalized there to one, is \(F(1-z)\). Indeed the Taylor coefficients of \(F\) at zero start at one with successive ratios \((j+1/3)(j+2/3)/(j+1)^2\) by the binomial series and integration by parts. This gives the equation, continued to all real arguments below one by the integral. A second solution has a logarithmic divergence by reduction of order since the Wronskian is a constant times \(1/(z(1-z))\).

At each polygon center all three phases are equal modulo periods. Thus \(E_c^3=A(E_c+l)\) by the triple-angle identity, and the physical Hessian is \(-E_c\,\mathrm{Id}/2\), so \(P(E_c)=4\pi/|E_c|\). This fixes the bounded branch near the center including the double energy root when \(l=1\), since \(z\to1\) there too. Analyticity on the regular polygon family extends (2) across any intervening critical value of another polygon.

## Monotonicity

After multiplying the integrand of \(F\) by \(1/|E|\), its energy dependence in (2) is
\[
             |(1-t)E^3+At(E+l)|^{-1/3}.
\]
The quantity inside the absolute value has strictly positive derivative for \(E\ne0\). This proves the sign, including the one-sided center derivatives, throughout \(Eq>0\).

For the remaining part \(-l<E\le0\) use the following real continuation. For \(a=1/3,2/3\) define
\[
 B_a(y)=\frac{\int_0^1 t^{a-1}(1-t)^{a-1}(1-yt)^{-a}dt}
              {\int_0^1 t^{a-1}(1-t)^{a-1}dt}.
\]
For \(z\) large positive the two independent solutions of the equation for \(F(1-z)\) are \(z^{-a}B_a(1/z)\), as substitution and the ratios \((j+a)^2/[(j+2a)(j+1)]\) verify. Thus on the principal polygon
\[
 P(E)=C (Aq)^{-1/3} B_{1/3}(E^3/(Aq))
   -D E (Aq)^{-2/3}B_{2/3}(E^3/(Aq)),\qquad C,D>0. \tag{3}
\]
To verify the signs, first work at \(E>0\) near zero. The limit of \(z^{1/3}F(1-z)\) is positive by dominated convergence, since the limiting integrand has powers \(-2/3\) at both ends. The limit is approached strictly from below, since the extra factor is \((t+(1-t)/z)^{-1/3}<t^{-1/3}\). As \(B_{1/3}(1/z)>1\), the second coefficient in this basis must be strictly negative. Now (3) is analytic through zero and throughout \(-l<E\le0\). Each integrand depends there on energy through \((Aq-tE^3)^{-a}\), with an extra factor \(-E\) in the second term. Their derivatives have the asserted negative sign since \(A-3tE^2>0\). This proves \(P'<0\) on the whole principal polygon and \(P'>0\) in the triangles.

## Position and Fourier estimate

I give the details of (1) since a nonvanishing period derivative alone does not bound the inverse at a resonant orbit. This argument adapts the radial comparison in [19-high-frequency](19-high-frequency.md) to these cells without a numerical threshold.

Set \(p=P-P_c,\ P_c=P(E_c)\), take \(\theta=2\pi\tau/P\) for orbit time \(\tau\), and let \(Z(P,\theta)\) be physical position. With a suitable section, uniformly on each open polygon,
\[
 P\sqrt{\min(p,1)}\,|Z_P|\le C,\qquad
           |LZ|\le C\sqrt{\min(p,1)} . \tag{4}
\]
Near the center this follows from smooth Morse disk coordinates, since \(p\) is comparable to squared radius with nonzero derivative in that variable, and time can be normalized by integrating the positive smooth area density around the polar circle. Near the boundary start on a fixed regular section. On any compact intervening band, sections may be joined by smooth rotation of the time origin since the transverse parameter is an interval.

Here are estimates for the first inequality at the boundary. Write \(a=|q|\) small. By [18-hex-low](18-hex-low.md) (1), \(P\asymp1+|\log a|\) and \(|da/dP|\asymp a\). A single saddle visit between fixed sections takes \(\kappa^{-1}\log(1/a)+O(1)\) time, with derivative in \(\log a\) equal to \(-1/\kappa+O(\sqrt a)\) by differentiation in the split Morse box there. Thus the time \(s_j\) at section \(j\) has \(s_j=jP/m+O(1)\), \(ds_j/dP=j/m+O(\sqrt a)\), where \(m\) counts visits. Consequently on compact regular segments variation of time relative to their section at fixed angle has derivative \(O(1/P)\). On a ray \(C_0\sqrt a\le r\le d\) the same derivative is \(O((1+|\log r|)/P+\sqrt a)\), since the relative time is \(O(1+|\log r|)\). At fixed radius its derivative is \(O(a/r^2)\) by the smooth density in \(r,a/r^2\). Implicit differentiation using the positive time density relative to \(|dr|/r\) gives
\[
 |r_P|\lesssim r\big((1+|\log r|)/P+\sqrt a+a/r^2\big)\lesssim 1/P.
\]
The angular displacement multiplied by radius has the same bound by the angle formula. On the turning arcs \(r\le C_0\sqrt a\), the time to entry has bounded \(P\)-derivative by the ray calculation at the moving endpoint, and the relative time on the arc has bounded derivative too. After rescaling by \(\sqrt a\) the position is smooth with bounded derivatives in passage time and \(\sqrt a\) on the fixed hyperbolic piece, as follows from the rescaled flow. This gives \(O(\sqrt a)\) for the physical position derivative, proving (4).

Use radial measure \(d\mu=P|dE/dP|\,dP\). Its density has bounded ratio on every interval of length at most one, by the center derivative, regularity and (1) of [18-hex-low](18-hex-low.md). With \(g=(i\omega+L)f\), \(g_n(P)\) its coefficients in \(e^{-in\theta}\), and \(b=\min(p,1)\), (4) and Parseval give
\[
 \sum_n\int \left(P^2 b |g_n'|^2+
       \frac{n^2}{P^2 b}|g_n|^2\right)d\mu\le C\|\nabla g\|_2^2 . \tag{5}
\]
Also \(\|P g\|_2\lesssim\|\nabla g\|_2\) by the logarithmic period, spatial mean zero and \(H^1\hookrightarrow L^4\).

Assume \(\omega\ge1\) by conjugation. In the subtracted term of the index the multiplier is \(P_n/(P_n-P)\), \(P_n=2\pi n/\omega\), zero at \(n=0\), as in [18-hex-low](18-hex-low.md). For \(n<0\) use the upper bound \(2\pi|n|/(\omega P)\) and (5). For \(n>0\) count only \(P<P_n\), where \(|n|/P\ge\omega/(2\pi)\).

* If \(P_n-P\ge1\), the multiplier is bounded above by \(1+P\). Apply Cauchy with \(\|Pg\|_2\) and the \(O(1/\omega)\) bound for the restricted \(L^2\) norm by (5).
* Write \(d=P_n-P_c>0\). If \(1>P_n-P\ge d/2\), then \(P\) is bounded and the multiplier is \(O(1/b)\). Thus (5) pays this region at cost \(O(1/\omega^2)\).
* On \(0<P_n-P<\min(1,d/2)\), both \(P,b\) are comparable to their values at \(P_n\). Since \(g_n(P_n)=0\), Hardy on this interval gives \(\|g_n/(P_n-P)\|_{L^2(d\mu)}\lesssim\|g_n'\|_{L^2(d\mu)}\), by density comparability. For Lebesgue measure integrate the derivative of \(-|g_n|^2/(P_n-P)\) or use the distance variable, dropping the favorable far endpoint. Thus the contribution is bounded by
\[
 C\|P\sqrt b\,g_n'\|_{L^2(d\mu)}
   \|g_n/\sqrt b\|_{L^2(d\mu)}
 \le \frac C\omega\|P\sqrt b\,g_n'\|_{L^2(d\mu)}
   \|n g_n/(P\sqrt b)\|_{L^2(d\mu)} .
\]
Sum by (5). This proves (1) for large frequencies, and the same proof with constants adjusted on bounded nonzero frequencies yields the displayed order for \(|\omega|\ge1\). For \(0<|\omega|<1\) it suffices to enlarge \(C_\phi\) since (2) of [18-hex-low](18-hex-low.md) bounds the form below near zero and the preceding argument works above any fixed positive cutoff.

The checks of (2)–(3) are algebraic and analytic, without numerical use of a special-function package. The bound in (1) is qualitative. The main points to audit are the cubic change of variables, the branch through \(E=0\) and the section derivative in (4).
