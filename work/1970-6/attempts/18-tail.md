# [1970-6](../../../catalog/1970/1970-6.json) · Odd angular tails at low frequency

29 December 2026. Candidate computer-assisted lemma for the remaining odd sector, using the angular conventions of [16-symmetric](16-symmetric.md), the sharp frame of [16-axis](16-axis.md), and the position moments of [16-pair](16-pair.md). This estimate is designed for the low-mode separation proposed by reviewer 20. It does not handle the positive first resonance.

Put \(R=\pi/(2\omega)\in[3.925,24.2]\), \(a=|H|/2,\ H=\cos x+\cos y\), \(K\) the quarter period, \(E=-aK_a,\ m=Ka/E\). For one order \(j\), put \(u=h_j,\ P=jR\), assuming \(h\in H^1\) and the trace \(u(P)=0\). In each of the rows below
\[
\int_{K_0}^{P} m\frac K{P-K}|u|^2\,dK
 \le\int_{K_0}^{P}m\left(\frac cR|u|^2+D|u'|^2\right)dK .
\tag{1}
\]

| Order | \(K_0\) | \(c\) | \(D\) |
|---|---|---|---|
|3|4|3.55| \(\eta K^3/d\), with \(\eta=.10,.079,.06\) on successive intervals cut at 10,16, and \(d=3.82,3.5,3.35\) cut at 5,6 |
|7,11,15,…| \(1.46j\) |3.55| \(.8 K^3/(3.5j^2)\) |
|5,9,13,…|4|2.8| \(.10K^2/2.20\) below 8, \(.14 K^2/2.005\) above |

Below \(K_0\) keep the actual multiplier, which is also bounded by \(c/R\). Above \(P\) it is negative. The first two rows together use at most .10 of the physical gradient on \(K\ge4\). The last row uses only the diagonal radial energy for those orders, with fractions .10 and .14 respectively.

## Converting derivative costs

Write \(m'/m=1/K-G\), so \(G=1/E-aE_a/E^2\ge1\). From [19-high-frequency](19-high-frequency.md), \(1-E\le a^2K/2,\ -aE_a\le a^2K\). At \(K=4,5,6,8\) the respective upper bounds for \(a\) are \(.0736,.0271,.010,.00135\), checked by six arithmetic-geometric mean iterations starting at \(1,a_{\rm upper}\), whose smaller output exceeds \(\pi/(2K)\). Also \(a_K=-a/E\le-a\). Consequently \(G\le1.04,1.008,1.001\) starting at \(4,5,8\) respectively. The reciprocal radial metric \(2a^2/((1-a^2)E^2)+2/K^2\) of [16-axis](16-axis.md) is bounded by \(2.20/K^2,2.005/K^2\) starting at 4,8. This proves the last conversion.

For the others let \(Y(K,\theta)\) be physical position. We claim \(K^3\overline{|Y_K|^2}\le d\), with the bar denoting angular mean. Indeed set \(B=\pi/2,\ A=1-a^2,\ t=BK(\sqrt A)/K\), with the complementary modulus convention of [16-pair](16-pair.md). Its constant moment formula, dividing by \(E^2\) for the change from \(-\log a\) to \(K\), gives
\[
 K^3\overline{|Y_K|^2}=\frac{B^4}{K(AE)^2}\sum_{n>0,\ n\ {\rm odd}} f(nt),
 \qquad f(s)=8\,{\rm sech}^2s\,\tanh^2s.
\]
For \(b={\rm sech}^2\), \(f=(4b''+8b)/3\), and \(\widehat b(\xi)=\pi\xi/\sinh(\pi\xi/2)\) by the beta integral after \(v=e^{2s}\). Poisson summation on the shifted lattice gives the sum as
\((\widehat f(0)+2\sum_{l\ge1}(-1)^l\widehat f(l\pi/t))/(4t)\).
For \(\xi\ge5\), \((\xi^2-2)\xi/\sinh(\pi\xi/2)\) decreases by logarithmic differentiation. Thus with \(x=\pi/t\) the desired moment is bounded by
\[
 \frac{\pi^2}{3(AE)^2}\left(1+(x^2-2)\frac{\pi x/2}{\sinh(\pi x/2)}\right).
\]
Here \(B^2/K\le t\le(B^2/K)(1+a^2/(4A))\) by the complete integral power series. Also
\(AE=\int_0^{\pi/2}\sqrt{\cos^2s+a^2\sin^2s}\,ds-a^2 K
=1+\int_0^a y(K(y)-E(y))\,dy-a^2K\).
Since \(K(y)\ge K(a)+(\pi/4)\log(a/y)\) on that interval, \(AE\ge1-a^2(K+.61)/2\). Substitution of the three left endpoints 4,5,6 and upper bounds for \(a\) gives \(x\ge5.086,6.365,7.639\) respectively and moment bounds \(3.811,3.421,3.321\) (one can use \(3.1415926<\pi<3.1415927\) and 16 positive terms for sinh).

Cauchy gives \(|h'_j|^2\le\overline{|Y_K|^2}\,\overline{|\nabla h|^2}\). Below 10 only order 3 enters, below 16 at most 3 and 7 enter, and \(\sum_{l\ge0}.8/(7+4l)^2<.0383\) by 100 terms and integral comparison. This proves the first two conversions.

## Flux comparison

A piecewise smooth real \(z\) starting at zero with only downward jumps suffices if \(z=O(1/(P-K))\) at the right end and
\[
 z'\le c/R-K/(P-K)+(G-1/K)z-z^2/D .
\tag{2}
\]
Indeed subtract \((mz|u|^2)'\) on each piece from the difference in (1) and complete the square. The endpoint vanishes since \(|u|^2/(P-K)\le\int_K^P|u'|^2\). For \(D\) proportional to \(K^r\), the terminal choice \(z=D(\beta-1/(P-K))\) with constant \(\beta\) has residual in (2)
\[
 c/R+D\beta(G-(r+1)/K-\beta)+
 \frac{D(2\beta-G+(r+1)/K)-K}{P-K}.
\tag{3}
\]

For \(j=7,11,\ldots\), use \(x=K/j,\ D=d_*jx^3,\ d_*=8/35\), \(z=D\lambda(x)\). Up to \(x=3\) use \(0\le\lambda\le1\). It suffices that
\[
 \lambda_x\le \frac{3.55/R-x/(R-x)}{d_*x^3}+(7-4/x)\lambda-7\lambda^2 .
\]
The numerator is concave in \(1/R\) and decreasing in \(x\). The [exact script](../experiments/18-tail.py) constructs a continuous piecewise affine lower solution from 0 to .66 on steps of .001, bounding the numerator at both frequency endpoints and the right mesh endpoint, the denominator by the adverse endpoint for its sign, and the concave quadratic by its two endpoint values with the left \(x\). Then switch down to (3) with \(\beta=.66\). The middle term is at least \(d_* x^3(.34\cdot7-4/x).66>4.2\), and the last term is at least \((.319d_*x^3-x)/(R-x)\). Its numerator is increasing, at least \(-1.04,-.38,0\) starting at \(3,3.5,3.71\), respectively. Thus the residual is positive.

For the first and last rows work with \(A_*=Pz\). Use \(\gamma=10.65,14\) respectively, so \(Pc/R\ge\gamma\). In the first row if \(P\ge16\) reduce \(\eta\) to .06 throughout \(K\ge10\). For \(P\ge T\) and \(K<T\) it suffices that
\[
 A_*'\le\gamma-\frac{KT}{T-K}+(G-1/K)A_*-\frac{A_*^2}{DT}.
\tag{4}
\]
The script propagates from zero at 4 in steps \(1/n\), using \(n=1024,256,64\) cut at \(T=12,20\). On a step \([k,v]\) it evaluates the right side with \(K=v\) in the fraction, \(D=D(k+)\), and the linear coefficient \(1-1/k\) for nonnegative arguments or \(G_{\max}-1/v\) for negative ones. These give a concave lower bound, so checking both values of the affine interpolant suffices. All calculations use integers and rational numbers. In particular each term scaled by \(10^{12}\) is rounded down before comparison with the exact slope.

Starting at \(T=11.775,19.625\) respectively and until 80, propagate to \(k_*=\lceil n(T-.15)\rceil/n\), switching there to (3) with \(\beta=.68,.81\) respectively. Each step covers all \(T\le P\le U\) by testing \(A_*(k_*)\ge U D(k_*)(\beta-1/(U-k_*))\), whose right side increases with \(U\). The next \(T\) is \(U\), avoiding straddling 16 in the first row. The script returns 19 and 65 intervals. For the last row \(K\ge19.35\), so \(.19>3/K\) and \(.619K+3>2.005/.14\). For order 3 and \(P\le16\), \(K\ge11.45\) and
\[
 .359+4/12.5-3.35/(.079\cdot11.45^2)
 >.68(4/11.45-.32)\,4.55 .
\]
This suffices up to 12.5. Above 12.5 both terms are nonnegative since \(.359>3.35/(.079\cdot12.5^2)\). For \(P\ge16\) the switch is above 15.8, and \(.359>3.35/(.06\cdot15.8^2)\).

Finally for \(P\ge80\) propagate (4) at \(T=80\) to 40, where the script checks \(A_*\ge.8KD\). Switch down to (3) with variable \(\beta=.8K/P\), subtracting \(D\beta'\) from its residual. With \(x=K/P\) the residual times \((P-K)/D\) is at least
\[
 .8(1-x)(K(1-.8x)-(r+2))+1.6x-1.001+(r+1)/K-K/D.
\]
The first two terms sum to at least 1.6 since \(K\ge40,\ r\le3\). Both choices give \(K/D<.36\). This finishes (1).
