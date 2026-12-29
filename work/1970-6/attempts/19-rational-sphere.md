# [1970-6](../../../catalog/1970/1970-6.json) · Polynomial rotation speed and rational metric

29 December 2026. Candidate simplification of [19-positive](19-positive.md). The exponential is unnecessary. There is an example with *polynomial stream and vorticity in the ambient height*, polynomial velocity in the ambient coordinates and a metric given by rational functions in smooth spherical charts. The metric has strictly positive Gaussian curvature, the speed varies on every nonpolar trajectory except the equator, and there are no positive times conjugate to zero.

Keep \(R=(1-s^4)/2\), orientation, and the notation of 19-positive. Replace its coefficients by
\[
 \begin{split}
  \Omega&=1-\tfrac9{10}s^2,\qquad
  f=s(1-s^2)^3(1+\tfrac{233}{30}s^2),\qquad
  g=\tfrac32s^2(1-s^2)^4,\\
  A&=R+\epsilon\Omega f\cos2\theta+\epsilon^2\Omega g\cos4\theta,\\
  B&=\tfrac\epsilon2(\Omega f'+2\Omega'f)\sin2\theta+
               \tfrac{\epsilon^2}4(\Omega g'+2\Omega'g)\sin4\theta,
         \qquad C=(1+B^2)/A .
 \end{split}
\]
In particular \(\Omega B_\theta=(\Omega(A-R))'\). Thus \(X=-\Omega\partial_\theta\) has
\[
       H=-s+\tfrac3{10}s^3,\qquad
       \zeta=\tfrac9{10}s+2s^3-\tfrac{27}{10}s^5,\qquad
       \frac{d\zeta}{dH}=
         -\frac{9+60s^2-135s^4}{10-9s^2}.
\]
This gives an explicit smooth single-valued vorticity law of both slope signs, by analytically inverting the strictly decreasing cubic on \([-1,1]\). In particular it is neither a global negative-slope example nor a round-metric example. For rational \(\epsilon\ne0\) sufficiently small all coefficients are rational over the rationals in standard stereographic charts. Indeed \((A-R)/R^2\) and \(B/R\) extend analytically by the same pole formulas as in 19-positive, since the second angular orders have residual factors \(1-s^2\), and the fourth orders have residual factors \((1-s^2)^2\), cancelling the corresponding Fourier denominators. The remaining denominators are bounded away from zero for small enough \(\epsilon\). The two critical points are nondegenerate.

For (4) of 19-positive, \(F=\Omega f=s+(58/15)s^3+O(s^5)\), \(G=\Omega g=\tfrac32s^2+O(s^4)\). The central second-order calculation in \(\epsilon\) is unchanged. In the mixed coefficient the multiplier \(8s\) becomes \(-\Omega'/\Omega=(9/5)s+O(s^3)\). Hence its coefficient is \((58/5-18/5-8)\cos2\theta=0\). This proves the same strictly positive curvature expansion.

The frequency proof simplifies because \(w'=-(9/5)s\) exactly. Replace the completing-square function \(D_0\) by \(R b\), where \(b=(5/3)s\Omega\), so \(RR''\Omega w=D_0(w^2)'\). The residual coefficient there is
\[
 m^2-Q^2-RQ',\qquad Q=R'/2+b=\tfrac53 s-\tfrac52 s^3 .
\]
At \(m=1\) this equals
\[
                 \tfrac16+\tfrac{35}{36}s^2+
                              \tfrac{55}{6}s^4-10s^6\ \ge\ \tfrac16 ,
\]
using \(s^6\le s^4\le s^2\) on the interval. Thus (6) still holds with an absolute positive constant. For (7) use \(\Omega'=-(9/5)s\) and \(1-\Omega=9s^2/10\) directly, keeping the same cutoffs and exceptional range. The metric bounds and the two vanishing means in the final absorption step still hold. All endpoint and stream arguments there apply. This yields the stated conclusion for every sufficiently small nonzero \(\epsilon\).
