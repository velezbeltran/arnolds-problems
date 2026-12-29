# [1970-6](../../../catalog/1970/1970-6.json) · A common bound beyond the last radial panel

29 December 2026. **Candidate estimate for the equal triangular triple.** In the convention of [20-signed](20-signed.md), take \(0\le\phi\le.56714\), \(l=\cos\phi,\ d=\sqrt3/2,\ E=H\). On each polygon \(H+l\) has fixed sign \(\sigma\). Put
\[
 x=|H+l|,\quad X=\log(4l^3/x),\quad
 P=2\pi/\Omega,\quad \mu=x/\Omega .
\]
Let \(Z\) denote physical position and \(\theta\) the \(2\pi\)-periodic uniform time angle with origin at a reflection section as in that note. With \(X\ge9\), I obtain
\[
 .98\le XP'/P\le1.02,\qquad |Z_X|\le1.45/X .                   \tag{1}
\]
Primes mean \(X\)-derivatives. Thus with any \(a\ge9\), any \(\omega>0\), and harmonics \(f_n(X)\) of an \(H^1\) output with zero traces at regular resonances \(n\Omega=\omega\), on **each** end separately we have
\[
 \int_a^\infty\!\mu\sum_n\frac{n\Omega}{n\Omega-\omega}|f_n|^2\,dX
 \le .76\int_a^\infty\!\mu\langle|\nabla f|^2\rangle\,dX
       + .1332\,a^2\mu(a)\sum_n|f_n(a)|^2 .                        \tag{2}
\]
Brackets denote angular mean. This includes all positive parts of the subtracted potential, so no cancellation of opposite sides of a pole is required. If desired, omit from the trace charge all orders with nonpositive potential throughout the end. The remaining issue for a full comparison by angular projection is control of the terminal cost together with the regular interior. This is not a proof of global positivity at a nonzero phase.

## Period

In the logarithmic expansion of [20-band](20-band.md) after (6), put \(u=\sigma e^{-X}\), \(r=4l^2u\), \(z=-27u/(1-r)^3\). Its form, writing \(m=6\) on the hexagon and 3 on either triangle, is
\[
          \frac{dlP}m=\frac1{1-r}\sum_{j\ge0} b_j z^j
              [X+3\log(1-r)-d_j].
\]
Here \(b_0=1,\ 0<b_j\le2/9\) for \(j>0\), \(d_0=0,\ 0\le d_j\le4\). The leading logarithm and constant are fixed for all the phases under consideration by the same argument, or directly by the edge chart below. The dimensionless time \(dl\) times the half-edge time there starts at a midpoint and ends at \(b\sim\sqrt{x/l}\) with value
\(\log(2l/b)+o(1)=X/2+o(1)\).
In fact the relative speed change on the outer portion \(b\ge.30\) is \(O(x)\) and on the inner portion \(O(x/b)\) with critical density \(O(1/b)\). This also proves the stated normalization without assuming an error estimate for a vanishingly small turn.

Now \(|r|<.000494,\ |z|<.00335,\ |z'/z|\le1.002\). Geometric summation gives \(|dlP/m-X|<.014,\ |dlP'/m-1|<.016\). For detail, for the numerator \(N\), use
\[
 |N-X|\le .00149+\tfrac29(X+.002)\frac{|z|}{1-|z|},\quad
 |N'-1|\le .00149+\tfrac29\left[
 1.002\frac{|z|}{1-|z|}+1.002(X+.002)\frac{|z|}{(1-|z|)^2}\right].
\]
The products with \(X\) are maximal at \(X=9\) using the decreasing exponential majorants for \(|z|,|r|\). This proves the first part of (1).

## Positions along an edge

