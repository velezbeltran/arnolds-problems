# [1970-6](../../../catalog/1970/1970-6.json) · A spherical criterion without symmetry or transverse profile restrictions

Candidate theorem. On the round unit sphere let \(X=J\nabla H\) be smooth and steady. For a regular orbit of length \(\ell\), let \(T=X/v,\ v=|X|\), and use scaled arclength \(\theta\) of period \(2\pi\). Define
\[
          E=\langle |T'|^2\rangle-1,\qquad
          \langle f\rangle=(2\pi)^{-1}\int_0^{2\pi} f\,d\theta
\]
with ordinary ambient derivative in \(\theta\). Here \(E\ge0\) by circle Poincaré, since \(\langle T\rangle=0\). It is the length times the integral of squared ordinary curvature divided by \(4\pi^2\), minus one.

For every fixed \(C<\infty\) there is \(\epsilon(C)>0\) with this property. If some **maximal annulus of regular orbit circles** satisfies on every circle
\[
             E\le C,\qquad \max v\le(1+\epsilon(C))\min v , \tag{1}
\]
then positive times conjugate to zero have bounded gaps. In fact the proof of the speed criterion on an annulus with no round orbits gives a strictly negative stationary test. Nothing is assumed about rotation symmetry, angular momentum, critical degeneracy, transverse speed variation or other components of the flow. A maximal annulus means a connected component of the open set swept by regular periodic orbits. These have a product structure over the interval of stream values by continuation of a transversal in the normal gradient direction. Indeed the set of compact level circles has local saturated annulus charts by compactness and regularity, and distinct circles have disjoint such neighborhoods. The component quotient is a connected one-manifold with height a local coordinate, hence an interval since the height is real valued and strictly monotone in its induced orientation.

An exact sufficient inequality broader than (1) is given by (3) below. The argument uses the zero flux of a steady current to suppress the first angular order, then a quantitative estimate using embeddedness of the level curve. No compactness of the flow family in a spatial Sobolev norm is assumed.

## Orbit phase

Put \(R=\ell/(2\pi),\ N=JT\). On each oriented circle write
\[
 x'=R T,\qquad T'=aN-R x,\qquad N'=-aT .
\]
Use \(a_0=\langle a\rangle\), \(D=R^2+a_0^2-1,\ b=a-a_0\), so \(E=D+\langle b^2\rangle\). We have \(|a_0|\le1\) by Gauss–Bonnet on the disk to the left. Also \(D\ge0\), with equality only for round circles. Here is a frame proof. Rotate the tangent pair \(T,N\) so that its intrinsic turning relative to the curve parameter is the constant \(a_0\), by adding an angle of derivative \(a_0-a\). The frame with first column \(x\) still lifts to antipodal endpoints on the unit quaternion sphere by the turning argument of [19-frame](19-frame.md), since the extra angle is periodic. Its angular speed is the constant \(\sqrt{R^2+a_0^2}\). The antipodal distance gives the claim. In the equality case the lifted frame moves on a great semicircle, giving constant ambient angular velocity and a round path for the first column. This proof also applies to limits of such frame loops with \(R>0\), by uniform convergence and preservation of lift parity.

Two first moments vanish:
\[
               \langle b T\rangle=0,\qquad \langle v^2 T\rangle=0. \tag{2}
\]
The first follows by integrating \(N'\) and \(x'\). The second is the steady flux identity of [19-local-spin](19-local-spin.md), since \(v^2 T\,d\theta=R^{-1}v^2X\,dt\) in flow time. Explicitly, integrate the flux of \((H-h)\nabla X_i-X_i\nabla H\) on the circle of height \(h\). Its divergence is \((H-h)\{ \Delta H,x_i\}-X_i\Delta H\), and both terms integrate to zero on the disk by stationarity and tangency.

