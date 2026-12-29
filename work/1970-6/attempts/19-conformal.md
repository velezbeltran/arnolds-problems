# [1970-6](../../../catalog/1970/1970-6.json) · A joint conformal and rotation obstruction

Candidate necessary inequality for failure of bounded gaps on the unit round sphere with any smooth nonzero stationary stream \(H\). This combines the ambient gradient idea of 16 with the projected form of [19-nodal](19-nodal.md) and the area test of [19-local-spin](19-local-spin.md). No integrability hypothesis on the slope or restriction on critical points is used. Put
\[
 Y=\nabla H,\quad X=x\times Y,\quad v=|X|,\quad
 \zeta=\Delta H,\quad d\zeta=q\,dH\quad (v>0).
\]
Integrate over regular orbit circles with \(h=H,\ dt=ds/v\), using
\[
 P=\oint dt,\quad F=\oint v^2dt,\quad
 N=\oint Y dt,\quad R=\oint v^2 XX^t dt,\quad
 W=\tfrac12\oint v^2Y\,dt,\quad D=\int_{U_h}x\times X\,dA
\]
where \(U_h\) is the side locally of higher stream. A sum below means integration in \(dh\) over all maximal regular annuli, with all quantities evaluated separately for each orbit. The circles cover almost every moving point. Under failure of bounded gaps, \(R\) is positive definite by the round-circle theorem.

For all constant vectors \(\alpha,\beta\in\mathbb R^3\) necessarily
\[
\begin{split}
 &\frac{8\pi}3|\beta|^2+4\int(\beta\cdot x)(\alpha\cdot Y)\,dA
       +\int[(\alpha\cdot X)^2-(\alpha\cdot Y)^2]\,dA\\
 &\quad \ge\sum\int\left[
       \frac qP(\alpha\cdot N)^2+
       \frac{((\zeta\alpha+\beta)\cdot N)^2}{F}
       +\left|R^{-1/2}(W\times\alpha+D\times\beta)\right|^2
                               \right]dh .                           \tag{1}
\end{split}
\]
The pure rotation block \(\alpha=0\) is the earlier area inequality. Taking the trace of the new block gives the orbit-only constraint
\[
 \sum\int\left[
        (q/P+\zeta^2/F)|N|^2+
        |W|^2\operatorname{tr}(R^{-1})-W^t R^{-1}W
                  \right]dh\ \le0 .                                 \tag{2}
\]
The signed terms are absolutely integrable because \(|N|^2/P\le F\) and \(|q|v\) is bounded. Formula (1) also forces finiteness of all the nonnegative costs.

## Derivation

Keep \(\mathcal V,\Pi\) of 19-nodal. For \(g\in\mathcal V\) there is the stronger inequality
\[
 \int |d(\beta\cdot x+c+g)|^2+q|(1-\Pi)g|^2\ge0                       \tag{3}
\]
for every smooth first integral \(c\). Indeed approximate \(g\) by smooth first integrals minus outputs as in that note. Add \(\beta\cdot x+c\) to the first integrals in the slow variation. Neither this added function nor its individual terms need finite weighted norm: the potential in the slow coefficient multiplies just the outputs. Thus even without any critical-set hypothesis,
\[
                       B(g)\ge \frac{3}{2\pi}\left|\int xg\right|^2
\]
by taking \(c=0\) and minimizing over \(\beta\).

Use \(g=\alpha\cdot Y+a\cdot X\) where the vector \(a\) is a smooth first integral. These functions belong to \(\mathcal V\) since their absolute values are bounded by a constant times \(v\). Prescribe \(a'\) and \(c'\) in height arbitrarily, smooth and compactly supported on finitely many disjoint regular annuli, extending each primitive by constants on the two complementary sides and summing. Then the potential in (3) equals its unprojected version \(\int qg^2\) minus \(\sum\int(q/P)(\alpha\cdot N)^2dh\), by \(\oint X\,dt=0\).

