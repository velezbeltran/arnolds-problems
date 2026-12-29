# [1970-6](../../../catalog/1970/1970-6.json) · Separate angular momentum on the sphere

Candidate results for **arbitrary smooth steady** Euler velocity on the round unit sphere. No hypothesis on the critical set, nor on the size of the vorticity derivative as a function of the stream, is used. Write \(X=J\nabla H,\ \zeta=\Delta H,\ L=J\nabla H\cdot\nabla,\ M=J\nabla\zeta\cdot\nabla\), with \(Jv=x\times v\), \(x\in S^2\). Use ordinary area \(dA\). Say the flow has bounded gaps if every sufficiently long open positive-time interval contains a time conjugate to zero.

**Conclusions.**

1. If any connected component \(U\) of \(\{X\ne0\}\) has \(\int_U x\times X\,dA\ne0\), there are bounded gaps. This includes components meeting others with no stagnant collar and components with nonsmooth or infinitely connected boundary.
2. If \(H\) is constant on any round circle of positive radius, and \(X\) is nonzero at even one point of the circle, there are bounded gaps. In particular this includes a round separatrix with arbitrarily many stagnation points. Without a circular streamline the level geometry remains a genuine restriction.
3. A quantitative area-moment inequality below is necessary for failure of bounded gaps. It uses only regular annuli and the physical velocity, even if the remaining critical levels have positive area.

## The slow rotation bound

