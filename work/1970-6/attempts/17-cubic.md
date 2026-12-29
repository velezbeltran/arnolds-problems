# [1970-6](../../../catalog/1970/1970-6.json) · An index test at the triangular cubic saddle

29 December 2026. **Candidate proof.** This addresses an exceptional phase of the three-wave triangular problem raised by reviewer 18. No simple Morse condition or essential circle is needed. The step most in need of independent checking is the cost of correcting the six regular branches near the degenerate point.

Let \(u,v\) be the phases of independent reciprocal vectors \(p,q\) of common squared norm \(\lambda\), with \(p\cdot q=-\lambda/2\). Then
\[
 H=\cos u+\cos v+\cos(u+v+\pi/2)
\]
has conjugate points on the associated steady Euler geodesic. The sign of the phase can be reversed by spatial inversion. This includes any finite covering of the phase torus and, by strictness of the test, a neighborhood of the three-wave coefficients on the same shell.

Set \(U=u-\pi/2,V=v-\pi/2\), so
\[
 H=\sin(U+V)-\sin U-\sin V
   =-4\sin(U/2)\sin(V/2)\sin((U+V)/2).
\]
Work on the \(2\pi\)-periodic \(U,V\) torus with probability measure and write
\[
 X=H_U\partial_V-H_V\partial_U,\qquad
 Q(h)=\int\left(|h_U|^2+|h_V|^2-\Re(\bar h_U h_V)-|h|^2\right).
\]
For a complex smooth periodic stream \(g\) at temporal frequency \(\omega\) and \(h=(i\omega+X)g\), it suffices to obtain
\[
 I_\omega=Q(h)+\Re\int \bar h\,i\omega g<0.
 \tag{1}
\]
This is [Le Brigant and Preston §2.3 (6), p. 6](https://arxiv.org/pdf/2304.05674v3#page=6), using \(\Delta H=-\lambda H\), rescaling time by \(|\det(p,q)|\) and reversing time for the opposite orientation. Multiplication by a slowly dilated compact time bump after modulation gives a smooth endpoint-vanishing test. Indeed the sum of the real and imaginary indices has leading term proportional to the duration times (1), all time-bump cross terms integrate to zero and the derivative cost decreases like the inverse duration. Use the separate geometric argument in [the manuscript](../paper.tex) for the implication to conjugate times. The construction uses periodic phase functions only, so lifts directly to a cover.

## Geometry and the signed pair

The zero set is the three circles \(U=0,V=0,U+V=0\) modulo \(2\pi\), meeting only at the origin. In the square \((0,2\pi)^2\) the two complementary domains are open triangles. Each has just one critical point, a nondegenerate extremum at \(U=V=2\pi/3\) or \(4\pi/3\). Indeed the critical equations are \(\cos U=\cos V=\cos(U+V)\), and the Hessians at these two points are definite. Every nonzero regular level consists of a single circle by continuation from the corresponding extremum through the intervening compact regular bands.

Use two real null modes of the polarized form \(Q\),
\[
 h_1=XU=\cos V-\cos(U+V),\qquad h_2=\sin U-\sin V .
\]
The first has time mean zero on every regular orbit because \(U\) is single valued inside each triangle. The second has time mean zero by the interchange of \(U,V\), which preserves each orbit and reverses its direction. Write \(g_j^0\) for the unique primitive \(Xg_j^0=h_j\) of time mean zero on each regular circle. These are defined almost everywhere. The first is \(U\) minus its time mean. Crucially,
\[
 \int g_1^0 h_2=\int U(\sin U-\sin V)=-1,
 \qquad \int h_1 g_2^0=1.                                \tag{2}
\]
Use coarea with measure proportional to \(dH\,dt\) along orbits, time integration by parts, and the ordinary branch \(0<U<2\pi\). Integrability follows from the estimates below.

## Quantitative correction

For \(\omega>0\) small and either \(h_j\) we construct smooth \(h_{j,\omega},g_{j,\omega}\) with
\[
 h_{j,\omega}=(X+i\omega)g_{j,\omega},\qquad
 \|h_{j,\omega}-h_j\|_{H^1}=O(\omega\log(1/\omega)),\qquad
 g_{j,\omega}\longrightarrow g_j^0\text{ in }L^2 .
 \tag{3}
\]

Use Euclidean polar coordinates \((r,\theta)\) centered at the origin in a small coordinate disk. There \(H=r^3 b(r,\theta)\) with \(b\) smooth and \(r=0\) leading form \(-UV(U+V)/2\) on the unit circle. Its six angular zeros are simple. For \(|E|=|H|\le\kappa r^3\) with small fixed \(\kappa\), the six arcs are graphs
\[
 \theta=\Theta_j(r,E/r^3),\qquad
 |dt/dr|=r^{-2} B_j(r,E/r^3),                                \tag{4}
\]
where the graph functions and factors are smooth with bounded derivatives on the indicated compact chart, and the factors are positive bounded away from zero. This follows from \(|Xr|=|H_\theta|/r\). Outside the disk the three compact truncated zero arcs and their nearby continuations are regular flow boxes with bounded transit times and energy derivatives, since the circle delimiting the disk is transverse there.

These facts imply, for small nonzero regular \(E\), with period \(T(E)\),
\[
 T(E)\le C |E|^{-1/3},\qquad
 \int_{H=E}|h_j|\,dt\le C(1+|\log|E||).
 \tag{5}
\]
Integrate (4) from \((|E|/\kappa)^{1/3}\) upward, using \(|h_j|\le Cr\). Below that radius dilate by \(|E|^{1/3}\). In the new coordinates the rescaled Hamiltonian \(H(|E|^{1/3}\cdot)/|E|\) tends smoothly on a fixed disk to the homogeneous cubic. Its levels \(\pm1\) are regular by Euler's identity and meet the outer boundary transversely by the angular bound. Their perturbed arcs have uniformly bounded lengths and reciprocal speeds by a finite covering by implicit graph neighborhoods. The original transit times acquire the factor \(|E|^{-1/3}\). This proves (5), with bounded estimates away from zero by regularity and the Morse extrema. In particular \(g_j^0\in L^2\) by coarea and (5).

Fix small \(\kappa>0\) as in (4), and take \(\delta=A\omega\), \(\eta=\kappa\delta^3/4\) with \(A\) fixed sufficiently large that \(\omega T(E)\le\pi\) for \(|E|\ge\eta\), using (5). Cut \(h_j\) off radially to zero on \(r\le 2\delta\) and leave it unchanged on \(r\ge3\delta\), with a smooth cutoff of derivative \(O(1/\delta)\). Call the result \(h_*\). The cost in \(H^1\) is \(O(\delta)\) by its order of vanishing. For every \(|E|<2\eta\), outside \(r=\delta\) there are three arcs from that circle back to it, one for each open zero edge, by (4) and the regular continuations. Orient each in the flow direction, let \(t\) be time from the initial endpoint, and consider its moment
\[
 M(E)=\int_{\rm arc} e^{i\omega t} h_*\,dt .
\]
For each such arc
\[
 |M(E)|\le C\log(1/\delta),\qquad
 |M'(E)|\le C\delta^{-3}\log(1/\delta).
 \tag{6}
\]
Indeed the derivatives of the angle and time density in (4) are \(O(r^{-3})\) and \(O(r^{-5})\), and that of \(h_*\) at fixed radius is \(O(r^{-2})\), since the angular derivative is \(O(r)\). The derivative of cumulative time at fixed radius is at most \(C\delta^{-4}\), so the exponential derivative contributes at most \(C\omega\delta^{-4}\) times the absolute integral. The compact parts can be parameterized smoothly from their transverse sections with bounded intrinsic time derivatives with respect to energy. These bounds give (6).

On the outgoing branch of each arc use a nonnegative smooth bump \(b_\delta=\delta\varphi(r/\delta)\), \(\varphi\) nonzero supported in \((4,5)\). Extend in a fixed angular sector containing that branch, zero near all other branches, with cutoff one on the graph range. Its arc moment \(N(E)\) has absolute value bounded below, since the untwisted integral is comparable to one by (4) and \(\omega t\le C/A\) there. Increase \(A\) if necessary. The same estimates give \(|N'|\le C\delta^{-3}\). With \(\chi\) a smooth cutoff equal to one on \([-1,1]\) supported in \((-2,2)\), set
\[
 h_{j,\omega}=h_*-\sum_{\rm arcs}
      \chi(H/\eta)\frac{M(H)}{N(H)} b_\delta ,
\]
using the appropriate moments in each term. Every term extends smoothly by zero. Each correction is \(O(\delta\log(1/\delta))\) with gradient \(O(\log(1/\delta))\) on area \(O(\delta^2)\) because \(|\nabla H|=O(\delta^2)\) there. This proves the first norm estimate of (3). On \(|E|<\eta\) every corrected arc has zero moment.

In that strip solve from zero at each initial endpoint by
\[
 g_{j,\omega}(t)=e^{-i\omega t}\int_0^t e^{i\omega s}h_{j,\omega}(s)\,ds.
\]
The zero moments imply that this solution vanishes near both endpoints, so extend by zero in the disk \(r<\delta\). It is smooth across the open critical arcs by smooth time coordinates, and zero near the critical point. In \(|E|>\eta\) use the unique periodic inverse since \(0<\omega T(E)\le\pi\). These formulas agree smoothly at the interface: the zero-moment construction can be made on a slightly larger open strip by taking \(\chi=1\) on \([-5/4,5/4]\); there is then an open overlap on which uniqueness applies. At extrema one may use the formula
\[
 \frac{1}{e^{i\omega T}-1}\int_0^T e^{i\omega t}h_{j,\omega}(\Phi_t x)\,dt
\]
with \(\Phi_t\) the flow. The period is smooth at a Morse extremum, as seen by taking Morse coordinates and averaging the smooth area density on small circles. This is a smooth function of squared radius by its even extension.

Everywhere on \(|E|\le C_1\delta^3\), the inverse has size at most \(C_A(1+|\log\delta|)\). This follows directly on the arc region. Outside it use (5) and the periodic formula with period bounded below by \(c_{C_1}/\delta\) from a fixed annulus of radii comparable to \(\delta\) in (4), taking the annulus sufficiently large relative to \(C_1\). The integral of the correction is logarithmically bounded, by (4) on the bump supports. For \(|E|>C_1\delta^3\), with \(C_1\) sufficiently large, \(h_{j,\omega}=h_j\). Subtract one from the exponential in the numerator by the zero orbit mean, giving an inverse bounded by \(C\int|h_j|dt\) and pointwise convergence to \(g_j^0\) as \(\omega\to0\). The two regions together give the integrable square majorant from (5), proving (3).

## Sign

Take \(h=h_{1,\omega}+i h_{2,\omega}\) and the corresponding combination of inverses. By polarization against the exact null modes and (3), \(Q(h)=O(\omega^2\log^2(1/\omega))\). By (2) and (3) the remaining term of (1) is
\[
 \omega\int(h_2 g_1^0-h_1g_2^0)+o(\omega)=-2\omega+o(\omega).
\]
This proves strict negativity for a fixed sufficiently small positive frequency. All hypotheses on the coefficients needed for openness are preserved by varying the amplitudes and phases within this fixed Laplace shell. The same smooth stream at the same frequency gives a continuous strict inequality.

**Scope.** This proof addresses the indicated cubic saddle and its open neighborhood. For a nondegenerate saddle the same radius argument would not give the stated little-oh index cost, and the conclusion here does not settle other tied phases.
