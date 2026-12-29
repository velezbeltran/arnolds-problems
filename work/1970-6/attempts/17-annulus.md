# [1970-6](../../../catalog/1970/1970-6.json) · The annulus between saddles on the triangular torus

29 December 2026. **Candidate partial proof with integer certificate.** Consider
\[
 H=2\cos s\cos t+h\cos 2s-k\sin 2s,\quad (x,y)=(2s,2t/\sqrt3)
\]
on the basic phase torus of [18-hex](18-hex.md). Assume
\[
 h\ge .60,\qquad k\ge0,\qquad125h^2+258k^2\le100,\qquad
 (4h^2+4k^2-1)^3\ge27k^2.                                          \tag{1}
\]
In the negative disk the annulus from the principal saddles to the secondary saddle has an ordinary maximum of angular speed satisfying \(c<\Gamma\) of [17-turning](17-turning.md). At equality in the last constraint this assertion concerns only the regular annulus terminating at the degenerate point. Under strict inequality there, **either** one of the local arguments below gives conjugate times to zero with bounded gaps **or** the speed and center hypotheses of 17-turning hold on the whole torus. This leaves the sign of the global temporal index at low and bounded frequencies unresolved.

## Geometry

By the critical point equations in 18-hex, (1) is precisely on the side with two minima and a saddle in the negative disk, allowing merger of one minimum with the saddle. For \(k>0\) the threshold is the minimum of \(1/(2\cos z)+k\cot2z\) on \(0<z<\pi/2\), at \(\sin^3 z=k\). For \(k=0\) use \(h>1/2\). Write \(w=-H-h\), positive on the disk. Before this secondary critical level the regular levels are single circles.

Parameterize a path starting at \(w=0\) by \(0\le g\le27/20\). Put \(d_0=1-h^2-k^2\) and choose \(a\) by
\[
 R=\frac{d_0}{1-a^2},\qquad \delta=\sqrt{1-R},\qquad
 u=(1-a)g,\qquad h=\sqrt R(a+\delta^2 u).
\]
There is a unique solution in \((1/2,h/\sqrt{1-k^2}]\subset(1/2,.90)\). At the left end the proposed height is at most \(\max_{0\le R\le1}\sqrt R(1+1.35(1-R))/2<.60\). At the right end it is at least \(h\). Its derivative multiplied by \((1-a^2)/\sqrt R\) equals \(1-u(\delta^2+2aR)>0\), by \(1-a,2a(1-a)\le1/2\). Write
\[
 z=\sqrt R\,a,\quad Y=\sqrt R\,u,\quad w=RY,\quad h+w=z+Y,\quad
 L=1-2au,\quad B=RL=R-2zY,\quad
 q=\sqrt{1-Ru(2a+\delta^2u)},\quad k=\delta q .
\]
Here \(L>0\) and \(q>0\) since \(u(2a+\delta^2 u)\le g/(2-\delta^2 g)\). We have \(\delta<.70\), since otherwise \(k^2\ge .49(1-.51\cdot1.35/(2-.49\cdot1.35))>55/258\), by monotonicity. For \(k>0\), \(a\) decreases and \(dw/dz=-B/\delta^2<0\), so \(w\) increases. For \(k=0\), \(a=h,R=1\), and \(w\) increases directly.

With \(-\pi/2<s<\pi/2\), let \(v=w\tan s,\ \mathcal L=v^2+w^2,\ J=\mathcal L+2hw-2kv\). Then \(\cos t=-J/(2\sqrt{\mathcal L})\) and
\[
 \dot v^2=\frac3{16}Q(v),\qquad
 Q=4\mathcal L-J^2=\big[D^2-(v-k-\delta)^2\big]\big[(v+\delta-k)^2+V\big],
 \quad D^2=(1+q)^2-R^2u^2,\quad V=R^2u^2-(1-q)^2.
\]
For \(g>0\), \(q>1-Ru\) by \(2a+u<2\), hence \(V,D^2>0\). Thus the path stays regular and on the required annulus.

## A zero of the period derivative

