# 1970-6 · Coupled angular orders at equal first amplitudes · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Printed pp. 9 and 235. Candidate partial result extending [the single-mode calculation](20-island.md). Here \(H=\cos x+\cos y\) on the standard square torus, \(X=\sin y\,\partial_x-\sin x\,\partial_y\). In either open cell choose the action \(I\) increasing outward from its center, and \(\phi\) increasing with the flow at rate \(\Omega\). Write the time and angular factors as \(e^{-i\omega t}e^{in\phi}\); by conjugation it suffices to take \(\omega\ge0\). In particular a pair \(n=1,-3\) can couple since both have the same character for a quarter turn.

**Claims under review.**

1. There is an absolute \(I_*>0\) such that all smooth time-dependent stream tests supported where \(I<I_*\) have nonnegative index, with no restriction on angular content or duration. Allow both centers. The same statement applies to the frequency form at each \(\omega\).
2. With no spatial support assumption, on a cell allowing only angular orders \(1,-3\) at a given frequency, its contribution to the frequency form is nonnegative for all \(\omega\ge\omega_*\), with \(\omega_*<1\). The same holds for \(1,-m\), \(m\ge3\), and in particular includes the resonances of order one approaching the center. This second statement concerns a complex spatial test at a fixed temporal frequency. The corresponding conjugate modes at negative frequency obey the reflected statement.

The missing estimate is global control of the mixed orders at all intermediate frequencies. Neither claim rules out a negative test that reaches outside the small central regions.

## Action metric near a center

