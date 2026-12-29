# [1970-6](../../../catalog/1970/1970-6.json) · Density with fixed area and velocity

29 December 2026. Candidate dichotomy for a connected closed oriented smooth surface. Fix a smooth area form and a smooth vector field \(X\). Let \(\mathcal G_X\) be the smooth Riemannian metrics inducing this area for which \(X\) is a steady incompressible Euler velocity. Assume \(\mathcal G_X\ne\varnothing\).

* If \(X\) has **no nonconstant periodic trajectory**, there are no conjugate times for any \(g\in\mathcal G_X\).
* If \(X\) has **one nonconstant periodic trajectory**, those \(g\in\mathcal G_X\) for which positive times conjugate to zero have bounded gaps form a relatively open dense set in \(C^{1,\alpha}\cap W^{2,p}\), for every \(0<\alpha<1\), \(1\le p<\infty\). A single sequence giving density works simultaneously for all these exponents. In fact openness holds already in \(C^0\).
* One cannot in general replace that density topology by \(C^{1,1}\) or \(W^{2,\infty}\), even on the sphere, by the example at the end.

In particular the second assertion applies to **every nonzero steady velocity with a global stream**, using a regular value of that stream. This includes every nonzero steady velocity on a sphere. No perturbation of the velocity or area is used. The result concerns the relative space of metrics, not genericity of velocities on a fixed surface. Vorticity is allowed to change.

## Openness and the aperiodic case

By [19-storage](19-storage.md) and the [fixed-start argument](../proofs/19-transport-index-audit.md), bounded gaps are equivalent to existence of a smooth compact temporal test \(Y\) of negative index. For fixed such Eulerian \(Y\), write \(w=Y_t+[X,Y]\). Neither divergence freedom nor \(w\) changes with the metric in this class. The index
\[
       \int (|w|^2+dX^\flat(Y,w))\,d\mu\,dt
\]
depends continuously on the metric in \(C^0\): integrate the exterior derivative by parts onto the fixed smooth data, leaving only \(X^\flat\). Thus bounded gaps is relatively open.

For any metric in the class the vorticity \(\zeta\) is a first integral. If nonconstant, choose a nonzero regular value. A small annulus of nearby level circles with angular coordinate \(\theta\) has \(X=b\partial_\theta\), and divergence freedom makes \(b\) times the area density in these coordinates constant on each circle. Some such constant is nonzero since the velocity cannot vanish throughout an annulus of nonzero vorticity. Hence there is a nonconstant periodic trajectory. In the first case vorticity therefore vanishes by constancy and Stokes, and the index is just the integral of \(|w|^2\). This excludes two-zero Jacobi fields by uniqueness for the homogeneous transport equation. No converse to the irrotational implication is used: constant rational-direction velocities on a flat torus have periodic orbits.

## Where the periods are shortest