Write \(P\) for physical period and use primes for \(w\) derivatives with the stream fixed. The two-real-root reduction in [18-turn](18-turn.md) applies directly (there \(w\) is our \(h+w\)). It uses only the algebraic substitution at a simple root and the other pair being nonreal. Its real cubic root is \(R=d_0+z^2\), including when \(k=0\). Thus
\[
 A=(z+Y)^2-z^2-2R,\quad \Delta=RB,\quad
 P=\tfrac8{\sqrt3}\Delta^{-1/4}K(m),\quad
 m=(2-A/\sqrt\Delta)/4,\quad K(m)=\int_0^{\pi/2}(1-m\sin^2\theta)^{-1/2}\,d\theta.
\]
Set
\[
 v_0=1-m=u^2(1-a)v_y,\quad
 v_y=\frac{(2-g)(4-(2-g)(1-a))}{4\sqrt L(2\sqrt L+1+L-u^2)},\quad
 p=2v_0 K_m/K,\quad U=2v_0/p,\quad M=U+2m-1 .
\]
Here \(0<m<1\). Direct differentiation gives
\[
 z'=-\delta^2/B,\quad Y'=1+\delta^2/B,\quad
 \delta'=\delta z/B,\quad q'=-qz/B,\qquad
 \frac{P'}P=-\frac{M\Delta'+A'\sqrt\Delta}{4\Delta U}.
\]
In particular \(A'=2(z+Y)+6\delta^2 z/B\) and
\(-B\Delta'/R^{3/2}=2aRL+\delta^2(6a-(4a^2+2)u)\).
The sign of \(P'\) on \(1\le g\le1.35\) is therefore that of
\[
 F=2RL(aZ_0-\sqrt L)+\delta^2(6a Z_0-(4a^2+2)M),\quad
 Z_0=\frac{M-\sqrt L}{u}
     =\frac{2a}{1+\sqrt L}+2u(1-a)v_y(1-p)/p .
\]
The certificate below checks \(F<0\) at \(g=1\), \(F>0\) at \(g=1.35\). At any intervening zero \(m'=U\Delta'/(4\Delta)\), whence
\[
 C:=\frac{P''}P=-\frac{ M\Delta''+A''\sqrt\Delta+A'\Delta'/(2\sqrt\Delta)
                       +M_m U(\Delta')^2/(4\Delta)}{4\Delta U},
 \qquad M_m=3-\frac{2(U/4+1-2v_0)}{p(1-v_0)}.
\]
This uses \(m(1-m)K_{mm}+(1-2m)K_m-K/4=0\), obtained by expanding the integrand and integrating even powers of sine by parts.

To enclose \(p\), start with \(x=1,f=\sqrt{v_0}\) and their logarithmic derivatives \(j=0,i=1\) with respect to \(\sqrt{v_0}\). Replace \(x,f\) by \((x+f)/2,\sqrt{xf}\) and \(j,i\) by \((xj+fi)/(x+f),(j+i)/2\) simultaneously five times. At every step \(p\) lies between \(i,j\). Indeed \(K=\int_0^\infty dt/\sqrt{(t^2+x^2)(t^2+f^2)}\) initially, and the replacement preserves it by the substitution \((t-xf/t)/2\) and evenness. This function of \(x,f\) decreases in each entry and is homogeneous of degree \(-1\), so its negative logarithmic derivative along the path is a convex combination of \(j,i\).

## Metric comparison on this circle

For the branch \(0<t<\pi\), increasing \(v\), set
\[
 \eta=2\delta/D,\quad \rho=\sqrt{1-\eta^2},\quad \ell=D\rho^2,\quad
 x=\cos\chi,\quad \zeta=1+\eta x,\quad
 v=k-\delta-\ell x/\zeta,\quad U_\chi=\ell^2 x^2+V\zeta^2,\qquad 0\le\chi\le\pi .
\]
The certificate checks \(\eta<1\) at the zeros in question. With time element \(b\,d\chi\), physical position \(Z=(2\arctan(v/w),2t/\sqrt3)\) and velocity \(X\), substitution gives
\[
 b=\frac{4\rho}{\sqrt{3U_\chi}},\quad
 y_0=\frac{\sqrt Q}{\mathcal L}
      =\frac{D\sin\chi\,\rho\sqrt{U_\chi}}{\zeta^2\mathcal L},
 \qquad X=\left(\frac{\sqrt3 w y_0}2,\frac v2-\frac{w(hv+kw)}{\mathcal L}\right).
\]
Writing primes at fixed \(\chi\), use \(2t=\text{constant}+2\arg(-J+i\sqrt Q)\) locally to get
\[
 Z'=\left(\frac{2(wv'-v)}{\mathcal L},
  \frac{y_0}{\sqrt{12}}\left[J'-J\left(\frac{D'}D+\frac{\rho'}\rho+
                         \frac{U_\chi'}{2U_\chi}-\frac{2\zeta'}\zeta\right)\right]\right).
\]
With section \(\chi=0\) at a reflection point, at \(P'=0\) the fixed-angle derivative is \(Z'-X I\) where \(I=\int_0^\chi b'\,d\chi\). One can equally start the integral at \(\pi\), since the elapsed time of this branch is \(P/2\). The other branch has identical squared norms by reflection. [17-turning (3)](17-turning.md) follows because the certificate checks \(C>0\) and
\[
 \frac{\int_0^\pi b ( |Z'-X I|^2+|X|^{-2})\,d\chi}
      {2C\int_0^\pi b\,d\chi}<.99 .                                  \tag{2}
\]

## Verification

Run [17-annulus.cpp](../experiments/17-annulus.cpp) from the experiments directory with C++20 and signed 128-bit integers, for example

```
clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all 17-annulus.cpp -o /tmp/check-annulus
/tmp/check-annulus
end 1 accepted 0 calls 0 skipped 40 maximum 0
end 2 accepted 0 calls 0 skipped 107 maximum 0
end 0 accepted 1473 calls 3019 skipped 2309 maximum 68027475017
```

Counts are cumulative. The first two loops check the endpoint signs. The last loop encloses the whole interval for \(g\), discarding boxes proved outside (1) or excluding \(F=0\). The starting boxes cover \(.50\le a\le.90,\ 0\le\delta\le.7\). Every split covers the old interval. A comparison that cannot be proved, an oversized intermediate or an uncertified positive denominator causes further subdivision or a nonzero exit. The maximum is the largest accepted upper bound for (2) in units of \(2^{-36}\).

Each number encloses \(c+\sum a_i\xi_i+[-e,e]\), divided by \(S=2^{36}\), with independent \(|\xi_i|\le1\) for \(a,g,\delta\) and the angular panel. Multiplication retains constant and linear terms, adds the product of full radii and constant times error contributions plus five rounding units. For division, substitute the proposed affine quotient into denominator times quotient minus numerator. In integer product units the constant and linear residuals cost at most five times the center of the denominator. Add numerator error times \(S\), quotient center modulus times denominator error and quotient linear radius times denominator radius. Divide by the positive denominator lower endpoint, rounding up. Square roots use the analogous residual for the square, with constant and linear rounding at most eleven times the proposed center, plus the square of its linear radius and input error times \(S\). Divide by a positive lower bound for the sum of the proposed affine form and the true root. Integer square roots are corrected by exact comparisons after a floating estimate. For the enclosure between two affine values enlarge the error of the first to cover the second by the constant and linear differences and second error.

Each quadrant is integrated from its outer endpoint towards \(\pi/2\), with \(N=64,112\) or \(192\) equal panels. On a panel write the distance from that endpoint as \(x_0-d\xi_4\), where \(d=\pi/(4N)\). Sines are expanded to first order about the panel center with error at most \(d^2/2\). Degree 23 and 22 Taylor polynomials for center sine and cosine cost less than one additional unit each on \([0,\pi/2]\). The enclosure \((107944301636\pm1)/S\) of \(\pi/2\) follows, for example, from twelve terms of the alternating series in \(8\arctan(1/5)-2\arctan(1/239)\). Angular averaging removes the fourth coefficient, retaining the error. To enclose the partial primitive \(I\), write \(W=\pm d b'\) with sign according to orientation. Integrate it in the fourth variable from \(\xi_4\) to 1. The retained expression is the angular mean enclosure of \(W\) minus its center times \(\xi_4\). The omitted parameter-linear terms multiplied by \(-\xi_4\) and angular coefficient times \((1-\xi_4^2)/2\) cost at most the linear radius, and the integrated remainder costs at most twice the error. The completed panel contributes twice the angular mean enclosure.

## Other circles in the Morse case

At any negative minimum \((s,\pi)\) set \(x=\sin s,\ C_0=\cos s,\ r=1+2(-h\cos 2s+k\sin 2s)/C_0>0\). The critical equation gives \(r(1-2x^2)=1+2x^2-2h/C_0\), so \(x^2>1/10\). The formula of [18-hex (8)](18-hex.md), applied after translating \(t\) by \(\pi\) and reversing \(H\), gives
\[
 \frac{32\beta}{\sqrt3}=
 \frac{6+r-3/r+3\tan^2s(1-2/r+5/r^2)}{\sqrt r}
 >\frac{3r^3+19r^2-11r+5}{3r^{5/2}}>\frac8{\sqrt3}.
\]
The numerator is positive. Its square minus \(192r^5\), at \(r=t/(1+t)\) multiplied by \((1+t)^6\), has ascending coefficients \(25,40,136,256,272,192,64\). At \(r=1+t\) the coefficients are \(64,192,272,192,40,-24,9\), with positive final quadratic. At the positive maximum \(\beta>0\) since \(r\ge1+2h\) there. Use [19-center](19-center.md) for \(\beta<1/4\) and [17-critical](17-critical.md) at equality.

Finally, a regular local minimum of angular speed gives a negative temporal test by 18-turn. Any stationary point of order \(m\ge3\) admitting a side of larger speed also gives a negative test. At its frequency use the resonant angular order with smooth output amplitude \(\chi(s/\epsilon)\), \(s\) now signed action distance into that side and \(\chi\) supported in \((1,2)\), nonzero. The gradient cost is \(O(\epsilon^{-1})\) and potential gain at least a positive multiple of \(\epsilon^{1-m}\). Smooth division and temporal cutoff apply. A higher-order local maximum already forces an intervening local minimum if there is another maximum on that annulus. Each annulus at a center starts with decreasing speed going away from the center. Period is analytic on each open annulus by analytic dependence of return time on a transverse section, and nonconstant by its saddle end. Thus in the absence of these negative tests no further stationary points can occur.