Define \(V=\langle v\rangle,\ w=v/V\). For any periodic \(f\) write \(\mathcal P f\) for the zero-mean primitive of \(f-\langle f\rangle\). Use the scalar
\[
 \mathcal B=
 \left\langle w(a^2+R^2-1)+\frac{|w'|^2}{w}\right\rangle
   -\min_{c\in\mathbb R}\left\langle w^3
             |\mathcal P(a/w)-c|^2\right\rangle .                    \tag{3}
\]
On a maximal annulus as above it suffices that \(\max v/\min v\) be bounded, \(\mathcal B\ge0\) throughout and \(\mathcal B>0\) on one orbit.

Indeed choose the additive origin of \(\theta\) smoothly across the annulus. Write \(N_H=\nabla H/v=-N\). The derivative of length under normal motion \(\partial_h=N_H/v\) is \(\partial_h ds=(a/(Rv))ds\), with \(s\) arclength. Hence for the derivative of the angle along this motion,
\[
       \partial_\theta(\partial_h\theta)
             =a/(Rv)-\langle a/(Rv)\rangle .
\]
This follows by differentiating the normalized arclength form on a transversal family. The free additive origin, a function of height, lets us choose \(\partial_h\theta=(\mathcal P(a/w)-c)/(RV)\) with the minimizing \(c\) of (3) on every circle. The minimizer is smooth and integrating the required change of origin on the open height interval has no boundary condition.

Take the complex output \(z=v e^{i\theta}\). Its orbit time mean is zero by definition of arclength. For every real compactly supported smooth height cutoff \(\chi\) the test \(\chi z\) is therefore the derivative \(L f\) along the flow of a smooth complex stream supported on the annulus. As \(\Delta X_i=qX_i\), with \(q=d(\Delta H)/dH\) along regular families, the stationary form is
\[
 \begin{split}
 \int |\nabla(\chi z)|^2+q|\chi z|^2
   &=\int v^2|\nabla\chi|^2
       +\int \chi^2 v^2\big(|d\theta|^2-|dT|^2\big)\\
   &=\int v^2|\nabla\chi|^2
       -2\pi\int \chi^2(V/R)\,\mathcal B\,dh .                    \tag{4}
 \end{split}
\]
Here \(|dT|^2\) is ambient. Its tangential term is \((R^2+a^2)/R^2\), and its normal term is \(v'^2/(R^2v^2)\) by divergence freedom. The corresponding phase terms are \(1/R^2\) and \(v^2(\partial_h\theta)^2\). Use \(dA=R\,d\theta\,dh/v\). The first equality follows by testing each component equation against \(\chi^2X_i\).

At either end of the interval the minimum speed tends to zero, since otherwise normal flow on a sequence of circles of uniformly positive minimum would continue the annulus past the endpoint. In fact along the normal direction \(|\partial_h v^2|\le2\sup|\nabla^2 H|\). This gives that continuation uniformly and, under bounded speed ratio, \(v^2=O(|h-h_*|)\) at each end \(h_*\) by integrating along normal trajectories. Thus cutting off in height collars of width \(\delta\) costs \(O(1)\) pointwise in \(v^2|\nabla\chi|^2\), and \(o(1)\) in the integral by shrinking area within the annulus. A strictly positive contribution in the last integral on any compact subinterval suffices under the claimed sign. A negative test in one real part yields bounded gaps by the fixed-start index argument.

## Uniform strict inequality at nearly constant speed

Write \(\|f\|^2=\langle|f|^2\rangle,\ w=1+u\) with \(\langle u\rangle=0\), and \(\eta=\|u\|_\infty<1/2\). Taking \(c=0\) in the upper estimate of the subtracted cost, and using \(\|\mathcal P\|\le1\), we have
\[
 \mathcal B\ge D+\|b\|^2+2a_0\langle ub\rangle+
        \|u'\|^2-\|\mathcal P(b-a_0u)\|^2
        -C_0\eta(\|b\|^2+\|u'\|^2).                               \tag{5}
\]
Indeed \(a/w=a_0+b-a_0u+O(\eta(|b|+|u|))\) and \(|a_0|\le1\).

Suppose a sequence satisfying \(E\le C\), (2), \(\eta\to0\), \(E+\|u'\|^2>0\) had \(\mathcal B\le0\). By (5) and bounded \(E\),
\[
              D+\tfrac34\|b_{\ge2}\|^2+\tfrac12\|u'\|^2\to0 ,
\]
where subscripts refer to both signs of each absolute Fourier order. After taking a subsequence and translating the angular origin, \(a\to a_*+B\cos\theta\) in \(L^2\), \(B\ge0,\ R\to R_*\) and \(R_*^2+a_*^2=1\). The frames converge uniformly after a subsequence to the solutions of the limiting frame equations, by convergence of their coefficients in \(L^1\) and compactness of initial data.

If \(R_*>0\), the frame equality just proved gives a round circle traversed at constant speed, so \(B=0\). If \(R_*=0\), translate \(x\) by its initial value and divide by \(R\) along the sequence. We obtain embedded spatial curves converging in \(C^1\) to a planar curve with unit tangent of angle \(a_*\theta+B\sin\theta\) up to a constant. The nearby curves lie on small spherical caps before rescaling, so their orthogonal projections on the limiting tangent plane are also embedded for all sufficiently large indices. By reflection and translating the parameter we may use \(a_*=1\). Closure forces
\[
 0=\int_0^{2\pi}\cos(\theta+B\sin\theta)\,d\theta
      =-\int_0^{2\pi}\sin\theta\sin(B\sin\theta)\,d\theta .
\]
The omitted cosine product is a periodic derivative or integrates directly to zero. Thus \(B=0\) or \(B>\pi\). In the latter case the angle \(\alpha(t)=t+B\sin t\) increases from zero past \(\pi\) before \(t=\pi/2\). At \(\alpha(t)=\pi\) the integral \(\int_0^t\cos(\alpha(r))dr\) is negative, by the strictly increasing weight \(1/\alpha'(r)\) in the angular variable. It is positive at \(\alpha(t)=\pi/2\). An intermediate zero therefore gives a transverse double point between parameters \(-t,t\), since \(\sin\alpha(t)\cos\alpha(t)\ne0\) and the second coordinate difference vanishes by oddness. This persists under \(C^1\) perturbation of the planar curve, a contradiction. Hence \(B=0\) in either case, and \(E\to0\).

Now \(\langle T\rangle=0,\ |T|=1\) and \(\|T'\|^2=1+E\), so \(\|T_{\ge2}\|^2\le E/3\). The first harmonics of \(T\) converge to an orthonormal cosine-sine pair by the pointwise unit norm of the limiting pure harmonic. In particular \(|\langle f_1 T\rangle|\gtrsim\|f_1\|\) uniformly for scalar real first harmonics. The two identities (2) give
\[
 \|b_1\|\lesssim\sqrt E\,\|b\|,\qquad
 \|u_1\|\lesssim(\sqrt E+\eta)\|u\| ,
\]
using \(w^2=1+2u+u^2\). Consequently the first orders in (5) cost only \(o(\|b\|^2+\|u'\|^2)\). At order \(j\ge2\), writing \(B_j=\|b_j\|,\ U_j=\|u_j\|\), the quadratic contribution before the error is at least
\[
   \tfrac34 B_j^2-\tfrac52 B_j U_j+(j^2-1/4)U_j^2
     \ \ge\ \tfrac14 B_j^2+(j^2-27/8)U_j^2 .
\]
This controls \(B_j^2+j^2 U_j^2\) by a uniform positive factor. Thus (5) is strictly positive, a contradiction.

For sufficiently small \(\epsilon(C)\) this proves \(\mathcal B>0\) unless \(E=\|u'\|^2=0\). In that exception the orbit is round by frame equality and the separate [circular-level theorem](19-local-spin.md) applies. This concludes the proof of (1).

The result is conditional on the stated control along the orbit family. No assertion that every steady flow admits such a family is made.

## Removing the curvature bound by a transverse identity

**Stronger claim.** The same result holds for a single absolute \(\epsilon>0\), with **no bound on \(E\)**. The new step controls the first harmonic of curvature in an integral across the annulus. In particular the compactness argument after (4) can be skipped. The threshold concerns the speed ratio along each individual trajectory, with no restriction on its variation between trajectories.

Keep the minimizing angular origin in (3). Use height time \(\tau\) given by \(dh=RV\,d\tau\), dots at fixed \(\theta\), and put
\[
   F=\mathcal P(a/w)-c,\quad \lambda=\langle a/w\rangle,\quad
   \mathscr D=\partial_\tau+F\partial_\theta .
\]
Thus \(\mathscr D\) is normal motion by \(-(R/w)N\), and \(\dot R/R=\lambda\). There are exact identities
\[
 \begin{aligned}
  \dot a+(Fa)' &= -(1/w)''-R^2/w ,\\
  \partial_\tau(V^2 w^2)&=2R V\zeta-
                   V^2\big(2a w+F(w^2)'\big).
 \end{aligned}                                                     \tag{6}
\]
Indeed the curvature \(g=\operatorname{div}(-N)=a/R\) satisfies \(\mathscr Dg=-(R/w)_{ss}-(1+g^2)R/w\) by normal variation as in [19-fastest](19-fastest.md). Use \(F'=a/w-\lambda\) for the first line. The second follows from \(\nabla^2 H(-N,-N)=\zeta-vg\). Crucially \(\zeta\) is constant in angle by stationarity.

Put \(L_0=(E+\|u'\|^2)^{1/2}\), with \(\|u\|_\infty\le\eta\le1/2\) uniformly. Write \(A=a_1=b_1,\ B=(w^2)_1\) for projections to the first harmonic space. We have
\[
 \|F\|_\infty+\|F'\|\lesssim L_0,\qquad
 \|B\|\lesssim \eta\min(1,L_0),\qquad
 \|u_1\|\lesssim\eta L_0 .                                         \tag{7}
\]
For \(F\), subtract \(a_0\) from \(a/w\) and use \(\|u\|\le\|u'\|\) and \(w\ge1/2\). The minimizing constant makes the weighted mean of \(F\) zero. For \(B\), the bound \(O(\eta)\) is automatic, and when \(E\) is less than a small absolute constant, (2) and \(\|T_{\ge2}\|\lesssim\sqrt E\) give \(O(\eta\sqrt E)\) by the uniformly independent first harmonics of \(T\) explained above. Finally \(2u_1=B-(u^2)_1\).

Project (6) to first order. We obtain
\[
        \|\dot A\|\lesssim L_0+L_0^2,\qquad
        \|\partial_\tau(V^2 B)+2V^2 A\|
                \lesssim \eta V^2 L_0.                            \tag{8}
\]
For the first estimate \(Fa\) costs \(O(L_0(1+L_0))\). The remaining term costs \(C(1+R^2)\|u\|\), using \(R^2\le1+E\) and both \(\|u\|\le\eta\) and \(\|u\|\le L_0\). For the second, \((aw)_1-A=a_0u_1+(bu)_1\) is \(O(\eta L_0)\). In the first harmonic of \(F(w^2)'\) integrate by parts against sine and cosine, writing \((w^2-1)'\) to obtain the same estimate from (7).

Take the inner product of the second relation in (8) with \(A\) and integrate by parts. By (7) and (8), \(|\langle\dot A,B\rangle|\lesssim \eta L_0^2\). Consequently
\[
              \int V^2\|b_1\|^2\,d\tau
                 \lesssim\eta\int V^2 L_0^2\,d\tau .               \tag{9}
\]

Here are endpoint details for (9). We have \(\int V^2(1+L_0^2)d\tau<\infty\), since
\(\int (v^2|dT|^2+|dv|^2)\,dA\) is bounded by the integrated ambient squared derivative of the smooth velocity, and its tangential contributions in these coordinates are
\[
           2\pi\int V^2\left\langle w(R^2+a^2)+|u'|^2/w\right\rangle d\tau .
\]
For boundary terms \(V^2\|A\|\lesssim_X VR\), using \(|T'|\lesssim_X R/V\). In turn \(2\pi VR=\oint v\,ds\to0\) at either end. Indeed on the portion of the annulus between a fixed circle and that end integrate \(\Delta H\) to obtain, up to sign, the flux through the fixed circle alone. To justify discarding the end, the gradient tends uniformly to zero there and can be extended by zero across that boundary. The extension is locally Lipschitz away from the fixed circle: along any short path leaving the annulus compare with zero at the exit using the original Lipschitz bound. Its divergence equals \(\Delta H\) inside and zero almost everywhere on the extension, by the density point argument. Equivalently do this extension on the whole closed disk bounded by the fixed circle, retaining the gradient only on the selected portion. The divergence theorem gives the flux identity. Moving the fixed circle to the end now gives the limit by boundedness of \(\Delta H\) and shrinking area. Thus the integrated boundary term \(V^2\langle A,B\rangle\) vanishes, proving (9).

Apply the estimate for orders \(j\ge2\) following (5). The \(j=1\) loss is bounded by an absolute multiple of \(\|A\|^2+\|u_1\|^2\). By (7) and (9), integrating (5) with weight \(V^2\) gives
\[
         \int V^2 \mathcal B\,d\tau
              \ge (c_*-C_*\eta)\int V^2 L_0^2\,d\tau
\]
for absolute \(c_*>0,\ C_*<\infty\). The signed left side is absolutely convergent by (7) and the endpoint estimates. Since \(V^2\,d\tau=(V/R)\,dh\), the cutoff proof of (4) works by dominated convergence even without a pointwise sign. For sufficiently small absolute \(\eta\) we obtain a negative stationary test unless \(L_0=0\) throughout, which gives round streamlines and hence conjugate times by the circular-level theorem. This proves the stronger claim.

## A limitation on removing the speed hypothesis

The pointwise inequality \(\mathcal B\ge0\) is **false** on arbitrary steady spherical profiles. For an actual example take
\[
                    H=-(\alpha^2 x_1^2+x_2^2)/2,\quad 0<\alpha<1 .
\]
It is a spherical harmonic of degree two up to a constant and is steady. Consider the ovals about the north pole with \(x_1=r\cos t,\ x_2=\alpha r\sin t\), reversing orientation where necessary. For fixed \(\alpha\), as \(r\to0\) the rescaled curves converge smoothly to the Euclidean ellipse, and \(v/(\alpha r)\to p(t)=(\sin^2 t+\alpha^2\cos^2t)^{1/2}\) smoothly. This follows directly by projecting the ambient gradient onto the sphere. In (3) one has the limiting data
\[
 R\to0,\quad |d\theta/dt|\to p/\bar p,\quad
 |a|\to \alpha\bar p/p^3,\quad
 w\to p\bar p/\overline{p^2},
\]
where bars denote mean in \(t\). Indeed the Euclidean turning angle of the limiting tangent has derivative of magnitude \(\alpha/p^2\) in \(t\). No uniformity of the limit in \(\alpha\) is needed.

Both bars stay bounded above and below by positive constants as \(\alpha\downarrow0\). For these limiting data the first bracket in (3) is bounded above by \(O(1/\alpha)\), using
\[
     \alpha^2\int p^{-4}dt=O(1/\alpha),\qquad
     \int |p_t|^2p^{-2}dt=O(1/\alpha).
\]
These follow by comparison with \(p^2\asymp\alpha^2+\operatorname{dist}(t,\pi\mathbb Z)^2\). But \(a\) has fixed sign and \(|\langle a/w\rangle|\asymp\alpha\int p^{-3}dt\asymp1/\alpha\). On \(\pi/3\le t\le2\pi/3\), \(w\gtrsim1\) and \(a/w=O(\alpha)\). Thus \(F'\) has fixed sign with magnitude \(\gtrsim1/\alpha\) on an angular interval of length bounded below. The squared integral of \(F\) on that interval is \(\gtrsim1/\alpha^2\) for every additive constant, by comparing its values on the first and last quarters. Hence \(\mathcal B<0\) for small fixed \(\alpha\) and then sufficiently small \(r\). This concerns the arclength test only. The flow itself has conjugate times by [19-sphere](19-sphere.md).

*29 December 2026.*
