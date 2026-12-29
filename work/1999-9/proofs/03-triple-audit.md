# [1999-9](../../../catalog/1999/1999-9.json) · Independent audit of the triple distribution

**2026-12-29 UTC · Verification note and candidate supplements.** I checked the triple support, explicit joint law, both tail constants and conductor weighting for the expanding-domain hypotheses of [paper.tex](../paper.tex). Draft SHA-256 `e0a42895441884bd086cd223a80cb3e45907035e19e4f12728667b8a8b8421f2`. These passages were unchanged at `7003881f630305a6dd952df5ce9bbdef36315689be77a3d6e0348346c6f01740`. The statement uses primitive ordered triples sampled uniformly, omitting conductor zero, in a fixed bounded positive Jordan domain of positive measure dilated by a real parameter tending to infinity.

**Verdict.** The normalization, support and unweighted constants pass. Pooling is justified by the cited uniform bound, even if the closure meets the coordinate planes. The pooled endpoint equivalents and pooled mean computed below are additional candidate results. Their first outstanding step is an independent check of the new integrations. This audit takes the general lattice limit as input. It does not assess the quantitative appendix, other dimensions or sampling in shrinking domains.

## Another Haar chart

Use the planar cell with side lengths \(x+z,y+w_0\) and missing rectangle \([x,x+z)\times[y,y+w_0)\). The horizontal roof translation on the two pieces is forced. The interval \([y,y+w_0)\) moves onto \([0,w_0)\) by subtracting the second coordinate of \((x,y)\), so the remaining interval \([0,y)\) must move to \([w_0,y+w_0)\). The vertical argument exchanges coordinates. Thus the lattice basis is \((x+z,-w_0),(-z,y+w_0)\) with determinant equal to the cell area. The determinant comparison also proves exhaustiveness in reverse. The three improving vectors consisting of the basis and its sum bound the minimizers by this very shape, so the measure of any additional cut is zero. This argument suffices for the supremum since the maximizing corner is approached through positive-area neighborhoods. It loses no mass to ties, which satisfy countably many linear relations.

Condition on \(z>w_0\), the other ordering being its coordinate swap. Set
\[
t=x/z,\qquad l=(y+w_0-z)/z,\qquad c=w_0/z.
\]
The domain is \(t,l>0,\ 0<c<1\), without further restrictions. Put
\[
D=(1+t)(1+l)-c,\qquad r=2+t+l-c,\qquad
\rho=r/\sqrt D,\qquad P=1-2H=tlc/(Dr).
\]
The last two equalities refer to the covolume-one rescaling. On the original matrix cone \(V=z^2D\) is the determinant. Direct change of variables in matrix Lebesgue volume gives
\[
z^3\,dz\,dt\,dl\,dc=\frac{V\,dV}{2}\frac{dt\,dl\,dc}{D^2}.
\]
Basis changes act with unit Jacobian. Dividing out the determinant factor leaves Haar volume in this cell chart. A direct integral, independent of the modular fundamental region, yields
\[
I=\int D^{-2}\,dt\,dl\,dc
=\int_0^\infty \frac{\log((1+t)/t)}{1+t}\,dt
=\int_0^1\frac{-\log(1-u)}{u}\,du=\zeta(2).
\]
Here \(u=1/(1+t)\), and the last identity follows by the positive logarithm series. Both orientations give the same conditional law, so the normalized measure in this chart is \(D^{-2}/I\). The paper's variables are \((u,v,w)=(t,c,l)/r\). The Jacobian magnitude is \(2/r^4\), and \(J=D/r^2\). Thus its normalization is \(Z=2I=\pi^2/3\). In particular no extra quotient by reflections or signs is required.

