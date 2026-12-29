# [1970-6](../../../catalog/1970/1970-6.json) · All negative angular orders for frequencies at least one

29 December 2026. Candidate estimate for the equal first modes.
Use [16's diagonal metric](16-diagonal.md) and
[frequency convention](16-symmetric.md). I checked the frame estimate
independently, in particular the time derivative of the tangential
coefficient, the two zero endpoints of q and the use of convexity in
the squared angle variable. Here it suffices to use the weaker metric
\[
 R^{-1}=a/((1-a)E^2)+2/K^2,\quad E=-a K_a,\quad
 T=(K_0/K)^2/(2(1-a^2)),\quad m=Ka/E,\quad K_0=\pi/2 .
\]
A prime below denotes differentiation in K.

**Claim.** For every negative angular order \(n=-j\), \(j\ge1\),
and temporal frequency \(\omega\ge1\), the following holds for
\(u=h_n\) of any smooth output:
\[
 \int_{K_0}^\infty (R|u'|^2+j^2 T |u|^2)m\,dK
 \ge\int_{K_0}^\infty\frac{jK_0}{jK_0+\omega K}|u|^2m\,dK .
\]
This controls the negative-order part of the subtracted potential in
[Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6).
It leaves the positive orders, particularly their resonances, to a
separate argument. No sign is claimed here below unit frequency.

## A square with bounded coefficient

Put \(b=0.33+0.06a\). It suffices to show
\[
 T-b^2/R\ge0,\qquad T-b^2/R-(mb)'/m\ge K_0/(K_0+K). \tag{1}
\]
Indeed integrate \(R|u'-jb u/R|^2\) against m. The integrated
boundary term vanishes because u tends to zero at the center for
nonzero angular order, while m tends to zero at infinity and u is
bounded. The integrals are finite by the metric estimate and the
first inequality of (1). Thus the left side of the claim dominates
the integral with multiplier
\(j^2(T-b^2/R)-j(mb)'/m\), at least
\(jK_0/(K_0+K)\). The first inequality follows from
\[
 b^2(a(1+a)K^2/E^2+2(1-a^2))\le 0.39^2\cdot8<K_0^2/2
\]
using \(K\sqrt a\le K_0\), \(E\ge\pi/4\).

## Verification of the second inequality

Multiplying the difference by \(1-a^2\) gives
\[
 G=\tfrac12(K_0/K)^2
 +(1-a^2)\left(\frac{b+0.06a}{E}-\frac bK
 -2(b/K)^2-\frac{K_0}{K_0+K}\right)
 +\frac{ba^2(K-2E)-b^2a(1+a)}{E^2}.
\]
Indeed \(m'/m=1/K-1/E+a E_a/E^2\) and
\(-aE_a=a^2(K-2E)/(1-a^2)\), the latter by integrating the derivative
of \(\sin v\cos v/(\cos^2v+a^2\sin^2v)^{1/2}\) over the quarter
interval. In particular \(K\ge2E\).
For \(a\le0.01\), integrating \(E\ge\pi/4\) gives
\(K\ge K_0+(\pi/4)\log100>5\). Hence
\[
 G\ge 0.9999\left(0.33-0.331/5-2(0.331/5)^2-
 1.571/(1.571+5)\right)-(0.331/0.785)^2\cdot0.0101>0 .
\]

For the rest here is a finite rational certificate with a
[standalone reproduction](../experiments/19-negative.py). On each
\([x,y]=[i/500,(i+1)/500]\), \(5\le i<500\), enclose K and E by
\([l,r]\), \([e,f]\) respectively. Use \(k_-=1.57079\),
\(k_+=1.57080\) to enclose \(K_0\).
For depth zero use \([k_-,k_+/x]\) and \([k_-/2,1]\). For positive
depth apply the same procedure one level lower to the image under
\(t(a)=2\sqrt a/(1+a)\), rounding its left endpoint down to a
multiple of \(10^{-5}\) and its right endpoint to the next such
multiple, capped at one. The exact recurrences are
\[
 K(a)=2K(t)/(1+a),\qquad
 E(a)=K(a)a/(1+a)+E(t)(1-a)/(1+a)^2.
\]
These follow from the first arithmetic-geometric mean iteration and
differentiation. Since t is increasing, substituting the appropriate
endpoints in each positive factor encloses both functions. The
rounding uses only integer square roots of rational floors.

At depth three write \(b_x=b(x), b_y=b(y)\). The least of the 495
rational numbers
\[
 \tfrac12(k_-/r)^2+
 (1-y^2)(b_x+0.06x)/f
 -(1-x^2)(b_y/l+2(b_y/l)^2+k_+/(k_++l))
 +b_x x^2\max(0,l-2f)/f^2-(b_y/e)^2y(1+y)
\]
occurs at \(i=499\) and exceeds \(1/1000\). Each is a lower bound
for G throughout its interval. This proves (1).
The preliminary floating-point search suggested a linear b. The
certificate uses only the stated rational operations and integer
square roots. Run with Python 3 from this directory using
`python3 ../experiments/19-negative.py`.

## Exterior with a free inner boundary when j is at least three

For \(0.70\le\omega\le1\), set \(K_1=K_0/\omega\) and consider
only the interval \(K\ge K_1\). For all \(j\ge3\) the claimed
integral comparison holds on this interval **with no endpoint charge**
at \(K_1\), even for arbitrary output traces. Indeed set
\[
 u_*=K-K_1,\quad \eta=u_* /(1+u_*),\quad B=0.39 j\eta .
\]
Use the square with coefficient \(B/R\) in place of \(jb/R\).
The lower endpoint term is zero because B vanishes there. Again
\(T-0.39^2/R\ge0\). Thus the resulting multiplier
\[
 j^2 T-B^2/R-B'-(m'/m)B
 \ge j^2 T(1-\eta^2)+0.39j\big(\eta(1-1/K)-\eta'\big)
\]
is bounded below by \(j/3\) times the right side for \(j=3\).
The required potential grows at most by this factor too. Write
\(x=u_*\), \(A=2.25+x\), \(D=1.5+x\), \(C=1+x\), \(F=4+0.44x\).
Since \(D\le K\le A\), \(9T\ge11/A^2\) and
\(3K_0/(3K_0+\omega K)\le3/F\), it remains to check
\[
 \frac{11(1+2x)}{A^2 C^2}+\frac{1.17x(D-1)}{CD}
 -\frac{1.17}{C^2}-\frac3F\ge0 .
\]
After multiplication by \(A^2 C^2 DF\), the coefficients in
ascending powers are bounded below by
\((7,54,8,-10,9,4,0.5)\). The terms of orders two through four
are nonnegative together by the negative quadratic discriminant.

In fact on the full interval all \(j\ge3\) work at **every**
nonnegative frequency. Take the constant \(B=0.39j\). From
\(E\ge (\pi/4)(1+(1-a^2)/8)\) by the binomial lower bound in the
integral for E, and \((1+z/8)^{-2}\le 1-0.2z\) for \(0\le z\le1\)
by convexity, we obtain
\[
 K^2(T-0.39^2/R)\ge
 0.6084/(1+a)+0.12168(1+a)-0.3042\ge0.24336 .
\]
Consequently the multiplier is at least
\(0.24336 j^2/K^2+0.39 j(1-1/K)\ge
1.17-0.39^2/(4\cdot0.24336)>1\), covering the potential.

## Lower cutoffs for the two remaining negative orders

Using the actual R of [the diagonal bound](16-diagonal.md), namely
\[
 R^{-1}=\frac a{(1-a)E^2}
 +\max\left\{\frac{32}{25K^2},\frac2{K^2}-\frac a{2E^2}\right\},
\]
the full interval comparison holds for \(j=1,\ \omega\ge0.8\)
and for \(j=2,\ \omega\ge0.2\). In particular it covers
\(\omega\ge0.95\) for the first order without any support restriction.
The following is a second rational certificate. It does not use
the first certificate to prove either assertion.

Set \(s=(K-K_0)/(K+K_0)\),
\[
 B_1=(3905+126s-6390s^2+2490s^3)/10000,\qquad B_2=0.78,
 \qquad \sigma_1=0.8,\quad\sigma_2=0.1.
\]
Use the square with coefficient \(B_j/R\); the endpoint term still
vanishes since these coefficients' numerators are bounded. It suffices
to check positivity of
\[
 (1-a^2)\left(j^2T-B_j^2/R-(m'/m)B_j-B_j'
 -\frac{1-s}{1-s+\sigma_j(1+s)}\right).
\]
The potential here is taken at the lowest frequency for each j.
To reproduce the check use
`python3 ../experiments/19-negative-band.py` from this directory.
The [script](../experiments/19-negative-band.py) uses rational arithmetic
and integer square roots. Floating-point optimization of a polynomial
trial supplied only the choice of coefficients.

On \([10^{-4},1]\) in a bisect intervals until the following
lower bounds are both positive, rejecting if depth 40 is insufficient.
Use the preceding Landen enclosure with depth five and rounding unit
\(10^{-9}\), now using \(1.570796326<K_0<1.570796327\). On
\(0<a\le10^{-4}\) instead take the entire range for a and bisect
\(0.65\le s\le1\), using
\(1/K=(1-s)/(K_0(1+s))\), \(\pi/4\le E\le1\). This covers the tail
since \(K\ge K_0+(\pi/4)\log(10^4)>8\).

In both cases, with \([x,y],[l,r],[e,f],[z,w]\) enclosing
\(a,1/K,E,s\), let \(p=1-y^2,q=1-x^2\). Bounds from below for
\((1-a^2)T\) and \(-(1-a^2)m'/m\) are respectively
\[
 P=(k_-l)^2/2,\qquad Q=p/f+x^2\max(0,1/r-2f)/f^2-qr .
\]
Use the new lower bound \(k_-\) for \(K_0\). A bound from above
for \((1-a^2)/R\) is
\[
 y(1+y)/e^2 + q\max(1.28r^2,2r^2-x/(2f^2)).
\]
Enclose each polynomial term in \(B_j\) separately. Bisect if the
resulting lower bound is not positive. Otherwise take the smaller
endpoint product with Q, and the upper bound for the square.
For \((1-a^2)B_1'\) multiply the upper bound for the polynomial
derivative by the upper or lower endpoint of
\((1-a^2)(1-s)^2/(2K_0)\) according as that derivative bound is
positive or nonpositive. Finally the subtracted potential is largest
at z and is multiplied by q for the lower estimate. Including the additional sharp frame test below gives 4403
accepted intervals on the main range and 287 on the tail, with no
unresolved leaves. The candidate proof does not address all frequencies
below these thresholds.

## First negative order with the sharp axis bound

With the stronger radial coefficient
\[
 R^{-1}=2a^2/((1-a^2)E^2)+2/K^2
\]
the same argument gives the first negative order from
\(\omega=0.74\) upward. This statement uses the sharp frame
bound as a separate hypothesis. Set \(t=1-K_0/K\) and take
\[
 B=(3925+220t+40t^2-4100t^3)/10000.
\]
The preceding script checks this third inequality concurrently.
Use \([\max(0,1-k_+r),1-k_-l]\) for t, the same termwise
polynomial bounds, and \(t'=K_0/K^2\). The upper bound on
\((1-a^2)/R\) becomes \(2y^2/e^2+2qr^2\) and the upper bound
for the potential becomes \(k_+r/(k_+r+0.74)\), multiplied by q
as before. No endpoint charge appears because B is bounded.
The numerical search suggested a cutoff near 0.73, but this proof
only certifies 0.74.
