# 1970-6 · A lower bound near shear · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json) · **Draft candidate argument.**
Fix positive integers \(m,n\) on the square flat torus of periods \(2\pi\).
For \(\psi=\cos(mx+ny)+c\cos(mx-ny)\), the target is
\[
                  \sqrt c\,T_{\rm first}\to+\infty\quad (c\downarrow0).
\]
This addresses the special family in [Le Brigant and Preston](https://arxiv.org/pdf/2304.05674v3),
§6 p. 16, within Arnold's question (printed p. 9 and comment pp. 235–236).
The argument needs independent checking, in particular the localization at the
boundary between stationary and rapidly rotating trajectories. No sharp rate
or general classification is claimed.

## Trace uniqueness for the limiting pendulum

Let \(v\) have period \(B=2\pi N\) for any positive integer \(N\).
Suppose \(f\in L^2([0,L]\times\mathbb R/B\mathbb Z)\), and suppose
\[
                   \int_0^L f(t,v_t)\,dt=0
\]
for almost every initial state of \(\dot v=r,\ \dot r=-\sin v\) with
\(E=r^2/2-\cos v>1\), for both directions of rotation.
Then \(f\) is independent of \(v\).

Indeed let \(F(\omega,v)=\int f(t,v)e^{-i\omega t}\,dt\), and write
\[
 s_E(v)=\int_0^v [2(E+\cos w)]^{-1/2}\,dw,\qquad P_E=s_E(B).
\]
The angular coordinate \(s_E\bmod P_E\) translates by \(\pm t\).
Taking its Fourier coefficients for the initial angle, and using both
directions, gives
\[
       \int_0^B F(\omega,v)\,s_E'(v)e^{\pm i\omega s_E(v)}\,dv=0
       \quad\text{when }\omega P_E\in2\pi\mathbb Z.
\]
This holds for all real \(E>1\) by continuity with harmonic number fixed.

Fix real \(\omega\ne0\) and \(j\in N^{-1}\mathbb Z\setminus\{0\}\).
For complex \(|E|>1\) solve the periodic equation
\[
 (A_E+\omega^2)q=e^{ijv},\qquad
 A_E=2(E+\cos v)\partial_v^2-\sin v\,\partial_v.
\]
It becomes the constant coefficient oscillator in \(s_E\), using a
locally chosen branch. The two homogeneous solutions \(e^{\pm i\omega s_E}\)
show periodic inversion is meromorphic, with possible simple poles when
\(\omega P_E\in2\pi\mathbb Z\). Indeed for nonreal \(E\) the imaginary
part of \(s_E'\) is strictly of one sign, also for real \(E<-1\).
At real \(E>1\), \(P_E'<0\). Inverting each of the two first-order
oscillator factors by partial fractions gives denominators
\(1-e^{\pm i\omega P_E}\) to the first power only. Uniqueness away from
the poles makes \(q\) single valued. Each pole has homogeneous residue.
Consequently
\[
                 M(E)=\int_0^B F(\omega,v)q'(v)\,dv
\]
is holomorphic throughout \(|E|>1\), by the preceding orthogonality.
At infinity, projection off constants gives
\(q'=-i e^{ijv}/(2jE)+O(E^{-2})\). Indeed \(2\partial_v^2\) has a bounded
inverse from mean-zero \(L^2\) to mean-zero \(H^2\), and the constant in
\(q\) does not enter that projected equation. Thus a contour integral of
\(M\) around any circle of radius greater than one recovers the indicated
spatial Fourier coefficient of \(F\) up to a fixed nonzero factor.

For sufficiently large \(|\omega|\) choose \(R\in[2,3]\) with
\(\omega P_R\) an odd multiple of \(\pi\). On \(|E|=R\), the map from
continuous forcing to \(q'\) has sup norm bounded uniformly in \(\omega\).
To see this, put \(y_\pm=(\partial_s\pm i\omega)q\), so that
\((\partial_s\mp i\omega)y_\pm\) equals the forcing. Integrate over a
full period along real \(v\) with differential \(s_E'(v)\,dv\), in the
direction in which the homogeneous multiplier has
modulus at most one throughout the integration. This is possible because
\(\operatorname{Im}s_E'\) has constant sign. The length of the curve in
the \(s\)-plane is uniformly bounded. The denominator is bounded below by
\(1-e^{-a}\) if \(|\omega\,\operatorname{Im}P_E|\ge a\). Otherwise
\(|E-R|=O(a/|\omega|)\), since the imaginary part is bounded away from
zero off a neighborhood of the positive real axis, and there vanishes
linearly with distance from it, uniformly in \(R\). Taking \(a>0\) small
ensures the phase stays close to the odd multiple. Finally use
\(q'=s_E'(y_++y_-)/2\).

Approximate \(q\) by the polynomial in \(E\)
\[
        \omega^{-2}\sum_{\ell=0}^{K-1}(-A_E/\omega^2)^\ell e^{ijv}.
\]
Its residual is bounded in sup norm by
\([C(1+|j|+K)^2/\omega^2]^K\), by summing absolute Fourier coefficients
and noting the bandwidth increases by at most one per step.
Taking \(K=\lfloor b|\omega|\rfloor\) with small fixed \(b>0\)
makes this exponentially small for fixed \(j\). The polynomial contributes
zero to the contour integral. The uniform bound just proved and boundedness
of \(\|F(\omega,\cdot)\|_2\) therefore give exponential decay of each
nonconstant spatial coefficient on the entire real frequency axis.
Fourier inversion extends the corresponding time function analytically to
a strip. It vanishes off \([0,L]\), hence everywhere. This proves uniqueness.

## Index, localization and contradiction setup

Put \(\varepsilon=\sqrt c,\ u=mx+ny,\ v=mx-ny\); use a rectangular
cover of period \(B\) in both coordinates with \(N=2mn\), since
\((N,0),(0,N)\) are integer combinations of \((m,m),(n,-n)\).
Scale time by \(2mn\varepsilon\) and fix the scaled interval \([0,L]\).
Write
\[
 H=\cos u+\varepsilon^2\cos v,\quad
 D=\partial_t+X,\quad X=a\partial_u+b\partial_v,\quad
 a=-\varepsilon\sin v,\quad b=\sin u/\varepsilon,
 \quad d=(m^2-n^2)/(m^2+n^2),
 \qquad P(x,y)=|x|^2+|y|^2+2d\operatorname{Re}(x\bar y).
\]
Take a smooth real stream \(g\) zero at both endpoints,
\(Y=(g_u,g_v),\ h=Dg\). By [Le Brigant and Preston](https://arxiv.org/pdf/2304.05674v3),
§2 Proposition 1 (6), integrating by parts gives the following index up
to a positive factor (cf. [17-dynamic](17-dynamic.md)):
\[
                  I=\int P(\nabla h)-hXg .
\]
Here and below \(\nabla\) denotes the pair of \(u,v\) derivatives.
It suffices to prove \(I>0\) for every nontrivial spatial gradient
at sufficiently small \(\varepsilon\) for each fixed \(L\).
Indeed a Jacobi field vanishing twice gives zero index and can be
extended by zero up to \(L\). The argument permits this piecewise
smooth extension. Spatially constant vector fields decouple in the
[material index](../proofs/19-transport-index-audit.md), since the mean
of a material derivative is the derivative of the mean and Hessian
times a spatial constant is a gradient. Their index is strictly positive
unless trivial. The estimates below also apply to Sobolev fields by
smooth approximation for each fixed \(\varepsilon\), as the contradiction
works for index divided by the normalization tending to zero from above.

An exact localization identity is useful. Define
\[
 J=P(DY)-a'b' P(Y)-ab(2g_u g_v+d|Y|^2)
\]
where primes denote single-variable derivatives. For a smooth invariant
weight \(\chi\) locally a function of \(H\),
\[
             \int\chi J
       =\int\chi P(\nabla h)-(\chi+H\chi_H)h Xg .                 \tag{1}
\]
In particular \(I=\int J\). To check, use
\(h_u=Dg_u+b'g_v,\ h_v=Dg_v+a'g_u\) and \(Db'=Da'=-ab\).
For the first square one gets
\[
 \int\chi(h_u^2-(Dg_u)^2)=
 \int\chi[b'(h_u g_v-h_v g_u)+a'b'g_u^2+ab g_u g_v].
\]
Interchange \(u,v\) and \(a,b\) for the second. Integrating by parts,
the two alternating terms give \(\int(\chi+H\chi_H)h Xg\)
since \(a'-b'=-H/\varepsilon\) and
\(H_u g_v-H_v g_u=-\varepsilon Xg\).
The mixed difference contributes
\(\int\chi[h_u h_v-Dg_u Dg_v]=\int\chi[a'b'g_u g_v+ab|Y|^2/2]\).

On any invariant region with \(|\sin u|\) bounded below independently
of \(\varepsilon\), for any nonnegative bounded invariant weight \(w\),
\[
          \int wJ\ge (1-|d|-O_L(\varepsilon))\int w|DY|^2 .       \tag{2}
\]
Indeed \(a'b'=-\cos u\cos v,\ ab=-\sin u\sin v\) are respectively
\(D(-\varepsilon\cot u\sin v)+O(\varepsilon^2)\) and
\(D(\varepsilon\cos v)\). Integrate by parts and use
\(\int w |Y|^2\le L^2\int w|DY|^2\) along trajectories.

Consider disjoint layers around \(u=j\pi\). By shifting \(u,v\) by
\(j\pi\) and reversing time when \(j\) is odd, each has the same
description as at zero. Choose small fixed \(\delta>0\), say \(1/20\).
On the rotating parts of a layer define the signed action \(p\) as
the \(v\)-average of
\[
   u(v)=\operatorname{sgn}(e)\arccos(\cos e-\varepsilon^2\cos v),
   \qquad H=\cos e,
\]
where \(e\) has the sign of \(u\). Use this for \(M\varepsilon<|p|<3\delta\)
with sufficiently large fixed \(M\). Write \(u=u(p,v)\) and choose
\(\theta_v=u_p\) with \(\theta-v\) of mean zero. Thus \(du\,dv=dp\,d\theta\),
\(X=W(p)\partial_\theta/\varepsilon,\ W=-H_p\).
Use the two graphs \(p=\pm\delta\) as boundaries of the core, including
the entire region between them. The shells have \(\delta<|p|<2\delta\).
Choose a smooth weight \(\chi=1\) on the core, tapering as a function of
\(|p|\) to zero by \(2\delta\), with \(\chi\ge1/2\) up to \(5\delta/4\)
and \(\chi<1\) strictly beyond \(\delta\). Use (1) separately on each
layer, and (2) for the remaining weight \(1-\sum\chi\).

Suppose to the contrary there is a sequence \(\varepsilon\to0\) with
\(\limsup I\le0\) after normalizing
\[
       \int_{\rm cores}|\nabla h|^2+
       \int_{\rm outside\ cores}|DY|^2+
       \sum_{\rm layers}\int_{\delta/2<|p|<\delta}
                       (|Dg_p|^2+|Dg_\theta|^2)=1.            \tag{3}
\]
The last term uses derivatives in the action and angle coordinates.
It avoids estimating radial derivatives across a core boundary where
the type of control changes.
Zero normalization forces \(Y=0\), by integrating \(Dg=h\) from
the initial endpoint in each core, and \(DY=0\) outside.
In each layer separately subtract a spatial constant from \(h\) at
each time so its average on that core is zero. Its time integral
vanishes by invariance and endpoint conditions, so the corresponding
primitive can be subtracted from \(g\). This leaves (1) unchanged.
The core \(L^2_t H^1_{u,v}\) norm of \(h\) is bounded by uniform
Poincaré (the boundary graphs converge smoothly to constants). In
particular \(\|h\|_{L^2(|u|<r)}\le C\sqrt r\) for \(0<r<\delta/2\)
and its trace \(h(t,0,v)\) is bounded in \(L^2_t H^{1/2}_v\).
All spacetime norms refer to the fixed scaled time interval.

## Rotation estimates

For \(r=|p|>M\varepsilon\) one has
\[
 u=p+O(\varepsilon^2/r),\quad u_p=1+O(\varepsilon^2/r^2),\quad
 \theta-v=O(\varepsilon^2/r^2),\quad \theta_p=O(\varepsilon^2/r^3),
 \qquad W\asymp p\ \text{in signed magnitude},\quad 1/2<W'<2.
\]
Indeed \(u/e\) is a smooth positive function of
\((e,\varepsilon^2/e^2,v)\) near \((0,0,v)\), by writing the defining
equation in terms of \(\sin^2(u/2)\). At second argument zero it is
identically one. Averaging and inverting gives the same property for
\(e/p\) in variables \(p,\varepsilon^2/p^2\), proving the bounds including
the differentiated ones. On \(|p|\ge\eta>0\) fixed, Taylor expansion gives
in every fixed smooth norm
\[
 u=p+\varepsilon^2\cos v/\sin p+O_\eta(\varepsilon^4),\qquad
 H=\cos p+O_\eta(\varepsilon^4),\qquad
 \theta=v+O_\eta(\varepsilon^2).                                 \tag{4}
\]
The first-order shift of \(H\) vanishes by the defining average.

Use the unitary Fourier transform in time after zero extension and
orthonormal angular modes \(e^{ik\theta}/\sqrt B,\ k\in N^{-1}\mathbb Z\).
Write \(h_k,g_k\) also for transformed functions at \((\omega,p)\).
For \(k\ne0\) put \(\xi=-\varepsilon\omega/k\). Then
\[
 h_k=i k(W-\xi)g_k/\varepsilon,\qquad
 (Xg)_k=W h_k/(W-\xi),\qquad
 z_k=(Dg_p)_k=\partial_p h_k-W'h_k/(W-\xi).                     \tag{5}
\]
At a resonance \(W=\xi\) the function \(h_k\) vanishes.
For \(k=0\), take \(z_0=\partial_p h_0\) and omit all quotients.

In the inner region between \(p=\pm\rho\), for \(0<\rho<\delta/4\)
fixed and sufficiently small \(\varepsilon\),
\[
                   \left|\int_{\rm inner} hXg\right|\le C\sqrt\rho.      \tag{6}
\]
Between \(\pm 4M\varepsilon\) in action, \(|u|\le C_M\varepsilon\)
and the scaled variables \(u/\varepsilon,v\) have a uniformly Lipschitz
flow over \([0,L]\). Integrating \(Dg=h\) from zero and differentiating
in these variables bounds \(\|(\varepsilon g_u,g_v)\|_2\), hence
\(\|Xg\|_2\), by a constant times \(\|\nabla h\|_2\) on that invariant
region. In each remaining dyadic band \(r<|p|<2r\) the multiplier in
(5) for \(Xg\) is bounded unless \(W=\xi\) somewhere in the enlarged
same-sign band \(r/2<|p|<4r\). In that case Hardy's inequality on either
side of the zero bounds \(\|(Xg)_k\|_2\) on the band by
\(Cr\|\partial_p h_k\|_2\) on the enlargement. Use bands starting at
\(4M\varepsilon\), truncating the last at \(\rho\). In coordinates,
\(r|\partial_p h|\le C(r+\varepsilon^2/r^2)|\nabla h|\) at fixed
\(\theta\). Bounded overlap and (3) give a uniform bound on \(\|Xg\|_2\).
Cauchy–Schwarz gives (6).

On \(\eta\le |p|\le2\delta\) with fixed \(\eta>0\), we have
\[
   \|z\|_2+\|h_\theta\|_2+\|g_p\|_2+\|g_\theta\|_2\le C_\eta .
                                                                    \tag{7}
\]
Here \(z=Dg_p\) before Fourier transformation. In the core use (3), (4) and the
same enlarged-interval Hardy argument for \(W'h_k/(W-\xi)\), provided
the enlargement stays inside the core. In the shell use the material
bound in (3) and trajectory Poincaré, since
\[
      (Dg_p,Dg_\theta)=(1_{\rm matrix}+O_\eta(\varepsilon^2))DY+
                              O_\eta(\varepsilon)Y
\]
by (4), and \(Dg_\theta=h_\theta\).
For \(\delta/2<|p|<\delta\) use the last term in (3) directly.
This leaves the compact bands \(\eta\le|p|\le\delta/2\) inside the
core for the Hardy argument, using \(\eta/2<|p|<3\delta/4\) as
enlargement. Trajectory Poincaré then completes (7).

For fixed \(\eta\le\rho\le2\eta<\delta/4\), on \(\rho<|p|<2\delta\)
the integral on the right of (1) equals
\[
 \int_{\rho<|p|<2\delta}\chi P(z,h_\theta)+
 \sum_{k\ne0}\int_{\mathbb R}
 \left[
 \frac{W'(-\rho)|h_k(-\rho)|^2}{W(-\rho)-\xi}
 -
 \frac{W'(\rho)|h_k(\rho)|^2}{W(\rho)-\xi}
 \right]d\omega+o_\eta(1).                                      \tag{8}
\]
Here \(o_\eta(1)\to0\) as \(\varepsilon\to0\) uniformly for such \(\rho\).
First replace \(P(\nabla h)\) by \(P(h_p,h_\theta)\). By (4) the
coefficient errors are \(O_\eta(\varepsilon^2)\), and
\(\|h_p\|_2=O_\eta(1/\varepsilon)\) by (5),(7). Only the radial square
needs extra care. Its coefficient error has angular mean
\(O_\eta(\varepsilon^4)\) because the first-order changes in \(p_u,p_v\)
are derivatives of \(-\cos v/\sin u\) and have zero mean.
For each \(p,\omega\), single out the at most one angular frequency
satisfying \(|\varepsilon\omega+kW|<|W|/(3N)\).
Outside it \(\|g_\theta\|_2\le C_\eta\varepsilon\|h_\theta\|_2\),
so \(h_p\) restricted to the other modes has bounded norm by
\(h_p=z+W'g_\theta/\varepsilon\). The exceptional frequency alone
has squared absolute value constant in angle after temporal transform.
The mean estimate for that square and Cauchy–Schwarz for the cross
terms prove the replacement.

Now the cross term in \(P\) is unchanged on replacing \(h_p\) by
\(z\), by (5) and the purely imaginary angular multiplier.
Use
\[
 |\partial_p h_k|^2=|z_k|^2+
 \partial_p\left(\frac{W'|h_k|^2}{W-\xi}\right)
             -\frac{W''|h_k|^2}{W-\xi}.
\]
The boundary gives (8). The remaining coefficient of
\(|h_k|^2/(W-\xi)\) is
\(-\chi(W''+W)-\chi_p(W'-H)=O_\eta(\varepsilon^4)\).
Its contribution tends to zero by (5),(7) since nonzero modes of \(h\)
are bounded by \(N\|h_\theta\|_2\). Quotients at a zero are understood
by continuity.

## The inner boundary in (8)

Pass to a subsequence with weak convergence of \(h(t,0,v)\) to \(f\)
and weak convergence of the finite positive measures
\(\int|\nabla h|^2\,dt\,dv\,du\) projected onto \(|u|\le\delta/2\)
to a measure \(\mu\), for each layer. In coordinates \(r=u/\varepsilon,v\),
the flow converges smoothly on bounded sets in bounded time to the
pendulum above. The endpoint condition gives zero trajectory integral
of \(h\). On bounded \(r\) sets, \(h(t,\varepsilon r,v)-h(t,0,v)\)
tends to zero in \(L^2\) by (3). Testing against smooth compactly
supported functions of initial state, and changing variables by the
area preserving flow (the transported tests converge smoothly on a
common compact set), gives the zero trajectory integral for \(f\).
Thus \(f\) is independent of \(v\).

Let \(T_k(\omega)\) denote the time and \(v\) Fourier transform of the
trace at \(u=0\), for the sequence before passage to the limit. Then
\[
 \lim_{q\downarrow0}\limsup_{\varepsilon\to0}
      \sum_{k\ne0}\int_{|\xi|<q}|T_k|^2\,d\omega=0.             \tag{9}
\]
High angular modes are uniformly negligible by the trace bound. For
fixed nonzero \(k\), bounded temporal frequencies contribute vanishing
mass by compactness of the finite-interval Fourier transform restricted
to a bounded interval, and the preceding uniqueness. When
\(|\omega|>A\) large and \(|\xi|<q\), a resonance \(p_*=W^{-1}(\xi)\)
exists with \(M\varepsilon<|p_*|\le2q\) and
\(\varepsilon/|p_*|\le2|k|/A\).
The transformed coefficient on that graph is zero. Comparing with
\(T_k\) costs at most
\[
 C\sqrt q\,\|\partial_u\widehat h(\omega)\|_{L^2(\rm core)}
 +C_k A^{-2}\|\widehat h(\omega,0,\cdot)\|_{L^2_v}.
\]
Indeed integrate in \(u\) at fixed \(v\), then use
\(\theta-v,\theta_v-1=O_k(A^{-2})\) in the angular integral.
Integration in \(\omega\), then \(A\to\infty,\ q\to0\), proves (9).

Use \(\|\cdot\|_*\) for the combined \(L^2_\omega\ell^2_{k\ne0}\) norm.
For fixed small \(\eta\) and \(\eta\le\rho\le2\eta\),
\[
 \limsup_{\varepsilon\to0}
  \|h_k(\pm\rho)-T_k\|_*^2
 \ \le C\eta\big[t+\mu([t\eta,3\eta]\cup[-3\eta,-t\eta])\big]
                                                               \tag{10}
\]
for every \(0<t<1/2\), uniformly in \(\rho\).
Indeed the error from reparametrizing the trace alone tends to zero
in \(L^2\) by its angular half-derivative bound and (4), first
approximating by finitely many angular modes. Integrate the radial
derivative separately over \(|u|<t\eta\) and the remaining interval,
then use (3) and the closed-set bound for weak convergence.
In particular the left side is \(o(\eta)\) as \(\eta\downarrow0\),
even if \(\mu\) has an atom at zero.

For core intervals bounded away from zero the same weak convergence
and (4) bound the limsup of the integral of \(|\partial_p h|^2\)
on \(a\le|p|\le b\) by
\(C\mu\{a/2\le|u|\le2b\}\), for \(0<a<b<\delta/5\).
We now show the boundary sum in (8) tends to zero in the successive
limits \(\varepsilon\to0,\eta\downarrow0\), uniformly in \(\rho\).
All estimates concern absolute values after pairing the two sides.

* For \(|\xi|\ge q>0\) fixed and \(\eta\ll q\), the coefficients differ
  by \(O_q(\eta)\), and the two traces differ by (10). Their terms cancel
  up to an error tending to zero.
* For \(\eta/4\le|\xi|<q\), use the resonance on the same-sign side
  as \(\xi\). On that side the ratio
  \(|h_k|^2/|W-\xi|\) at the boundary is bounded by twice the integral
  of \(|\partial_p h_k|^2\) from the zero to the boundary, by
  Cauchy–Schwarz. All those intervals have
  \(\eta/8\le |p|\le 3q\). On the opposite side the denominator
  dominates a constant times \(\eta+|\xi|\), so use the same bound
  and (10) to compare the two sides. The resulting limsup is at most
  \(C\mu\{0<|u|\le6q\}+o(1)\) as \(\eta\downarrow0\).
* For \(|\xi|<\eta/4\), both denominators dominate a constant times
  \(\eta\). It suffices by (10) to bound the corresponding squared
  norm of \(T_k\) by \(o(\eta)\) in the successive limits.
  For fixed \(\eta\), remove \(|\xi|<a\) with arbitrarily small
  error as \(a\downarrow0\) by (9). For \(a\le|\xi|<\eta/4\),
  compare the boundary on the same-sign side with the resonance as
  above. The squared norm there has limsup at most
  \(C\eta\,\mu\{0<|u|\le4\eta\}\), uniformly in the fixed cutoff \(a\),
  since the intervals avoid \(|p|<a/2\). Now use (10) again.

Letting \(q\downarrow0\) proves the assertion. In these estimates one
may take \(q<\delta/30\). Fixed closed enlargements in the measure
bounds can always be chosen arbitrarily close to the intervals by (4).

## Conclusion

Combining (1),(2),(6),(8) with \(\rho=\eta\), the limsup of
\[
 \sum_{\rm layers}\left(
   \int_{\rm inner}|\nabla h|^2+
   \int_{\eta<|p|<2\delta}\chi(|z|^2+|h_\theta|^2)\right)
       +\int(1-\sum\chi)|DY|^2
\]
tends to zero as \(\eta\downarrow0\), since \(1-|d|>0\).
Consequently the last term tends to zero and on each fixed band
\(0<a\le|p|\le5\delta/4\) both \(z,h_\theta\) tend to zero in
\(L^2\). This includes the additional normalization term. On the
shells beyond \(5\delta/4\) the exterior weight is bounded below.
On their remaining parts (7)'s change of derivatives gives
\(DY\to0\) in \(L^2\), since \(Y\) is bounded there. Thus the
outside part of (3) tends to zero.

Finally on any \(a\le|p|\le\delta\), \(0<a<\delta\) fixed, the radial
derivative of \(h\) tends to zero as well. For the zero mode this is
immediate. For the others change variable to \(x=W(p)\) and write
\(U=h_k,\ V=z_k/W'\). Then
\[
                  U'=U/(x-\xi)+V .
\]
On an interval strictly inside a larger one, the norm of \(U'\)
is bounded by a constant independent of \(\xi\) times the larger
interval norms of \(U,V\). Indeed multiply \(U\) by a fixed smooth
cutoff equal to one on the smaller interval and supported in the
larger one. The new \(V\) is the cutoff times \(V\) plus its derivative
times \(U\). Integrate \((U/(x-\xi))'=V/(x-\xi)\) for the cutoff
functions from infinity on either side towards the pole. The adjoint
Hardy bound
\(\|\int_x^\infty F(s)\,ds/s\|_{L^2(0,\infty)}\le2\|F\|_2\)
follows directly by integration by parts and Cauchy–Schwarz.
This proves the estimate. Take the larger band
\(a/2<|p|<5\delta/4\), on which the nonzero modes of \(h\)
are controlled by \(N\|h_\theta\|_2\). Summing and using (4)
gives the asserted convergence in the original coordinates.
What remains of (3) is bounded by the inner term above with
\(\eta=a\), whose limsup tends to zero as \(a\downarrow0\).
This contradicts the normalization and completes the candidate proof.

The trace contour argument, weighted identities and concentration
estimates here are original derivations for this attempt. No numerical
experiment or automatic proof checker is used. The question of a
matching logarithmic factor in the [upper bound](17-dynamic.md)
remains.

## Quantitative addendum · candidate double logarithm

In fact the same argument suggests
\[
                  \sqrt c\,T_{\rm first}\ \gtrsim_{m,n}\
                        \log\log(1/c).
\]
Suppose there is a countersequence with \(1\le L=o(\log\log(1/\varepsilon))\),
extending shorter intervals to length one. The proof above goes through
if we can supply (9) directly. Here are the required changes.

* In (2) the loss is \(O(\varepsilon L+\varepsilon^2 L^2)\).
  The core \(h\) and trace bounds remain uniform. In (6) the region
  between \(\pm4M\varepsilon\) has contribution
  \(O(\sqrt\varepsilon L e^{CL})=o(1)\), by the scaled flow derivative
  bound and the \(h\) strip estimate. The dyadic part still costs
  \(O(\sqrt\rho)\).
* In (7) the first two norms are still bounded uniformly for fixed
  \(\eta\), since \(\|Y\|_2=O(L)\) in the shells. The last two cost
  \(O_\eta(L)\). Accordingly the exceptional radial mode in (8)
  costs \(O_\eta(L/\varepsilon)\) in norm, with mean coefficient
  error \(O_\eta(\varepsilon^4)\). The cross error is
  \(O_\eta(\varepsilon L)\), and the residual from \(W''+W,W'-H\)
  still tends to zero. All measure estimates and the final reverse
  Hardy step are unchanged.
* For (9) the high-frequency and high-angular-mode estimates used
  only spatial control and (5). It remains to show
  \(\int_{|\omega|\le A}|T_j|^2\to0\) for each fixed \(A\)
  and \(j\ne0\). Do not pass to a weak limit of the traces.

Write \(F(\omega,v)\) for the time Fourier transform of the trace
before taking limits. Uniformly for real \(\omega\),
\(\|F(\omega,\cdot)\|_2+\|\nabla\widehat h(\omega)\|_{L^2(\rm core)}
\le C\sqrt L\). We first claim that for \(K=\log(1/\varepsilon)\),
\[
 |T_j(\omega)|\le C_j\sqrt L\left(e^{-b|\omega|}+
                   \sqrt\varepsilon(1+K)^{10}\right)
             \quad (A_j\le|\omega|\le K),                       \tag{11}
\]
with \(b>0\) and \(A_j\) sufficiently large. Use the contour proof
above with testing mode \(-j\), now including residues of \(M\) at
the real poles \(E>R\). There are \(O(K)\) of them, since
\(0<|\omega|P_E\le K P_2\), and \(2<E\le C K^2\) by
\(P_E\asymp E^{-1/2}\) on \(E\ge2\).

For each such \(E\), use the true rotating graphs
\[
  u_\pm(v)=\pm\arccos(1-\varepsilon^2(E_*+\cos v)),\qquad
  s_*'(v)=\left[2(E_*+\cos v)-\varepsilon^2(E_*+\cos v)^2\right]^{-1/2}.
\]
The constant \(E_*\) can be chosen so \(s_*(B)=P_E\), with
\(s_*(0)=0\). Indeed at \(E_*=E\) the excess in period is
\(O(\varepsilon^2\sqrt E)\), and on \([E,2E]\) its derivative is
negative with magnitude comparable to \(E^{-3/2}\). Hence
\(E_*-E=O(\varepsilon^2 E^2)\) and
\(\|s_*'-s_E'\|_\infty\le C\varepsilon^2\sqrt E\).
On those graphs, \(H=1-\varepsilon^2 E_*\) and \(s_*\) travels at
speed \(\pm1\). The endpoint condition gives exact orthogonality
for \(\widehat h(\omega,u_\pm(v),v)\) against the corresponding
\(s_*'e^{\pm i\omega s_*}\). Since \(|u_\pm|\le C\varepsilon\sqrt E\),
the fundamental theorem in \(u\) and Cauchy–Schwarz now give
\[
 \left|\int_0^B F(\omega,v)s_E'(v)e^{\pm i\omega s_E(v)}\,dv\right|
 \le C\sqrt L\,[\sqrt\varepsilon E^{1/4}
                       +\varepsilon^2\sqrt E(1+K)].
\]
At the pole, the coefficient of each \(s_E'e^{\pm i\omega s_E}\)
in the residue of \(q'\) is bounded by
\(C P_E/(|\omega||P_E'|)\le C E/|\omega|\).
Indeed integrate the two first-order equations for \(y_\pm\) over
the real period and divide by the derivative of their respective
periodic denominators. Summing and using the unchanged circle bound
proves (11), with a decrease in \(b\) if needed.

Finally suppose some \(|T_j(x)|\ge a>0\) at \(|x|\le A\) along a
subsequence. The entire function \(G=T_j/(C_j'\sqrt L)\) is bounded
by one in the lower half-plane, and by \(e^{L\operatorname{Im}z}\)
in the upper half-plane. By (11), decreasing \(b\) and increasing
\(C_j'\), \(\log |G(y)|\le-b|y|\) on \(A_j\le |y|\le K\).
For \(z\) in either open half-plane,
\[
 \log |G(z)|\le L(\operatorname{Im}z)_+
   -\frac b\pi\int_{A_j\le|y|\le K}
              \frac{|\operatorname{Im}z|\,|y|}{|z-y|^2}\,dy .
\]
This is the subharmonic Poisson bound applied to \(G\) below and
\(G(z)e^{iLz}\) above. Equivalently apply the disk submean inequality
after a conformal map taking zero to \(z\), then Fatou's lemma to
the nonnegative negative logarithm. Average over the circle of
radius one centered at \(x\). The integral on the right has average
at least \(c_0\log K-O_{A,j}(1)\) with \(c_0>0\), by restricting to
\(|\operatorname{Im}z|\ge1/2,\ |y|\ge 2(A+1)+A_j\).
Subharmonicity therefore gives
\[
      \log(a/(C_j'\sqrt L))\le L-c_1\log K+O_{A,j}(1),
\]
impossible for \(L=o(\log K)\). This proves the remaining bounded
frequency estimate and hence the proposed strengthening. The [angular inverse](18-cauchy.md) combined with the
[character transfer](17-bloch.md) now targets the same order from above.