For any smooth real stream \(y\) use the stationary form
\[
 Q(y)=\int |\nabla Ly|^2+(My)(Ly)\,dA.
\]
If bounded gaps fail then
\[
 Q(y)\ \ge\ \frac{3}{2\pi}\left|\int x\,Ly\,dA\right|^2 . \tag{1}
\]
Indeed, for \(f=b\cdot x\), \(\Delta Lf=Mf\) by rotation invariance of the Laplacian. The two-factor variation \(a f-a'y\) with a real temporal bump as in [17-essential, §3](17-essential.md) gives index
\[
 \big(Q(y)-2\int\nabla f\cdot\nabla Ly+\|\nabla f\|_2^2\big)\int(a')^2
   +\|\nabla y\|_2^2\int(a'')^2 .
\]
This uses \(\int\nabla Lf\cdot\nabla Ly=-\int Mf\,Ly\), and no division at zeros. A strictly negative first coefficient gives a negative compact temporal test by dilation and then bounded gaps by the fixed-initial-point index argument. Minimize the coefficient over \(b\), using \(-\Delta f=2f\) and \(\|\nabla f\|_2^2=(8\pi/3)|b|^2\). This proves (1). In particular \(Q\) is nonnegative and its polarization obeys Cauchy–Schwarz.

## Localizing a rotation without a stagnant collar

For any component \(U\), there are smooth \(0\le\chi_\epsilon\le1\) agreeing with \(\mathbf1_U\) outside an \(O(\epsilon)\) neighborhood of its boundary, such that on this neighborhood
\[
 |\nabla^j\chi_\epsilon|\le C\epsilon^{-j}\ (j=1,2),\qquad
 |L\chi_\epsilon|\le C\epsilon,\quad |\nabla L\chi_\epsilon|\le C. \tag{2}
\]
To prove this, use finitely many smooth coordinate patches with a subordinate partition supported strictly inside them. In each patch convolve the indicator with a nonnegative smooth kernel supported in the ball of radius \(\epsilon\), of integral one, near the partition support. Sum with partition weights. At a transition point there is a zero \(p\in\partial U\) within \(C_0\epsilon\). Thus \(X=O(\epsilon)\), so derivatives falling on the fixed partition give the asserted bounds. It suffices to treat a single convolution.

In local coordinates put \(A=DX(p)\), \(d=\|A\|\). If \(d\le C_1\epsilon\), the field and its first derivatives on the ball are \(O(\epsilon^2)\) and \(O(\epsilon)\), which suffice. Otherwise choose a unit right singular vector \(n\) for the largest singular value. Every zero in a ball of radius \((C_0+3)\epsilon\) centered at \(p\) lies in the slab
\[
             |n\cdot(x-p)|\le C_2\epsilon^2/d
\]
by Taylor expansion and \(|A(x-p)|\ge d|n\cdot(x-p)|\). Choose \(C_1\) large. On either cap outside this slab the indicator is constant by connectedness. If the two constants agree, the indicator differs from that constant only on a relative \(O(\epsilon/d)\) fraction of the ball. If they differ, the segment \(p+\epsilon m+t n\) for a unit \(m\perp n\) and \(|t|\le\epsilon\) has a zero inside the slab, so \(|Am|\le C\epsilon\). Since \(\operatorname{tr} A=0\) by divergence freedom at a zero, this gives \(\|n^tA\|\le C\epsilon\), using also \(An\perp Am\) and in particular \(|n\cdot Am|\le C\epsilon\).

Compare the convolution with that of the two constants separated by the plane \(n\cdot(x-p)=0\). The error and its first two derivatives at the point are bounded by \(C(\epsilon/d)\epsilon^{-j}\), \(j=0,1,2\), by the slab volume. Its contributions to (2) follow since \(X=O(d\epsilon)\), \(DX=O(d)\). The model is either constant or a function of \(n\cdot(x-p)\) with \(|n\cdot X|\le C\epsilon^2,\ |n^t DX|\le C\epsilon\) by the preceding trace argument. This proves (2), with the comparison frozen for evaluation of all derivatives at that point.

Now set \(y_\epsilon=\chi_\epsilon f\), \(u=Lf=b\cdot X\). On the collar \(|Ly_\epsilon|=O(\epsilon)\), \(|\nabla Ly_\epsilon|=O(1)\), and \(|My_\epsilon|=O(\epsilon^{-1})\). Thus
\[
 Q(y_\epsilon)\longrightarrow
 \int_U |\nabla u|^2+u\Delta u\,dA=0 .
\]
Indeed the collar outside the stagnant set has area tending to zero. On the stagnant set \(Ly_\epsilon=0\) and its derivative vanishes almost everywhere there, by density points. For the final equality integrate \(\chi_\epsilon\operatorname{div}(u\nabla u)\) by parts, using \(|u|=O(\epsilon)\) in the collar and the same measure argument. Meanwhile
\[
 \int x\,Ly_\epsilon\longrightarrow\int_U x\,(b\cdot X).
\]
By (1) this matrix applied to \(b\) must vanish for every \(b\). Its skew part gives the first conclusion. The estimates actually hold for any union of components.

## Cutting at a round circle

Write \(p=b\cdot x,\ |b|=1\), the circle as \(p=c\), \(|c|<1\), and \(u=Lp\). The assumption says \(u=0\) on the circle. Take \(y_\epsilon=F_\epsilon(p)\) with \(F_\epsilon'\) a smooth transition from zero to one on \([c-\epsilon,c+\epsilon]\), \(|F_\epsilon''|\lesssim1/\epsilon\). Then \(Ly_\epsilon=F_\epsilon'u,\ My_\epsilon=F_\epsilon'\Delta u\), so integration by parts gives
\[
 Q(y_\epsilon)=\int |F_\epsilon''|^2|\nabla p|^2u^2\,dA=O(\epsilon).
\]
Moreover \(Ly_\epsilon\to\mathbf1_{p>c}u\) in \(H^1\), and \(My_\epsilon\to\mathbf1_{p>c}\Delta u\) in \(L^2\). For any smooth \(z\), \((My_\epsilon)(Lz)=(Mz)(Ly_\epsilon)\) pointwise by stationarity, also at zeros of \(X\) since both \(Ly_\epsilon,Lz\) vanish. Cauchy–Schwarz for \(Q\), followed by Green's identity on the cap, gives
\[
              0=\int_{p=c}\partial_\nu u\,Lz\,ds ,
\]
with outward unit normal \(\nu\) and arclength \(s\).

Use longitude \(\theta\) and latitude coordinate \(p\). Up to an orientation factor \(u=H_\theta\), \(\partial_\nu u\) is a nonzero constant times \(H_{p\theta}\) on this circle, and \(Lz=\pm H_p z_\theta\) there. Since every smooth circle trace is available, \(H_p H_{p\theta}\) is constant along the circle. It is a periodic derivative, hence zero. Thus \(H_p^2\) is constant. The assumed nonzero point makes the signed \(H_p\) a nonzero constant.

Consequently both \(u,\partial_\nu u\) vanish there. This forces \(u=0\) on a small annulus. Here are details to avoid any analytic regularity assumption on \(H\). On a closed regular collar \(\Delta u=q u\) with \(q=(\nabla\zeta\cdot\nabla H)/|\nabla H|^2\) bounded. Use the conformal coordinate \(\tau=\operatorname{artanh}(p)-\operatorname{artanh}(c)\), so \((\partial_\tau^2+\partial_\theta^2)u\) is a bounded multiple of \(u\). Extend from one side, say \(\tau>0\), by zero to the other. This is locally \(H^2\) by the matching traces. Multiply by a fixed smooth cutoff equal to one for \(0\le\tau\le d\) and zero beyond \(2d\), inside the collar, obtaining \(w\). For \(m\) a positive half-odd-integer, Fourier transformation on the cylinder gives
\[
 \|e^{-m\tau}(\partial_\tau^2+\partial_\theta^2)w\|_2
 \ge (m/2)\|e^{-m\tau}w\|_2 .
\]
Indeed \(|(m+i\xi)^2-n^2|\ge |m^2-n^2|\ge m/2\). Absorb the bounded potential. Only an \(O(e^{-md})\) cutoff error remains, forcing vanishing up to \(d/2\) as \(m\to\infty\). Repeat on the opposite side.

Extend the interval of latitudes on which \(H\) is zonal with nonzero derivative maximally. Any endpoint short of a pole must be entirely stagnant, since otherwise the same continuation applies. The resulting open band is therefore a moving component, the poles also stagnant if reached by continuity of the zonal field. Its axial angular momentum is, up to sign,
\[
                     2\pi\int(1-p^2)H_p\,dp\ne0 ,
\]
contradicting the first conclusion. This proves the circular-level assertion.

## A necessary area-moment inequality

Take any finite family of pairwise disjoint regular annuli, each foliated by connected circles \(\gamma_h\) at stream value \(h\). Use flow time \(dt\) around each, put \(v=|X|\), and write
\[
 R=\oint v^2 X X^t dt,\qquad F=\oint v^2dt,\qquad N=\oint\nabla H\,dt,\qquad
 D=\int_{U_h}x\times X\,dA=-2\int_{U_h}(H-h)x\,dA .
\]
Here \(U_h\) is the side of the oriented circle locally containing larger stream values, taken all the way across the corresponding disk on the sphere. The identity follows by integrating the tangential gradient of \(H-h\) componentwise. Also \(N=2\int_{U_h} x\,dA\) by integrating \(\Delta x=-2x\) with outward normal \(-\nabla H/v\). No monotonicity of stream values deeper inside this disk is required.

If bounded gaps fail, \(R\) is positive definite since a null vector would force a round regular circle. Then for all constant \(b\in\mathbb R^3\),
\[
 \boxed{\displaystyle
 \sum_{\rm annuli}\int \left(
      (D\times b)^t R^{-1}(D\times b)
      +\frac{(N\cdot b)^2}{F}
                   \right)dh \ \le\ \frac{8\pi}3|b|^2 .} \tag{3}
\]
For proof prescribe arbitrary smooth vector derivatives \(a'(h)\) supported compactly inside the annuli, and independently scalar derivatives \(c'(h)\) there. Extend the primitives globally as smooth first integrals by adding the separate primitives constant on each of the two complementary sides, possible since every regular circle separates. Set \(y=a\cdot x,\ f=b\cdot x+c\). Then \(Ly=a\cdot X\), \(My=a\cdot\Delta X\), and \(\Delta Lf=Mf\). Here derivatives of \(a,c\) are supported where \(M\) and \(L\) are collinear.

Integration by parts gives
\[
 Q(y)=\sum\int (a')^t R a'\,dh.
\]
Indeed the cross terms after integration by parts involve fluxes of the currents \(X_i\nabla X_j-X_j\nabla X_i\) through the circles. Each current is divergence-free since \(X_i\Delta X_j=X_j\Delta X_i\) everywhere, including at stagnation, and hence has zero flux on a separating circle. The remaining term is \(\int |X\cdot a'|^2v^2\,dA\). The same zero-flux calculation gives \(\int\nabla c\cdot\nabla Ly=0\): in this case the flux of \(\nabla X_i\) equals the integral of \(\Delta X_i=M x_i\) over the side, zero by tangency of \(J\nabla\zeta\) to the circle, and the term from \(a'\) has flux \(\oint v^2 X\,dt=0\). To see the latter identity, integrate the flux of \((H-h)\nabla X_i-X_i\nabla H\) over the disk. The two integrals of \((H-h)Mx_i\) and \(\zeta X_i\) vanish separately by tangency, stationarity and integration by parts.

On \(U_h\) the matrix \(\int x X^t\) is skew by integrating \(L(x_i x_j)\). Its action on a vector \(w\) is \(w\times D/2\). Thus, choosing the primitive of each \(a'\) to vanish on the lower side,
\[
 2\int\nabla f\cdot\nabla Ly
       =4\int(b\cdot x)(a\cdot X)
       =2\sum\int a'\cdot(D\times b)\,dh .
\]
Finally
\[
 \int|\nabla f|^2=\frac{8\pi}3|b|^2+
      \sum\int (2c' b\cdot N+(c')^2 F)\,dh.
\]
Apply the same slow-rotation inequality before minimization in (1). Optimizing \(a'\) and \(c'\) by completion of squares gives (3), first with cutoffs in compact subannuli, then by exhaustion. In detail one can multiply both pointwise optimizers by the same smooth cutoff \(0\le\chi\le1\), which inserts the factor \(2\chi-\chi^2\) on the left. Fatou suffices.

This leaves unresolved connected moving regions of zero momentum with no circular levels and with (3) satisfied. It does not classify all stationary sphere flows.

*29 December 2026.*