Suppose there are nonconstant periodic trajectories. Write \(P_*\) for the infimum of their positive periods. Then \(P_*>0\). Indeed if periods \(P_i\) tended to zero one could take initial points converging to one point, and the entire loops would lie in a single coordinate chart for large \(i\). In coordinates the velocity along a loop satisfies \(Z'=DX\,Z\), so \(Z(t)=Z(0)+O(P_i|Z(0)|)\) for \(0\le t\le P_i\), inconsistent with zero integral.

Take a minimizing sequence with initial points tending to \(x_*\). If \(X(x_*)\ne0\), the limiting trajectory has period \(P_*\). It has a collar with area coordinates \(ds\,d\theta\), \(\theta\bmod 2\pi\), \(s=0\) on that circle, \(X=-\Omega(s)\partial_\theta\), \(\Omega>0\). The closed area contraction has zero period on the orbit and so admits a local primitive on the collar, giving regular level circles. Normalize the time angle, then take area between circles divided by \(2\pi\) as transverse variable, choosing signs as needed. Thus \(\Omega(0)=2\pi/P_*\) is a maximum.

If \(X(x_*)=0\), the loops shrink to \(x_*\) by continuous dependence on the fixed bounded time interval. Normalizing the coordinate velocities by their initial magnitudes and taking a subsequence gives \(e^{tA}v\), \(A=DX(x_*)\), \(|v|=1\), with period \(P_*\) and zero integral over it. Since \(\operatorname{tr}A=0\), this forces eigenvalues \(\pm i\lambda\), \(\lambda>0\): real nonzero eigenvalues preclude periodicity, and in the nilpotent case a periodic solution is constant. Hence the local stream has a nondegenerate extremum. Use polar area coordinates of [19-center](19-center.md), \(s=\rho^2/2\), with \((\rho\cos\theta,\rho\sin\theta)\) smooth Cartesian coordinates. After reversing the velocity if necessary, \(X=-\Omega(s)\partial_\theta\), \(\Omega>0\) smooth up to zero, with \(\Omega(0)=\lambda\) by linearization. Now \(2\pi/\lambda\le P_*\), with the reverse inequality by the nearby periods. Velocity reversal preserves steady metrics and index sign under time reversal.

Thus in either case we can use the positive side of the \(s\) chart. With \(\Omega_*=\Omega(0)\), for small \(a>0\) set
\[
 L=\begin{cases}a&\text{regular circle},\\ a^2&\text{center}.\end{cases}
 \qquad
     0\le\Omega_*-\Omega(s)\lesssim a^2\quad(L<s<2L).                \tag{1}
\]
In the first case use \(\Omega'(0)=0\). In the second use bounded \(\Omega'\). These estimates allow plateaus and infinitely flat extrema.

## The localized change of metric

Start with any \(g\in\mathcal G_X\). Write the metric in the chart as
\[
       g=(1+B^2)A^{-1}ds^2+2B\,ds\,d\theta+A\,d\theta^2.
\]
Its vorticity \(\zeta=-(\Omega A)'+\Omega B_\theta\) is a smooth function of \(s\) alone, including at a center by smooth rotational invariance and even Taylor division. Fix \(\phi\in C_c^\infty((1,2))\) with \(\phi''=1\) on a nonempty smaller interval \(J\). For a large fixed \(M>0\), replace \(A\) by
\[
               A+\Delta A,\qquad \Delta A=M L^2\phi(s/L),
\]
keeping \(B\) fixed and using the same formula for the other coefficient. The area form is unchanged. The new vorticity differs by \(-(\Omega\Delta A)'\). For a steady Euler solution it is necessary and sufficient that \(\iota_X dX^\flat\) be exact, since divergence freedom is fixed. Its change is \(-\Omega(\Omega\Delta A)'\,ds\). In the disk case exactness follows immediately, extending its radial primitive constantly on the center and by zero outside the disk, after choosing the integration constant.

In the regular case one can arrange zero transverse integral even for a nonseparating collar. The integral equals \(\int\Omega'\Omega\Delta A\,ds\). If \(\Omega'\) vanishes on the collar nothing is needed. Otherwise take a fixed bump \(\psi\) supported in that collar away from zero, with nonzero pairing with \(\Omega'\Omega\). Add a multiple of \(\psi\) to \(\Delta A\) to cancel the integral. Its coefficient is \(O_M(L^3)\), and for small \(a\) its support misses the varying layer. This makes the change exact, with a primitive supported in the collar.

In both cases the metric remains positive definite and converges to \(g\) in the asserted norms. In fixed smooth coordinates the change on the layer has derivatives of order \(k=0,1,2\) bounded by \(C_M a^{2-k}\). For a regular circle this is immediate since \(A\) stays bounded below. At a center use Cartesian coordinates dilated by \(a\), dividing the pulled-back metric by \(a^2\). The layer now lies in a fixed compact annulus with radial coordinate \(s/a^2\). The coefficients in that coordinate and \(\theta\) are given by the same formula with entries \(A/a^2,B\). They have uniformly bounded smooth norms on the rescaled annulus and \(A/a^2\) is bounded away from zero by smooth Cartesian ellipticity. The added entry is \(Ma^2\phi(s/a^2)\); after division in the other entry the change is still \(O_M(a^2)\) in \(C^2\) there. Returning to Cartesian coordinates gives the stated bounds. No change at the center itself is required. The \(C^{1,\alpha}\) error is \(O_M(a^{1-\alpha})\) by interpolation. For \(W^{2,p}\) the layer has area \(O(L)\) and gives error \(O_M(L^{1/p})\). The fixed correction tends smoothly to zero.

## A negative test on that layer

Take any nonzero real \(\chi\in C_c^\infty(J)\), and set
\[
    \omega=\Omega_*+a^2,\qquad h=e^{i\theta}\chi(s/L),\qquad
    f=h/[i(\omega-\Omega)] .
\]
Thus \(h=(i\omega+X)f\), with smooth compactly supported stream \(f\). Using the temporal Fourier form in [19-circle](19-circle.md), or integrating the stream bracket by parts, the index at this frequency in the new metric is
\[
         \int\left( |dh|_{\rm new}^2+
                 \frac{\zeta_{\rm new}'}{\omega-\Omega}|h|^2
                                       \right)ds\,d\theta.          \tag{2}
\]
Indeed the vorticity term before substitution is \(\zeta_{\rm new}'\operatorname{Re}(f_\theta\bar h)\) as in (5) of [19-positive](19-positive.md), and \(f_\theta=h/(\omega-\Omega)\). On the test support
\[
       \zeta_{\rm new}'=\zeta'-(\Omega M L^2\phi(s/L))''
                          \le -M\Omega_*/2
\]
after first choosing \(M\) large enough and then \(a\) small enough. By (1), \(a^2\le\omega-\Omega\le C a^2\). Hence the second integral is at most \(-c M L/a^2\). The first is bounded above by \(C_1 L/a^2\): in the regular coordinates \(|dh|\lesssim1/a\), and in the center case this follows in the dilated Cartesian annulus. The constants \(c,C_1\) are independent of \(M\) because for each fixed \(M\) the metrics are eventually uniformly comparable to \(g\). Thus a fixed sufficiently large \(M\) gives strict negativity for every sufficiently small \(a\). Multiply the time harmonic by a compact temporal bump dilated long enough and take a negative real or imaginary part. The index divided by duration tends for the complex test to (2) times the squared norm of the bump, since the terms differentiating the bump are lower order for each fixed \(a\). This proves density.

## The endpoint is different

Take the fixed area, velocity and metric of [19-open](19-open.md), (1), with one admissible fixed small \(\epsilon\ne0\) and \(\delta=\epsilon^2/16\). We claim absence of conjugate times persists in a relative \(C^2\) neighborhood in \(\mathcal G_X\). For smooth tensors on the compact surface \(C^2,C^{1,1}\) and \(W^{2,\infty}\) have equivalent norm bounds by coordinate differentiation. In fact here the reference metric has strictly positive Gaussian curvature.

Retain the frequency notation in (6) of 19-open, with unperturbed \(r=R_\delta\), \(t=0\), \(w=\Omega-\omega/m\). That estimate controls \(E+\delta J\), in particular the full gradient energy of \(h\) by (5), with a positive constant since \(\delta\) is fixed. For any metric in the class within \(C^2\) distance \(\eta\), the same \(h\) is used, so the gradient error costs \(O_\delta(\eta(E+\delta J))\). Its vorticity satisfies
\[
     \zeta_{\rm new}=-(\Omega r_{\rm new})',\qquad
     \|r_{\rm new}-r\|_{C^2[-1,1]}\lesssim\eta,\quad
     r_{\rm new}=\langle g_{\rm new}(\partial_\theta,\partial_\theta)\rangle
\]
by steadiness and averaging. For the second derivative at a pole put \(u=\sqrt{2(1-|s|)}\). The difference of the means has the form \(u^2 b(u)\) for a smooth even function with \(C^2\) norm \(O(\eta)\) in \(u\), by averaging the Cartesian metric components paired with the unit angular vector. Two \(s\)-derivatives are bounded by a constant times \(|b''|+|b'|/u\), hence by \(C\eta\).

It remains to bound the change of the vorticity term. In each order \(m\ne0\), since \(f_m=\sqrt r\,\chi/m,\ h_m=-i\sqrt r\, w\chi\), this costs at most \(C\eta\int r|w||\chi|^2\). On \(|s|\ge1/8\) use the \(J_4\) bound from (3) of 19-open and Cauchy, giving \(O(\eta E_m)\). On the center use a nonnegative compact cutoff \(\gamma\) equal to one there, supported inside \(|s|<1/4\). Integrate
\[
 \int \gamma r |w||\chi|^2
    =-\int s |w|(\gamma r|\chi|^2)'
          -\int s (|w|)'\gamma r|\chi|^2
    \lesssim \sqrt{J_2 E_m}+J_2
\]
by \(|(|w|)'|\le C|s|\) almost everywhere, with \(r\) bounded below on this support. The order zero contributes no vorticity term. Thus the perturbation costs \(O_\delta(\eta(E+\delta J))\) uniformly in all frequencies. The tests, cutoff passage and endpoint argument in 19-open prove the claim. This proves the endpoint qualification without a smooth neighborhood assumption controlling derivatives of order above two.