Set \(\alpha_j=u_j+\phi\), so \(\sum \alpha_j=2\phi\bmod 2\pi\), and \(x=4|\prod\cos(\alpha_j/2)|\). We can reverse all phases locally, replacing \(\phi\) by \(-\phi\) and the physical gradients by their negatives. Thus either type of edge has the same description with \(-.57\le\phi\le.57\) and \(\sigma=\pm1\) unchanged. After permuting indices take
\[
      \alpha_1=\pi-\sigma c,\quad
      \alpha_2=-\pi+b,\quad \alpha_3=2\phi+\sigma c-b .
\]
Here \(b,c>0\), and we go from the midpoint \(\alpha_2=\alpha_3\) to the switch \(b=c\), where the description changes to that of the next edge. At the switch the two distances of the neighboring phases from their graph values coincide. On a triangle the first angle is represented by \(-\pi+c\), so the adjacent distances at the switch are from the same endpoint. On the hexagon they are from opposite endpoints. More explicitly, the midpoint-to-switch pieces are parametrized by
\[
 \begin{split}
 x=S(c,b)&=4\sin(c/2)\sin(b/2)\cos(\phi+(\sigma c-b)/2),\\
 S_c&=2\sin(b/2)\cos(\phi+\sigma c-b/2),\\
 B&=\pi/2+\phi,\quad b_*=c(b_*),\quad b_0=B+\sigma c(b_0)/2,\quad b_*\le b\le b_0 .
 \end{split}
\]
The unused angle \(\alpha_3\) stays in the open lift interval \((-\pi,\pi)\) throughout. The chart starts at a reflection section and ends on the neighboring chart by exchanging the first two angles on a triangle or exchanging and negating all three on the hexagon. Reflection in the midpoint and cyclic permutation therefore cover all the orbits. Here we use that the regular level in each polygon is a single oval, as in [18-hex-period](18-hex-period.md).

