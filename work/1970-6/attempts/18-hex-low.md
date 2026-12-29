# [1970-6](../../../catalog/1970/1970-6.json) · Sharp small-frequency test for the equal triangular triple

29 December 2026. **Candidate partial proof.** Use the final equal-triple geometry in [18-hex](18-hex.md), with \(H=\sum_{j=1}^3\cos u_j\), \(\nabla u_j=e_j=e^{2\pi i(j-1)/3}\), \(\sum u_j=-\phi\) and \(0\le\phi<\pi/2\), on the basic phase torus. Use \(L=J\nabla H\cdot\nabla\), \(h=(i\omega+L)f\), with smooth complex streams of spatial mean zero. Write \(Q(h)=\operatorname{avg}(|\nabla h|^2-|h|^2)\) and
\[
 {\cal E}_\omega(f)=Q(h)+\omega\operatorname{Re}\operatorname{avg} i\bar h f .
\]
This is the time Fourier form in [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6). Set
\[
 D=\pi^2/12-\pi\sqrt3/24,\quad J_+=4\pi/9+\sqrt3/6,\quad
 C_*=\tfrac12\sqrt{(3/(2D)-2)(2+6/(\pi J_+))}.
\]
I obtain the following dichotomy, with \(C_*\) approximately .637.

* If \(\tan\phi>C_*\), the form admits negative tests at every sufficiently small positive frequency. Hence conjugate times have bounded gaps.
* If \(\tan\phi<C_*\), the form is strictly positive on nonzero streams at every sufficiently small positive frequency.

There is no conclusion here at equality, or on bounded-away-from-zero frequencies in the second case. In particular the latter does not rule out conjugacy. Positivity also applies at small negative frequencies by conjugation.

## Period and geometry estimates

Use \(k=\sin\phi,\ l=\cos\phi,\ \kappa=\sqrt3 l/2\), area \(V=8\pi^2/\sqrt3\). The critical graph bounds a clockwise hexagon and two counterclockwise triangles. Label each saddle by the index of its exceptional phase \(u_j=\phi\). The triangles traverse ordered label pairs \(j\mapsto j+1\) modulo three just as on the hexagon, since along a common open edge there is only one flow direction. Near each component take \(E=|H+l|>0\), period \(P_{\rm orb}=P\). On approaching the graph with \(m=6,3,3\) visits respectively,
\[
 P=(m/\kappa)\log(1/E)+O(1),\qquad EP'\longrightarrow -m/\kappa . \tag{1}
\]
For the derivative take Morse coordinates in a fixed saddle box with \(E=xy\) on a quadrant and area density \(b(x,y)\), so \(b(0,0)=1/\kappa\). Split \(\int_{E/d}^d b(x,E/x)\,dx/x\) at \(\sqrt E\), exchanging variables on one half. Differentiation in \(\log E\) gives the claimed limit by bounded first derivatives. Regular complements contribute bounded time and derivative. Periods are smooth and bounded off these collars including at elliptic extrema, by polar integration in Morse coordinates.

Choose a fixed section through each open edge where its two endpoint time delays are opposite, as in [18-hex](18-hex.md) following (7). Specifically, with \(t=0\) at the section and \(r\) physical distance to the relevant saddle, the time on the zero level is \(\pm\kappa^{-1}\log(1/r)+b_\pm+O(r)\), with \(b_+=-b_-\). The constants are the same on opposite edges by the logarithmic primitive there, and on rotated edges. The sections can be chosen equivariantly under rotations by \(2\pi/3\).

Here and below call passages at a saddle paired if the hexagon traverses them three edges apart. For \(C\sqrt E\le r\le d\) with \(C\) large and \(d\) small, the polar angle and the positive time density relative to \(|dr|/r\) are smooth functions of \(r,E/r^2\) as in [18-hex](18-hex.md). Their differences from the limiting angle and \(1/\kappa\) are \(O(r+E/r^2)\). For paired rays the **differences between densities** are \(O(r)\) uniformly, since at \(r=0\) the quadratic form is even. The two angles differ by \(\pi+O(r)\). Inside \(C\sqrt E\), rescale by \(\sqrt E\). The two passages then converge smoothly to opposite hyperbolic arcs with nonzero speeds, transverse at the end circles. After central inversion they agree to \(O_C(\sqrt E)\) in smooth parametrizations and time densities by Taylor's theorem and the implicit function theorem.