Use the notation from [the period and frequency proof](20-island.md): \(r=|H|/2\), \(g(r)=\operatorname{AGM}(1,r)=\Omega\), \(J=\int_0^I2r(v)\,dv\), \(A=J/\Omega\), \(r'=-\Omega/2\). In particular
\[
 S_n=-(A\Omega')'-2n\Omega',\quad
 S_1-\Omega\ge -J\Omega g''(r)/4,\quad \Omega'=-\Omega g'(r)/2.
\]
Here prime on \(g\) means derivative in its own argument. The first arithmetic-geometric iteration gives \(g(1-z)=1-z/2-z^2/16+O(z^3)\), since the normalized second argument is \(1-z^2/8+O(z^3)\) and \(g'(1)=1/2\). Consequently near \(I=0\), \(A=2I+O(I^2)\), \(\Omega'=-1/4+O(I)\), and for some \(c_0>0\)
\[
 S_1-\Omega\ge c_0 I,\qquad S_n\ge S_2\to 3/2\quad(n\ge2).
\]

In \((I,\phi)\) coordinates write the Dirichlet integrand as the positive matrix \(G\) acting on \((h_I,h_\phi)\), so its entries are the dot products of the coordinate gradients. Put \(D=\operatorname{diag}(A,1/A)\). Then
\[
 \|D^{-1/2}(G-D)D^{-1/2}\|\le C I,\qquad
 \overline G\ge D
 \tag{1}
\]
where the bar denotes angular average. The second assertion follows from the flux, reflection and determinant identities in the preceding note. For the first, put \(R=\sqrt{2I}\). Start on a positive coordinate ray from the center. The initial distance \(d\) satisfies \(1+\cos d=2r=2-I+O(I^2)\), so \(d=R+O(R^3)\), smoothly in \(R\), by the smooth inverse to \(2\sin(d/2)\) at zero. The local vector field is a unit rotation to linear order with cubic error. Its smooth time map for time \(\phi/\Omega\) therefore gives position \(R(\cos\phi,\pm\sin\phi)+O(R^3)\) relative to the center. The expansion is a Taylor expansion smooth in \((R,\phi)\) for bounded angles, so the errors in the radial and angular derivatives are respectively \(O(R^2)\) and \(O(R^3)\). Thus the metric on the frame \((\partial_R,R^{-1}\partial_\phi)\) and its inverse are identity up to \(O(R^2)\). Using \(A=R^2+O(R^4)\) proves (1).

## A radial estimate retaining the first resonance

At a fixed \(I\) write \(h=u_1e^{i\phi}+h_\perp\) for the Fourier-transformed output \(h=(X-i\omega)f\), and
\[
 D_n=A|u_n'|^2+n^2|u_n|^2/A,\qquad D_\perp=\sum_{n\ne1}D_n.
\]
Orthogonality eliminates the mixed term for \(D\), but generally not for \(G\). By (1) and Cauchy–Schwarz,
\[
 \overline{|\nabla h|^2}\ge D_1+(1-CI)D_\perp-2CI\sqrt{D_1D_\perp}
 \ge (1-C_1 I^2)D_1+\tfrac45D_\perp
 \tag{2}
\]
after fixing \(C_1\) large and restricting \(I_*\). This quadratic rather than linear loss on order one is important.

The potential term subtracted in the temporal Fourier index [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6) is the sum of \(\Omega|u_n|^2/(\Omega-\omega/n)\) for nonzero orders. For \(n<0\) it is at most \(|u_n|^2\), covered by the angular term alone since \(A\to0\). For \(n>0\) only \(\Omega>\sigma=\omega/n\) needs control. On this interval use
\[
 w=(\Omega-\sigma)\exp\left(n\int^I dt/A(t)\right)=(\Omega-\sigma)v.
\]
For the constant weight \(p=4/5\) and \(n\ge2\), one has
\[
 -(pAw')'+pn^2 w/A=p S_n v\ge\Omega v
\]
if \(I_*\) is small enough, uniformly in \(n\). For \(n=1\) put \(p=1-C_1 I^2>0\). The same left side divided by \(v\) equals
\[
 p S_1-p'\big(A\Omega'+\Omega-\sigma\big)
 \ge p S_1-2C_1 I A|\Omega'|
 \ge\Omega+c_0 I-O(I^2)\ge\Omega
\]
after decreasing \(I_*\). By the substitution \(u_n=w(u_n/w)\) and integration by parts as in the preceding note, these inequalities prove
\[
 \int p D_n\,dI\ge\int\frac{\Omega}{\Omega-\sigma}|u_n|^2\,dI .
\]
At a resonance \(u_n=in(\Omega-\sigma)f_n\) vanishes. At the center \(u_n\to0\) for \(n\ne0\) and \(pAw'/w\) stays bounded if the interval is nonempty. The remaining endpoint is either a resonance or outside the support. These facts remove all boundary terms. Summation is allowed by the smooth spatial test and Cauchy–Schwarz on the original pair \(h,Xf\) before cancellation. This proves claim 1 by (2) and temporal Plancherel.

## One co-rotating and one counter-rotating order

Take \(\omega_*\in(\max\{\Omega(I_*),8/(3\pi)\},1)\). For \(\omega_*\le\omega<1\), the first resonance \(\Omega(I_1)=\omega\) lies inside the region just treated. Apply (2) and the radial proof only up to this resonance. Order one vanishes at \(I_1\); order \(-m\) needs no boundary condition by its pointwise angular bound. If \(\omega\ge1\) this interior region is empty.

Outside it, order one contributes a nonpositive potential. In the full metric, the order \(-m\) coefficient of \(Xh\) satisfies by angular Cauchy–Schwarz
\[
 m^2\Omega^2|u_{-m}|^2\le\overline{|\nabla H|^2}\,\overline{|\nabla h|^2}
 =J\Omega\,\overline{|\nabla h|^2}.
\]
No orthogonality between the two gradients is assumed. On the entire cell \(J\le8/\pi\), since \(\int_{H>0}H=16\) by \(H=2\cos((x+y)/2)\cos((x-y)/2)\) and the square change of variables. Therefore \(m^2\Omega/J\ge m\Omega/(m\Omega+\omega)\) since \(m\omega\ge3\omega_*>8/\pi\). This covers the entire adverse potential and proves claim 2.

**Verification.** Hand argument. No numerical choice of \(I_*\) is required. The local reserve in (2) derives from the strict derivative of the arithmetic-geometric mean inequality at the center through the term \(-J\Omega g''/4\). The proof does not assume that off-diagonal gradient coefficients vanish for orders differing by four.
