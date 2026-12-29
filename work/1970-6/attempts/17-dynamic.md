# 1970-6 · Time-dependent tests at the shear limit · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json) · **Candidate proof, independent audit requested.**
On the square flat torus of periods \(2\pi\), fix positive integers \(m,n\).
For \(\psi=\cos(mx+ny)+c\cos(mx-ny)\) and \(c\downarrow0\), the claim is
\[
 T_{\rm first}=O_{m,n}\left(c^{-1/2}(1+|\log c|)^2\right).
\]
Here an upper bound means a conjugate point has occurred by that time.
The proof seeks to go beyond tests with one time factor. The first remaining
asymptotic question is whether the logarithmic loss is necessary. This is a
special family within Arnold's problem, printed p. 9 and comment p. 235.

## Index and strategy

Use [Le Brigant and Preston, v3](https://arxiv.org/pdf/2304.05674v3),
§2, Proposition 1, equation (6), and the negative-index implication on pp. 5–6.
The skew family is suggested in their §6, p. 16. Refer also to the
[finite certificate](17-skew.md) for the hyperbolic substitution.
Write \(u=mx+ny,\ v=mx-ny,\ \lambda=m^2+n^2,\ b=2mn\) and
\[
 A=(\sin u\,\partial_v-c\sin v\,\partial_u)/\sqrt c,\qquad
 \{\psi,g\}=b\sqrt c\,A g.
\]
Integrating the vorticity term by parts, the index divided by the area and
duration is the space-time mean of
\[
 |\nabla h|^2-\lambda h(h-g_t),\qquad h=g_t+b\sqrt c\,A g .
\]
We construct \(g\) vanishing at both time endpoints such that \(h\) is
close in spatial \(H^1\) to a negative-index output and \(g_t\) is
small in \(L^2\). All norms use normalized Lebesgue measure, including
on time scaled to \([0,1]\). Constants below are independent of \(c\le1/16\)
and of the iteration count \(k\ge2\), unless otherwise indicated.

Set
\[
 X=\cos(u/2),\quad y_*=\sin(v/2),\quad r=X/\sqrt c,\quad
 F=\sin(u/2)\cos(v/2),\quad d=r^2-y_*^2 .
\]
Then \(A=F(r\partial_{y_*}+y_*\partial_r)\) on functions of \(r,y_*\);
\(Ad=0\). Signs matter because the stream functions will be antiperiodic
in each of \(u,v\) with shift \(2\pi\), hence periodic on the original torus.
Take a fixed smooth cutoff \(p(s)\), zero near 0 and one outside a small
neighborhood of 0, such that
\[
 h_0=F p(X^2+y_*^2),\qquad
 \langle |\nabla h_0|^2-\lambda h_0^2\rangle<0 .
\]
Indeed \(F=(\sin(mx)+\sin(ny))/2\) has strictly negative index as an output.
The finitely many simultaneous zeros of \(X,y_*\) are regular coordinate
origins. For a smooth step function equal to zero on the negative half-line
and one above 1, apply it to \(\log(s/\epsilon^2)/|\log\epsilon|\).
The squared gradient integral of the resulting cutoff is
\(O(1/|\log\epsilon|)\) by integration over the annulus in those coordinates.
Thus the output converges to \(F\) in \(H^1\) as \(\epsilon\downarrow0\).
Fix the cutoff once and for all.

Choose a smooth function \(\eta\) equal to 1 on \((-\infty,1/8]\) and
0 on \([1/4,\infty)\), and write \(\chi=\eta(cd)\). Both \(\chi\) and
its first derivatives are uniformly bounded, and \(A\chi=0\).

## The chain of primitives

We construct \(G_0\) globally with \(AG_0=h_0\). The rest of the chain is
needed only for \(cd<1/3\). Use
\[
 AG_j=G_{j-1}-\kappa_{j-1}F,\qquad 1\le j\le k-1.
\]
Set \(\kappa_j=0\) for even \(j\). For odd \(j\), it is the value of the
unsigned branch of \(G_j\) at the saddle, specified below. Multiplication
by \(\chi\) extends the localized chain by zero. We will show
\[
 \begin{split}
 |\kappa_j|+c^{-1/4}\|\chi G_j\|_{L^2}&\le C(Ck)^j,\\
 \|\chi G_j\|_{H^1}&\le C(Ck)^j c^{-1/4},\\
 \|(1-\chi)G_0\|_{H^1}&\le C\sqrt c .
 \end{split} \tag{1}
\]


### Integral formulas

Work with \(R=|r|,\ Y=|y_*|\) and
\(P=\sqrt{1-cR^2}\sqrt{1-Y^2}=|F|\). Put
\[
 G_j=
 \begin{cases}
 \operatorname{sgn}(r y_*) H_j(d,Y),&j\text{ even},\\
 \operatorname{sgn}(F) H_j(d,Y),&j\text{ odd}.
 \end{cases}
\]
“Unsigned branch” means the function \(H_j\) before multiplication by a
sign. It can itself have either sign. For fixed \(d\) one has
\(R=\sqrt{d+Y^2}\), \(Y_0=\sqrt{\max(0,-d)}\).
On the open sign sectors the operator on the unsigned coefficient is
\(P R\partial_Y\) at fixed \(d\), with the indicated swap of signs.
Start with
\[
 H_0=\int_{Y_0}^{Y}\frac{p(c(d+s^2)+s^2)}{\sqrt{d+s^2}}\,ds .
\]
For \(j\ge1\), use
\[
 H_j(d,Y)=\int_{a_j}^{Y}
 \frac{H_{j-1}(d,s)-\kappa_{j-1}\sqrt{1-c(d+s^2)}\sqrt{1-s^2}}
 {\sqrt{d+s^2}\sqrt{1-c(d+s^2)}\sqrt{1-s^2}}\,ds,
 \quad a_j=\begin{cases}Y_0&j\text{ even},\\1&j\text{ odd}.\end{cases}
 \tag{2}
\]
When \(d=0\) take improper integrals at 0 as needed and set
\(\kappa_j=H_j(0,0)\) for odd \(j\).
For even \(j\) the vanishing at \(Y_0\) accounts for the change of sign
at \(r=0\) or \(y_*=0\). For odd \(j\) the vanishing at 1 accounts for
the change at \(\cos(v/2)=0\). The sign of \(\sin(u/2)\) cannot change
on the layer. All the \(G_j\) change sign for a \(2\pi\) shift in either
angle, as claimed. The estimates next verify continuity and integrability
at all exceptional sets.

### Near the saddle

For \(|d|\le1/16\) and \(R+Y\le1/2\) use \(\zeta=\log(R+Y)\).
Then
\[
 R=(e^\zeta+d e^{-\zeta})/2,\quad
 Y=(e^\zeta-d e^{-\zeta})/2,\quad
 \tfrac12\log|d|\le\zeta\le\log(1/2).
\]
In this chart \(R\partial_Y=\partial_\zeta\) at fixed \(d\).
The factor \(P\) is bounded below, \(P-1\) and \(P_\zeta\) are
\(O(e^{2\zeta})\), and \(P_d=O(1)\). For \(R+Y\ge1/2\) in this same
range of \(d\), put \(\theta=\arcsin Y\). There \(R,Y\ge3/16\) and the
operator is \(R\sqrt{1-cR^2}\,\partial_\theta\), with coefficient bounded
below and having bounded first derivatives. The lower endpoint of this
outer chart, where \(R+Y=1/2\), is smooth in \(d\) with bounded derivative.

For \(j=0,\ldots,k-1\) put \(\alpha_j=j/(4k)\). We prove the following
bounds with \(M_j=C_0(C_1 k)^j\), increasing the two fixed constants if
needed. In the outer chart \(|H_j|+|\partial_\theta H_j|\le M_j\)
and \(|\partial_d H_j|\le M_j |d|^{-\alpha_j}\) for \(d\ne0\).
In the inner chart, with \(U_j=H_j-\kappa_j P\),
\[
 |U_j|+|\partial_\zeta U_j|
 \le M_j(e^{2\zeta}+|d|^{1-\alpha_j}),\qquad
 |\partial_d U_j|\le M_j|d|^{-\alpha_j},\qquad |\kappa_j|\le M_j .
 \tag{3}
\]
Function bounds include \(d=0\). All derivatives with respect to \(d\)
are at fixed chart coordinate.

For the base case the integrand for \(H_0\) in \(\zeta\) is
\(p(cR^2+Y^2)\); it and its first derivatives vanish below a fixed
negative \(\zeta\) independent of \(c\). The moving lower endpoint can
contribute to the derivative only when \(|d|\) is bounded away from zero.
The outer chart is then immediate.

For even \(j>0\), integrate \(U_{j-1}/P\) from
\(\zeta_{\min}=\frac12\log|d|\). On \(d=0\) the integrand is
\(O(M_{j-1}e^{2\zeta})\). At nonzero \(d\), its integral is bounded by
\[
 C M_{j-1}\big(e^{2\zeta}+(1+|\log|d||)|d|^{1-\alpha_{j-1}}\big).
\]
This converges to the prescribed integral on the separatrix: truncate
first at a fixed negative level and use the same bound on the omitted tail.
The lower-end derivative term is at most \(C M_{j-1}|d|^{-\alpha_{j-1}}\),
since \(e^{2\zeta_{\min}}=|d|\). Differentiating under the integral adds
at most that bound times \(C(1+|\log|d||)\). One power of the logarithm
is absorbed by the next weight using
\((1+|\log x|)x^{1/(4k)}\le Ck\) for \(0<x\le1\).
The \(\zeta\)-derivative is the integrand. Continue into the outer chart by
integrating over bounded length. All endpoint derivatives at the interface
are bounded by the already stated estimates.

For odd \(j\), integrate first in the outer chart from \(\theta=\pi/2\);
then integrate \(H_{j-1}/P\) inward from \(\zeta=\log(1/2)\).
At \(d=0\) the limit \(\kappa_j\) exists, has size \(O(M_{j-1})\),
and the difference from it is \(O(M_{j-1}e^{2\zeta})\).
At fixed finite \(\zeta\) the integral is continuous through \(d=0\).
The bound for its \(d\)-derivative follows by the same logarithmic
estimate without a moving lower endpoint. Integrate that derivative
from 0 to \(d\) at fixed \(\zeta\), an allowed segment since
\(|d|\le e^{2\zeta}\). This gives (3) after subtracting \(\kappa_j P\).
Its \(\zeta\)-derivative is controlled directly by the integrand and
\(P_\zeta\). This completes the induction. In particular, on the inner
chart the first derivatives in \(R,Y\) are bounded by
\(C M_j(1+|d|^{-1/4})\): derivatives of \(\zeta\) cost \(e^{-\zeta}\),
and \(|d|^{1-\alpha_j}\le e^{(2-2\alpha_j)\zeta}\).
The square is locally integrable by the factorization
\(d=(R-Y)(R+Y)\). In the outer chart the weight is square integrable in
\(d,\theta\), whose Jacobian to \(R,v\) is bounded.

### Remaining charts and norms

For \(-1<d\le-1/16\), write \(a=\sqrt{1+d}\),
\(R=a\sin\theta,\ \sqrt{1-Y^2}=a\cos\theta\),
\(0\le\theta\le\pi/2\). Then \(Y\ge1/4\) and the operator is
\(Y\sqrt{1-cR^2}\,\partial_\theta\). Its coefficient is uniformly smooth,
bounded away from zero, and the forcing for \(H_0\) is \(P p(cR^2+Y^2)\)
with \(P=O(a)\). Integrate from 0 for even indices and \(\pi/2\) for
odd indices. Inductively
\(|H_j|+|\partial_\theta H_j|\le M_j a,\ |\partial_a H_j|\le M_j\),
since differentiating an integral in \(a\) differentiates only the
integrand and the saddle correction has the same bounds. This controls
Cartesian first derivatives even as the orbit shrinks.

For \(d\ge1/16\) take \(\theta=\arcsin Y\) and \(D=\sqrt{1+d}\).
Then \(R\) is comparable to \(D\). On \(cd<1/3\) the reciprocal of the
operator coefficient \(R\sqrt{1-cR^2}\) is \(O(1/D)\), and its
\(d\)-derivative is \(O(1/D^3)\) because \(cD^2\le1\).
The \(H_0\) integrand in this chart is
\(p(cR^2+Y^2)\cos\theta/R\) and satisfies those two estimates even
outside the layer up to \(R=1/\sqrt c\) (along the integration from
0 the intermediate \(R\)'s are no larger). The higher integrands are
\(H_{j-1}/(R\sqrt{1-cR^2})-\kappa_{j-1}\cos\theta/R\).
Thus integration over at most \(\pi/2\) gives
\[
 |H_j|+|\partial_\theta H_j|+D^2|\partial_d H_j|\le M_j/D .
\]
At fixed \(v\) this gives \(|\partial_r H_j|\le 2 M_j/D^2\);
at fixed \(r\), \(|\partial_v H_j|\le C M_j/D\).
Outside \(\chi=1\) one has \(D\gtrsim c^{-1/2}\) and so \(G_0\)
and its first physical derivatives are \(O(\sqrt c)\).

These pieces have matching continuous traces at sign changes, at
\(d=0\), and between charts, by their common integral formulas.
Piecewise derivatives give weak derivatives across the arcs by integration
by parts, omitting shrinking neighborhoods of their isolated intersections
and the center, where the functions are bounded. Thus there is no extra
distributional term in (2). On the layer \(du\) is comparable in
absolute value to \(\sqrt c\,dr\) and
\(|\partial_u r|\le1/(2\sqrt c)\).
The bounds in the bounded charts have square integrals \(O(M_j^2)\)
in \(dr\,dv\). The tail contributes the same by integration of
\((1+r^2)^{-1}\); the cutoff has uniformly bounded physical derivatives.
This proves (1). The angular integrals may use \(4\pi\) periods throughout,
which give the same quadratic averages as in the original variables.

## Choice of time dependence

Take \(k=\lceil 2+|\log c|\rceil\),
\(\rho=b\sqrt c\,T=L k^2\) with a sufficiently large fixed \(L\).
Let \(a(s)\) be \(\sin^k(\pi s)\) divided by its \(L^2[0,1]\) norm.
The frequencies are all of one parity, so orthogonality on \([0,1]\)
gives \(\|a^{(j)}\|_{L^2}\le(\pi k)^j\). Derivatives of orders below
\(k\) vanish at both endpoints. With \(s=t/T\) use
\[
 b\sqrt c\, g=a G_0+
 \sum_{j=1}^{k-1}(-1)^j\rho^{-j}a^{(j)}\chi G_j .
\]
Direct cancellation gives
\[
 h-a h_0=
 \rho^{-1}a'(1-\chi)G_0
 +\sum_{j=1}^{k-1}(-1)^{j+1}\rho^{-j}a^{(j)}
      \kappa_{j-1}\chi F
 +(-1)^{k-1}\rho^{-k}a^{(k)}\chi G_{k-1}.
\]
The first term tends to zero in \(L^2_sH^1\) by (1). For the sum,
\(\|\chi F\|_{H^1}\le C\) and its norm is at most
\(C k^{-1}\sum_{j\ge1}(C'/L)^j\).
The last term has norm at most
\(C c^{-1/4}(C'/L)^k\), hence also tends to zero if \(L>e C'\).
Moreover (1) gives
\[
 \|g_t\|_{L^2_s L^2}
 \le C c^{1/4}\frac{\pi k}{\rho}
       \sum_{j=0}^{k-1}(C'/L)^j=o(1).
\]
It follows that the normalized index tends to
\(\langle|\nabla h_0|^2-\lambda h_0^2\rangle<0\).

To pass to smooth variations at any fixed sufficiently small \(c\), mollify
each spatial coefficient periodically. For a smooth divergence-free
operator \(A=b_0(x)\cdot\nabla\) and mollifier \(J_\delta\) with kernel
\(K_\delta\), the commutator \([A,J_\delta]\) is uniformly bounded
\(L^2\to L^2\) since its kernel is
\((b_0(x)-b_0(y))\cdot\nabla K_\delta(x-y)\) with an integrable
majorant of bounded \(L^1\) norm in the difference variable.
Differentiating adds only a commutator of the same type with
\(\partial_i b_0\), giving uniform \(H^1\to H^1\) boundedness.
Convergence of the commutator to zero on smooth functions and density
give strong convergence on \(H^1\). Since the transport derivative
of each spatial coefficient is also in \(H^1\), mollification therefore
preserves the computed index in the limit. Endpoint values remain zero.
A smooth negative variation exists, giving the claimed upper bound.

The argument uses no numerical approximation. Its most sensitive steps
are the separatrix trace estimates with alternating boundary conditions,
the cancellation of the saddle constants, and uniformity through
\(k\to\infty\). It does not give a two-sided estimate up to constants.