The ambient coordinate equations on the moving set are
\[
       \Delta X=qX,\qquad \Delta Y=qY-2\zeta x .
\]
The second follows from the intrinsic rough Laplacian of the gradient, \(\nabla\zeta+Y\), with the ambient correction \(-Y-2(\operatorname{div}Y)x\). Equivalently use \(Y_i=\langle\nabla H,\nabla x_i\rangle\), \(\nabla^2x_i=-x_i g_{\rm sphere}\), and Ricci curvature one. Thus
\[
  \int |d(\alpha\cdot Y)|^2+q(\alpha\cdot Y)^2
     =2\int\zeta(\alpha\cdot x)(\alpha\cdot Y)
     =\int[(\alpha\cdot X)^2-(\alpha\cdot Y)^2].
\]
For the second equality put \(p=\alpha\cdot x\), integrate \(\Delta H\) by parts, and use
\(Y(\alpha\cdot Y)=\nabla p\cdot\nabla(v^2/2)-v^2p\) and
\(\operatorname{div}(p\nabla p)=|\alpha|^2-3p^2\).
All equations tested against \(X,Y\) are valid across zeros since these factors vanish there.

For the mixed term use the exact identity
\[
                    W=\int_{U_h}\zeta\,x\times X\,dA .
\]
Indeed the vector-valued current \(Y\times dX-dY\times X\) has divergence \(2\zeta\,x\times X\), by the ambient equations. Its outward normal component on the circle is \(vY\). To see this write \(Y=v n,\ X=vT,\ T=x\times n\), with outward normal \(-n\). Differentiating \(v\) cancels, while the ambient derivative of \(n\) in direction \(-n\) has normal component \(+x\) and remaining component parallel to \(T\). The derivative of \(T\) is parallel to \(n\). This proves the formula by the divergence theorem.

