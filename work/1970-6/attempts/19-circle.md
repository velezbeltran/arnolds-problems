# [1970-6](../../../catalog/1970/1970-6.json) · A turning point of the period on a regular annulus

29 December 2026. Candidate proof. On a closed oriented surface take a smooth steady Euler flow with a regular periodic streamline. Suppose its angular frequency has a nondegenerate critical point across that circle. The following is a local dichotomy up to a single positive threshold. It uses every temporal and angular harmonic. A low frequency test by itself can miss the onset of negativity.

## Statement

Take oriented coordinates \((s,\theta)\) with area \(ds\,d\theta\), \(s=0\) at the given circle, \(X=-\Omega(s)\partial_\theta\), \(\Omega>0\), \(\theta\bmod 2\pi\). Indeed a stream \(H\) exists on a collar since the closed one-form \(-\iota_X d\mu\) has zero period on its core. Flow transverse to the levels, choose a section, and take normalized orbit time as angle. The area density is angle-independent by divergence freedom and can be absorbed into the transverse coordinate, with signs chosen for \(H_s=-\Omega\). Normalize time so \(\Omega(0)=1\). Write
\[
 \Omega=1-b s^2+O(s^3),\quad b\ne0,\qquad
 k=-d(\Delta H)/dH,\quad c=k(0)/b.
\]
The inverse metric on the core in these coordinates is \(M(\theta)=\left(\begin{smallmatrix}A&B\\ B&D\end{smallmatrix}\right)\), \(AD-B^2=1\). Denote angular mean by brackets. For smooth complex \(u(t,\theta)\) compact in \(t\in\mathbb R\), set \(v=\langle u\rangle\) and impose \(v(1)=v(-1)=0\). Define
\[
 E_q(u)=\int\left\langle |(u_t,iqu)|_M^2\right\rangle dt,
 \quad \Phi(v)=\int_{\mathbb R}\frac{|v(t)|^2}{1-t^2}dt,
 \qquad \Gamma=\inf_{q\ge0,\ \Phi(v)>0} E_q(u)/\Phi(v).
\]
Here \(q\) is real and \(|\cdot|_M^2\) denotes the Hermitian form. Then
\[
 0<2/\langle D\rangle\le\Gamma\le2/\langle1/A\rangle.
\]
* If \(c<0\) or \(c>\Gamma\), every collar supports negative index tests, giving bounded gaps in positive times conjugate to zero.
* If \(0\le c<\Gamma\), some collar supports no negative index test at any duration.

