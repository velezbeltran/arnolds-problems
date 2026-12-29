# [1970-6](../../../catalog/1970/1970-6.json) · Intrinsic tests at short periods on a surface

Candidate consequences of [19-circle](19-circle.md) and [19-center](19-center.md). The period differentiation below was also obtained by 16. Let \(X=J\nabla H\) be smooth steady on a closed oriented surface, with \(v=|X|,\ \zeta=\Delta H\) and \(k=-d\zeta/dH\) on a regular annulus. A local stream suffices. Write \(K\) for Gaussian curvature. All strict existence conclusions mean negative tests on arbitrarily small neighborhoods, hence conjugate times to the initial point with bounded gaps. These criteria do not assume any global relation between stream and vorticity.

## Regular circle

On any regular periodic trajectory where the period \(P\) is locally minimal in the adjacent family, the following suffices:
\[
 \boxed{\quad
 \oint \frac{4|\nabla v|^2-\zeta^2-2K v^2}{v^5}\,ds<0 .
 \quad} \tag{1}
\]
Here \(s\) is arclength. At a locally maximal period reverse the inequality. Local extrema are allowed to be degenerate or one of a continuum of equal periods. In particular on the unit sphere if speed is constant along the circle of locally minimal period, (1) is exactly
\[
             \operatorname{Var}_s(\kappa_g)<1/2 ,
\]
where \(\kappa_g\) is signed geodesic curvature and the variance is in normalized arclength. Thus a round curve is unnecessary for this test.

To verify this, use \(h=H\) as parameter, \(N=\nabla H/v,\ g=\operatorname{div}N\), and normal motion \(N/v\). Then \(g\) is geodesic curvature up to sign. We have
\[
 \partial_h ds=(g/v)ds,\qquad v_h=\zeta/v-g,\qquad
 g_h=-(1/v)_{ss}-(K+g^2)/v.
\]
Indeed for normal speed \(u=1/v\), the unit tangent and normal have covariant derivatives \(u_s N,-u_s T\) along the moving curve, and the length derivative is \(gu\). Commuting derivatives in \(g=\langle\nabla_T N,T\rangle\) gives the curvature term \(-Ku\) and the length correction \(-g^2u\). Hence
\[
 P'=\oint (2g/v^2-\zeta/v^3)\,ds,\qquad
 P''=k\oint v^{-3}\,ds+\oint \frac{4|\nabla v|^2-\zeta^2-2K v^2}{v^5}\,ds .
\]
For the second identity, the tangential term integrates as \(-2\int u^2u_{ss}=4\int u u_s^2\), and the normal numerator is \(4(gv-\zeta)^2-\zeta^2\). For constant \(v\) on the circle the first derivative equation gives \(\zeta=2v\langle g\rangle_s\), yielding the variance assertion.

Put \(\Omega=2\pi/P\), and use action \(I\) with \(|H_I|=\Omega\). If \(P'=0\), the normalized frequency is \(1-b(I-I_0)^2+o((I-I_0)^2)\) with \(b=\Omega^2 P''/(2P)\). The first inverse metric coefficient on the circle is \(A=v^2/\Omega^2\), so \(\langle1/A\rangle=\Omega^2\oint v^{-3}ds/P\). For a minimum with \(P''>0\), (1) implies \(k/b>2/\langle1/A\rangle\), hence strict existence by 19-circle. The same division at a maximum with \(P''<0\) gives that inequality for the opposite sign in (1).

If \(P''=0\), the strict test implies \(k\ne0\). Choose a smooth nonzero first angular output supported in \(|I-I_0|<\epsilon\), of fixed smooth profile in \((I-I_0)/\epsilon\), and take normalized temporal frequency \(1-d\epsilon^2\). For fixed \(d\ne0\) the divisor does not vanish on the support for small \(\epsilon\). After multiplication by \(\epsilon\), gradient energy stays bounded and the subtracted potential tends to \(k/d\) times the squared profile norm in action and angle, by the reciprocal formula of 19-circle. Take \(d\) of the sign of \(k\) and sufficiently small. This proves the degenerate case. More generally the same reasoning applies at any stationary inflection with \(k\ne0\).

## Nondegenerate center with scalar Hessian

Suppose a center of locally minimal period has scalar Hessian. Reverse and rescale the stream to make this Hessian minus the identity. In geodesic normal coordinates write
\[
 H=H_0-r^2/2+r^3 C(\theta)+r^4 B(\theta)+O(r^5),
\]
with \(r\) the geodesic radius. A sufficient condition is
\[
                   K(0)>48\langle C^2\rangle_\theta . \tag{2}
\]
In particular this holds on the unit sphere when the cubic jet vanishes, including rotational symmetry of order at least four around the center. At a center of locally maximal period the reverse strict inequality suffices.

For the proof put \(\rho=\sqrt{2(H_0-h)}\). The radial graph is
\[
 r=\rho+C\rho^2+(5C^2/2+B)\rho^3+O(\rho^4).
\]
Integrate area with density \(r-K(0)r^3/6+O(r^4)\) in geodesic polar coordinates (from the radial Jacobi equation). In the enclosed area divided by \(2\pi\) this gives
\[
 I=\rho^2/2+\big(3\langle C^2\rangle+\langle B\rangle-K(0)/24\big)\rho^4
      +O(\rho^5).
\]
Here \(\langle C\rangle=0\) by parity. Thus for \(\Omega=-H_I\) the number \(\beta=-\Omega_I(0)\) is \(24\langle C^2\rangle+8\langle B\rangle-K(0)/3\). The vorticity is a smooth function of \(H\) locally through the center by the ordinary Morse coordinates and smooth radial invariance. Its linear term vanishes, so \(C\) is a third harmonic. Comparing angular means in the quadratic term using \(\Delta(-r^2/2)=-2+K(0)r^2/3+O(r^3)\) yields
\[
      k(0)=32\langle B\rangle+2K(0)/3,\qquad
      k(0)-4\beta=2K(0)-96\langle C^2\rangle.
\]
For a locally minimal period \(\beta\ge0\). If positive, (2) gives \(k(0)/\beta>4\), and if zero it gives \(k(0)>0\) with \(\Omega-1=o(I)\). Both cases are covered by 19-center. At a locally maximal period use \(\beta\le0\) and reverse (2).

These signs are sufficient only. An anisotropic center or a large curvature variance on a fastest circle need not give either sign needed here.

*29 December 2026.*
