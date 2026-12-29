# 1970-6 · A localized pendulum inverse · 2026-12-29

[Catalog](../../../catalog/1970/1970-6.json) · **Candidate proof.**
This lemma targets a matching upper bound for the [double logarithm](18-shear.md)
in the shear limit of [Le Brigant and Preston](https://arxiv.org/pdf/2304.05674v3),
§6 p. 16. The first point for independent audit is smoothness of the
principal value at turning points. The lemma concerns the limiting pendulum
alone. Applying it to the full index also requires spatial trace approximation,
patching and a temporal cutoff. The formulas here are direct derivations
without numerical tests.

Let \(w\) be an angular variable on a \(4\pi\) circle,
\(r\in\mathbb R,\ t\in\mathbb R\), and
\(X=r\partial_w-\sin w\,\partial_r\).
For any real \(W_0\in C^\infty_c(-1,1)\) there are real smooth functions
\(G(t,r,w),H(t,w)\), antiperiodic in \(w\) under translation by \(2\pi\),
such that
\[
 (\partial_t+X)G=H,\qquad
 \int_{\mathbb R}H(t,w)\,dt=
 \partial_w\int_{-\cos w}^1 \frac{W_0(e)}{\sqrt{2(e+\cos w)}}\,de
                       \quad (0\le w\le\pi).
\]
Here \(H\) is odd about zero and even about \(\pi\). For some \(a,\beta>0\)
and all fixed nonnegative integers \(j,k,l\),
\[
 |\partial_t^j\partial_w^k H|+
 (1+|r|)^{1+l}|\partial_t^j\partial_w^k\partial_r^l G|
 \le C_{jkl}\exp(-a\cosh(\beta t)).                               \tag{1}
\]

## Oscillator functions

For \(-1<e<1\), put \(\alpha=\arccos(-e)\), and define
\[
 s(w)=\int_0^w\frac{du}{\sqrt{2(e+\cos u)}}\quad(0\le w\le\alpha),
 \qquad
 \sigma(w)=\int_\alpha^w\frac{du}{\sqrt{-2(e+\cos u)}}\quad
                       (\alpha\le w\le\pi).
\]
Write \(l_e=s(\alpha),\ b_e=\sigma(\pi)\). These are smooth on compact
interior energy intervals by square-root substitution near the variable end.
For complex frequency \(\omega\) put
\[
 q_e(w)=
 \begin{cases}
 \cosh(\omega b_e)\sin(\omega s(w))/\omega,&w\le\alpha,\\
 \sin(\omega l_e)\cosh(\omega(b_e-\sigma(w)))/\omega,&w\ge\alpha .
 \end{cases}
\]
All divisions by \(\omega\) have removable singularities. Extend by oddness
at zero and evenness at \(\pi\). The function is continuous, smooth at
\(0,\pi\), and solves distributionally
\[
      (A_e+\omega^2)q_e=0,\qquad
                A_e=2(e+\cos w)\partial_w^2-\sin w\,\partial_w .
\]
Indeed it solves the equation classically on either side by substitution,
and \((e+\cos w)\partial_w q_e\) tends to zero at each turn, with
\(\partial_w q_e\) locally integrable.

Put \(W(e)=W_0(e)\cos(\omega l_e)\), and define
\[
    Q(w)=\int W(e)q_e(w)\,de,\qquad
    F(E,w)=\operatorname{pv}\int\frac{W(e)q_e(w)}{E-e}\,de .
\]
For \(E+\cos w>0,\ 0\le w\le\pi\), set
\[
 U(E,w)= F(E,w)+\pi W_0(E)
       \frac{\sin(\omega l_E)\sinh(\omega b_E)}{\omega}
                              \sin(\omega s_E(w)),               \tag{2}
\]
where the correction is zero off the support of \(W_0\), and \(s_E\)
means \(s\) with energy \(E\). Use the same odd and even reflections.
The correction solves the homogeneous equation at \(E\). Thus on this
open set
\[
             (A_E+\omega^2)U=2\partial_w^2 Q .                   \tag{3}
\]
Indeed the integrand satisfies
\((A_E+\omega^2)q_e=2(E-e)\partial_w^2q_e\).
Near the pole it is smooth in \(e,w\), so the principal value commutes
with differentiation locally. Away from the pole apply the distributional
equation and integrate. We justify smoothness up to the turns next.

## Cancellation at the turning point

Near an interior turn let \(y=e+\cos w,\ x=E+\cos w\). Locally
\[
 l_e-s(w)=\sqrt y\,D(e,w)\ (y>0),\qquad
 \sigma(w)=\sqrt{-y}\,D(e,w)\ (y<0)
\]
with the same smooth positive factor
\[
 D(e,w)=\frac1{\sqrt2}\int_0^1
             \frac{dt}{\sqrt t\sqrt{1-(ty-e)^2}} .
\]
The intervals in use are separated from \(w=0,\pi\), since \(W_0\)
has compact interior support. By the trigonometric addition formulas
the integrand numerator \(W q_e\) has the form
\[
         C(e,w)+\sqrt{y_+}\,A(e,w)+\sqrt{(-y)_+}\,B(e,w),
\]
with smooth coefficients. The common even part is
\(W\sin(\omega l_e)\cosh(\omega b_e)\cos(\omega\sqrt y D)/\omega\).
For the negative-side coefficient one has, continued smoothly to either side,
\[
 B(e,w)= -W(e)\frac{\sin(\omega l_e)\sinh(\omega b_e)}{\omega}
                       \frac{\sin(\omega\sqrt y D)}{\sqrt y}.
\]
The positive-side coefficient replaces
\(\sin(\omega l_e)\sinh(\omega b_e)\) in this expression by
\(\cos(\omega l_e)\cosh(\omega b_e)\).
The square root expressions in these coefficients denote power series
in \(y\). This decomposition already proves smoothness of \(Q\) after
changing variable from \(e\) to \(y\).

For \(x>0\) small, the only nonsmooth term in \(F\) up to \(x=0\) is
\(-\pi\sqrt{x}\,B(E,w)\). Indeed on a fixed small interval
\([-d,d]\) in \(y\), subtract the value at \(y=x\) of each smooth
coefficient. Its difference quotient is smooth jointly, so the
remaining integrals against fixed half powers are smooth. For the
constant-coefficient contributions the integrals of \(1\) and
\(\sqrt{y_+}\) against \(1/(x-y)\) in principal value are smooth
from the right, the latter being
\[
 -2\sqrt d+\sqrt x\log\frac{\sqrt d+\sqrt x}{\sqrt d-\sqrt x}.
\]
The negative half power gives
\(2\sqrt d-2\sqrt x\arctan\sqrt{d/x}\), yielding precisely the stated
nonsmooth term. The part outside the interval is smooth using the same
moving variable \(y\) near the turn.
The correction in (2) has odd-in-\(\sqrt{x}\) part
\[
 -\pi W_0(E)
   \frac{\sin(\omega l_E)\sinh(\omega b_E)}{\omega}
   \cos(\omega l_E)\sin(\omega\sqrt x D(E,w))
             =\pi\sqrt x B(E,w).
\]
Thus \(U\) is smooth from the physical side, including the boundary.
The cancellation explains the factor \(\cos(\omega l_e)\) in \(W\).

Put \(E=r^2/2-\cos w\), and \(\mathcal U(r,w)=U(E,w)\). This is
smooth even at \(r=0\), since \(x=r^2/2\). Off \(r=0\), \(X^2\)
on this function is \(A_E\) at fixed \(E\). By (3) and continuity
\[
  (i\omega+X)\mathcal G=\mathcal H,\qquad
  \mathcal G=(X-i\omega)\mathcal U/2,\quad \mathcal H=Q'' .
\]
At \(\omega=0\), \(q_e'=1_{\{e+\cos w>0\}}/\sqrt{2(e+\cos w)}\)
on \(0<w<\pi\), yielding the required trace.

## Time localization

All these functions are entire in \(\omega\). For a constant \(C\)
independent of derivative order and multi-index dependent \(C_{kl},m_{kl}\),
\[
 |\partial_w^k\mathcal H|+
 (1+|r|)^{1+l}|\partial_w^k\partial_r^l\mathcal G|
 \le C_{kl}(1+|\omega|)^{m_{kl}} e^{C|\omega|}.
\]
Indeed on compact sets use the smooth formulas above, including the
subtracted integrals. Differentiating trigonometric factors on bounded
arguments introduces only polynomial losses in frequency, also for the
even functions of square roots by Cauchy's estimates in the square
root's squared argument on a fixed complex neighborhood. Away from
turns ordinary principal values of smooth numerators have the same
estimate by subtracting the value at the pole. For large \(E\), expand
the kernel \(1/(E-e)\) directly. Each \(E\) derivative improves the
bound \(O(1/E)\) for \(F\) by a power of \(E\), also after \(w\)
derivatives by the moving-variable calculation. Substitution for
\(E\) and application of \(X-i\omega\) give the stated powers.

Multiply both outputs by the time Fourier transform of
\(a_0(t)=c_0\exp(-\cosh(\beta t))\) with integral normalized to one.
Choose \(D_0>C+2,\ \beta D_0<\pi/3\).
With transform convention \(e^{-i\omega t}\), shifting the integration
line by \(-iD_0\operatorname{sgn}\operatorname{Re}\omega\) gives
\[
 |\widehat a_0(\omega)|
 \le C'\exp\left(-D_0|\operatorname{Re}\omega|+
              \frac{Y}{\beta}\log(1+Y)+C'Y\right),
                 \qquad Y=|\operatorname{Im}\omega|.
\]
For instance reserve a fixed fraction of
\(\exp(-\cosh(\beta t)/2)\) for integration, then maximize the rest
times \(\exp(Y|t|)\). Invert the products on the real line to define
\(G,H\), which are real by conjugate symmetry. The equation and trace
follow by Fourier transformation. Shift the inversion line by
\(i\operatorname{sgn}(t)Y\) using the exponential bounds on horizontal
lines. The result after any fixed derivatives is bounded with the
indicated spatial weights by a constant times
\[
 \exp\left(-Y|t|+\frac{Y}{\beta}\log(1+Y)+C''Y\right),
\]
where a polynomial in \(Y\) has been absorbed into a derivative-dependent
constant times \(e^Y\). Choose \(Y=\gamma e^{\beta |t|}\) with fixed
sufficiently small \(\gamma>0\). This proves (1).

## Extension to general angular characters

**Further candidate lemma.** Let \(|\zeta|=1,\ \zeta\ne1\).
Use complex functions with \(G(w+2\pi)=\zeta G(w)\), and the same
condition for \(H\). The following construction gives (1) and
\((\partial_t+X)G=H\) with the prescribed limit
\[
 \lim_{\omega\to0}\omega^{-2}\widehat H(\omega,w)=\partial_w V(w),
 \qquad
 V(w)=\int_{-1}^1
 \left[
 \frac{a(e)1_{\{e+\cos w>0\}}}{\sqrt{2(e+\cos w)}}
 +\frac{b(e)1_{\{e+\cos w<0\}}}{\sqrt{-2(e+\cos w)}}
 \right]de,\qquad 0<w<\pi ,
\]
where indicators specify the domains of evaluation. For \(-\pi<w<0\)
replace \(b\) by \(\zeta^{-1}b\). The limit holds in all spatial
smooth norms, for arbitrary complex \(a,b\in C_c^\infty(-1,1)\).
Thus one may take a fixed sufficiently small **nonzero** carrier
frequency and divide by its square. Time reversal or replacing
\(G(t,r,w)\) by \(-G(-t,r,w)\) inverts the sign of \(X\) and
replaces \(H(t,w)\) by \(H(-t,w)\) with the same limit.

Here are explicit modifications. On \(-\alpha\le w\le\alpha\) use
the signed allowed time \(s\in[-l_e,l_e]\). On the entire next
forbidden arc \([\alpha,2\pi-\alpha]\) use
\(\sigma\in[0,2b_e]\) from its left endpoint. Define
\[
     L_e=\frac{2l_e a(e)+2b_e b(e)}{\zeta-1},\qquad
     R_e=L_e+2l_e a(e).
\]
Prescribe \(q_e=L_e,R_e,\zeta L_e\) in order at the three successive
turns \(-\alpha,\alpha,2\pi-\alpha\). Interpolate on the two arcs by
\[
  \frac{L_e\sin(\omega(l_e-s))+R_e\sin(\omega(l_e+s))}
       {\sin(2\omega l_e)},\quad
  \frac{R_e\sinh(\omega(2b_e-\sigma))+\zeta L_e\sinh(\omega\sigma)}
       {\sinh(2\omega b_e)}.
\]
Multiply both expressions by the common factor
\[
   \frac{\sin(2\omega l_e)}{2\omega l_e}
   \frac{\sinh(2\omega b_e)}{2\omega b_e}
\]
and call the resulting entire function \(q_e\). Extend by the character.
This continuous function solves the same distributional equation.
At zero frequency its slopes in \(s,\sigma\) are \(a(e),b(e)\).
Denote its outward derivatives in forbidden travel distance at
\(-\alpha,\alpha\) by \(d_-(e),d_+(e)\), respectively. In particular
the first is \(-\zeta^{-1}\partial_\sigma q_e(2b_e)\) in the forbidden
chart, the second is \(\partial_\sigma q_e(0)\). Both are entire in
\(\omega\), even, and supported on a fixed compact energy interval.

Use \(Q,F\) above with
\[
              W(e)=\omega\sin(\omega l_e)\cos(\omega l_e)/l_e
\]
on that interval, extending by a smooth cutoff equal to one on a
neighborhood of the supports. Instead of (2) put, on the allowed arc
of energy \(E\),
\[
 U=F+\frac{\pi}{2l_E}
       \left[(d_-+d_+)\cos(\omega l_E)\cos(\omega s)
             +(d_--d_+)\sin(\omega l_E)\sin(\omega s)\right],
\]
evaluating \(d_\pm\) at \(E\) and extending the correction by the
character, or by zero for \(E\) outside the support. This homogeneous
correction has the required two odd parts. Indeed at either turn the
odd part of the forbidden numerator is
\(W(e)d_\pm(e)\sinh(\omega\sqrt{-y}D)/\omega\).
Thus the term needed on the allowed side is
\(\pi W(E)d_\pm(E)\sin(\omega\sqrt x D)/\omega\).
Substitute \(s=-l_E+\sqrt x D\) at the left turn or
\(s=l_E-\sqrt x D\) at the right to get exactly this odd part.
The same principal value calculation proves smoothness, and (3)
holds unchanged. The same exponential type estimates and time
localization apply, using conjugate pairs or real parts only after
building physical variations. Since \(W/\omega^2\to1\) on the
supports, the claimed limit follows.

For clarity in both constructions, the fixed-\(E\) verification of
(3) uses a local cutoff in \(e\) near \(E\), independent of \(w\)
on a sufficiently small neighborhood of the chosen point in the
open allowed set. The distributional equation is needed only in
the complementary part. In the growth estimates Cauchy bounds apply
to the entire square-root kernels in their squared arguments.
Smooth real energy densities need no complex continuation.