The upper equality holds if \(B/A\) is constant. In fact a shift of angle by a constant times \(s\) removes that ratio and in \(E_q\) just multiplies the envelope by a common phase linear in \(t\). For a rotational metric \(d\ell^2+\phi^2 d\theta^2\), at a regular extremum of \(\Omega(\ell)\), one has \(A=\phi^2\), \(B=0\), \(b=-\Omega''/(2\phi^2)\), \(k=2K-\Omega''\) for Gaussian curvature \(K\). Thus local existence holds for \(K/\Omega''<0\) or \(K/\Omega''>1/2\). Compare the sufficient condition \(K/\Omega''>9/16\) of [Preston, Corollary 4, (13)](https://arxiv.org/pdf/2206.09537#page=5). Here detuning to just beyond the range of angular speeds handles the second interval.

## Estimates and sign

For \(v(\pm1)=0\),
\[
 2\int_{-1}^1\frac{|v|^2}{1-t^2}dt\le\int_{-1}^1|v'|^2dt
\]
by substituting \(v=(1-t^2)w\) and integrating by parts. The bound is sharp by interior smooth cutoffs of \(1-t^2\) approaching both ends. Since \(|(u_t,iqu)|_M^2\ge|u_t|^2/D\), Cauchy proves the lower bound on \(\Gamma\). For \(q=0\), use \(u=v/(A\langle1/A\rangle)\) and the interior cutoffs to get the upper bound. For future use, outside \([-1,1]\) one has \((t^2-1)^{-1}\le1/(2(|t|-1))\). By Cauchy and the half-line Hardy inequality \(\|v/x\|_2\le2\|v'\|_2\) for zero boundary trace, the exterior integral with positive weight \((t^2-1)^{-1}\) is bounded by \(\|v\|_2\|v'\|_2\). The interior admits the same type of bound with a fixed constant by splitting at zero and applying Hardy from the adjacent endpoint on each half. The finite-interval version follows by integrating the derivative of \(-1/x\), dropping a nonpositive endpoint term. Thus for \(v(\pm R)=0\), \(R>0\),
\[
 \int\frac{|v|^2}{|R^2-s^2|}\,ds\le C R^{-1}\|v\|_2\|v'\|_2.\tag{1}
\]
Also this integral is at most \(C\|v'\|_2^2\) independently of \(R\), using the interior ground state and exterior Hardy with the squared distance.

Replace \(s\) by \(x=s\sqrt{(1-\Omega)/(bs^2)}\). For a collar \(|x|<\rho\), the index after temporal Fourier transform at frequency \(\omega\), divided by \(2\pi\), is
\[
 \mathcal D(h)-\sum_{n\ne0}\int\frac{c+e(x)}{a_n-x^2}|h_n(x)|^2dx,
 \qquad
 a_n=(1-\omega/n)/b,\quad
 e(x)=k\Omega(ds/dx)/b-c=O(x).
 \tag{2}
\]
Here \(h=(i\omega+X)f\) for stream \(f\), the subscript is angular Fourier coefficient, and \(\mathcal D\) equals \(\int\langle|(h_x,h_\theta)|_M^2\rangle dx\) up to relative \(O(\rho)\) error. This is the same local index identity as [19-center](19-center.md), from [Preston, Corollary 9, (41)](https://arxiv.org/pdf/2206.09537#page=12). It also applies to variation *fields* supported in the collar even if the stream takes different constants off its two ends. Indeed their area contraction has zero period along every circle by closedness and vanishing near the ends. The bracket identity before integration by parts involves the gradient of the local stream and the differentiated transported stream only. Explicitly the bracket of the two stream fields is the stream field of \(\{f,h\}\), which vanishes as a function near the ends, and integration of \(\zeta\{f,h\}\) to transfer derivatives to \(\zeta\) has zero boundary term there. Only \(h_0\) can have constant tails. Extend all other coefficients by zero, and \(h_0\) by its two constants.

## Existence

When \(c<0\), fix an order-one output smooth in the collar and nonzero at zero. Take \(a_1<0\) tending to zero so that \(f_1=h_1/[i(\omega-\Omega)]\) is smooth. The integral subtracted in (2) diverges positively like \(|a_1|^{-1/2}\), while energy is fixed.

When \(c>\Gamma\), choose \(q,u\) with \(E_q(u)<c\Phi(v)\). Angular truncation preserves strictness and the mean. Choose positive integers \(n\to\infty\) and \(R\downarrow0\) with \(nR\to q\), and set
\[
 \omega=n(1-bR^2),\qquad h=e^{in\theta}u(x/R,\theta).
\]
At order \(n\), division by \(i(\omega-n\Omega)\) is smooth by the two simple zeros of the denominator and the prescribed zeros of the numerator. All finitely many offsets \(n+j\), \(j\ne0\), have divisors bounded away from zero on this support since \(nR^2\to0\). Thus a smooth compactly supported input exists. Multiplication of (2) by \(R\) gives limit \(E_q(u)-c\Phi(v)\) since each noncentral potential is \(O(nR^2)\) after scaling. Temporal localization and the endpoint implication are as in [19-center](19-center.md).

## Uniform obstruction

Take \(0\le c<\Gamma\), and conjugate complex fields if necessary so \(\omega\ge0\). Write \(D_*\) for energy with frozen \(M\), uniformly comparable to \(\sum D_n\), \(D_n=\|h_n'\|_2^2+n^2\|h_n\|_2^2\).

For \(a_n\le0\) the potential costs at most \(O(\rho)D_n\) from above. This is immediate for \(c>0\). For \(c=0\), write \(e(x)=e'(0)x+O(x^2)\). The quadratic error costs \(O(\rho^2)D_n\) by interval Poincaré. Pair the odd term at \(x,-x\), using
\[
 \big||h_n(x)|^2-|h_n(-x)|^2\big|\le C\sqrt{\rho x}\,D_n\quad(0<x<\rho)
\]
by the fundamental theorem and zero boundary. Integration against \(1/x\) proves the claim uniformly through \(a_n=0\). For \(a_n=R^2>0\), (1) and the following uniform bound apply, as \(h_n(\pm R)=0\). In particular the error \(e\) costs \(O(\rho)D_n\).

At most one order satisfies \(|n-\omega|<1/3\). For every other order with \(a_n>0\), \(R\ge(3|b||n|)^{-1/2}\). By (1) orders \(|n|>N\) then cost at most \(O(N^{-1/2})D_n\) each. For fixed \(N\) the remaining nonexceptional orders cost \(O_N(\rho^2)D_n\) by Poincaré. Thus all these terms together are uniformly \(o(1)D_*\) as \(\rho\to0\).

For the single possible exceptional order \(n\), positive with \(a_n=R^2>0\), we claim
\[
 \Gamma\int\frac{|h_n|^2}{R^2-x^2}dx\le (1+o(1))D_* . \tag{3}
\]
First use a smooth angular Fourier multiplier \(P\) with real symbol \(\chi((j-n)/L)\) at order \(j\), where \(0\le\chi\le1\), \(\chi(0)=1\), supported in \([-1,1]\). For fixed large \(L\), the frozen energy of \(Ph\) is at most \((1+C/L)D_*\). Indeed commute \(P\) through the smooth matrix square root of \(M\) on the gradient. The commutator norm is bounded by \(L^{-1}\|\chi'\|_\infty\sum |j|\|(M^{1/2})_j\|\) by convolution. This uses only the gradient, including for the constant tails.

If \(n>2L\), \(Ph\) has compact support and \(\|(\partial_\theta-in)Ph\|_2\le C L\rho D_*^{1/2}\) by interval Poincaré. Insert \(u=e^{-in\theta}(Ph)(Rt,\theta)\), \(q=nR\) in the definition of \(\Gamma\) and divide by \(R\). This gives (3) with relative error \(O(1/L+L\rho)\). For \(n\le2L\) replace the angular derivative by zero instead, using \(\|\partial_\theta Ph\|_2\le C L\rho D_*^{1/2}\) on nonconstant orders. At \(q=0\) the inequality defining \(\Gamma\) holds for constant tails by tapering them to zero over arbitrarily long intervals. Their shifted angular mean vanishes since \(n\ne0\). Thus (3) holds with the same error, and taking \(L\to\infty\) after \(\rho\to0\) proves it. If the signed integral is nonpositive (3) is automatic. With \(c/\Gamma<1\), (2) is consequently nonnegative uniformly in frequency. Plancherel proves the assertion.

## Why the extra parameter is needed

For frozen data \(A=1\), \(B\) smooth of mean zero, \(D=1+B^2\), let \(w=(1-t^2)_+\) and \(F'=w\), with \(F(0)=0\). For small positive \(q\) take
\[
 u=w-2iq B F
\]
with the second term tapered to zero over length \(1/q\) beyond each endpoint. Its mean is \(w\). The exterior energy is \(O(q^3)\). On the interior, expansion using \(\int w' F=-\int w^2\) gives
\[
 E_q(u)=\int |w'|^2+q^2(1-3\langle B^2\rangle)\int w^2+O(q^3).
\]
Approximate \(w\) by smooth interior cutoffs and the second profile by smooth compact profiles with mean still zero, at fixed \(q\). Thus \(\Gamma<2\) if \(\langle B^2\rangle>1/3\). These core data occur on a closed steady example. On a coordinate torus take \(\Omega(s)>0\) periodic with \(\Omega(0)=1\), \(\Omega'(0)=0\), \(\Omega''(0)\ne0\), and choose a periodic smooth \(a(s)>0\), \(a(0)=1\). Set
\[
 M_{11}=a(s)-\eta(s)B'(\theta)/\Omega(s),\qquad
 M_{12}=\eta'(s)B(\theta)/\Omega(s),\qquad M_{22}=(1+M_{12}^2)/M_{11}
\]
with \(\eta=s\) near zero and supported sufficiently close to zero. This gives area one in coordinates, \(\zeta=-(\Omega a)'\) spatially independent of angle, and \(X=-\Omega\partial_\theta\). The steady pressure is global if \(\int\Omega(\Omega a)'ds=0\) across the period, which holds for even \(\Omega,a\) since the integrand is odd. In fact \(\iota_X dX^\flat=\zeta\Omega\,ds\), then exact. Adjusting \(a''(0)\) by an even localized bump realizes arbitrary \(c\), including \(\Gamma<c<2\). These give local tests requiring unbounded angular order as the collar shrinks, since the bounded-order estimate in (3) uses \(q=0\) and threshold two.

Hand derivation. The threshold equality and global nonconjugacy are unresolved by this test. No claim about priority or a solution of the full printed program.

## Completion at the upper equality for a rotational metric

For a rotational metric \(dr^2+\phi(r)^2d\theta^2\), use \(r=0\) on the row with \(\phi>0,\ \Omega(0)=1,\ \Omega'(0)=0,\ \Omega''(0)\ne0\). The open upper equality case above is **exactly** \(K(0)=0\). We give an exact sign criterion in this case. Write
\[
 \Omega=1-\beta x^2,\qquad \beta=-\Omega''(0)/2,\quad x'(0)=1 ,
\]
by smooth change of radial variable. Put
\[
 P=\phi/(dr/dx),\quad W=(dr/dx)/\phi,\quad
 H=-\beta^{-1}\frac{d}{dx}(\phi_r\Omega),\qquad
 \Lambda=W(0)+\tfrac14 H_{xx}(0)-\frac{H_x(0)^2}{4P(0)} .
\]
Thus \(H(0)=0\).

* If \(\Lambda<0\), every collar supports a negative test.
* If \(\Lambda>0\), some collar supports no negative test.
* At zero use the scalar function \(s(R)\) defined below. Arbitrarily local negative tests exist exactly when \(s(R)<0\) for arbitrarily small positive \(R\). This function is even and as smooth as the coefficients, including analytic dependence for analytic data, with \(s(R)=(16/15)\Lambda R^2+O(R^4)\). In particular for analytic data its first nonzero coefficient determines the answer, with identically zero on the nonnegative side.

**Reduction.** The mechanical order formula (1) of [19-rotation](19-rotation.md) applies for tests in this collar. The angular mean has zero radial flux by spatial support, hence is nonnegative. Nonzero orders reduce to order one since at a fixed ratio \(\alpha\) only the positive angular term changes. After division by \(\beta^2\), and setting \(a=(1-\alpha)/\beta\), the radial form is
\[
 \int P(a-x^2)^2|f_x|^2+
 \left(W(a-x^2)^2+2H(a-x^2)\right)|f|^2\,dx .\tag{4}
\]
For \(a\le0\) work on either side of zero with \(D=x^2-a\). For \(a=R^2>0\) work first on \(x\ge R\) or \(x\le-R\) with the same \(D\). If \(y\) denotes distance from the inner edge of any such half-interval, then \(D\ge y^2\) and \((yD)_y\ge D\). Integration by parts and Cauchy give
\(\int D|f|^2\le4\int D^2|f_y|^2\).
Since \(H(0)=0\), these pieces are nonnegative uniformly on sufficiently small collars.

In the remaining interior \(|x|<R\), for small \(R\) rescale \(x=Rt\), extend the test by zero where necessary, and divide by \(R^3\). Write \(d=1-t^2\). This gives the form
\[
 E_R(g)=\int_{-1}^1
 P(Rt)d^2|g'|^2+
 \left(R^2 W(Rt)d^2+2H(Rt)d\right)|g|^2\,dt .\tag{5}
\]
If \(R\) exceeds a fixed small threshold and the collar radius is below half that threshold, \(R^2-x^2\) is comparable to \(R^2\) on the support. Then ordinary Poincaré in (4) proves nonnegativity for all such \(R\) on a sufficiently small collar.

**Scalar sign.** Complete smooth functions on the closed unit interval \([-1,1]\) in the squared norm \(\int |g|^2+d^2|g'|^2\). Smooth compactly supported functions are dense, since tapering a smooth function over width \(\eta\) near each endpoint costs \(O(\eta)\) in squared norm. On the subspace of integral zero, \(\int |g|^2\le4\int d^2|g'|^2\). Indeed first subtract \(g(0)\) instead of the optimal mean, then integrate by parts against \(1-|t|\) on each half and use Cauchy. Hence \(E_0\) is coercive on this subspace, and so is \(E_R\) there for small \(R\).

Use real functions, and denote polarization by the same letter. Solve uniquely on the mean-zero subspace
\[
 E_R(u_R,z)=-E_R(1,z)\quad\text{for all mean-zero }z,\qquad
 s(R)=E_R(1+u_R).
\]
The inverse exists by a norm-convergent Neumann series about the Riesz map for \(E_0\) on this subspace. This proves the asserted regularity, and reflection \(t\mapsto-t\) proves evenness of \(s\). Splitting off the mean multiple of \(1+u_R\) shows the full form nonnegative exactly for \(s(R)\ge0\). Density gives the same sign test on compact profiles. Thus negative signs accumulating at zero give arbitrarily small supported tests by scaling back, and the converse follows from the preceding uniform reduction.

Differentiating the defining equation at zero gives \(u_R=R u_1^*+O(R^2)\) in norm, where
\[
 P(0)\int d^2 (u_1^*)' z'=-2 H_x(0)\int t d z,\qquad
 u_1^*=-\frac{H_x(0)}{2P(0)}t .
\]
Use \(s(R)=E_R(1)-E_R(u_R)\) and
\(\int d^2=16/15,\ \int t^2 d=4/15\) to obtain the claimed expansion. In particular both strict signs occur even in flat collars: for \(\phi=1+\ell r,\ \Omega=1-r^2\) one gets \(\Lambda=1-\ell^2\). Such local data extend to smooth closed rotational spheres by continuing \(\phi\) positively and attaching regular poles, and cutting off \(\Omega\) away from the tested row.

## Every even finite turning order in a rotational metric

In fact the same calculation covers every smooth turning point of finite even order \(p\ge2\). Use \(\Omega=1-\beta x^p,\ x'(0)=1,\ \beta\ne0\), and the same \(P,W,H\). Let \(H_j\) denote Taylor coefficients in \(x\), and \(h=H_{p-2}\).

1. If any \(H_j\ne0\) for \(j<p-2\), there are arbitrarily local negative tests.
2. Otherwise there are arbitrarily local negative tests for \(h<0\) or \(h>p(p-1)P(0)/2\), and a uniform local obstruction for \(0<h\le p(p-1)P(0)/2\).
3. For \(h=0\) the same even scalar test works, now with
\[
 \Lambda_p=W(0)+H_p/p-H_{p-1}^2/(p^2 P(0)).
\]

Indeed replace \(x^2\) by \(x^p\) in (4). For the first case take the first nonzero \(H_j\), use \(f=F(x/\rho)\) supported on \(1<x/\rho<2\), and take \(a=c\rho^{j+2}\). Divide by \(\rho^{2j+3}\). The limit is
\(P(0)c^2\int |F'|^2+2H_j c\int t^j |F|^2\), which can be made negative.

For \(a>0\) put \(R=a^{1/p}\). In the interior \(|x|<R\), \(h>0\) is favorable on a small collar. If \(h<0\) take the constant trial on \((-R,R)\) and taper near the two roots with vanishing cost at fixed \(R\). The potential has strictly negative integral for small \(R\), since its leading term after scaling by \(R^{2p-1}\) is \(2h\int t^{p-2}(1-t^p)dt<0\).

For the exterior, including all \(x\) when \(a\le0\), put \(D=x^p-a,\ g=Df\). The form becomes
\[
 \int P|g'|^2+\left(W+\frac{(PD')'-2H}{D}\right)|g|^2\,dx .
\]
The integration boundary terms vanish since \(f\) is smooth and \(D=0\) at roots. For \(h>p(p-1)P(0)/2\), take \(a<0\) tending to zero with fixed smooth \(g\) equal to one near zero. The negative term diverges since the numerator is at most \(-c|x|^{p-2}\) there. Below this upper threshold the numerator is nonnegative on a sufficiently small collar. At equality it is \(c_1 x^{p-1}+O(x^p)\). For \(a\le0\) the leading odd term is controlled by pairing \(x,-x\) as for (2), since its absolute weight is bounded by \(C/|x|\); the cost is \(O(\rho)\int|g'|^2\) in collar radius \(\rho\). For \(a>0\) the absolute weight of both terms is at most \(C/(|x|-R)\), again giving the same bound from \(g(\pm R)=0\) by Cauchy on the adjacent interval.

When \(h=0\), use the interior scalar construction with \(d=1-t^p\), replacing \(H(Rt)\) in (5) by \(R^{2-p}H(Rt)\) after division by \(R^{2p-1}\). This term is smooth and zero at \(R=0\). The coercivity proof is unchanged, and \(u_1^*=-H_{p-1}t/(pP(0))\) follows by differentiating \(d^2\). Now \(\int t^p d/\int d^2=1/(2p)\), giving \(s(R)=R^2\Lambda_p\int d^2+O(R^4)\). The large-\(R\) Poincaré argument is the same as before with \(R^p\). This completes the criterion at such rows, without imposing analyticity on the angular speed.

## Odd finite order on a rotational collar

Let \(p\ge3\) be odd, again \(\Omega=1-\beta x^p\), with the preceding \(P,W,H\). The same argument with \(f=F(x/\rho)\) on the positive half gives arbitrarily local negative tests if any \(H_j\ne0\) for \(j<p-2\). Otherwise define smooth \(Q\) and \(U\) by
\[
 Q(x)=\frac{(P p x^{p-1})'-2H}{P x^{p-2}},\qquad
 U=W/P+(\sqrt P)''/\sqrt P .
\]
Write \(q=Q(0)\). Then

* \(q<-1/4\) or \(q>p^2-1/4\) gives arbitrarily local negative tests.
* \(-1/4\le q<p^2-1/4\) gives a uniform local obstruction.
* At \(q=p^2-1/4\), \(Q'(0)\ne0\) gives arbitrarily local negative tests. A two-interval scalar criterion for the remaining case is given below.

Put \(a=r^p\) for a signed root \(r\), and \(g=\sqrt P(x^p-r^p)f\). As before, integration by parts transforms the form into
\[
 \int |g'|^2+\left(U(x)+Q(x)\frac{x^{p-2}}{x^p-r^p}\right)|g|^2dx .\tag{6}
\]
At \(r=0\) the quotient is \(x^{-2}\), and at every root \(g\) vanishes. Compact profiles vanishing near the root can always be divided back. The singular term has error at most \(C/|x-r|\) upon replacing \(Q\) by \(q\), because the continuous homogeneous divided difference of \(x^p,r^p\) is bounded below by \(c(|x|+|r|)^{p-1}\) for odd \(p\).

### A model with sharp constants

At \(r\ne0\) use \(t=x/r\). The model potential after scaling is \(q V\) with
\(V=t^{p-2}/(t^p-1)\). On \(t>1\), \(0<V\le(t-1)^{-2}\). On \(t<1\), at each of
\[
 q_-=-1/4,\qquad q_+=p^2-1/4,
\]
there is a positive solution \(\psi\) of \(\psi''=qV\psi\) vanishing linearly at 1. At \(-\infty\) its size is comparable to \(|t|^{1/2}\) for \(q_-\), to \(|t|^{1/2-p}\) for \(q_+\).

Here is a verification. Set \(e=1/p\), choose \(a_*=1/2\) or \(p+1/2\) respectively, and write \(d=a_*/p,\ b=(a_*-1)/p\). Then \(q=a_*(a_*-1)\). In terms of the ordinary Gauss function \(F={}_2F_1\), two solutions with Wronskian one are
\[
 u=F(-d,b;1-e;t^p),\qquad
 v=t F(-b,d;1+e;t^p).
\]
Substitution in the hypergeometric equation verifies this directly, with initial data \(u(0)=v'(0)=1,\ u'(0)=v(0)=0\). For \(0<t<1\), \(v>0\) by positivity of the series coefficients at \(q_-\), and at \(q_+\) by negativity of all coefficients after the constant and \(v(1)>0\). For \(t<0\), \(v<0\): this follows by convexity of \(-v\) at \(q_+\), and at \(q_-\) a second zero would contradict the strict Hardy bound on the intervening interval since \(0<V<t^{-2}\).

By [Gauss summation, DLMF 15.4.20](https://dlmf.nist.gov/15.4.E20),
\[
 u(1)=\frac{\Gamma(1-e)}{\Gamma(1+b)\Gamma(1-d)},\qquad
 v(1)=\frac{\Gamma(1+e)}{\Gamma(1+d)\Gamma(1-b)}.
\]
As \(t\to-\infty\), the leading coefficients of \(u,-v\), after division by \(|t|^{a_*}\) and additionally by \(\log(1-t^p)\) for \(q_-\), are
\[
 C_u=\frac{\Gamma(1-e)}{\Gamma(b)\Gamma(1+b)},\qquad
 C_v=\frac{\Gamma(1+e)}{\Gamma(d)\Gamma(1+d)} .
\]
Indeed apply [Pfaff's transformation, DLMF 15.8.1](https://dlmf.nist.gov/15.8.E1) using the first upper parameter, then Gauss summation for \(q_+\) (excess \(b+d=2\)) or [the zero-balanced limit 15.4.21](https://dlmf.nist.gov/15.4.E21) for \(q_-\) (excess zero). The common normalization of the functions in Pfaff's formula cancels. In both cases
\(u(1)/C_u+v(1)/C_v=0\) by the gamma recursion since \(b+d=0\) or \(2\).

Take \(\psi=u-u(1)v/v(1)\). Thus \(\psi/v\to0\) at both ends, and \((\psi/v)'=-1/v^2\). Consequently
\[
 \psi(t)=
 \begin{cases}
 v(t)\int_t^1 v(z)^{-2}\,dz,&0<t<1,\\
 -v(t)\int_{-\infty}^t v(z)^{-2}\,dz,&t<0 .
 \end{cases}
\]
This proves positivity and the claimed sizes, including cancellation of the logarithm at the lower endpoint. The model form on \(t<1\) equals \(\int\psi^2|(g/\psi)'|^2\) for compact profiles vanishing at 1 by integration by parts. This extends the two nonnegative endpoints to every intermediate \(q\) by affinity. If \(q>q_+\), cut off \(\psi\) for the upper endpoint near 1 and at large negative distance. The model energy at \(q_+\) tends to zero, whereas \(\int V\psi^2<0\) since \(q_+>0\) and the derivative energy is strictly positive. Here \(V\psi^2\) is absolutely integrable and the derivative energy on any fixed nonconstant interior portion bounds the full energy from below after subtraction of the potential. Thus a fixed compact test is strictly negative at \(q>q_+\). Scale it back with \(r\to0\) in (6). For \(q<q_-\), already \(r=0\) gives negativity by Hardy sharpness: take \(\sqrt{x}\) times a slowly tapered bump in \(\log x\) supported on \(x>0\), then shrink its support by dilation to remove lower-order errors.

### Uniformity and the upper endpoint

At \(r=0,\ q=q_-\) use the Hardy ground state \(\sqrt{|x|}\) on each half. With \(y=|x|\) and \(g=\sqrt y\,u\), one has
\(\int_0^\rho u^2dy\le\rho\int_0^\rho y|u'|^2dy\)
by integration from \(\rho\), Cauchy with weight \(y\), and integration of \(\log(\rho/y)\). This absorbs the error potential \(O(1/|x|)\). All larger \(q\) only improve this bound at \(r=0\).

If \(|r|\ge C_0\rho\), choose \(C_0\) large enough that the potential bound \(O(1+C_0^{-p}\rho^{-2})\) is absorbed by interval Poincaré. Otherwise after scaling to \(t\), put \(L=1+\rho/|r|\). The scaled error from (6) on the supported part is \(O(|r|/|t-1|)\). At \(q_-\) and \(t>1\) use the Hardy ground state above with \(y=t-1\) and length \(L\). On \(t<1\), let \(y=1-t,\ g=\psi u\) for the lower endpoint. Then \(\psi^2\) is comparable to \(w(y)=\min(y^2,y)\), and
\[
 \int_0^L\frac{w(y)}{y} |u|^2dy
 \le C L \int_0^L w(y)|u'|^2dy .
\]
Indeed \(u(L)=0\). Integrate the Cauchy bound with factor \(\int_y^L w^{-1}\), which is at most \(1/y+\log L\) for \(y<1\) and equals \(\log(L/y)\) otherwise. Thus the error costs \(O(|r| L)=O(\rho)\) times the model energy at \(q_-\). For any fixed \(q\in[q_-,q_+)\), a positive fraction of that energy remains by interpolation, proving uniform nonnegativity.

At \(q=q_+\) and \(Q'(0)\ne0\), use the upper-endpoint ground state on \(t<1\), cutting off at distances \(R\) to \(2R\) on the negative side, with \(R=|r|^{-1/2}\). The cutoff energy is \(O(R^{-2p})=o(|r|)\). The rescaled perturbation divided by \(r\) converges in the integral to
\[
 Q'(0)\int_{-\infty}^1 t V(t)\psi(t)^2dt ,
\]
by domination with \(C(1+|1-t|^{-1})\psi^2\). This integral before its coefficient is strictly negative since \(p\) is odd. Choose the sign of \(r\) accordingly. Taper near the simple root at fixed \(r\) at vanishing cost. The resulting supported tests shrink to the given row.

For completeness at \(q=q_+\), including \(Q'(0)=0\), the following exact criterion involves two scalar ordinary differential equations. Use arbitrarily small collar radii \(\rho\) and signed \(0<|r|\le C_0\rho\) as above. Put \(l=\rho/|r|\), \(b_0=\min(1,l)\). In the scaled equation
\[
 -g''+\big(r^2 U(rt)+Q(rt)V(t)\big)g=0 \tag{7}
\]
solve on \((-l,0)\) and \((0,b_0)\) with outer endpoint values zero and common value one at zero. Then arbitrarily local negative tests exist exactly if
\(g'(0^-)-g'(0^+)<0\)
for some such \(r\) at arbitrarily small \(\rho\).

In fact \(t>1\) is nonnegative by positivity of the principal potential and Poincaré for the bounded remainder, and the same holds on \(t<0\) for variations fixing the trace at zero. On \((0,1)\) the model with both endpoint traces zero dominates a positive multiple of the derivative energy. The positive solution \(t(1-t^p)\) gives nonnegativity at coefficient \(p(p+1)>q_+\) by the ground state identity, so interpolate with coefficient zero. For \(b_0<1\) extend variations by zero. The error term is absorbed by Cauchy from the zero at 1. Hence both minimizers exist uniquely by coercivity with fixed traces, since the potential pairing is continuous there by the same bound. They solve (7) in the interior. The sum of their energies equals the stated derivative difference by pairing with a smooth trace lift supported near zero, so it controls the sign of the whole form. Piecewise \(H^1\) tests at this fixed \(r\) can be approximated by smooth tests vanishing near the root and support endpoints, using the zero traces there and continuity of the simple-pole potential. This proves the criterion. It does not express every possible higher-order cancellation by a finite list of jets.