Thus spacings in flow time between consecutive sections of the hexagon equal \(P/6+O(E^{1/4})\). Indeed compare opposite pairs. From sections down to \(E^{1/4}\) the errors relative to critical times are \(O(E^{1/2})\) by integrating \(O(E/r^2)\). Below that radius the paired time difference is \(O(E^{1/4})\) by the preceding density estimates. Rotation identifies shifts by two, so all six spacings agree within this error. In particular at \(\omega P=2\pi\) phases of opposite sections differ in sign up to \(O(\omega E^{1/4})\).

## Compactness of a hypothetical negative sequence

Write \(\Pi\) for time average on each regular circle, \(L^{-1}\) for the inverse on the zero-average subspace there. Uniformly for \(\|h\|_{H^1}\le C\) and \(\omega\downarrow0\),
\[
 {\cal E}_\omega(f)\ \ge\
 Q(h)+\|\Pi h\|_2^2+
 \omega\operatorname{Re}\operatorname{avg} i\bar h L^{-1}(1-\Pi)h
 -O(\omega^2), \tag{2}
\]
with area-mean norms. For \(P\le\pi/\omega\), expand each nonconstant orbit mode to first order, paying \(O(\omega^2\|Ph\|_2^2)\), uniformly bounded after division by \(\omega^2\) by \(H^1\hookrightarrow L^4\), coarea and (1). The constant mode contributes its norm exactly.