**Comparison to prior work.** In [Ustinov, Izv. Math. 74 (2010), p. 1047](https://www.mathnet.ru/links/b9633cb62a8bdff7564369d6e9649e89/im4053_eng.pdf#page=25), take \(r_0=D^{-1/2},\ \alpha=(1+t)r_0,\ \beta=(1+l)r_0\). These satisfy precisely the displayed density constraints up to boundaries. The Jacobian is \(r_0^5/2\), so his \(2/(\zeta(2)r_0)\) converts to the probability density above. In particular
\[
\rho=\alpha+\beta-(\alpha\beta-1)/r_0,\quad
2m=\alpha+\beta-(\alpha\beta-1)(\alpha+\beta-r_0-(\alpha\beta-1)/r_0).
\]
These are the expressions for the normalized adjusted Frobenius number and twice the normalized adjusted genus on that page. Use the displayed density itself. Its normalization already includes \(2/\zeta(2)\), so the apparent repeated factor multiplying the integral with \(p\) in the next display should not be applied again. The range \(m/\rho\in[1/2,5/9]\) agrees with [Fel, Mathematics 13 (2025), Lemma 1 and (18)–(20)](https://doi.org/10.3390/math13233771). A limiting endpoint does not require equality for any individual minimally generated triple.

## Lower endpoint

The only way to approach the upper bound \(P=1/9\) is \((t,l,c)\to(1,1,1)\). Indeed in the compact tetrahedron coordinates the quotient is at most \((u+v+w)/9\) by the reciprocal mean bound and at most the least coordinate. The first bound forces the face, the second rules out its edges, and equality on the face forces equal coordinates. The remaining support follows from connectedness and the rectangular example.

In the independent chart, writing \((a,b,h)=(t-1,l-1,1-c)\) gives
\[
1/9-P=\frac{5h}{27}+\frac{2}{81}(a^2-ab+b^2)+o(h+a^2+b^2).
\]
For example the linear term of \(\log(9P)\) is \(-5h/3\) and its quadratic part at \(h=0\) is \(-2(a^2-ab+b^2)/9\). Since \(D^{-2}\to1/9\), the volume for deficit less than \(z\) is asymptotic to
\[
\frac1{9I}\frac{2\pi}{\sqrt3}\frac{81}2\int_0^{27z/5}(z-5h/27)\,dh
=\frac{81\sqrt3\pi}{10I}z^2.
\]
The deficit threshold is \(z=2\epsilon\), yielding the paper's \(324\sqrt3\pi/(5Z)\) coefficient of \(\epsilon^2\).

## Upper endpoint

Compactify the chart by \(a=t/(1+t),\ b=l/(1+l)\). With \(W=1-c(1-a)(1-b)\), \(Q=2-a-b-c(1-a)(1-b)\), one has
\[
D^{-2}\,dt\,dl\,dc=W^{-2}\,da\,db\,dc,\quad
P=\frac{a b c(1-a)(1-b)}{WQ},\qquad
\rho=\frac{Q}{\sqrt{W(1-a)(1-b)}}.
\]
For any fixed small corner size \(\delta>0\), the volume in a cube of side \(\delta\) where the product of its three distances to the coordinate walls is below \(z\) is asymptotic to \(z\log^2(1/z)/2\). This follows by integrating three independent unit exponentials after taking negative logarithms. For two factors the bound is \(O_\delta(z\log(1/z))\).

At \((a,b,c)=(0,0,0),(1,0,0),(0,1,0)\), the density before division by \(I\) is \(1+O(\delta)\) and \(P\) equals the corresponding corner product times respectively \(1/2,1,1\) up to relative \(O(\delta)\). The coefficients of \(z\log^2(1/z)\) are therefore \(1,1/2,1/2\) as \(\delta\downarrow0\). At the remaining singularity of \(W\), introduce \(s=a+b+1-c\), \(a=sx,\ b=sy\), \(x+y<1\). For \(s<\delta\), the Jacobian is \(s^2\), \(W=s(1+O(\delta))\), \(Q=1+O(\delta)\) and \(P=sxy(1+O(\delta))\). Comparing the triangle to squares of sides \(1/2\) and 1 gives another coefficient \(1/2\). Near \(a=b=1\), \(Q\) is comparable to \((1-a)+(1-b)\), so \(P\) is comparable to \(c\min(1-a,1-b)\). Only two-factor terms result there. Outside these neighborhoods \(W,Q\) are bounded below and at most two of the numerator factors can approach zero together. Letting \(z\to0\) before \(\delta\to0\) gives total coefficient \(5/(2I)\). Replacing \(z\) by \(2\epsilon\) gives \(10/Z\) as claimed.

## Pooling and its endpoint constants

The paper uses [Strömbergsson, Theorem 3, (1.12)–(1.15), p. 4](https://arxiv.org/pdf/1104.0108#page=4) on the scale denoted by \(s(a)\) there. It is the *upper* estimate in (1.13) that suffices. The adjusted Frobenius number dominates the conductor and the auxiliary scale is bounded by a constant times \(T^{3/2}\) for triples in the original bounded domain. Thus the survival bound for \(K/T^{3/2}\) is \(O(u^{-2})\) uniformly at large \(T\). The theorem requires nonempty interior, automatic from positive volume and null boundary. Tuples with a unit coordinate have proportion tending to zero and conductor zero. Their exclusion preserves uniform integrability. In particular, weighting the joint limit by \(\rho\) is valid because the independent product of limiting generator coordinates cancels in the ratio.

Direct integration gives
\[
I\,\mathbb E\rho=\int rD^{-5/2}\,dt\,dl\,dc=4\pi/3.
\]
Each of \(1+t,1+l\) contributes \(8/3\), by integrating in the other variable first. The subtracted term \(c\) contributes
\[
\frac23\int_0^1\int_0^\infty\frac{c\,dt\,dc}{(1+t)(1+t-c)^{3/2}}
=\frac23\left[4-2\int_0^\infty\frac{\sqrt{1+t}-\sqrt t}{1+t}dt\right]
=\frac23(8-2\pi).
\]
The last integral is \(\pi-2\) by \(t=u^2\). This confirms \(\mathbb E\rho=8/\pi\), consistent with [Frolenkov, Izv. Math. 76 (2012), Corollary 1](https://doi.org/10.1070/IM2012v076n04ABEH002604).

Write \(\mathbb P_K\) for the **limiting** conductor-weighted probability. At the lower tail \(\rho\to\sqrt3\), so multiplying the unweighted equivalent by \(\sqrt3\pi/8\) gives
\[
\mathbb P_K(H<4/9+\epsilon)\sim (729/10)\epsilon^2.
\]
At the upper tail, in the paper's outer-vertex variables \(b,\alpha,\beta\), the unnormalized weighted element is \(2b^{-1/2}(1+O(\delta))\,db\,d\alpha\,d\beta\). With \(P<z\) replace the upper limit of integration for \(b\) by \(\min(\delta,z/(\alpha\beta))\), sandwiching \(z\) between relative \(1+O(\delta)\) factors. Divide by \(\sqrt z\) and apply dominated convergence on \(\alpha+\beta<1\). The majorant is a constant times \((\alpha\beta)^{-1/2}\), whose integral is \(\pi\). Thus each of the three outer vertices contributes \(4\pi\sqrt z\) to leading order as \(\delta\downarrow0\). The remaining region has bounded weight and contributes \(O_\delta(z\log^2(1/z))\). Dividing by \(Z\mathbb E\rho=8\pi/3\) and setting \(z=2\epsilon\) gives
\[
\mathbb P_K(H>1/2-\epsilon)\sim (9/2)\sqrt{2\epsilon}.
\]
These equivalents concern the limiting laws. They assume no uniformity for thresholds depending on the sampling dilation.

## Pooled first moment

In the first chart \(I\mathbb E[\rho P]=\int tlcD^{-7/2}\,dt\,dl\,dc\). Change variables to \(a=1/(1+t),\ b=1/(1+l)\). The integrand including Jacobian becomes \((1-a)(1-b)c\sqrt{ab}(1-abc)^{-7/2}\). Expand the last factor, using monotone convergence. The elementary beta integrals in \(a,b,c\) give
\[
\frac{8}{15}\sum_{k\ge0}\binom{2k}k 4^{-k}
\left(\frac{-2}{k+3/2}+\frac{-4}{k+5/2}+\frac6{k+2}\right)
=\frac{8}{15}\left(8-\frac{5\pi}{2}\right).
\]
Indeed summing the three terms separately gives the beta factors \(B(3/2,1/2)=\pi/2,\ B(5/2,1/2)=3\pi/8,\ B(2,1/2)=4/3\). Consequently
\[
\mathbb E m=\frac{64}{5\pi^2},\qquad
\mathbb E_K H=1-\frac{\mathbb E m}{\mathbb E\rho}=1-\frac8{5\pi}.
\]
The calculations are analytic. Only text inspection and file hashing were used for the draft checks. This note does not claim priority for any constants.
