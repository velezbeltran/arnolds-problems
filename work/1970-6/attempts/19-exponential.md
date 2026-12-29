# [1970-6](../../../catalog/1970/1970-6.json) · A test built from the mean angular metric and its second derivative

29 December 2026. Candidate result on any regular annulus of a smooth steady Euler field on a closed oriented surface. It also applies across zeros or sign changes of angular speed whenever the circle coordinates used below extend there. No circular symmetry is assumed for the surface metric.

Use area coordinates \(I,\theta\) with \(\theta\) of period \(2\pi\), area \(dI\,d\theta\), and \(X=\Omega(I)\partial_\theta\). On a family of regular orbits these are obtained by using signed area between circles divided by \(2\pi\) and an angle proportional to flow time. Use angular averages to define
\[
 R=\langle|dI|^2\rangle=\langle g_{\theta\theta}\rangle,\quad
 G=\langle|d\theta|^2\rangle-
             \langle dI\cdot d\theta\rangle^2/R.
\]
Choose the origin of angle depending on \(I\) to kill the mixed mean. Then \(G=\langle|d\theta|^2\rangle\). Steadiness implies the vorticity is a function of \(I\) and
\(\zeta=(R\Omega)'\) by integrating the exterior derivative of the velocity one-form. This holds even on a stagnant interval by zero velocity and at its edges by continuity.

**Necessary condition for failure of bounded gaps.** For all real \(\lambda\) and real smooth compactly supported radial functions \(\chi\),
\[
 \boxed{\quad
 \int R e^{2\lambda\Omega}
   \left\{R|\chi'|^2+
    \left[G-\frac{R'^2}{4R}+(\lambda\Omega-\tfrac12)R''\right]\chi^2
   \right\}\,dI\ge0 .
 \quad}                                                            \tag{1}
\]
A nonzero compactly supported \(\chi\) and a nonzero \(\lambda\) giving **equality** also suffice for bounded gaps, as shown below.

Indeed in the notation of [19-storage](19-storage.md), take two fields given by real and imaginary parts of the stream
\(f=\psi(I)e^{i\theta}\), with real compactly supported smooth \(\psi\). Under \(U(t)\) their streams combine into \(e^{it\Omega}f\). The sum of squared norms is
\[
            2\pi(A+Bt^2),\quad
 A=\int(R|\psi'|^2+G\psi^2)\,dI,\qquad B=\int R(\Omega')^2\psi^2\,dI .
\]
The pairing by \(K\) is \(-\pi\int\zeta'\psi^2\,dI\) by the stream bracket. Consequently (5) of 19-storage gives
\[
              \left|\int\zeta'\psi^2\right|\le 2\sqrt{AB}
\]
including \(B=0\). Thus \(A+\lambda\int\zeta'\psi^2+\lambda^2 B\ge0\) for every \(\lambda\). Integrate by parts in the middle term using \(\zeta'=(R\Omega)''\). The whole quadratic becomes
\[
 \int R\left|\psi'-\frac{R'}{2R}\psi-\lambda\Omega'\psi\right|^2+
   \left[G-\frac{R'^2}{4R}+(\lambda\Omega-\tfrac12)R''\right]\psi^2\,dI .
\]
Substitution of \(\psi=\sqrt R\,e^{\lambda\Omega}\chi\) proves (1). At fixed \(\lambda\), a compactly supported null function would solve the corresponding second-order linear ordinary differential equation by polarization, hence vanish by uniqueness from the collar off its support. This proves strictness.

## A local consequence including the ends

Suppose \(\Omega\) has a positive local maximum where \(R''<0\). This includes a maximum at a smooth nondegenerate elliptic center with one-sided derivatives in area. Then every neighborhood of that circle or center supports a negative index test and positive times conjugate to zero have bounded gaps. Here one can also use a negative local minimum by flow reversal, or a positive local minimum with \(R''>0\) by taking \(\lambda\to-\infty\). For a non-strict extremum with a plateau the qualification below applies.

For a strict interior maximum choose a compactly supported \(\chi\) identically one near the point with \(\Omega\) strictly smaller on the support of \(\chi'\). Take support where \(\Omega R''\) is strictly negative. Letting \(\lambda\to+\infty\) in (1), the bounded zeroth-order remainder is dominated by \(\lambda\Omega R''\), while the derivative cost is exponentially smaller than the negative contribution from a fixed smaller subinterval. The same proof works whenever the extremum is approached by strictly smaller values on both sides, using bands cut at such values. Otherwise there is a one-sided plateau adjacent to the extremum, and one can simply take \(\chi\) supported inside that plateau; the negative coefficient grows linearly there without any change in relative exponential weights. The argument for a minimum is identical after the stated sign change.

At a smooth nondegenerate elliptic center choose \(I\) increasing from zero and angle as in [19-center](19-center.md), reversing time as necessary. The metric is smooth in \(\sqrt{2I}(\cos\theta,\sin\theta)\). Before the angular gauge change, Taylor expansion in these coordinates gives
\[
 R=c I+O(I^2),\quad \langle|d\theta|^2\rangle=c/(4I)+O(1),
              \quad \langle dI\cdot d\theta\rangle=O(I)
\]
where \(c\) is the trace of the inverse metric at the origin. The odd Taylor terms integrate to zero, the mixed mean at order zero vanishes by symmetry of the matrix, and the radial averages after extracting the natural powers of \(I\) are smooth up to zero. Thus \(G-R'^2/(4R)\) stays bounded. At each fixed \(\lambda\), (1) passes to a cutoff constant one at zero by approximation: the derivative cost of cutting near zero on width \(\epsilon\) is \(O_\lambda(\epsilon)\) since \(R^2=O(I^2)\). The preceding maximum argument now works unchanged.

This sign condition uses only the instantaneous metric and angular speed, and the derivation makes no finite-order assumption on the speed extremum. At an interior turning point it is not claimed sharper than the harmonic-mean metric test of [19-circle](19-circle.md).

## Rotational data

For \(g=dr^2+\phi(r)^2d\theta^2\), \(dI=\phi\,dr\), the quantities satisfy \(R=\phi^2,\ G=1/\phi^2,\ R'=2\phi_r,\ R''=-2K_{\rm base}\). Thus any positive maximum of speed at strictly positive base curvature gives the result. A nonzero **minimum** of absolute speed at strictly negative curvature also gives the result, locally on arbitrarily small bands. The derivative cost and potential in (1) use no derivative of speed. On a sphere of revolution the integrated whole-surface necessary condition obtained using both pole cutoffs is
\[
   \int e^{2\lambda\Omega}
        (1-\phi_r^2 + K_{\rm base}\phi^2(1-2\lambda\Omega))\,\phi\,dr
             \ \ge\ 0\qquad(\lambda\in\mathbb R).
\]
This also allows prescribed rotational \(\Omega\) vanishing to any order at one or both poles, since the smooth polar metric and smooth rotational velocity give the needed one-sided expansions independently of the speed.