We detail the bounds for this parametrization. Since \(x<.000494\), the switch equation \(S(b,b)=x\) has a unique small root with \(\sqrt{x}\le b_*<.027\) by direct differentiation and \(l>.841\). For \(b\in[b_*,B+.003]\) there is a unique corresponding \(0<c\le .027,\ c\le b\). Indeed \(S_c>0\) on the indicated rectangle in \(c,b\), and
\[
 w(b)=S_c(0,b)=\cos(B-b)+\sin\phi.
\]
On \(b\le .30\) one has \(w\ge.74 b,\ .72 b\le S_c\le 1.04w,\ |\tan(\phi+\sigma c-b/2)|<.94\). These follow from the angle bound \(.747\) and \(2\sin(b/2)/b>.996\). For \(b\ge.027\) through .30, \(S(.027,b)>.000494\); below .027 use monotonicity of \(S(b,b)\). For \(b\ge.30\) use \(w\ge .22\) by the value at .30 and monotonicity up to \(B\), and \(S(.003,b)>.000494\). Thus here \(c<.003,\ .98w\le S_c\le1.04w,\ |\tan(\phi+\sigma c-b/2)|<2.1\), using \(|\phi-b/2|<1.08\). We always have \(|S_b|\le c\). The midpoint exists and is unique as \(|c_b|\le c/S_c\) in the outer range, and at it \(S_c>.45\). Implicit differentiation gives \(|b_0'|\le1.2x\).

Along the edge \(|\dot b|=d S_c\) by the physical area Jacobian. Measure elapsed positive time from its reflection section,
\[
 t=\int_b^{b_0}\frac{dv}{d S_c(c(v),v)},\qquad
 t_0=\int_b^B\frac{dv}{d w(v)}
     =\frac1{dl}\log\frac{\sin(B-b/2)}{\sin(b/2)} .
\]
Every reflection section has constant angle. Indeed transpositions reverse orientation and cyclic rotations shift by a third of the period. The two fixed points of one transposition differ by half a period. Hence at fixed angle on this edge \(t/P\) stays constant. At fixed \(b\), \(|\partial_X c|=x/S_c\) and the position change has norm \(x/(d S_c)\), by the two phase gradients. Since the flow speed is at most \(S_c+c\), this proves
\[
 |Z_X|\le\frac{x}{d S_c}+(S_c+c)
               \left(\frac{1.02 t}{X}+|(\partial_X t)_b|\right).
\]
The bounds on \(S_c/w\) above also give \(S_c\ge .97w\) on the inner part by the cosine ratio. Consequently
\[
 \begin{split}
 t&\le1.04 |t_0|+.004,\\
 |(\partial_X t)_b|&\le\frac{x}{d}
 \left(2.7+\frac{1.85}{b}\mathbf1_{b<.30}+
       \frac{2.3(B+.003-b_+)}{w(b_+)^2}\right),\quad b_+=\max(b,.30).
 \end{split}
\]
In the last term the bound uses \(w(v)\ge.999 w(b_+)\) up to \(B+.003\) for \(v\ge b_+\). In differentiating, \(d\) times the absolute integrand derivative is \(x|\tan(\phi+\sigma c-v/2)|/S_c^2\). The endpoint term uses the value of \(S_c\) at \(b_0\).

Here are the final sizes. If \(b\ge.30\), use
\[
 w|t_0|=\frac{l\,u}{d(\cosh u-\sin\phi)}
     \le\frac1d\sqrt{\frac{1+\sin\phi}{2}}<1.015,\qquad u=dl|t_0|,
\]
by \(\cosh u\ge1+u^2/2\). Also \(S_c+c\le1.06w\), \(w<1.54\), \(Xx<9\cdot.000494\). The three terms in the bound for \(X|Z_X|\) then cost at most
\[
 .025,\qquad 1.02\cdot1.06(1.04\cdot1.015+.004\cdot1.54),\qquad
 \frac{9\cdot .000494}{d}\,1.06
       (2.7\cdot1.54+2.3\cdot1.85/.22)
\]
respectively, totaling less than 1.45.

For \(b\le.30\) we have \(|t_0|\le\log(2.01/b)/.728\), \(S_c\le b\) and \(c\le\min(b,x/(.72 b))\). Thus \(S_c+c\le M b\) with \(M=2.03,1.80,1.10\) on the successive intervals ending at \(r=.03,.10,.30\). Use \(b\ge\sqrt x\) for the first term, and \(b\log(2.01/b)\) increasing, to bound the sum by
\[
 \frac{9\sqrt{.000494}}{.72d}
 +1.02 M r (1.04\log(2.01/r)/.728+.004)
 +\frac{9\cdot.000494}d M(91r+1.85)<1.45
\]
in all three cases. This concludes (1).

## Scalar comparison

Since \(\mu'/\mu=-1+P'/P\), the coefficient \(K=.36 X^2\) satisfies
\[
      -1+2.98/X\le(\log(\mu K))'\le -1+3.02/X .
\]
For order \(n>0\) with pole \(b=P^{-1}(2\pi n/\omega)>a\), compare on \([a,b)\) to \(v=e^{.37X}(1-e^{.26(X-b)})\). With \(y=b-X\) the ground-state coefficient is
\[
 -\frac{(\mu K v')'}{\mu v}
 \ge .36 X^2\left[
 .37(.63-3.02/X)+\frac{.26}{e^{.26y}-1}\frac{2.98}{X}\right]
 \ge 1+\frac{1.04 X}y.
\]
For the second inequality apply \(1/(e^t-1)\ge1/t-1/2\) at \(t>0\); the resulting constant part is increasing from a value above 1 at \(X=9\). The potential is at most
\[
 \frac{P(b)}{P(b)-P(X)}=1+\frac{P(X)}{P(b)-P(X)}
 \le1+\frac{1.04X}{y}
\]
by the more precise period bounds above. Integration of the completed square with coefficient \(v'/v\) thus charges at the left endpoint only \(.37\mu K |f_n|^2\), since \(v'/v\le .37\) there. At \(b\) the boundary term vanishes by the zero trace and Cauchy on the shrinking final interval. Past the pole the potential is nonpositive. For \(n<0\) compare on the whole half-line to \(v=e^{.37X}\) and drop the nonnegative right boundary term at any finite right endpoint; the first term in the bracket alone controls 1. The zero order has no potential. Sum over harmonics and use
\[
    \int \mu K\langle|f_X|^2\rangle\,dX
       \le .36(1.45)^2\int\mu\langle|\nabla f|^2\rangle\,dX
\]
by (1) and the chain rule on regular annuli. This proves (2) by monotone convergence on the positive parts.

For use with a shifted field \(U\), the right side of (2) is at most
\[
 \int_a^\infty\mu\langle|\nabla f+U|^2+(19/6)|U|^2\rangle\,dX
        + .1332\,a^2\mu(a)\sum_n |f_n(a)|^2
\]
by Young's inequality. Here \(19/6=.76/.24\). The local calculation is independent of the divergence or regularity of \(U\) beyond square integrability.
