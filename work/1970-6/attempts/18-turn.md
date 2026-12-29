# [1970-6](../../../catalog/1970/1970-6.json) · A regular circle in the two-leader triangular family

29 December 2026. **Candidate partial proof with integer certificate.** In the notation of [18-hex](18-hex.md), consider
\[
 H=2\cos s\cos t+h\cos2s-k\sin2s,\qquad
 h,k\ge0,\quad h^2+k^2<1,
\]
in physical coordinates \(2s,2t/\sqrt3\). On the following boxes, under the strict condition
\[
             4h^2<1+3k^{2/3}-4k^2, \tag{1}
\]
I obtain a regular level circle at which the angular speed attains a positive local minimum. This gives negative temporal index and bounded gaps between times conjugate to zero. The last row suffices for every \(h\ge .635,\ k\le.450\) satisfying (1), since its right side is at most two.

| \(h\) | \(k\) | accepted boxes |
|---|---|---:|
| \([.600,.612]\) | \([0,.250]\) | 6170 |
| \([.612,.625]\) | \([0,.290]\) | 7358 |
| \([.625,.635]\) | \([0,.340]\) | 8931 |
| \([.635,.708]\) | \([0,.450]\) | 25087 |

This complements the finite trials in [17-hex](17-hex.md) and low-frequency corrections in [17-radial](17-radial.md). The argument does not handle the secondary degenerate critical point at equality in (1), or the opposite region with a genuine secondary saddle. It uses an annular resonance as in [19-circle](19-circle.md), at a frequency that need not be small.

## The regular annulus

By the critical point calculation of [18-hex](18-hex.md), (1) is exactly the strict condition for the open negative polygon \(H<-h\) to have just one critical point. Indeed the minimum of \(1/(2\cos z)+k\cot 2z\) for \(0<z<\pi/2\) is \((1+2k^{2/3})\sqrt{1-k^{2/3}}/2\). Here (1) and \(h\ge.6\) ensure \(k>0\). Thus \(w=-H\) has there one maximum, at \(s=\alpha>0,\ t=\pi\), with
\[
 h=1/(2\cos\alpha)-k\cot 2\alpha.
\]
The right side is strictly increasing. The maximum value \(w_c\) is at least \(\max(2-h,\sqrt2+k)\) by taking \(s=0,\pi/4\) on \(t=\pi\). Every \(h<w<w_c\) gives one smooth oval by continuation from the maximum. Write \(P(w)\) for its period.

Near \(w_c\), \(P_w<0\). To see this repeat the Taylor computation in (8) of [18-hex](18-hex.md) after reversing \(s\), shifting \(t\) by \(\pi\) and replacing \(h\) by \(-h\) in that calculation for \(-H\). Use \(z=\alpha,\ r=1+2(-h\cos2\alpha+k\sin2\alpha)/\cos\alpha>0\), positive by nondegeneracy. The sign of the negative angular-speed slope in action is the sign of
\[
 r^3+6r^2-3r+3\tan^2\alpha\,(r^2-2r+5)>0.
\]
Indeed \(\alpha\ge\min(\pi/4,\arccos(1/(2h)))\), so \(\tan^2\alpha\ge.44\). Use \(6r^2-3r\ge-3/8\) and \(r^2-2r+5\ge4\). Since \(w\) decreases with action this gives the claimed period derivative.

Consequently **one point with \(P_w>0\) suffices**. There is then an interior maximum of \(P\) between that point and the center, hence an interior minimum \(\Omega_0>0\) of \(\Omega=2\pi/P\). No nondegeneracy is needed. In area and angle coordinates \(I,\theta\) on a small collar of the circle take \(L=-\Omega\partial_\theta\). Use a smooth output \(g=\chi(I)e^{i\theta}\) supported there with \(\chi=1\) near the minimum. At \(\omega<\Omega_0\) solve \((i\omega+L)f=g\) by division. The subtracted term in the temporal index of [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6) is \(2\pi\int\Omega |\chi|^2/(\Omega-\omega)\,dI\). It tends to infinity as \(\omega\uparrow\Omega_0\), since the denominator is at most \(\Omega_0-\omega+C(I-I_0)^2\) near the minimum. The gradient cost of \(g\) stays fixed. This proves the geometric implication by the time cutoff and endpoint argument in [18-index](../proofs/18-index.md).

## A real cubic for the period

