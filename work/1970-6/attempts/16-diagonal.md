# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · A diagonal lower metric for the equal first modes

**Candidate estimate.** In the setting and measure convention of [16-symmetric.md](16-symmetric.md), put
\[
 E=-aK'(a),\qquad
 R^{-1}=\frac{a}{(1-a)E^2}
  +\max\left\{\frac{32}{25K^2},\,\frac2{K^2}-\frac{a}{2E^2}\right\},
 \qquad T=\frac{(K_0/K)^2}{2(1-a^2)},\qquad K_0=\pi/2 .
\]
Then every smooth spatial output, including arbitrary superpositions of angular modes, satisfies
\[
 \|\nabla h\|_2^2\ge \sum_n\int \left(R|h_n'|^2+n^2T|h_n|^2\right).
 \tag{1}
\]
Primes on the radial coefficients denote differentiation in \(K\). This estimate does not yet decide the sign of the index across all temporal frequencies.

## Geometry

On the first eighth of the positive cell, write \(P_*=(s,t)\), \(\cos s\cos t=a\), \(0\le t\le s\), \(U=(-\cos s\sin t,\sin s\cos t)\), \(W=|U|\), \(j=\sin s\sin t\), \(A=1-a^2\). Thus \(W^2+j^2=A\). Retain the notation
\[
 D=\frac{(\partial_a P_*)|_\tau\cdot U}{W^2},
 \qquad q=\tau-(Ka/E)D,\qquad \gamma=\frac{2aj}{W^2}
\]
from the tangential derivative calculation in [16-resolvent.md](16-resolvent.md), with \(\tau\) orbit time. In detail, \(\partial_aP_*|_\tau=\nabla a/W^2+D U\). Differentiating in time and using the variational equation gives
\[
 \dot D=\nabla a\cdot(\mathrm DU+(\mathrm DU)^t)U/W^4=4a j^2/W^4 .
\]
Here \(\mathrm DU\) denotes the spatial Jacobian. Consequently \(\dot q=1-(K/E)\gamma^2\). Also \(\dot j=\cos^2t-\cos^2s=W^2\sqrt{1-\gamma^2}\) by algebra. This proves that \(\gamma\) increases from zero to one. Hence \(q\) is concave. Its endpoints are zero, since \(\tau=0\) is on an axis perpendicular to \(U\), and the point at fixed angle \(\theta=\pi/4\) is on the diagonal perpendicular to \(U\), where \(\tau=K/2\). Indeed at fixed angle
\[
 (\partial_KP_*)|_\theta=-\frac aE\frac{\nabla a}{W^2}+\frac qK U .
\]

A useful strengthened tangential estimate is
\[
 0\le q\le \frac{j}{W\sqrt A}(1-\gamma^2/5).
 \tag{2}
\]
Since \(E=\int_0^{\pi/2}\cos^2 v\,(\cos^2v+a^2\sin^2v)^{-1/2}dv\), one has \(2E\le K\) by pairing \(v\) with \(\pi/2-v\). Differentiating the right side of (2) gives
\[
 \frac{\sqrt A}{W}\sqrt{1-\gamma^2}
 \left(1-\frac{\gamma^2}{5}(3+2j^2/A)\right)
 \ge(1-\gamma^2)^{3/2}\ge 1-2\gamma^2\ge\dot q .
\]
This proves (2) from the initial values.

## Frame bound

In physical Euclidean coordinates \(P=(x,y)=(s+t,s-t)\), a similarity of ratio \(\sqrt2\), the fixed-angle derivative has squared normal and tangential components \(2a^2/(E^2W^2)\) and \(2q^2 W^2/K^2\), respectively. The angular derivative is tangential with \(T|\partial_\theta P|^2=W^2/A\). The matrix
\[
 R\,\partial_KP\otimes\partial_KP+
 T\,\partial_\theta P\otimes\partial_\theta P
\]
is bounded above by the identity provided
\[
 \frac{2a^2}{E^2W^2}+\frac{2q^2W^2 A}{K^2 j^2}\le R^{-1},
\]
by Cauchy–Schwarz in the metric left after subtracting the angular term. It suffices to consider \(j>0\), by continuity. Write \(z=\gamma^2\). By (2) the second summand is at most \(2(1-z/5)^2/K^2\). For the first use
\[
 2a^2/W^2=(a^2+a\sqrt{a^2+Az})/A
 \le a/(1-a)-a(1-z)/2
\]
by the tangent line at \(z=1\). The resulting upper bound on the sum is convex in \(z\in[0,1]\), so the maximum of its two endpoint values suffices, precisely as in the definition of \(R\). By reflections and quarter turns the same assertion holds on all eighths with angle measured from the nearest axis, which differs only by sign and addition of a constant. Apply the frame bound to the physical gradient of \(h\), integrate, and use Parseval to prove (1).

## Excluding every positive angular order when \(\omega\ge 1\)

The following uses [a reproducible exact interval certificate](../experiments/16-diagonal.py). For the counter-rotating part see [19-negative.md](19-negative.md). Both apply (1) to the entire output at once, so coupling of different angular modes has already been accounted for.

Fix \(\omega\ge1\). For \(n>0\) put \(K_n=n K_0/\omega\). The multiplier subtracted from the Dirichlet form in equation (4) of [16-symmetric.md](16-symmetric.md) is \(K_n/(K_n-K)\), nonpositive when \(K>K_n\). It remains to show
\[
 \int_{K_0}^{K_n}m(K)\left(R|u'|^2+
 \left(n^2T-\frac{K_n}{K_n-K}\right)|u|^2\right)dK\ge0,
 \qquad u=h_n,\quad m=Ka/E,
\]
when \(K_n>K_0\), necessarily \(n\ge2\). The coefficient \(u\) vanishes at \(K_n\) by the resonance condition, and at the center by smoothness and \(n\ne0\).

Put \(B=(mR)'/m,\ r=K-K_0,\ \lambda=\alpha/r+c\). Use the positive function
\[
 w=(K_n-K)r^\alpha e^{cK}.
\]
On the open interval, direct differentiation gives
\[
 \frac{-(mRw')'}{mw}+n^2T-\frac{K_n}{K_n-K}
 =Q+\frac{G}{K_n-K},
\]
where
\[
 G=B+2R\lambda-K,\qquad
 Q=n^2T-1-R(\lambda^2-\alpha/r^2)-B\lambda.
\]
Thus it suffices to prove \(G\ge0\) and \(Q(nK_0-K)+G\ge0\) for \(K_0<K<nK_0\), using \(K_n\le nK_0\). For \(n\ge9\) we prove \(G\ge0,\ Q\ge0\) everywhere with the same choice for every such \(n\). The radial form then dominates \(\int mRw^2 |(u/w)'|^2\) by integration by parts. The boundary term \(mR(w'/w)|u|^2\) tends to zero at both ends, since \(R=O(r)\) at the center and \(u\) vanishes to at least first order at the regular resonant circle. The maximum defining \(1/R\) is continuous and locally Lipschitz, so its almost-everywhere derivative suffices, without any interface term.

Here are the parameters, in thousandths.

| \(n\) | \(1000\alpha\) | \(1000c\) |
|---:|---:|---:|
| 2 | 875 | −135 |
| 3 | 1050 | 80 |
| 4 | 900 | 230 |
| 5 | 700 | 340 |
| 6 | 800 | 375 |
| 7 | 700 | 400 |
| 8 | 600 | 440 |
| \(\ge9\) | 600 | 500 |

### Verification away from the separatrix

Run **python3 work/1970-6/experiments/16-diagonal.py** from the repository root. This uses integer interval arithmetic with endpoints in units of \(10^{-36}\), rounding all products, reciprocals and square roots outwards. The bounds on \(\pi\) can also be obtained from \(16\arctan(1/5)-4\arctan(1/239)\) by the alternating series through degree 55 with the next term as error. Starting with 22 dyadic intervals covering \(2^{-22}\le a\le1\), bisect until all required inequalities hold on the whole interval. Failure at depth 28 raises an error. The run passed in 356 terminal intervals.

For each endpoint, the period identity \(K=K_0/\operatorname{AGM}(1,a)\) follows from the change of variables in [20-island.md](20-island.md). For arithmetic and geometric iterates \(x\ge y\), their elasticities \(p=ax'/x,\ q=ay'/y\) start at \(0,1\) and update by
\[
 p_{\rm next}=(xp+yq)/(x+y),\qquad q_{\rm next}=(p+q)/2 .
\]
Thus \(p\le q\), and all subsequent elasticities stay between the current two. The limiting logarithmic derivative of the mean lies between them as well, by integrating the derivative bounds in a neighborhood and passing to the limit before taking a difference quotient. It equals \(E/K\). The code takes ten iterations and encloses \(K\) by \(K_0/[y,x]\), and \(E\) by \(K[p,q]\). Along each interval both quantities decrease as \(a\) increases, by their defining integrals. The same holds for \(U=(K-K_0)/(1-a)\) since it averages the decreasing function \(E(a)/a\) over \([a,1]\). At \(1\) its limit is \(K_0/2\).

For differentiation one has
\[
 j_0=dE/da=\frac{a(2E-K)}{1-a^2},\qquad -1\le j_0\le0 .
\]
For example \(F=\int_0^{\pi/2}\sqrt{\cos^2v+a^2\sin^2v}\,dv
=a^2 K+(1-a^2)E\) has derivative \(a(K-E)\), which gives the formula. For the absolute bound, the derivative integral after \(t=\tan v\) is bounded by \(a\int_0^\infty (1+a^2t^2)^{-3/2}dt=1\), dropping a factor \(t^2/(1+t^2)^{3/2}\). Use this bound on intervals meeting \(a=1\).

The code uses \(e=1-a,\ P=e/R,\ l=e\lambda=\alpha/U+ce\). Avoiding division by \(e\), it computes
\[
 B=\frac{-a'+e(m'/m)-eP'/P}{P},\qquad
 eQ=n^2 eT-e-\frac{l^2-\alpha/U^2}{P}-Bl,\qquad
 G=B+2l/P-K ,
\]
where the primes now denote \(K\)-derivatives,
\(a'=-a/E,\ E'=j_0 a',\ m'/m=1/K-1/E+a j_0/E^2\).
For the maximum in \(P\) both branches are checked unless one is strictly below the other throughout the box. For \(2\le n\le8\) the two tested expressions are \(G\) and \((eQ)(nK_0-K)+eG\). For the last row they are \(G\) and \(eQ\) at \(n=9\), sufficient by monotonicity in \(n^2\).

### Tail

For \(a\le2^{-22}\) the period satisfies \(K\ge15\), by the endpoint check. Here \(a\le e^{2-K}\) from \(K\le K_0+\log(1/a)\), so \(a K^3\le1/100\), since \(15^3e^{-13}<1/100\). Also \(1-a\le E\le1\) by the derivative bound and the limit \(E(0)=1\). The second branch of the maximum applies and
\[
 R^{-1}=2(1+d)/K^2,\qquad d=\frac{K^2 a(1+a)}{4E^2(1-a)}\le1/(100K).
\]
The logarithmic derivative
\(d'/d=2/K-1/E+a'/(1+a)+a'/(1-a)-2E'/E\)
lies between \(-2\) and zero, since \(0\le E'\le a/E\).
Consequently
\[
 -1+2.9/K\le B/R=m'/m+2/K-d'/(1+d)\le-1+3.1/K .
\]
Only the last row is needed. With \(1/2\le\lambda\le0.55\),
\[
 G/R\ge 2.9/K-2.01/K>0,\qquad
 Q/R\ge-2.01/K^2-0.55^2+(1-3.1/K)/2>0 .
\]
This finishes the positive-order estimate.

**Verification status.** Hand derivation plus the integer interval run above, awaiting independent review. Exploratory numerical radial minimization informed the parameters, but only the explicit inequality and the outward-rounded certificate are required. The remaining sign problem for \(0<\omega<1\) is not settled by this argument.

## Addendum for \(\omega\ge19/20\)

We extend the positive-order certificate for \(n\ge2\) to \(K_n\le20nK_0/19\), replacing \(nK_0\) in the two comparisons with \(20nK_0/19\). The extended table in the same script has rows
\[
 (n,1000\alpha,1000c)=(2,890,-135),(3,950,110),(4,830,250),
 (5,690,340),(6,830,355),(7,970,365),(8,1150,370),(9,600,500),
\]
with the last row used for all \(n\ge9\). This passes on 667 intervals, using the very same tail since \(160K_0/19<15\). Negative orders use reviewer 19's refinements. The only positive order needing separate treatment is \(n=1\) when \(19/20\le\omega<1\). Here is a way to treat it together with all the orders that couple to it.

The angular metric in each cell is periodic under a quarter turn, so separate the class \(n\equiv1\bmod4\). All other classes use the full radial estimates independently. On this class split the radial interval at \(K_1=K_0/\omega\). The exterior \(K\ge K_1\) has nonpositive subtracted potential for order 1. For \(n\le-3\), use the zero-flux exterior estimate of reviewer 19. For \(n=5,9,\ldots\) use the extended supersolutions on \([K_1,K_n]\). The only new cost is the lower endpoint term, bounded above in magnitude of the adverse part by
\[
 m(K_1)R(K_1)\lambda(K_1)|u_n(K_1)|^2 .
\]
Write \(I\) for action, enclosed area divided by \(2\pi\), and \(g=\Omega\), so \(da/dI=-g/2,\ dI/dK=2m/K_0\). Hereafter all radial energies are measured in \(dI\) units, multiplying the preceding cost by \(2/K_0\).

On \(K\le K_1\), \(a\ge.9\) by \(g\le(1+a)/2\), \(I\le 2(1-a)/g\le.211\) and \(E\le K/2\le.827\). Since \(K-K_0\ge E(1-a)\) and \(R\le(1-a)E^2/a\), at the endpoint
\[
 R\lambda\le (E\alpha+(1-a)E^2 c)/a\le .67
\]
for the rows \(5\) and \(9\), by the indicated parameter bounds. Also \(2m/K_0\le 2(20/19)/(\pi/4)<2.69\). Thus the exterior cost in action units is below \(.42 n|u_n(K_1)|^2\) for all these positive orders.

### Uniform control of the coupling in the inner disk

Use \(G\) for the metric on coordinate gradients \((I,\theta)\) as in [20-coupling.md](20-coupling.md), \(\mathcal A=\overline{G_{11}}=J/g,\ J=\int_0^I2a(s)\,ds\), with bar for the angular average. Thus \(1.8I\le J\le2I,\ \mathcal A\le2.106I\). Put \(\mathcal D=\operatorname{diag}(\mathcal A,1/\mathcal A)\). The determinant is one and the angular mean of \(G_{12}\) vanishes by reflection. Write
\[
 \mathcal D^{-1/2}G\mathcal D^{-1/2}-1=
 \begin{pmatrix}\eta&b\\ b&-\eta\end{pmatrix}
 +\operatorname{diag}\left(0,\frac{\eta^2+b^2}{1+\eta}\right)
 =M .
\]
Since \(G_{11}=2W^2/g^2\), the oscillation of \(\eta\) is at most \((1-a)/(2a)\le .278 I\). Hence \(|\eta|\le.278I\) and \(\overline{\eta^2}\le(.139 I)^2\) by the elementary variance bound for an interval.

For the mixed coefficient \(b=-P_I\cdot P_\theta\), the tangential formula above gives
\[
 |b|=\frac{E}{a K} W^2 q.
\]
On the first eighth \((\arcsin\gamma)^{\cdot}=2a(1+2j^2/W^2)\ge2a\), by differentiating \(\gamma\), with the dot denoting physical orbit time. Thus \(\gamma\ge\sin(2a\tau)\), and \(\dot q\le\cos(4a\tau)\). Since \(q(0)=0\),
\[
 |b|\le\frac{1-a^2}{8a^3}\sin(4a\tau)\le .172 I\sin(4a\tau).
\]
The sine-square average over \([0,K/2]\) is at most \(1/(2a)\), since \(2aK\le\pi\) and \(2aK\ge a\pi\). This proves \(\overline{b^2}\le(.172 I)^2/1.8\). All eighths give identical square bounds.

Consequently \(1+M\ge .93\) in matrix order, since \(\sqrt{\eta^2+b^2}\le.328 I\). Also \(\|M\|\le1.075\sqrt{\eta^2+b^2}\) by \(I\le.211\), so \(\overline{\|M\|^2}<.042 I^2\). Set
\[
 D_n=\mathcal A |(u_n)_I|^2+n^2|u_n|^2/\mathcal A .
\]
The angular mean metric dominates \(\mathcal D\). Separate order 1 and use Cauchy–Schwarz for its mixed term with the other orders. In the normalized coordinates the order-one derivative vector has constant squared magnitude \(D_1\), and only \(M\) contributes off diagonal. Thus
\[
 \overline{|\nabla h|^2}\ge
 D_1+.93\sum_{n\ne1}D_n-
 2\sqrt{.042 I^2 D_1\sum_{n\ne1}D_n}
 \ge (1-.1 I^2)D_1+\tfrac12\sum_{n\ne1}D_n .
\]
All sums here are within the chosen residue class.

For order one use \(p=1-.1 I^2\) in the weighted comparison of [20-coupling.md](20-coupling.md). With derivatives now in \(I\), the needed margin is
\[
 p S_1-p'(\mathcal A g'+g-\omega)-g\ge0,\qquad
 S_1=-(\mathcal A g')'-2g'.
\]
In fact \(S_1\ge g+Jg/(32a^{3/2})\ge g+.053 I\) by the concavity estimate there, and \(|g'|=g^2 E/(2aK)\le.278\). Hence the margin is at least
\[
 .053 I-.1 I^2(1+.053 I)-.2 I(2.106 I)(.278)>0
\]
for \(0<I\le.211\). The radial boundary terms vanish at the center and at \(K_1\) as in that comparison.

For every other order in the class, \(.08n^2/\mathcal A>5/4\) covers the potential pointwise, since \(|n|\ge3\) and positive \(n\) are at least five. The remaining \(.42D_n\) integrates to at least \(.42|n|\,|u_n(K_1)|^2\) by the arithmetic-geometric mean inequality and \(u_n(0)=0\) in action coordinates. This pays all exterior endpoint costs. The proof only needs the zero-flux counter-rotating comparison on the exterior and the full counter-rotating comparison for the other residue classes.

**Addendum status.** Candidate proof for the indicated range, conditional on the separate counter-rotating refinements. The positive-order certificate and the inner-disk reasoning require fresh review. The issue for the remaining frequencies below \(19/20\) persists.