The mixed unprojected pairing of \(\alpha\cdot Y\) with \(a\cdot X\) is \(2\int\zeta(\alpha\cdot x)(a\cdot X)\) by the ambient equation. Its part at constant \(a\) vanishes by testing \(\Delta X\) against \(Y\). In a cap \(U_h\) the matrix \(\int_{U_h}\zeta x X^t\) is skew by tangency and stationarity applied to \(\zeta L(x_i x_j)\). Hence its action on \(a'\) is \(a'\times W/2\). Integrating the primitive from the lower side gives the mixed pairing \(\sum\int a'\cdot(W\times\alpha)\,dh\).

Finally
\[
                 \oint \nabla_Y Y_{\rm amb}\,dt=\zeta N
\]
where the integrand means ordinary ambient differentiation of the vector \(Y\). In fact \(\nabla_Y Y=\nabla(v^2/2)\) intrinsically, and \(\nabla_X X=\nabla(v^2/2)-\zeta Y\). Both ambient derivatives add \(-v^2x\); the derivative of \(X\) along \(X\) integrates to zero. This gives the \(c'\) pairing with \(\alpha\cdot Y\). Using the other pairings proved in 19-local-spin, all terms depending on \(a',c'\) in (3) are
\[
 \sum\int (a')^t R a'+2a'\cdot(W\times\alpha+D\times\beta)
              +F(c')^2+2c'(\zeta\alpha+\beta)\cdot N\,dh .
\]
Completion of squares with compact cutoffs exhausting the annuli gives (1). The optimized improvements increase to the displayed costs by using factors \(2\chi-\chi^2\) with cutoffs increasing from zero to one.

## A directional consequence independent of the slope

If \(\alpha\ne0\) and \(\alpha\cdot N=0\) on every circle of one moving component \(U\), failure of bounded gaps forces
\[
                  \int_U(\alpha\cdot X)^2>
                  \int_U(\alpha\cdot Y)^2 .                           \tag{4}
\]
Indeed \(g=\mathbf1_U\alpha\cdot Y\) belongs to \(\mathcal V\) and has zero projection. The same form identity gives the difference in (4), now testing \(\Delta Y\) against the zero extension. In the last integration by parts no boundary regularity is needed: the fields \(p(\alpha\cdot Y)Y\) and \(v^2p\nabla p\) extended by zero are Lipschitz with divergence zero almost everywhere on the omitted set. Equality would give \(\Delta g=qg\) on \(U\) by (2) of 19-nodal. Thus \(\zeta p=0\) there, so \(\zeta=0\) throughout \(U\). This is impossible since the extension of \(Y\) by zero would be divergence free and \(\int_U v^2=\int_U Y\cdot\nabla H\) would vanish.

In particular the directions of the orbit area moments must span a subspace on whose orthogonal complement the difference of the two velocity covariance matrices is positive definite. The difference is traceless. Neither (1) nor this consequence by itself proves a contradiction for all streams.

## Why the trace alone does not settle the problem

The inequality (2) can be **strict** even for nonzonal degree-two streams of zero angular momentum with isolated nondegenerate critical points. Here is an analytic check near the zonal limit. Consider
\[
                 H=-(x_1^2+\epsilon^2 x_2^2)/2 .
\]
These streams already give bounded gaps by the eigenfunction result. We compute the left side of (2), which does not contain the position-variance test. There are two pairs of polar annuli. The first pair surrounds the two maxima; replacing \(H\) by \(-H-1/2\) and permuting axes gives the other pair in the same notation with \(a=\sqrt{1-\epsilon^2}\) instead of \(a=\epsilon\) as the small-axis coefficient in the stream. The terms in (2) are unchanged by that sign and shift.

For either pair put \(e^2=1-a^2,\ r^2=1-\rho^2,\ 0<\rho<1\). On the upper half use
\[
 x_1=ar\cos t,\quad x_2=r\sin t,\quad z=x_3=\sqrt{\rho^2+e^2r^2\cos^2 t},
 \qquad d=a^2\rho^2+e^2\cos^2t .
\]
Flow time has unsigned element \(dt/(az)\), \(v^2=a^2r^2 d\), and brackets below mean uniform angular average in \(t\). Then \(q=-6,\ \zeta=-1-a^2+3a^2 r^2\) and
\[
 \begin{split}
 P&=(2\pi/a)\langle1/z\rangle,\quad F=2\pi a r^2\langle d/z\rangle,\quad
 N_3=2\pi a r^2,\quad W_3=\pi a^3 r^4\langle d\rangle,\\
 R_{11}&=2\pi a^5 r^4\langle dz\sin^2t\rangle,\qquad
 R_{22}=2\pi a^3 r^4\langle dz\cos^2t\rangle .
 \end{split}
\]
Indeed \(Y_3=a^2 r^2 z\), \(X_1=a^2 x_2 z,\ X_2=-x_1z\). The other components of \(N,W\) and the off-diagonal entries of \(R\) vanish by parity. Thus each pair contributes the integral on \(0<\rho<1\) with measure \(2a^2\rho\,d\rho\) of
\[
             -6N_3^2/P+\zeta^2 N_3^2/F+
                   W_3^2(1/R_{11}+1/R_{22}).
\]
When \(a=\epsilon\) this is \(O(\epsilon^3)\), since the angular means in \(F,R_{11},R_{22}\) are bounded below uniformly on a fixed sector where both \(|\sin t|,|\cos t|\ge1/2\).

For the other pair \(e=\epsilon\). At the limit \(e=0\) the integral is
\[
         4\pi\int_0^1(1-12\rho^2+25\rho^4-14\rho^6)d\rho=0.
\]
This is a limit of the two displayed transverse entries of the inverse matrix, with no inverse in the axial direction needed. The first and third terms change by \(O(e^2)\) after integration. Indeed for \(\rho\ge e\), the factors \(z/\rho,d/\rho^2\) are uniformly comparable to one with errors \(O(e^2/\rho^2)\), and the two limiting terms in absolute value are \(O(\rho)\) before multiplication by the measure. For \(\rho<e\) the terms are \(O(e)\), by \(z\lesssim e,\ d\lesssim e^2\) and lower bounds of order \(e^3\) for the means in the two \(R\)'s on the same fixed sector.

The middle term drops by at least \(c e-O(e^2)\) for some fixed \(c>0\). Indeed including the measure its density is \(4\pi a^3 r^2\zeta^2\,\rho/\langle d/z\rangle\). Since \(d=z^2-e^2\rho^2\sin^2t\), one has
\(\langle d/z\rangle\ge(1-e^2)\langle z\rangle\ge(1-e^2)\rho\).
Thus the density exceeds its limiting value by at most \(O(e^2)\) anywhere. On \(e/2<\rho<e\) the ratio \(\langle z\rangle/\rho\) is uniformly greater than one by a fixed amount, while the limiting density is bounded below there. This gives the claimed linear drop and proves strict negativity for sufficiently small \(\epsilon>0\). This example tests only (2), without drawing any conclusion about the stronger six-dimensional inequality (1).

*29 December 2026.*