Put \(d=1-h^2-k^2,\ u=w-h,\ U=w^2+d\). Using \(x=\tan s\) on \(-\pi/2<s<\pi/2\) gives \(\dot x^2=3Q(x)/16\), where
\[
 Q=4(1+x^2)-(-u x^2+2kx-w-h)^2 .
\]
The two sheets of the oval meet at its two endpoints, which are the two simple real roots. Indeed each interval with \(Q>0\) gives one circle, and regularity excludes repeated real roots. At either root \(x_0\) set
\[
 X=\frac{Q''(x_0)}{24}+\frac{Q'(x_0)}{4(x-x_0)},\qquad
 Y=-\frac{Q'(x_0)\sqrt Q}{4(x-x_0)^2},\qquad v=U/3-X .
\]
Then \(dx/\sqrt Q=dX/Y\) and by expansion
\[
 Y^2=4G(v),\qquad G(v)=-v^3+U v^2-2wu v+u^2.
\]
Equivalently the cubic in \(X\) has linear coefficient \(-4(U^2-6wu)/3\) and constant \(8(U^3-9Uwu+27u^2/2)/27\). This is the generalization of the equal-triple reduction in [18-hex-period](18-hex-period.md). The fractional linear change maps the oval interval onto \((-\infty,R]\), with \(R\) the unique real cubic root. The other two roots are nonreal since the other two quartic roots are nonreal.

Parameterize a trial energy by \(0<z<h\), with
\[
 R=d+z^2,\quad y=(h-z)/(1-R),\quad w=z+y,\quad
 B=R-2zy .
\]
Indeed \(0<R<1\), \(w-h=Ry>0\), and \(G(R)=0\). Require \(w<\max(2-h,\sqrt2+k)\) and \(B>0\), both verified below. Then \(w_z=-B/(1-R)<0\). In \(x=R-v\) the cubic is \(x(x^2+A x+D)\), where \(A=w^2-z^2-2R,\ D=RB\). The quadratic has no real root, so \(m=(2-A/\sqrt D)/4\) lies strictly between zero and one. With \(K(m)=\int_0^{\pi/2}(1-m\sin^2\theta)^{-1/2}d\theta\),
\[
 P=\frac4{\sqrt3}\int_0^\infty\frac{dx}{\sqrt{x(x^2+A x+D)}}
   =\frac8{\sqrt3}D^{-1/4}K(m).
\]
For example set \(x=\sqrt D\,e^t\) then \(\tanh(t/2)=\cos\theta\).

Now
\[
 -A_z=6z+2w B/(1-R),\quad
 D_z=2zB+R(4z-2y+2z B/(1-R)).
\]
Logarithmic differentiation of the last period formula shows \(P_w>0\) if
\[
 D_z>0,\qquad (-A_z)\sqrt D<D_z\,M(m),\qquad
               M(m)=K(m)/K'(m)+2m-1. \tag{2}
\]
Here \(M\) is decreasing. In fact with \(b=2-4m\), \(\int_{\mathbb R}(2\cosh t+b)^{-1/2}dt=2K(m)\). Differentiate in \(b\) to get \(\int(2\cosh t+b)^{-3/2}dt=K'(m)\). Thus \(M(m)\) is the mean of \(\cosh t\) with density proportional to the latter integrand. Its derivative in \(m\) is the covariance of \(\cosh t\) with \(6/(2\cosh t+b)\), negative by pairing two independent samples.

## Exact check

Run **python3 work/1970-6/experiments/18-turn.py**. The [standalone script](../experiments/18-turn.py) uses integer bounds in units \(10^{-12}\). On a closed rectangle with \(h\in[a,b],k\in[c,d]\), now using the script's letters, skip it only if \((4a^2-1+4c^2)^3\ge27d^2\), which contradicts (1). Otherwise try the listed rational choices of \(z\). If none succeeds, bisect a longer side at its integer midpoint and verify both closed children, raising an error if the depth bound runs out. The choice successful on one child is tried first on its neighbor. The table counts successful leaves, omitting skipped rectangles.

For each choice, lower and upper bounds for \(R,y,B,\sqrt D\) are respectively the pairs named r/R, y/Y, j/J and root/Root. Each follows from monotonicity in its displayed arguments with outward flooring and ceiling. The lower bound on \(D_z\) uses the upper bound on \(R\) when the factor multiplying it may be negative. A lower bound for \(A\) gives an upper bound for \(4m\), dividing \(-A\) by the lower root bound when positive and by the upper when negative. Round \(m\) further up to \(i/4096<1\) and use the monotonicity of \(M\). The final strict test in trial compares the upper left and lower right bounds in (2).

To verify the function mean, write \(K/(\pi/2)=\sum a_n m^n\) by the binomial expansion and elementary even sine integrals. Then \(a_0=1,\ a_n/a_{n-1}=(2n-1)^2/(4n^2)\). After step \(n\), lo and hi enclose \(a_n m^n\). Before the last multiplication by \(m\), hi bounds \(a_n m^{n-1}\) above, so the derivative accumulator is an upper bound on its partial sum after scaling. The value accumulator uses the lower bounds and discards the positive tail. At any stopping point \(n\), the derivative tail is at most \(m^n/(1-m)\), since \(a_j\le1/(j+1)\) by induction. This gives a rigorous lower bound on the quotient, with no floating arithmetic.

All four runs finished with the counts in the table. The intervals and trial list were chosen after exploratory numerical quadrature. Checks still requested are the cubic orientation, the sign in (2), and the rounding of the derivative series.
