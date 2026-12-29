# [1970-6](../../../catalog/1970/1970-6.json) · Damped wedge and a physical finite test

29 December 2026. **Candidate computer-assisted proof for audit.** The target is the full inversion-odd class at equal amplitudes, with \(R=\pi/(2\omega)\in[3.9269,24]\). The finite comparisons below use explicit error allowances and are subject to independent arithmetic review. The temporal form and underlying index reference are in [19-odd-low](19-odd-low.md). I use that note's real subspace, signs, area normalization, \(K,p,a,g,d\mu\) and \(h=u+i v\) throughout. Neither cell is allowed to vary independently at the seam.

## Low frequencies in physical space

For \(0\le i,j<N\) take the quadrant-orthonormal real basis vectors
\[
 2\cos((2i+1)s)\sin((2j+1)t),\qquad
 i_{\rm complex}\,d_j\sin((2i+2)s)\cos(2jt),
 \qquad d_0=\sqrt2,\ d_{j>0}=2 .
\]
Their physical eigenvalues \(J\) are half the sum of the squared frequencies. Write \(h=h_L+h_H\) retaining this rectangle in both real components. All omitted eigenvalues are at least \(2N^2\). Denote by \(A,B\) the two retained constant-index coefficients (eigenvalues 1 and 2). Write
\[
 T_n(h)=K^{-1}\int_0^K(u\sin n\theta+v\cos n\theta)\,d\tau
\]
for odd signed \(n\), so that the corresponding angular coefficient is \(i T_n\). In particular \(T_1(h)|_{K=R}=0\).

## Damped trace

