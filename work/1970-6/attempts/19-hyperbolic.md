# [1970-6](../../../catalog/1970/1970-6.json) · Two opposite behaviors on a single closed hyperbolic surface

29 December 2026. Candidate proof. On a closed oriented surface of constant curvature \(-1\), take any embedded closed geodesic and any prescribed collar. In an arbitrarily small subcollar there are two nonzero smooth steady Euler fields with the same support and with constant speed along each trajectory. One has **no conjugate times** and the other has **conjugate times with bounded gaps**. Both have positive sectional curvature directions by [19-curvature](19-curvature.md). This gives examples without flat patches or metric changes. In contrast, a compactly supported rotation of a hyperbolic disk with a stagnant collar, even with angular speed of changing sign, always has conjugate times.

## Mechanical form

Write the collar metric in normal and angular coordinates as
\[
 dr^2+\phi(r)^2d\theta^2,\qquad
 \phi(r)=A\cosh r,\qquad A=\mathrm{length}/(2\pi)>0.
\]
This follows from the normal Jacobi equation with zero derivative at the geodesic. Use \(X=-\Omega(r)\partial_\theta\), extended by zero, with \(\Omega\) smooth, even and supported in \([-\epsilon,\epsilon]\) strictly inside a collar \([-\delta,\delta]\). Its pressure derivative is \(\phi\phi'\Omega^2\). Even if the central geodesic is nonseparating there is a single global pressure since this derivative is odd.

We work directly on the full tangent space. As in [19-curvature](19-curvature.md) the material index for an Eulerian variation field \(Y\) is
\[
 \int\left(|Y_t+\nabla_X Y|^2-B(Y,Y)\right)d\mu\,dt,
 \quad B=\nabla^2P+R_X .
\]
Indeed subtracting the integral of pressure does not change the constrained action up to a constant, and makes the particle curves stationary even without the volume constraint. The mechanical second variation gives the formula. In the orthonormal frame \((\partial_r,\phi^{-1}\partial_\theta)\) put \(v=\phi\Omega\), \(b=\phi'\Omega\). The entries of \(B\) are \(2bv'-b^2,b^2\) and zero off-diagonal. Outside the collar the index is nonnegative.

For the angular mean \(Y=(y,z)\) we have \(y=F(t)/\phi\) by incompressibility. Its contribution, divided by \(2\pi\), is
\[
 \iint \phi\big(|y_t|^2+|z_t-2by|^2\big)dr\,dt
 +\int |F|^2dt\int_{-\delta}^\delta
       (\phi''-4\phi'^2/\phi)\Omega^2dr .\tag{1}
\]
Indeed the material derivative is \((y_t+bz,z_t-by)\). Integrate the time cross term by parts, complete the square, and integrate \(-2\phi'\Omega\Omega'\) in radius. In particular the possible harmonic flux through a nonseparating collar has not been discarded. If \(\tanh\delta<1/2\), (1) is nonnegative.

For any nonzero angular order \(m\) and temporal frequency \(\omega\), incompressibility gives the frame coefficients \((-im f/\phi,f')\) for a radial scalar \(f\). Set \(\alpha=\omega/m\), \(\chi=f/\phi\), \(w=\Omega-\alpha\). The contribution divided by \(2\pi m^2\) is
\[
 \int_{-\delta}^{\delta}\phi^3\left[
 w^2|\chi'|^2+
 \left(\frac{m^2-\phi'^2}{\phi^2}w^2+\Omega^2-\alpha^2\right)|\chi|^2
 \right]dr
 +[\alpha^2\phi^2\phi'|\chi|^2]_{-\delta}^{\delta}.\tag{2}
\]
For a check, before the substitution \(f=\phi\chi\) the integrated form is
\[
 \int \left(\phi w^2|f'|^2+
 \left[m^2w^2/\phi+2(\phi'\Omega)'w\right]|f|^2\right)dr .
\]
This follows by expanding the mechanical derivative as in the annular identity of [19-curvature](19-curvature.md); the boundary term of that step vanishes since \(\Omega=0\). Expanding in \(\chi\) and integrating the new cross term gives (2) using \(\phi''=\phi\). No boundary condition on \(\chi\) has been imposed. In particular the two boundary terms in (2) both have positive sign.

## A thin profile with no conjugate times

Take
\[
 \Omega(r)=\exp[-r^2/(\epsilon^2-r^2)]\quad(|r|<\epsilon),\qquad
 \Omega=0\quad(|r|\ge\epsilon).
\]
Fix \(0<\gamma\le1/4\) with \(\gamma<1/A^2\), and choose \(\delta\) small enough that
\((1-\phi'^2)/\phi^2\ge\gamma\) on the entire collar. Set \(c=1-\gamma\), \(\eta=\gamma/4\), and \(0<\epsilon\le\gamma\delta/8\). We will decrease \(\delta\) further depending only on \(\gamma\). For \(\alpha=0\), (2) is manifestly nonnegative. By symmetry consider just the right half-collar and divide (2) by \(\alpha^2\phi(\delta)^3\) when \(\alpha\ne0\).

If \(\alpha>0\), the region \(\Omega\ge\alpha\) is favorable. The remainder is an interval starting at \(r_0\) with \(\Omega(r_0)=\alpha\), or \(r_0=0\) if \(\alpha\ge1\). Put \(W=1-\Omega/\alpha\) there, so \(0\le W\le1\). The half-form is bounded below by
\[
 (\cosh\delta)^{-3}\int_{r_0}^{\delta} W^2|\chi'|^2dr
 -\int_{r_0}^{\delta} V|\chi|^2dr
 +\tanh\delta\,|\chi(\delta)|^2,\qquad
 V=c W^2+2\mathbf1_{r\le\epsilon}W.\tag{3}
\]
Indeed \(\gamma W^2+(1-W)^2-1=-cW^2-2W(1-W)\). If \(\alpha<0\), (3) holds instead on all of \([0,\delta]\) with \(W=1,V=c\), since \(|w/\alpha|\ge1\).

Set \(G(r)=\int_{r_0}^r V\). In both cases
\[
 G(\delta)\le c\delta+2\epsilon,\qquad
 G^2\le 12\delta^2 W^2 V.
\]
For the only delicate range \(\alpha>0\), \(r_0\le r\le\epsilon\), monotonicity gives \(G\le3(r-r_0)W\). Also \(W\ge (r-r_0)^2/(2\epsilon^2)\), since \(\Omega(r)/\alpha\le\exp(-(r^2-r_0^2)/\epsilon^2)\) by the formula for the profile. This proves the second bound there using \(V\ge2W\); elsewhere use \(W=1\), \(V=c\ge3/4\), \(G\le3\delta\). In the negative-frequency-ratio case the bounds are immediate.

Integration by parts and Young's inequality now yield
\[
 (1-\eta)\int V|\chi|^2dr\le
 (c\delta+2\epsilon)|\chi(\delta)|^2+
 \frac{12\delta^2}{\eta}\int W^2|\chi'|^2dr .
\]
Choose \(\delta\) so small that
\[
 \frac{(1-3\gamma/4)\delta}{1-\eta}\le\tanh\delta,
 \qquad \frac{12\delta^2}{\eta(1-\eta)}\le(\cosh\delta)^{-3},
 \qquad \tanh\delta<1/2.
\]
These choices are possible since \((1-3\gamma/4)/(1-\gamma/4)<1\). Then (3) is nonnegative. This covers every mode, so the full index is nonnegative by time Plancherel and angular Parseval. The zero-extension argument in [19-caps](19-caps.md) rules out a conjugate time.

## A second profile with the same support

Take \(\Omega\) positive in \((-\epsilon,\epsilon)\), even, one on a nonempty interval at the center and smoothly tapered to zero at both ends. In (2) use \(m=1\), \(\alpha=1+h\), \(h>0\) and a fixed nonzero smooth \(\chi\) supported inside the plateau. The angular and gradient terms are \(O(h^2)\) while \(\Omega^2-\alpha^2=-2h-h^2\). This gives a strictly negative test for small \(h\). By temporal dilation and the fixed-initial-time argument for closed surfaces used in [the paper](../paper.tex), positive times conjugate to zero have bounded gaps. For a nonisochronous version one may replace the plateau by any sufficiently close smooth even profile with the same support, since one smooth test is already strictly negative. Compare [Preston, Corollary 3](https://arxiv.org/pdf/2206.09537#page=4) on isochronous rotations.

## Contrast with a hyperbolic disk

Let \(\phi=\sinh r\) on a geodesic disk and take a smooth nonzero radial angular speed \(\Omega(r)\) supported away from its outer boundary. The field can be continued as zero. For \(m=1\) in (2) the potential coefficient becomes \(2\alpha(\Omega-\alpha)\), since \(1-\phi'^2=-\phi^2\). If \(\Omega\) has one sign, assume it positive somewhere and nonnegative elsewhere by reversal. Use a cutoff equal to one on the support and taper through the stagnant collar. The resulting cost is \(2\alpha\int\phi^3\Omega\,dr+O(\alpha^2)\), negative for small negative \(\alpha\). A cutoff at the pole costs arbitrarily little for fixed frequency by the cubic weight. If \(\Omega\) takes both signs, choose a negative \(\alpha\) between its minimum and zero, and select an interval component of \(\Omega>\alpha\) reaching the center if \(\Omega(0)>\alpha\). To ensure the other end is a resonance, reverse the flow so \(\Omega(0)\ge0\) and there is some negative value. Use the interval from zero to the first root \(\Omega=\alpha\). The potential is strictly negative inside, and approximating its indicator by interior cutoffs has vanishing derivative cost at the root and pole. This proves the disk conclusion without requiring a nonzero signed angular integral.

These are hand arguments. The distinction between disks and collars concerns the specified rotational geometries and profiles. It is not a classification of arbitrary steady fields on a negatively curved surface.