For completeness, the omitted adverse potential at \(P>\pi/\omega\) is exponentially small by the following version of [18-merge](18-merge.md) (3). For orbit coefficient \(h_n\) of \(e^{-2\pi int/P}\), \(n>0\), write \(P_n=2\pi n/\omega\). The weight to bound above is \(P_n/(P_n-P)\) in measure \(P\,dE\), with \(h_n=0\) at \(P=P_n\). Away from \(|P_n-P|<1\) the positive part is at most \(1+P\), and \(n\le0\) costs at most one. These bounds and the ordinary first-order term are exponentially small in integral by Hölder and (1). On \(|P-P_n|\le1\), \(E\asymp d_n=E(P_n)\) and \(|P-P_n|\asymp |E-d_n|/d_n\). Then
\[
 |h_n'|\ \lesssim\ d_n^{-1/2}\|\nabla h\|_{L^2(dt)}
               +d_n^{-1}\|h\|_{L^2(dt)} .
\]
Indeed choose a regular section, differentiate trajectories at fixed \(t/P\) and decompose the derivative into \(Y+qL\) with \(Y=\nabla E/|\nabla E|^2\). The time derivative of \(q\) is bounded by \(C/|L|^2+|P'|/P\) by the flow equation and differentiating \(Y\). Here \(|L|\) denotes speed. Since \(\int |L|^{-2}dt\lesssim1/E\) by the ray estimates, \(\|q\|_\infty\lesssim1/E\). Integrate \(q Lh\) by parts using periodicity, \(\||L|^{-2}\|_{L^2(dt)}\lesssim1/E\), and \(n/P\) bounded. This proves the estimate. Cauchy from the zero at \(d_n\) bounds the adverse integral by
\[
 C P_n^2 d_n^2 \int_{|P-P_n|\le1}|h_n'|^2 dE
 \ \lesssim\ P_n^2(d_n+\sqrt{P_n d_n}).
\]
Use coarea and the area \(O(P_n d_n)\) for the \(h\) term. This sums exponentially by (1), proving (2).

Suppose \({\cal E}_\omega\le0\) along a sequence of positive frequencies tending to zero with \(f\ne0\). Then \(h\ne0\), since for low frequencies any possible resonance is on one of the measure-zero circles of (1). By orthogonality one can choose a single rotation character for \(f\) under the positive \(120^\circ\) symmetry cyclically permuting the phases. Normalize \(\|\nabla h\|_2=1\). Decompose \(h=p+w\) with \(p\) its first spatial harmonics. The flat Fourier eigenvalues are \(m^2-mn+n^2\), so (2) gives
\(\|w\|_{H^1}+\|\Pi h\|_2=O(\sqrt\omega)\).
Pass to a subsequence with \(p\to p_0\ne0\), \(\Pi p_0=0\). In the trivial character this is impossible, since the sine and cosine sums have linearly independent evaluations at two distinct diagonal centers and the mean tends there to the point value.

For the character \(\zeta=e^{2\pi i/3}\), with a function evaluated at the positively rotated point acquiring the factor \(\zeta\), write
\[
 p_0=uP_0+aR,\quad P_0=L(x+iy),\quad R=\sum e_j\cos u_j .
\]
These span the two dimensions in this character and both have zero orbit means by symmetry. For \(\bar\zeta\) use their conjugate basis. The last pairing in (2) converges to that on \(p_0\) by the period bound. By (7) of [18-hex](18-hex.md), for \(\zeta\) its value is
\[
 -2l|u|^2+2l|a|^2+4k\operatorname{Im}(a\bar u). \tag{3}
\]
Conjugating both function and coefficients reverses the sign. To estimate \(\liminf Q(w)/\omega\) one may count just the gradient concentrating at the three vertices. In fact take a weak \(H^1\) limit of \(w/\sqrt\omega\), strong in \(L^2\). Away from fixed small disks apply lower semicontinuity, then shrink the disks. The diffuse limiting contribution is nonnegative by the mean-zero Poincaré inequality.

## Two independent trace constraints

Put \(\xi=(\omega/\kappa)\log(1/r)\). In the \(\zeta\) sector write the circular means of \(w\) at saddle \(j\) as \(e_j A_\omega(\xi)\) by symmetry. In the other sector use conjugated labels. Then, on every fixed finite interval of \(\xi\ge0\), the functions \(A_\omega\) converge subsequentially uniformly and weakly in \(H^1\) to \(A\) with \(A(0)=0\). Extend them constantly for \(r>d\) using the trace at fixed \(d\), of size \(O_d(\sqrt\omega)\). The radial energy pays \(3(2\pi\omega/\kappa)\int |A_\omega'|^2\) before area normalization. Subtract each circular mean and divide by \(\omega\), writing the result as \(F_{j,\omega}(\xi,\vartheta)\) and extending by zero for \(r>d\). The angular energy pays \(\kappa\omega\sum_j\int|\partial_\vartheta F_{j,\omega}|^2d\vartheta\,d\xi\). Take a weak limit \(F_j\) in \(L^2_\xi H^1_\vartheta\), using angular Poincaré.

First take a triangular orbit at \(\omega P=2\pi n\), with \(n=2\) in the \(\zeta\) sector, \(n=1\) in the other. Write \(T=\pi n/3\). The resonance identity is \(\int e^{i\omega t}h\,dt=0\). Multiply by \(\omega\) and take the limit. On each incoming and outgoing portion the \(\xi\) interval tends to \([0,T]\) by (1), the time density after this rescaling tends to one, and the phase relative to the turn tends to \(e^{\mp i(T-\xi)}\). The interior sections and the rescaled turns contribute nothing to the limit. For the latter assertion, on a fixed rescaled annulus about \(r\asymp\sqrt E\), subtract the annular mean. The resulting \(H^1\) norm is \(O_C(\sqrt\omega)\) by scale invariance of the gradient and Poincaré, hence the same estimate holds on the arc by the uniform trace theorem. The annular mean is bounded by the circular estimates. On the rays the angular deviations contribute \(O(\omega)\) after rescaling by the angular trace bound. The three limiting vertex contributions coincide since \(\zeta e^{2iT}=1\) in the first case, \(\bar\zeta e^{2iT}=1\) in the second. Thus
\[
 0=\int_0^T\cos(T-\xi)(2la+A(\xi))\,d\xi,\qquad
 \int_0^T\sin(T-\xi) A'(\xi)\,d\xi=-2la\sin T .
\]
Cauchy gives the following lower bound for the radial cost divided by \(V\omega\),
\[
 \frac{3(2\pi/\kappa)(2l)^2}{VJ_\pm}|a|^2
   =\frac{6l}{\pi J_\pm}|a|^2,\qquad
 J_\pm=\int_0^T \frac{\sin^2(T-\xi)}{\sin^2 T}\,d\xi,\quad
 J_-=2\pi/9-\sqrt3/6 . \tag{4}
\]

Next take the hexagon at \(\omega P=2\pi\), in the \(\zeta\) sector only. Put \(T_0=\pi/6\). The angular constraint now uses the resonance identity **without** multiplication by \(\omega\). Number the six edges in flow order starting at zero, with directed half-differences of opposite displacements \(L_0 e^{i\gamma_j}\), \(L_0=2\pi/\sqrt3,\ \gamma_j=\gamma_0-j\pi/3\). Denote the outgoing and incoming limiting ray values of \(F\) along edge \(j\) by \(F_{j,+},F_{j,-}\), using edge indices instead of saddle indices. The constraint reads
\[
 \sum_{j=0}^5 e^{ij\pi/3}
 \left[u L_0 e^{i\gamma_j}+
 \int_0^{T_0}(e^{-i\xi}F_{j,+}+e^{i\xi}F_{j,-})\,d\xi\right]=0. \tag{5}
\]

Here are details justifying this limit.

* The \(P_0\) term tends edge by edge to its displacement times the section phase because of linear vanishing. The \(R\) term cancels between opposite passages. Subtract constant endpoint values on each side of each section as in [18-hex](18-hex.md). Their phase integrals cancel up to \(o(1)\) because paired section phases are opposite up to \(O(\omega E^{1/4})\), with paired travel times to \(C\sqrt E\) equal up to \(O_C(E^{1/4})\). Inner turns agree to \(O_C(\sqrt E)\) after inversion. The linearly vanishing remainders converge to the critical edge integrals, equal on paired edges by the logarithmic primitive for the cosine term and equality of travel delays. This is uniform for bounded coefficients, permitting \(p\to p_0\) at any rate.
* The circular means of \(w\) cancel as well. At equal radii \(r\ge C\sqrt E\) on paired rays the time densities differ by \(O(r)\), and the times relative to their sections differ by \(O(r+E^{1/4})\), integrating from the inner ends. Thus the density difference against the means contributes \(o(1)\) by boundedness and pointwise convergence to zero at fixed positive radius. The phase differences after reversing sign contribute \(O(\omega+E^{1/4})\). On the inner turns use the common annular mean and the preceding rescaled trace estimate. On compact regular parts the \(w\) traces tend to zero.
* On the angular part the densities in \(d\xi\) after the factor \(\omega\) are uniformly bounded and converge to one for \(0<\xi<T_0\). Phases relative to sections converge to the stated exponentials. Evaluation at the moving rays tends to evaluation at the limiting angles in \(L^2_\xi((H^1_\vartheta)^*)\) by the one-dimensional bound for differences of point values by distance to the power \(1/2\) times the derivative norm. Hence weak convergence suffices, also with the interval endpoints tending to \(0,T_0\).

By linear interpolation between adjacent rays the angular cost divided by \(\omega\) before area normalization is bounded below by
\[
 \kappa\sum_{j=0}^5\int_0^{T_0}
 \left(\frac{|F_{j,-}-F_{j+1,+}|^2}{2\pi/3}
       +\frac{|F_{j,-}-F_{j+4,+}|^2}{\pi/3}\right)d\xi .
\]
Indices are modulo six. This counts both sectors at every incoming ray. Projecting the six indices onto the pattern \(e^{i\gamma_j}\) preserves (5) and does not increase the cost, by discrete orthogonality. Thus one can use \(F_{j,\pm}=u e^{i\gamma_j} A_\pm\) if \(u\ne0\). Averaging \(A_\pm\) with \(\overline{A_\mp}\) preserves the constraint and decreases or preserves the cost. The calculation of \(D\) in [18-hex](18-hex.md) gives the lower bound \(3l|u|^2/(2D)\) after area normalization. For \(u=0\) use zero.

Combining (2)–(5) gives the leading lower bounds in the two sectors respectively,
\[
 \begin{split}
 l(3/(2D)-2)|u|^2+l(2+6/(\pi J_+))|a|^2-4k|ua|,\\
 2l|u|^2+l(6/(\pi J_-)-2)|a|^2-4k|ua|.
 \end{split}
\]
Both are positive definite below the asserted threshold, since \(2(6/(\pi J_-)-2)>5\) and \(4C_*^2<2\). This contradicts the sequence.

## Realizing the sharp upper cost

In the first sector take \(u=1\) and optimize \(a\) as in [18-hex](18-hex.md). Keep the angular profiles there supported strictly inside \(0<\xi<T_0\). For the radial profile alone replace the upper limit for its derivative by \(T=2\pi/3\). The integration-by-parts condition there uses precisely \(\sin(T-\xi)/\sin T\), so its optimized cost is now (4) with \(J_+\). Approximate the optimizing profiles by fixed smooth ones with a strict negative margin. The common small radial corrections to the finite moments can remain supported below \(T_0\). Choose \(\pi/2<T'<T\) beyond all supports and use \(\rho=e^{-\kappa T'/\omega},\ \eta=c_0\rho^2\). The exact strip correction and integration of [17-radial](17-radial.md) used in [18-hex](18-hex.md) apply on \(E\le5\eta/4\) unchanged. Neither the edge moment argument nor the scaled bumps require a period bound there. Take all corrections equivariant, by averaging over rotations with this character if necessary. Denote the resulting prescribed output by \(h_*\).

Outside \(E<\eta\), on each regular orbit the inverse in the chosen sector can be evaluated using the integral of \(e^{i\omega t}h_*\) over one third of the period divided by
\[
                 e^{i\omega P/3}\chi-1,
\]
starting at the desired point. Here \(\chi=\bar\zeta\) on the hexagon and \(\zeta\) on either triangle by the direction of rotation. This follows by integrating the equation with its integrating factor. It yields the solution at every point since translating the starting point differentiates the integral with just the corresponding endpoint difference. The only possible zero before the strip is \(\omega P=2\pi\) on the hexagon, at a simple root \(E_1=\exp(-2\kappa T_0/\omega+O(1))\). Indeed on the hexagon \(\omega P\le12T'+O(\omega)<8\pi\), and on the triangles \(\omega P\le6T'+O(\omega)<4\pi\). Near the strip boundaries the divisors are bounded below for fixed \(T'\).

At \(E_1\) the full weighted integral is \(O(\omega)\). To see the rate in (5), all angular supports are exponentially inside the ray approximation range, giving \(O(\omega)\) phase errors and exponentially small density errors there. The displacement and the linearly vanishing remainder in the \(R\) term give \(O(\omega)\) errors by the integrability of \(r|\log r|\) against \(dr/r\), with the replacement by the critical rays costing \(O(\sqrt{E_1})\) by integration of \(O(E_1/r)\) against \(dr/r\). The step terms cancel in opposite pairs to exponential accuracy. The new radial modifications are bounded, vanish outside exponentially small radii, and have bounded derivatives in \(\log r\). The paired density and phase difference estimates in the proof of (5) thus give exponentially small integrals of their differences. On the inner turns the same conclusion follows by smooth convergence after scaling and bounded logarithmic derivatives. There are no strip bumps on this orbit. The leading part vanishes by the chosen angular moment.

Choose a nonnegative smooth bump in a small fixed ball in the rescaled coordinates at one vertex meeting a single limiting hyperbola arc transversely, with positive time mass, and supported in \(E_1/2<E<3E_1/2\) on the hexagon side after scaling back. Its weighted integral at \(E_1\) has modulus bounded below because the phase varies by \(O(\omega)\) there. Projection onto the chosen character preserves this weighted integral at resonance, by the phase shifts under rotation. Subtract a multiple of size \(O(\omega)\) of the projected bump to give exact zero, at squared gradient cost \(O(\omega^2)\). This also zeros every third-period numerator at the root, since the three successive integrals coincide there.

The inverse now extends smoothly across that circle by division at a simple zero. Its magnitude is at most \(O(\omega^{-2})\) on the modified orbits. For the only small divisor use a fixed section on the hexagon and \(|\log(E/E_1)|\le1\). There its modulus is bounded below by a constant times \(\omega|\log(E/E_1)|\) by (1). The derivative of the numerator in \(\log E\) is \(O(1/\omega)\). Indeed split the third-period interval between the section and its rotated image into regular arcs, rays at \(r\ge C\sqrt E\) and rescaled turns. On rays at fixed \(r\) the differentiated angle and density are \(O(E/r^2)\), with bounded endpoint terms at the moving cutoff. On rescaled turns the parametrizations and time densities have bounded derivatives in \(\log E\). The prescribed outputs have uniformly bounded derivatives in angle and log radius, including the new bump. Consequently cumulative time derivatives stay bounded and the claimed estimate follows by the interval length. Continue from the section by integrating over at most one period. Outside this log interval the divisor is at least a constant times \(\omega\) by (1) and the period bounds. This proves the magnitude estimate. The inverse agrees with the strip inverse by uniqueness in this sector on overlaps.

Take all orbits with \(E<\exp(-b/\omega)\) for \(b>0\) sufficiently small that this includes every modification and \(\omega P<\pi\) on the rest. This band has exponentially small area, so the preceding polynomial bounds make its contribution to the pairing negligible. On the remaining orbits use zero means and \(O(P)\) bounds as in [17-radial](17-radial.md), or use the full-period inverse near elliptic extrema with cancellation of the constant term. There the period is smooth through the center and the full divisor nonzero. The limiting pairing is (3), and all extra bumps cost \(o(\omega)\) in the quadratic form including cross terms by Cauchy. This realizes the first lower bound to arbitrary precision in its coefficient, proving the strict upper assertion.

The most sensitive checks here are the different orders of resonance on the two polygons, the phase accuracy between opposite hexagon passages and the correction at \(E_1\). This is an analytic candidate, without a numerical assumption.

## The two-tied-leaders obstruction

Here is an adaptation to \(0<c<1,\ h=c\cos\phi>.5,\ k=c\sin\phi\) in [18-hex](18-hex.md). Assume
\[
                 2h\ne(1+2b)\sqrt{1-b},\qquad b=k^{2/3}.
\]
This excludes the secondary degenerate critical point. Let \(M,N,K,R\) be the constants of (5) in that note, but replace \(\pi/8+1/4\) by \(\pi/4\) in \(R\). Then
\[
                      N^2/M^2+K^2/(MR)<1 \tag{6}
\]
implies strict positivity at every sufficiently small nonzero frequency for every nonzero smooth mean-zero stream. The opposite strict inequality is the target of the extended radial construction of [17-radial](17-radial.md). In this section call the output \(p+w\), to avoid confusing it with \(h\).

All critical points are Morse under the exclusion. Indeed the root calculation in [18-hex](18-hex.md) gives either one or three simple roots in the negative disk, according to which side of the minimum one takes, and only the stated double root at equality. Estimate (2) works at every critical level. Additional saddle loops, if present, do not meet the principal graph since they lie in the open negative disk. The orbit-average kernel on the first eigenspace is precisely
\[
 p_0=L(2a_s s+2i a_t t)+a_r(\cos u-\cos v).
\]
Inclusion follows by the primitives in [17-radial](17-radial.md). The first eigenspace has two odd modes under \(t\mapsto-t\), both already included. On the four even modes use the basis \((\cos s\cos t,\sin s\cos t,\cos 2s,\sin2s)\). The principal saddle, principal maximum and the minimum at \(s=y>0,\ t=\pi\) give independent evaluations. At the principal saddles the common row is \((0,k,-1,0)\) and all neighboring means tend to it by logarithmic time concentration. At the two extrema the first entries are nonzero, and the ratios of last to first are \(-2\sin z,-2\sin y\) respectively for \(z\) in (8) of [18-hex](18-hex.md). They differ since \(y>z\), by evaluating \(\sin s-h\sin 2s-k\cos2s\) at \(z\) for \(k>0\) and by \(h>.5\) if \(k=0\). Thus there is at most one even mode in the kernel. Both the reflection and the averaging projection preserve this splitting, since reflection reverses the flow.

A nonpositive sequence therefore has \(p\to p_0\ne0\) and \(w=O(\sqrt\omega)\) in \(H^1\), without projection onto rotation characters. Work at the two principal saddles only. Each adjacent polygon has four visits. Opposite edge delays agree for each pair, by the vertical time primitive and the reflection across \(t=0\) reversing the curved edges as in [17-radial](17-radial.md). Normalize the sections so outgoing and incoming delays are negatives, separately on each pair. At fixed \(E=|H+h|\) each pair of successive section spacings three sections apart in the hexagon proof is now replaced by spacings **two** sections apart in the quadrilateral, still agreeing to \(O(E^{1/4})\) by the same inversion argument. Hence opposite sections are separated by half a period up to this error. Individual spacings are \(P/4+O(1)\) by (1).

Use independent radial means \(A_1,A_2\) and four-ray angular limits at the two vertices as before. Label the saddles so the radial output mode has values \(+2l,-2l\). At the positive-side second resonance \(\omega P=4\pi\), consecutive limiting phases differ by a sign. Taking the difference of the two vertex contributions gives
\[
 \int_0^{\pi/2}\cos\xi\,\frac{A_1'(\xi)-A_2'(\xi)}2\,d\xi=-2la_r .
\]
Thus the unnormalized radial cost in the coefficient of \(\omega\) is at least \(R|a_r|^2\).

For the first resonances \(\omega P=2\pi\) take both polygons. The directed edge order in [18-hex](18-hex.md) is \(1,2,3,4\) on the positive side and \(1,4,3,2\) on the negative side. The latter follows by taking the other outgoing ray at each saddle. Thus the two moment rows on the four directed edge contributions are the projections onto \((-i)^j\) and \(i^j\). The limiting profiles of \(w\) are the **same** on the two sides of each edge by angular trace continuity. The circular means cancel on each side by paired section spacing. The constant-step and linearly vanishing radial-mode remainder cancel as in (5) above, since their paired regularized integrals agree by both primitives of [17-radial](17-radial.md). The two displacement projections of \(p_0\) are \(2\pi(a_s+a_t)/2\) and \(2\pi(a_s-a_t)/2\) respectively by the formula for \(J_j\) in [18-hex](18-hex.md).

In detail, project each incoming and outgoing list onto these two patterns, with coefficients \(A^\pm_{\rm in},A^\pm_{\rm out}\) in the listed order of patterns. For each sign one has
\[
 \int_0^{\pi/4}
 (e^{-i\xi}A^\pm_{\rm out}+e^{i\xi}A^\pm_{\rm in})d\xi
           =-2\pi(a_s\pm a_t)/2.
\]
Linear angular interpolation bounds the energy from below using the adjacent pair differences of incoming \(j\) and outgoing \(j+1,j-1\), with respective weights \(1/L_+,1/L_-\). The two patterns are orthogonal for this form by discrete Fourier decomposition. The sharp one-pattern bounds from (4) in [18-hex](18-hex.md) and its conjugate-pattern calculation give a total of at least
\[
 4\kappa\pi^2\left(|a_s+a_t|^2/S_-+|a_s-a_t|^2/S_+\right).
\]
They apply to complex coefficients by first dividing by the scalar on the right side of each constraint when nonzero and averaging the normalized pair with its conjugate exchange.

Adding the skew contribution of (1) in [17-radial](17-radial.md) gives the lower bound on \(V\liminf{\cal E}_\omega/\omega\)
\[
 M(|a_s|^2+|a_t|^2)+2N\operatorname{Re}(\bar a_s a_t)
   +R|a_r|^2+2K\operatorname{Re}(\bar a_t a_r).
\]
The complex extension uses the fact that the first and third basis functions are real and the middle one purely imaginary. The first and third pair to zero in the skew form by \(t\)-reflection. Condition (6) makes the displayed matrix positive definite, proving the obstruction.