At the resonant level use the L-shaped wedge of [19-odd-low](19-odd-low.md), in physical length rather than log length. Put \(y=\arcsin(a/\sin z)\), \(z_0=\arcsin\sqrt a\), \(z_0\le z\le p\), and \(\theta=(p/R)\int_z^p(\sin^2 w-a^2)^{-1/2}dw\). For fixed \(z\), trace the segments from \(s=p,t=p-z\) via \(s=t=p-z\) to \(s=p-z,t=p\). The two observations have distances \(y,2z-y\) along this path. Both components vanish at the starting point. For \(k>0\) the reproducing kernel for the path energy \(\int(|f'|^2+k^2|f|^2)\) is
\[
 G(x,w)=\frac{\sinh(k\min(x,w))\cosh(k(2z-\max(x,w)))}{k\cosh(2kz)} .
\]
Indeed \(G\) vanishes at zero, has zero derivative at the far end, solves the homogeneous equation off the source and has derivative jump \(-1\). The two observation weights for the real component are \(\sin\theta,\cos\theta\), reversed on the imaginary component. Thus the dual squared norm summed over components is \(G(y,y)+G(2z-y,2z-y)+2\sin(2\theta)G(y,2z-y)\). Integrating the path energies in \(dz\) uses a single Cartesian derivative and the mass at most once per point. Cauchy–Schwarz proves
\[
 |T_1(h)|^2_{K=R}\le W(D(h)+k^2\|h\|^2/2),\qquad
 W=\frac{2p^2}{R^2}\int_{z_0}^p
 \frac{\tanh(2kz)+\sin(2\theta)\sinh(2ky)/\cosh(2kz)}
 {k(\sin^2 z-a^2)}\,dz .
\]
Here \(D=\|\nabla\cdot\|^2\). The essential gain comes by subtracting **all** retained squared dual coefficients. If \(l\) is the retained row \(T_1|_{K=R}\) then the high squared dual norm is at most
\[
 V=W-\sum_{i\ \mathrm{retained}} l_i^2/(J_i+k^2/2).
\]
This uses orthogonal decomposition in the torus energy with mass. It requires no orthogonality in the path energy.

## Matrix to certify

Use the following estimates for the angular multipliers and collars, from 18 and 19 as detailed below. Write \(b_n=K/(nR-K)\). Replace these by \(d_n\), defined as follows.
* For \(n=1\) keep \(b_1\) up to \(K=.95R\), use zero on the inner collar to \(R\), and use \(\max(-40,b_1)\) thereafter.
* For \(n=-1,-3\) keep \(b_n\). For \(n=3\) keep it up to \(K=4\). Use \(c=3.55/R\) everywhere else.

The required upper error on the integrated potential is
\[
 \sum_n\int (b_n-d_n)|T_n(h)|^2\,d\mu
 \le .15D(h-AP-Bq)+.006A^2+.016 B^2 .
\]
Here \(P,q\) are the two constant-index vectors. The derivative estimates are to be applied separately in each of the two residues modulo four. If their form costs at most \(\eta D\) pointwise radially on a remainder, use
\(|x+y|^2\le(.15/\eta)|x|^2+[.15/(.15-\eta)]|y|^2\)
with \(y\) the \(AP+Bq\) part.

Let \(Y>20\), \(f(x)=Yx/(Y-x)\), \(C=f(c)\), and \(t_n(K)\) the retained real row of \(T_n\). For every \(d=d_n<Y\) one has \(d(x+y)^2\le f(d)x^2+Y y^2\) by squaring, including negative \(d\). Apply to the low and high components, and sum by Parseval. The high part now has
\[
 .85 D(h_H)-(1+Y)\|h_H\|^2\ge
 b(D(h_H)+k^2\|h_H\|^2/2),\quad
 b=\frac{.85-(1+Y)/(2N^2)}{1+k^2/(4N^2)}.
\]
Thus, for \(b>0\), the zero resonance and damped trace give the following sufficient matrix inequality in the retained space.
\[
 \operatorname{diag}(.85 J-1-C)+.144 e_Ae_A^t+.284 e_B e_B^t
 +\frac{b}{V}l^t l
 -\sum_{n=\pm1,\pm3}\int(f(d_n)-C)t_n^t t_n\,d\mu>0.
\]
An upper bound for \(V\) can be substituted. These are sufficient inequalities, with no converse claimed.

## Costs and strictness

Use the [angular tail comparison](18-tail.md) and [first collar and gradient lemma](19-low-gradient.md) for \(H^1\) inputs with zero trace at every regular positive resonance. The rows in 18 are applied to the positive odd orders above one. For \(j=7,11,\ldots\), the multiplier before the stated cutoff is at most \(1.46/(R-1.46)\le c\). For \(j=5,9,\ldots\) before 4 it is at most \(4/(5R-4)\le c\). Use the smaller first-collar weight with denominator 2.30 for \(R\le4.7\), then 2.12. This is part of the **radial** diagonal metric of the \(1\bmod4\) class, so the same pointwise fraction \(\eta=.10\) below 8 and \(.14\) thereafter pays for that order and \(j=5,9,\ldots\) together. The \(3\bmod4\) class uses the full metric with fraction at most .10 by 18. The two classes are orthogonal under quarter turns at each radius, even though the reflection seam constraint ties their values. Hence the Young inequality above and the profile estimate in 19 give exactly the proposed error on \(AP+Bq\) and its remainder. Infinite sums of the adverse **positive** pieces are controlled by summing the nonnegative right sides, using Parseval and the gradient bounds. If the signed form is not assumed integrable, first cap its favorable pieces as above. This proves the lower bound also with extended positive value. With no retained part the strict gradient gap \(b>0\) suffices by itself.

## Reproducible finite comparison

Run this script in a Python environment with NumPy, IEEE binary64, ordinary scalar arithmetic and binary64 dot products. The [damped upper bound](../experiments/19-damped.py) is imported from the same directory. Run the independent preliminary checks in 18 and 19 as well.

    python3 work/1970-6/experiments/20-trace.py

The [script](../experiments/20-trace.py) uses \(N=20,\ Y=110\), and accepted 314 frequency intervals, with upper \(R\) endpoints grouped as follows.

| Endpoint | 4.25 | 5 | 6 | 8 | 10 | 12 | 16 | 20 | 24 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Count | 65 | 75 | 40 | 40 | 20 | 16 | 25 | 19 | 14 |

Below, \(r,s\) denote the lower and upper endpoints of a frequency interval in \(R\), not physical coordinates. The script treats its binary64 endpoints as exact, with successive intervals sharing their endpoint. The lower endpoint is below \(5\pi/4\). The estimates of 18 and 19 are used on this range (the binary value 3.9269 may equally be lifted to the decimal endpoint by restricting the first interval). Scale the retained unknown by \(\sqrt{J_i}\), writing \(x_i=\sqrt{J_i}(h_L)_i\). All row norms below are Euclidean in these scaled coordinates. Use \(C=f(3.55/r)\) and the new upper envelopes for \(d_n\) given below. This is a fresh application of the scalar inequalities, so there is no need to compare signed differences with varying \(C\).

### Independent variable and quadrature

Use \(t=p K(\sqrt{1-a^2})/K(a)\), \(u=\log t\) just for the computation. For theta constants \(A=\vartheta_3(e^{-2t}), B=\vartheta_4(e^{-2t})\), [20-schur §1](20-schur.md) gives
\[
 K=p A^2,\quad a=B^2/A^2,\quad
 |d\mu/du|=(t/p)B^2(A^4-B^4).
\]
Indeed \(dt/d(-\log a)=-g^2/(1-a^2)\). For the orbit coordinates \((s_{\rm phys},t_{\rm phys})\) at normalized angle \(\theta\) use
\[
 t_{\rm phys}=\sum_{m>0\ {\rm odd}}\frac{2\sin(m\theta)}{m\cosh(mt)},
 \qquad s_{\rm phys}=t_{\rm phys}(\theta+\pi/2).
\]
On these physical positions evaluate the displayed basis functions and multiply by the required sines and cosines. Their full-period averages agree with the quadrant averages by reflection parity. Negating \(n\) reverses the real-component row and preserves the imaginary-component row.

Use \(-2.36\le u\le2.60\). At the left \(K\ge p^2/e^{-2.36}>26\) by the complementary theta formula, and at the right \(K<1.571\) by the defining theta series. Outside this range every correction \(f(d_n)-C\) is nonpositive, including the positive first order on the central side by \(1.571/(r-1.571)\le3.55/r\). Dropping those corrections is safe.

Take \(s/r<1.016\). For \(n=-1,-3\) use \(b_n\) at \(s\). In increasing \(K\) the first-order upper envelope is
\[
 \frac K{r-K},\quad 0,\quad -39.99,\quad -\frac K{K-r}.
\]
The switches are at \(K=.95s,\ s,\ 40r/39\), displaced slightly toward **larger** \(K\). For \(n=3\) use \(K/(3r-K)\) up to 4, displaced slightly toward **smaller** \(K\), then \(3.55/r\). These give upper bounds by monotonicity. In particular the displacement at \(40r/39\) increases \(K\) by relative at most \(2\cdot10^{-8}\), keeping \(K/(K-r)>39.99\) until that switch. All displacements use \(10^{-8}\) added or subtracted in \(u\) after 32 bisections. To check the direction, \(-1\le K_u/K<0\) by the series and \(K=(p^2/t)\vartheta_3(e^{-2p^2/t})^2\). Near the targets \(K>3.72\) gives \(t<.7\) by direct substitution at .7 and hence \(-K_u/K>.96\) by differentiating the complementary series. Thus even a relative \(10^{-10}\) error in \(K\) leaves bisection error below \(2\cdot10^{-9}\) in \(u\).

Use 124 panels of width .04. The code samples each row on 40 first-kind Chebyshev nodes per panel, then uses the cosine interpolation polynomial of degree 39. For each frequency band split panels again at the four switches. Integrate the **exact** analytic integrands on each resulting interval by an 84-point interpolatory rule at first-kind nodes, substituting the computed rows only at the nodes. Its weights in the code come by integrating \(T_j\) in normalized interval measure, giving zero for odd indices and \(1/(1-j^2)\) for even ones. The weights are positive (the sum of \(2/(j^2-1)\) over all positive even indices is one). The additional cuts use the same row polynomial as the parent panel.

Here are error details for these choices. For an analytic scalar, vector or matrix function bounded by \(M_0\) on the Bernstein ellipse of parameter \(\rho\), the cosine coefficients of positive degree \(j\) have norm at most \(2M_0\rho^{-j}\) by the Laurent series on the circle. Sampling on \(m\) first-kind nodes folds every higher cosine into one of magnitude at most one, or zero. Hence the degree \(m-1\) interpolation error and the normalized integration error are at most \(4M_0\rho^{-m+1}/(\rho-1)\).

* On the ellipse of parameter 3 for a width .04 panel, \(|\Im u|<.027\). Both position derivatives with respect to \(u\) are bounded by 2.1. Indeed with \(w=m e^u,\ v=\Re w\), \(|\Im w|\le .028v\), so \(|\cosh w|\ge .999\cosh v,\ |\tanh w|\le1.002\). Sum \(4.02|e^u|e^{-v}\) over the positive odd integers using \(2\sinh(\Re e^u)\ge2\Re e^u\). Both imaginary parts are therefore below .057. Every scaled row has norm below \(8e^{80(.057)}<800\) by \(\sum 1/J_i<16\), checked directly. The interpolation error is below \(10^{-14}\).
* At real \(t\) the angular quadrature is a shifted trapezoidal rule with \(4n\) samples, using just the first quadrant. In \(|\Im\theta|\le .18 t\) each position has imaginary part at most \(.72t\sum_{m\ {\rm odd}>0}e^{-.82mt}<.44\). Thus even with the angular weight the row norm is below \(8e^{80(.44)+.54(13.5)}\). Only nonzero multiples of \(4n\) alias to the constant. Since \(nt>129\), their contribution is below \(10^{-18}\) by the same circle estimate. Omitting odd \(m\) past \(42/t_{\min}\) changes positions by less than \(10^{-16}\) by the geometric tail.
* For the 84-point rule take \(\rho=2\). Every ellipse point is at distance at most .015 of the integration segment. For complex \(u\), \(|K_u|\le K(\log\Re t)/\cos(\Im u)\) by termwise absolute values and the real derivative bound above. Along such a short segment this gives \(|\Delta K|<.016 K_{\rm real}\). For the first rational branch \(K_{\rm real} < .966r\), and for the last \(K_{\rm real}\ge40r/39\). The simplified coefficient \(f(K/(r-K))=K/(r-(1+1/Y)K)\) has modulus below 150 on either ellipse. The other coefficients have the same bound or better. The analytic density is bounded by \(2\cdot10^5\), since both theta constants have modulus at most \(1+\sqrt{\pi/(2\Re t)}<5.2\), or more sharply by the real theta constant at \(\Re t\) whose square is below 18 by the complementary formula at the smallest argument. Here \(|t|<14\). The previous row bound still holds. Even using \(4\cdot 800^2\cdot 151\cdot2\cdot10^5\) for the four outer products, summed quadrature error in operator norm is below \(10^{-9}\) after multiplication by total length 4.96.

### Compression and moving trace

Let \(U\) denote the block diagonal projection matrix stored as the two blocks named B in the code. Its first row in each component reads the constant-index coefficient. Other rows have zero there. A numerical SVD only proposes these rows. The code checks \(\|UU^t-I\|\) and projection residuals, independently of the quality of that algorithm. The retained observation rows in scaled coordinates are approximated by rows \(wU\) where \(w\) comes from the degree-39 interpolation of the projections. This works for either sign since \(U\) preserves the two components.

At the moving resonance let \(a_0\) be the compressed row at the midpoint of the enclosed \(u\)-interval. The script obtains \(e\) such that the true scaled row differs from \(a_0U\) by at most \(e\). It compares the midpoint row to both endpoint rows on each crossed panel and adds \(d^2 M_2/8\) for the deviation from linear interpolation on the normalized subinterval of length \(d\). Here
\[
 M_2=\sum_j\|\text{coefficient}_j\| (j^4-j^2)/3.
\]
Indeed \(T'_j=j\sin(j\theta)/\sin\theta\) in the argument \(\cos\theta\), a nonnegative combination of lower Chebyshev polynomials, so the same holds after differentiating twice. Its largest absolute value is thus bounded by \(T_j''(1)=(j^4-j^2)/3\). The code adds \(3\cdot10^{-6}\) for profile and evaluation errors. The subtracted squared norm in \(V\) is bounded from below using
\[
 \left(\max\left(0,\|a_0U\,\operatorname{diag}\sqrt{J_i/(J_i+k^2/2)}\|-e\right)\right)^2.
\]
An extra \(10^{-7}\) is added to the upper bound on \(V\). Denote the resulting bound by \(V_+\). With \(z=Ux\), completing a scalar square gives
\[
 b\,|l(h_L)|^2/V_+\ \ge\
 \frac{|a_0z|^2}{V_+/b+\tau}-\frac{e^2}{\tau}\|x\|^2,\qquad \tau=.75 e .
\]
In fact \(a_0z=l(h_L)+\delta\) with \(|\delta|\le e\|x\|\). This argument uses the positive upper bound directly and avoids dividing by a possibly vanishing exact trace residual.

Pay \(.002+e^2/\tau\) times \(\|x\|^2\) out of the diagonal, reserving .002 for the integral error. The two constant indices are kept unchanged by compression. On all other indices the resulting diagonal \(D_i=.85-.002-e^2/\tau-(1+C)/J_i\) exceeds .33 since \(J_i\ge4\), \(e<.025,\ C<.913\). For each component, minimizing over these coordinates with prescribed compressed coordinates gives the inverse of \(U_0D^{-1}U_0^t\) on this block, where \(U_0\) omits the constant row and column. This follows by orthogonal projection after scaling by \(D^{1/2}\). Add the rank-one matrix and subtract the quadrature in compressed dimensions. In taking the two signs together, the same-component blocks use the **sum** of coefficients and the off-diagonal block the **difference**. The final matrix has a checked Cholesky factor after subtracting .0002 times identity. This proves strict positivity when \(z\ne0\). When \(z=0\) and \(x\ne0\), strictness follows from the positive original diagonal on the nonconstant indices left after paying the errors.

### Arithmetic allowances

Here are explicit details for bounding numerical errors. They refer to the source with 40 interpolation nodes, 84 quadrature nodes, 98 proposed rows per nonconstant block, and 314 accepted bands. Assume correctly rounded binary64 basic operations and square root, no lower-precision dot products, ordinary multiply-add accumulation in any order, with or without fusion. SVD, matrix inverse and Cholesky outputs are used only as proposals. Use unit roundoff \(2^{-53}\). For a dot product of length \(m\le12000\) the absolute error is below \(3m\cdot10^{-16}\) times the sum of absolute products, by expanding the products of rounding factors. Allowing an extra \(10^{-280}\) for subnormal values would not change any bound below. All norms used to check matrices can be taken as Frobenius upper bounds on operator norms. For the flattened norm checks with as many as \(198^2\) nonnegative squared entries use the same product estimate with relative error \(1.2\cdot10^{-11}\), including the final square root.

1. The exponential helper evaluates the degree-18 Taylor polynomial on \([-.665,.665]\) and squares seven times. Its relative error is below \(3\cdot10^{-13}\) for exact supplied inputs. Indeed the Taylor remainder is below \(10^{-19}\), and the reduced Taylor sum is at least .51. Each intermediate sum is at most 1.96. Local absolute error in nesting level \(j\) is at most \(2^{-53}(1.97+2.63/j)\). Propagating with factors \(.665/j\) gives total absolute error below \(10^{-15}\) before the seven squares. The sine/cosine helper reduces by multiples of \(p\) and evaluates degree 21 and 20 on \([-.786,.786]\), whose remainders are below \(10^{-20}\). Its absolute error is below \(10^{-14}+6\cdot10^{-16}|x|\) at input \(x\), including reduction and \(|p-\pi/2|<10^{-16}\). Ordinary formation of the small base angles and the panel coordinates costs at most \(2\cdot10^{-14}\) in absolute value. In particular \(t\) changes by relative less than \(4\cdot10^{-13}\).
2. For profile generation, the position sums have absolute coefficient sum below 8 since \(4\sum_{m\ {\rm odd}>0} e^{-mt}/m=2\log((1+e^{-t})/(1-e^{-t}))\). They have fewer than 230 terms, with \(mt\le42e^{.04}+13.47<60\) for the retained terms. A sharper way to propagate parameter rounding is to vary \(t\) first, using the derivative bound 2.1 above, then estimate the exponential at that fixed \(t\). The rounded product \(mt\) changes by less than \(10^{-14}\), the relative error of \(4e^{-mt}/(m(1+e^{-2mt}))\) is below \(10^{-12}\), and the integer angular reduction modulo \(8n\) keeps trig arguments below \(4\pi\). Thus either position has absolute error below \(2\cdot10^{-11}\). Multiplication by frequencies at most 40 and averaging the products, with \(n<1400\) and basis amplitudes at most two, gives absolute error below \(5\cdot10^{-9}\) in a basis entry. After scaling, the row error is below \(2.1\cdot10^{-8}\) by \(\sum1/J_i<16\).
3. The row and orthogonality checks have raw tolerances \(10^{-10}\). For clarity, the approximation \(\widetilde X U^t U\) to a **computed** row \(\widetilde X\) of norm at most 8 uses dot products of lengths 400 and 98 per component, with proposed blocks of Frobenius norm below 10. The orthogonality check itself bounds each proposed row norm by 1.001, by considering its diagonal entry. Its matrix error from dot products is below \(2\cdot10^{-11}\). Hence \(\|U\|\le1+10^{-9}\). The stored projected rows, multiplied back by the exact proposed \(U\), differ from the computed original rows by less than \(10^{-9}\) including the last multiplication in the test. Together with item 2, the sampling error for the full rows is below \(2.3\cdot10^{-8}\). Interpolation magnifies this by at most \(\sqrt{80}\) since the cosine transformation has norm \(\sqrt{2/40}\) and evaluation uses 40 entries bounded by one. The interpolated profile hence has error below \(2.1\cdot10^{-7}\) before rounding its coefficients and evaluation.
4. The coefficient arrays per panel have Frobenius norm below 12 by the same transformation bound and the sampled row bound of 8. Formation of each cosine in the coefficient transform costs at most \(4\cdot10^{-13}\) including formation of the argument (at most \(39\pi\)). Thus the matrix error in the transform is below \(10^{-12}\), and the coefficient array error including dot products is below \(10^{-10}\). For evaluation at quadrature points and resonance endpoints the normalized argument changes by at most \(4\cdot10^{-13}\). Full panels use the cosine directly, and in split panels the rounded affine construction from binary endpoints and subsequent normalization by 50 have that accuracy. Treat the binary switch points and enlarged trace interval endpoints themselves as exact, and standard panel endpoints as rationals. Squaring a norm or exact equality with a panel endpoint is not used to determine a jump value. Each split part is assigned by its midpoint, separated from the cut by at least \(5\cdot10^{-11}\). The smallest distance of any full-panel Fejér node from a boundary exceeds \(3\cdot10^{-6}\). For the Chebyshev recurrence, local rounding perturbations propagate with factors at most \(j+1\) over \(j\) further steps, by the sine quotient for the second-kind polynomials. The argument variation costs at most \(j^2\) times the perturbation. These estimates still hold with a factor 1.001 if an endpoint is exceeded by \(4\cdot10^{-13}\), by the hyperbolic sine quotient. Thus every computed polynomial value to degree 39 is within \(10^{-9}\), using local arithmetic errors below \(10^{-15}\) and induction on the recurrence. This contributes less than \(10^{-7}\) in row norm. With interpolation, compression, coefficient transformation and evaluation combined, the full reconstructed rows at quadrature nodes differ from true full rows by less than \(10^{-6}\).

   For the resonance comparison use the **stored** coefficient arrays as exact polynomials, then add the preceding approximation error. For their chord error use the stored coefficient norms with direct rounding. Since \(M_2\le 12\sqrt{40}\cdot40^4/3\), a crude relative allowance alone could be wasteful. Instead for each nonnegative chord term already summed in the accepted bound (total below .025 per piece), relative rounding in the norm and sum is below \(10^{-11}\). An absolute \(10^{-13}\) perturbation of the normalized width contributes below \(10^{-10}\), since the checked \(d^2M_2/8<.025\) and \(M_2<7\cdot10^7\) give \(d M_2<3800\) (shared binary endpoints subtract exactly when close). Endpoint evaluations, the profile approximation, \(\|U\|\le1+10^{-9}\), and evaluation of the central row are therefore covered by \(3\cdot10^{-6}\). In the subtraction for \(V_+\), \(\|a_0\|<4\) and dot products have lengths below 800, so the extra \(10^{-7}\) covers rounding there by the product bound. Use the [separate arithmetic bound on the damped integral](19-low-gradient.md).
5. For the radial functions the terms omitted after index 16 in the theta sums have total below \(10^{-22}\) at \(t\ge.094\). Clipping exponents to 78 costs below \(10^{-30}\). With \(A=\vartheta_3(e^{-2t})\) the absolute error in either theta sum is below \(1.5\cdot10^{-12} A\). Vary \(t\) first using the absolute derivative bound \(A/2\) in \(u\), then apply item 1 to each exponential, allowing argument rounding below \(4\cdot10^{-14}\). The error in \(K\) is below \(4\cdot10^{-12}K\). The density error is below \(2\cdot10^{-8}\), by expanding \(tB^2(A^4-B^4)/p\) and using \(t A^6<800\). The latter follows from \(A^2<18\) and \(tA^2<1.63\) for \(t\le1\) by the complementary identity, and \(A<1.28\) for \(1\le t<14\) by the series. On each real branch the adverse coefficients after transforming by \(f\) have absolute error below \(3\cdot10^{-8}\). The magnitude of the derivative with respect to \(\log K\) is below 2000 from \(K/r\le .966\) or \(K/r\ge40/39\) on the two rational first-order branches. In particular the denominator floors in the source do not affect the selected branches. Weight generation costs less than \(2\cdot10^{-12}\) per normalized Fejér weight by the cosine error bound, \(j\le82\), and \(\sum 2/(j^2-1)<1\) for the included even indices. The total absolute error in the four sets of signed quadrature weights is below \(3\cdot10^{-5}\). Indeed the density term costs at most \(4.96\cdot2\cdot10^{-8}\cdot 4\cdot 50\), the multiplier term below \(2\cdot10^{-7}\) by total mass, and Fejér weights contribute at most \(4.96\cdot84\cdot2\cdot10^{-12}\cdot 4\cdot50\cdot 30\), using the real density bound 30. For that last bound use \(B^2(A^4-B^4)\le A^6\) when \(t\ge1\), with \(A<1.28\) for \(1\le t\le2\) and \(A<1.04\) above 2, and when \(t\le1\) use \(B^2=aA^2\), \(a\le e^{p-K}\), \(K=p A^2\), \(tA^2<1.63\). Changes in interval lengths of order \(10^{-15}\) and the remaining scalar multiplications fit in the same allowance.
6. The compressed rows at quadrature nodes have norm below 4 by direct check. The total absolute computed signed weight is below 12, also checked. Thus back in scaled physical coordinates, changing the rows costs at most \(13\cdot9\cdot10^{-6}\) in operator norm, and changing the weights costs less than \(17\cdot3\cdot10^{-5}\). Dot products of length at most 12000 for the signed Gram matrices contribute below \(10^{-7}\) in Frobenius norm by the absolute-product bound (sum the norms of the weighted rank-one matrices). Together with the analytic integration errors these are below the reserved .002.
7. For the final inverse checks the compressed blocks have order 98 and \(\|U_0\|_F<10\). The proposed inverse has Frobenius norm below 11. The exact matrix being inverted has spectrum in \([.99,3.1]\) by the diagonal bounds and the checked orthogonality. Its computed error is below \(10^{-10}\) by the dot product bound on length 399 and \(\|U_0\|_F^2/.33\). Thus the inverse residual test at \(10^{-10}\) gives true inverse error below \(10^{-8}\). Forming the rank-one update and symmetric sum adds below \(10^{-7}\) since the denominator is above .01 and \(\|a_0\|<4\). Errors in the trace estimate itself were included earlier. Finally the proposed Cholesky factor has Frobenius norm below 30, so checking its residual at \(10^{-9}\) by length-198 products leaves error below \(10^{-8}\). These errors fit inside .0002. The check does not rely on the accuracy of an estimated smallest eigenvalue.
