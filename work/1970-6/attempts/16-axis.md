# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · Equal first modes for temporal frequencies at least 37/50

**Candidate result.** For \(H=\cos x+\cos y\) on the square torus and \(L=\{H,\cdot\}\), let \(f\) be any smooth complex spatial stream and \(h=(i\omega+L)f\). If \(|\omega|\ge37/50\) then
\(\|\nabla h\|_2^2-\operatorname{Re}\langle h,Lf\rangle\ge0\).
This is the temporal form of [Le Brigant–Preston, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6). Use the angular expansion and measure of [16-symmetric.md](16-symmetric.md). By conjugation take \(\omega>0\). The proof builds on [16-diagonal.md](16-diagonal.md), [20-island.md](20-island.md), and the counter-rotating inequalities of [19-negative.md](19-negative.md). It does not settle the remaining band below \(37/50\), away from the small-frequency estimate. No claim about actual conjugacy in this symmetric case is made.

## Sharp diagonal frame inequality

Use \(a=|H|/2,\ K=K(a),\ K_0=\pi/2,\ E=-aK'(a),\ g=K_0/K\), and
\[
 R^{-1}=\frac{2a^2}{(1-a^2)E^2}+\frac2{K^2},\qquad
 T=\frac{g^2}{2(1-a^2)},\qquad m=Ka/E .
\]
Then (1) of [16-diagonal.md](16-diagonal.md) holds with these new coefficients. This choice is sharp with this \(T\) in the pointwise frame argument, since the bound below is attained in the limit along the axis. It dominates the earlier radial coefficient since \(a/(1-a)-a/2\ge 2a^2/(1-a^2)\).

Retain \(j,W,A,\gamma,q\) of that note, on an eighth of one orbit. Write
\[
 k=K/E,\qquad M=(1-a)/(2a),\qquad c=\sqrt{1+M},\qquad \delta=k/(2c).
\]
Then \(1/c\le\delta\le1\). Indeed \(k\ge2\) as before. For the other bound set \(b=E/K,\ b_0=1/(2c)\). In derivatives with respect to \(a\),
\[
 b'=F(b):=\frac{a(2b-1)}{1-a^2}+\frac{b^2}a,\qquad
 2(1+a)(F(b_0)-b_0')=1-c+\frac{c-1}{2c(c+1)}\le0.
\]
Since \(F\) increases for positive arguments, wherever \(b<b_0\) the difference is decreasing, which would contradict their common limit at \(a=1\).

Put \(\xi=j/W,\ X=\xi^2/M\) and \(Y=\gamma^2=X(1+MX)/(1+M)\), so \(0\le X\le1\). We claim
\[
 q\le \frac{\xi}{\sqrt A}\sqrt{1-\delta^2 X}.
 \tag{1}
\]
Both sides start at zero, \(\dot q=1-kY\), and \(\dot\xi=\sqrt A\sqrt{1+\xi^2}\sqrt{1-Y}\) in physical time. Hence it suffices, at \(X<1\), to check
\[
 \sqrt{1+MX}\sqrt{1-Y}\,\Phi(\delta^2 X)
 +\frac{2\delta X(1+MX)}c-1\ge0,\qquad
 \Phi(z)=\frac{1-2z}{\sqrt{1-z}}.
\]
This is concave in \(\delta\), since \(\Phi(z)=2\sqrt{1-z}-(1-z)^{-1/2}\) is concave and decreasing. At \(\delta=1/c\) it reduces to
\(\sqrt{1+MX}\,\Phi(Z)\ge\Phi(Y)\) with \(Z=X/c^2,\ Y=(1+MX)Z\). For \(Z\le1/2\) use monotonicity. For \(Z>1/2\) use \(2Y-1\ge(1+MX)(2Z-1)\). At \(\delta=1\) put \(P=\sqrt{1+MX},\ Q=\sqrt{P^2+M}\). The desired inequality becomes
\((1-2X)PQ+2XP^2-c\ge0\).
For \(X>0\), using \((PQ)^2-c^2=MX(Q^2+1)\) and \(Q-P=M/(Q+P)\), this is equivalent to
\[
 (Q^2+1)(Q/P+1)-2PQ-2\sqrt{1+Q^2-P^2}\ge0.
\]
At fixed \(Q\) the left side decreases for \(1\le P\le Q\), by differentiation, and is zero at \(P=Q\). This proves (1).

The frame condition in the earlier note now follows since
\[
 \frac{2a^2}{E^2 W^2}+\frac{2q^2W^2 A}{K^2j^2}
 \le\frac{2a^2(1+\xi^2)}{A E^2}+\frac2{K^2}(1-\delta^2X)
 = R^{-1}.
\]

## Positive orders other than one

For \(\omega\ge1\) use the earlier proof. Hereafter \(37/50\le\omega<1\), so \(nK_0\le K_n=nK_0/\omega\le 50nK_0/37\) for \(n>0\). For \(n\ge2\) use the same radial comparison but replace the logarithmic derivative \(\lambda\) in
\(w=(K_n-K)\exp(\int^K\lambda)\). Write
\[
 B=(mR)'/m,\quad G=B+2R\lambda-K,\quad
 Q=n^2T-1-R(\lambda^2+\lambda')-B\lambda .
\]
All primes in this paragraph denote \(K\)-derivatives. We require \(Q(K_n-K)+G\ge0\) when \(K<K_n\). The following choices give that inequality.

* For \(n=2,3,4\) put \(b=50nK_0/37,\ x=2(K-K_0)/(b-K_0)-1,\ \lambda=F(x)/(K-K_0)\). Take \(10000F(x)=d_0+d_1 x+d_2(2x^2-1)\) with rows \((8235,1341,1482),(13852,5535,2226),(17806,12563,2112)\) in that order. Check \(G>0\) and \(Q(b-K)+G>0\) on \(K_0<K<b\).
* For \(n=5,6\), set \(\lambda=d\,\min(1,\max(0,(100K-213)/67))\), with \(d=.455,.480\) respectively. Check \(Q(b-K)+G>0\) up to \(b\), and \(Q(nK_0-K)+G>0\) up to \(nK_0\), followed by \(G>0\) from \(nK_0\) to \(b\). These are the two endpoints of the affine inequality in \(K_n\).
* For \(n\ge7\), take the same ramp with \(d=.5\). At \(n=7\) check \(Q>0\) everywhere, \(Q(7K_0-K)+G>0\) up to \(7K_0\) and \(G>0\) thereafter. The conclusion for all larger \(n\) follows by monotonicity.

The [integer interval calculation](../experiments/16-axis.py) below checks these claims. At the center \(R w'/w\) is bounded and at the resonance the trace is zero, so the radial comparison has no endpoint loss. The ramp for orders \(n\ge5\) has a further property. When restricted to \(K\ge K_1\), the lower endpoint term is nonnegative since \(\lambda(K_1)=0\) by \(K_1\le50K_0/37<2.13\). This permits using a different metric estimate for certain orders inside that disk. Negative orders have full radial comparisons from reviewer 19, including zero lower endpoint cost on \(K\ge K_1\) for \(n\le-3\).

## Projection onto the first positive order

Use the interior \(K<K_1\) and only orders congruent to 1 modulo 4, a separate class by the quarter-turn symmetry. For all other classes apply the preceding full radial comparisons. Within this class the exterior estimates just proved cover all terms except the first order, whose subtracted potential is nonpositive on the exterior.

Let \(I\) be action, \(da/dI=-g/2\). Now primes denote action derivatives except for subscripts explicitly denoting other derivatives. Use the angular gradient metric \(\mathcal G\) in \((I,\theta)\), and
\[
 \mathcal A=\overline{\mathcal G_{11}}=J/g,\quad
 J=\int_0^I 2a(v)\,dv=4(1-a^2)E/K_0,\quad
 C=\overline{\mathcal G_{22}},\quad
 \mathcal D=\operatorname{diag}(\mathcal A,1/\mathcal A).
\]
Here and below a bar over a metric entry means angular average. The flux formula is proved in [20-island.md](20-island.md), and the last expression for \(J\) follows from \(d((1-a^2)E)/da=-aK\).

Write \(h=u_1 e^{-i\theta}+h_\perp\), with all orders of \(h_\perp\) at most \(-3\) or at least \(5\). Their subtracted potential is at most \(d\overline{|\partial_\theta h_\perp|^2}\), where \(d=.09\). Indeed \(1/[3(3+.74)]<d\) for negative orders and \(1/(5\cdot4)<d\) for the others since \(g>\omega\). Also \(a>.518\), because the second arithmetic iterate for \(g=\operatorname{AGM}(1,a)\) at \(a=.518\) is less than \(.74\). Thus
\[
 |\partial_\theta P|^2\le 2(1-a^2)/g^2<2.674
\]
in physical coordinates, so these other potential terms cost at most \(.241\) of their own full gradient energy.

For the cross term, normalize the coordinate gradient vectors by \(\mathcal D^{1/2}\). The resulting metric \(Z=\mathcal D^{-1/2}\mathcal G\mathcal D^{-1/2}\) has determinant one, and \(\overline Z=\operatorname{diag}(1,\mathcal A C)\) by reflection. Since
\[
 (Z-1)Z^{-1}(Z-1)=Z+Z^{-1}-2=(\operatorname{tr}Z-2)\mathbf 1 ,
\]
its average is \((\mathcal A C-1)\mathbf 1\). The normalized derivative vector of the first order is a fixed vector times \(e^{-i\theta}\). By angular orthogonality the cross term only sees \(Z-1\), and Cauchy–Schwarz in \(Z\) bounds its magnitude by
\[
 2\sqrt{(\mathcal A C-1)
       (\mathcal A|u_1'|^2+|u_1|^2/\mathcal A)\,\overline{|\nabla h_\perp|^2}} .
\]
This identity was also suggested independently by reviewer 19. Completing the square, the angularly averaged Dirichlet energy after payment of all the higher potentials is at least
\[
 p(\mathcal A|u_1'|^2+|u_1|^2/\mathcal A),\qquad
 p=1-.54\,z^2,\qquad z=(1-a)/(1+a),
\]
provided \(\mathcal A C-1\le.401 z^2\), since \(.401/.759<.54\).

### Size of the averaged metric defect

Use the Fourier formula in [20-schur.md](20-schur.md), from [DLMF 22.11.2](https://dlmf.nist.gov/22.11#E2). With nome \(q\), \(\ell_j=2q^{j/2}/(1+q^j),\ d_j=(1-q^j)/(1+q^j)\), the second coordinate on the centered positive cell is \(t=2\sum_{j>0\ {\rm odd}}\ell_j\sin(j\theta)/j\) and the first is its shift by \(\pi/2\). The physical map \(P\) has unit absolute Jacobian in action and angle. Consequently
\[
 \mathcal A C=
 \frac{(\sum\ell_j^2)(\sum \ell_j^2 d_j^2)}
 {(\sum \sin(j\pi/2)\ell_j^2 d_j)^2}.
\]
Indeed \(\mathcal A,C\) are the averaged squared lengths of \(P_\theta,P_I\), respectively, and the denominator comes from the square of their averaged determinant. In these products the common factor from \((\log q)'\) cancels by \(d\ell_j/d\log q=j\ell_j d_j/2\). The convergent series may be differentiated on every compact interior interval. The other cell is isometric with reversed time.

At \(\theta=0\), \(\sqrt{1-a^2}/g=2\sum\ell_j\ge4\sqrt q\) using only \(j=1,3\). By the second geometric iterate \(g^2\ge(1+a)\sqrt a/2\). Hence \(q\le z/(4\sqrt{1-z^2})<.084\) since \(z<.318\). Put \(v=\sum_{j\ge3,\ {\rm odd}}\ell_j^2/\ell_1^2\le q^2(1+q)/(1-q)\). Then
\[
 \mathcal A C-1\le \frac{(1+v)(d_1^2+v)}{(d_1-v)^2}-1
 =\frac{v(1+d_1)^2}{(d_1-v)^2}\le .401 z^2.
\]
For the last step use \(v/z^2\le1.084/[16(1-.318^2)(1-.084)]\) and \((1+d_1)/(d_1-v)=2/[1-q-(1+q)v]\).

### Radial payment for order one

As in [20-coupling.md](20-coupling.md), use \(w=(g-\omega)\exp(\int^I 1/\mathcal A)\). It suffices that
\[
 pS_1-p'(\mathcal A g'+g-\omega)-g\ge0,\qquad
 S_1=-(\mathcal A g')'-2g'\ge g+Jg/(32a^{3/2}).
\]
The strengthened lower bound follows from \(g_{aa}\le-1/(8a^{3/2})\). Indeed in \(g(a)=\operatorname{AGM}((1+a)/2,\sqrt a)\) the outer mean is jointly concave, and its derivative in the second argument is at least \(1/2\) by homogeneity and concavity as in [20-island.md](20-island.md). Since \(p'\le0\), discard \(-p'(g-\omega)\). Divide the remaining lower bound by \(g(1-a)\), writing \(j=J/(1-a)\). What we need is
\[
 \frac{pj}{32 a^{3/2}}-\frac{.54(1-a)}{(1+a)^2}
 -\frac{.54(1-a) j g_a}{(1+a)^3}\ge0 ,
\]
which is included in the interval certificate. The radial endpoint terms vanish at the center and at the first resonance. This completes the comparison, allowing every coupled order.

## Exact computation and scope

Run **python3 work/1970-6/experiments/16-axis.py** from the repository root. This uses the rational intervals of [16-diagonal.py](../experiments/16-diagonal.py) and the same endpoint AGM enclosures justified in [16-diagonal.md](16-diagonal.md). The code covers \(2^{-22}\le a\le1\) with an additional split at \(.518\), accepting 1899 terminal boxes. The new \(P=(1-a)/R\) is \(2a^2/[(1+a)E^2]+2(1-a)/K^2\). For the first three orders tested in the loop, \(e=1-a,\ U=(K-K_0)/e\) give
\[
 e\lambda=F/U,\qquad e^2\lambda'=e F_K/U-F/U^2 .
\]
The affine inequalities are multiplied by \(e\) to remove center singularities. Both branches of each ramp are checked on boxes meeting a join. The earlier tail proof for \(K\ge15\) applies with \(d=K^2a^2/[(1-a^2)E^2]\) in \(R^{-1}=2(1+d)/K^2\). More explicitly \(0\le d\le1/(100K)\) and \(-3\le d'/d\le0\) using \(a K^3\le1/100,\ E\ge1-a\). Hence \(-1+2.9/K\le B/R\le-1+3.1/K\). Only the last ramp is active, with \(\lambda=.5\), giving \(G/R\ge(2.9-2.01)/K>0\) and \(Q/R\ge-2.01/K^2-.25+(1-3.1/K)/2>0\).

**Verification.** Hand argument with exact interval checks. The choice of polynomial coefficients was informed by numerical differential inequalities. No numerical approximation is needed for their verification. The argument and code still need independent review.
