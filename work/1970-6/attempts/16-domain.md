# [1970-6](../../../catalog/1970/1970-6.json) · A uniform triangular family via a disk inequality

29 December 2026. **Candidate regional result.** Use the triangular first shell and conventions of [16-kink](16-kink.md). The following parameters admit a negative index test:
\[
  .60\le h\le .75,\qquad 0\le k\le .42,\qquad 125h^2+293k^2\le100.                 \tag{1}
\]
This result uses only the disk inequality of that note and the standard negative-index implication with a temporal cutoff. It does not rely on the separate example or its arithmetic. The complement of (1) at \(h\le.75\) with \(h^2+k^2<1\) can be handled separately by [17-hex](17-hex.md) and the longer-profile saddle test of [17-radial](17-radial.md) starting from [18-hex](18-hex.md). The latter gives \(125h^2+293k^2>100\) as sufficient. Indeed for \(h>.635,\ k>.42\) this strict inequality is automatic.

## Setup

On the torus in physical coordinates \(2s,2t/\sqrt3\), with periods \((\pi,\pm\pi)\) in \(s,t\), write
\[
 H=2\cos s\cos t+h\cos 2s-k\sin 2s,\qquad
 W=-i\left[\cos s\sin t\,\partial_s
 -(\sin s\cos t+h\sin2s+k\cos2s)\partial_t\right].
\]
Fix a box number \(b=0,1\). Use normalized variables
\[
 h=.675+.075x,\qquad k=.105(2b+1+y),\qquad -1\le x,y\le1
\]
and let \(e=.2\) for box 0 and \(e=.125\) for box 1.

On \(D=\{H+h>e\}\), put \(F=(H+h-e)P\) extended by zero. There is just one critical point. In the region \(|s|\le\pi/2\), \(t=\pi\) and the vertical seams have \(H+h\le0\). On \(t=0\), the critical equation \(\sin s(1+2h\cos s)+k\cos2s=0\) forces \(|\sin s|\le .42\) and \(s\le0\), and has positive derivative there. The unique critical point is a maximum with limiting scaled frequency \(>1\), by the Hessian formula of 16-kink.

In \(z=\tan s\) coordinates let
\[
 C(z)=\frac{e(1+z^2)/2-h+kz}{\sqrt{1+z^2}}.
\]
On \(|z|\le1\) one has \(-1<C<1\). On \(z=\sigma r,\ r\ge1,\ \sigma=\pm1\), \(C\) increases in \(r\), since
\[
 \frac{d}{dr} C(\sigma r)=
 \frac{e/2+(h+e/2+\sigma k/r)/r^2}{(1+r^{-2})^{3/2}}.
\]
Thus \(D\) is a disk bounded by \(|t|=t_0=\arccos C(z)\), with \(z\in[-a,b_+]\), \(4<a,b_+<26\). Write \(J\) for the scaled period divided by \(2\pi\), so
\[
 J=\frac1\pi\int_{-a}^{b_+}\frac{dz}{\sqrt{1+z^2}\sin t_0}>1
\]
by comparison with \(2\operatorname{arsinh}(4)/\pi\). Set \(\nu=1/J<1\).

The certificate proves strict negativity on (1) of
\[
 S=J^2\left(\|\nabla(Q+F)\|^2-\Re\langle Q+2F,Wq\rangle
 +\Re\langle WA,(W+\nu)A-2F\rangle_D\right),\qquad Q=(W+\nu)q.                  \tag{2}
\]
One may decrease \(\nu\) slightly in the parentheses by continuity, so the strict frequency hypothesis of 16-kink holds.

The two files of trial data are integer lists. Each first row contains the degrees \(d_1,d_2\) and the number of coefficient rows. Each following row identifies one of \(q,P,A\) by \(0,1,2\), followed by indices \(m,n\), then the integer coefficients in the basis \(T_i(x)T_j(y)\), \(0\le i\le d_1,0\le j\le d_2\), with \(j\) varying fastest. Here \(T_i\) is the Chebyshev polynomial of the first kind. Multiply by \(2^{-30}e^{int}\cos(ms)\) for \(m\ge0\), with cosine replaced by \(\sin(|m|s)\) for \(m<0\). Each tuple of indices occurs once. The program checks the sum of absolute values after scaling is below 1400, the individual degrees are at most 12 and spatial frequencies in physical norm at most 17,10,11 respectively. The proposals came from finite-dimensional regularized minimization and interpolation. Only their integer coefficients matter.

## Uniform interpolation bound

Consider \(S\) as a function of one variable \(x\) or \(y\) in the closed Bernstein ellipse of parameter \(5/2\), keeping the other real in \([-1,1]\). We show it extends analytically with modulus \(<10^{49}\). All real-part and conjugate operations on coefficients continue from real parameters, thus conjugating constants but keeping the variables themselves.

The bounds
\[
 .566<\Re h<.784,\quad |\Im h|<.079,\qquad
 -.048<\Re k<.468,\quad |\Im k|<.111
\]
follow from the two semiaxes \(1.45,1.05\). At most one parameter leaves its original real interval. On \(|z|\le1\), \(-.9<\Re C<.9,\ |\Im C|<.2\), so no branch choice is singular.

For each outer ray write \(Y\) for its positive endpoint variable \(r\). Start at \(Y_0\) for the real parts, then continue along the imaginary segment by
\[
 eY/2+\sigma k-(h-e/2)/Y=\sqrt{1+Y^{-2}}.
\]
At the real parameters \(5<Y_0<28\), since \(eY_0/2\ge1-|\Re k|\) and the upper bound follows by substitution. Throughout \(|Y-Y_0|\le .26(Y_0-1)\) the real part of the derivative of left minus right is at least \(e/2\). Indeed
\[
 \partial_Y=e/2+Y^{-2}(h-e/2+(1+Y^2)^{-1/2}),
\]
with \(|\arg Y|<.27\) and \(|\arg(h-e/2)|<.18\). Consequently
\[
 |Y-Y_0|\le 2\cdot .111/e < .26(Y_0-1)
\]
by the real lower bound on \(eY_0/2\). This proves continuation and local analytic dependence, with the same branches throughout by uniqueness of continuation along the vertical segments.

Use the path \(r=1+(Y-1)\tau,\ 0\le \tau\le1\). Write \(\alpha=\arg(Y-1)\), so \(|\alpha|<.27\). The angle of \(r\) is between 0 and \(\alpha\) in signed order.

Since \(|r|\ge1\), the argument of \(1+r^{-2}\) lies between 0 and \(-\arg r\). Thus \(\partial_\tau C\) has real part at least
\[
 |Y-1|\cdot(e/2)\cos(.68)/2^{3/2}>.04.
\]
Indeed the phase multiplying \((h+e/2)+\sigma k/r\) in the second term has absolute value at most \(.54\). When \(h\) varies the projected real part of this last sum is at least \((.566+.0625)\cos(.54)-.079-.42>0\). When \(k\) varies the lower bound is \((.6+.0625)\cos(.54)-.482>0\). At \(\tau=0\), \(\Re C>-.9\). Hence
\[
 - .9<\Re C\le1,\qquad |1-C^2|\ge.004(1-\tau).
\]
Also \(|\Im C|<.36\). In fact the deviation from the real value is at most
\[
 .111+.111+1.4\sup_{d\ge0}\frac{.26d}{(1+.74d)^2}<.36
\]
by first varying the parameter at fixed \(r\), then varying \(r\) by at most \(.26d\), \(d=(Y_0-1)\tau\), in the displayed formula for the derivative. Here \(|r|\ge 1+.74d\) along that straight segment, and \(|h+e/2|+|k|<1.4\).

The rectangle \(|\Re C|\le1,\ |\Im C|\le.36\) lies in the ellipse with semiaxes \(1.25,.75\). Thus \(|e^{\pm it_0}|\le2\), with \(t_0\) taken on the continuation of the real branch, \(|t_0|<4\).

For \(s=\arctan z\), \(|e^{\pm is}|<1.32\) by taking the squared modulus ratio \(|1+iz|/|1-iz|\) and using \(2|\Im z|/(1+|z|^2)\le\sin(.27)\). Also \(|1+z^2|\ge1\) on these paths. The contours of combined length below 75 therefore give \(|J|<1000\), using the integrable bound \(1/\sqrt{.004(1-\tau)}\) on the outer pieces. The normalized disk moments are
\[
 M_{mn}=\frac1{\pi^2}\int_{-a}^{b_+}\frac{e^{ims}}{1+z^2}
 \begin{cases}\sin(nt_0)/n&n\ne0,\\ t_0&n=0\end{cases}dz.
\]
For \(|m|\le60,\ |n|\le30\) they are bounded in modulus by \(10^{18}\) since \(75\cdot1.32^{60}2^{30}/\pi^2<10^{18}\). All these continuations are analytic by domination in the fixed integration variables, including the square-root endpoints.

Finally the sums of absolute Fourier coefficients for the three trial fields are bounded together by \(1400(5/2)^{12}<10^8\). Multiplication by \(H+h-e\) costs at most 5, \(W\) at most 60 on their supports. In \(S\) absorb a factor \(J\) on each side of every pairing. This gives \(JQ=JWq+q\), \(J(W+\nu)A=JWA+A\), and makes the expression polynomial even at complex zeros of \(J\). Each factor before derivatives has coefficient sum at most \(7\cdot10^{12}\). Laplacian multipliers are at most 324 and all disk products fit the stated moment ranges, by the indicated frequency supports. Using the two products in 16-kink after integration by parts now gives \(|S|<10^{49}\).

Here the \(W\) estimate uses \(|m|+2.3|n|\le34\sqrt{1+2.3^2/3}<60\) on the trial supports.

Use tensor interpolation of degree \(N=144\) at \(\cos(j\pi/N)\), \(0\le j\le N\). In one variable Chebyshev coefficients of \(S\) past degree \(N\) are bounded by \(2\cdot10^{49}(5/2)^{-n}\) by contour displacement in the angle by \(\log(5/2)\). Aliasing each higher cosine to one of degree at most \(N\) costs at most twice its coefficient. The interpolation operator has norm at most 7. Indeed on the reflected grid of \(2N\) angles the cardinal kernel is \(\sin(Nt)\cot(t/2)/(2N)\), bounded by both 1 and \(1/(N|t|)\) on \(|t|\le\pi\). Counting two nearest nodes and then at most two per distance interval of length \(\pi/N\) costs at most \(2+2(1+\log N)/\pi<7\). Successive interpolation therefore incurs total error below
\[
  8\cdot4\cdot10^{49}(5/2)^{-144}/(3/2)<2\cdot10^{-7}.
\]
Node errors of size \(\delta\) contribute at most \(49\delta\) more.

## Disk quadrature at real nodes

Set \(\alpha=-\arctan a,\ \beta=\arctan b_+,\ d_0=(\beta-\alpha)/2\), \(s=(\alpha+\beta)/2-d_0\cos\theta\). The script uses \(M=2048\) midpoint angles in one period, doubling the half with \(0<\theta<\pi\). Compute the average of \(s'/(\cos s\sin t_0)\) for \(J\). For \(M_{mn}\) use the average of \(s'e^{ims}\sin(nt_0)/n\) divided by \(\pi\) with the zero-order convention above.

For clarity on analyticity, factor
\[
 4(1+z^2)-(e(1+z^2)+2kz-2h)^2
 =e^2(z+a)(b_+-z)((z-u)^2+v).
\]
The script checks \(|u|<.60,\ .25<v<2\) with \(u=(a-b_+)/2-2k/e\), \(v=(4-(2h-e)^2)/(e^2ab_+)-u^2\). Allow \(|u|\le.61,\ .24\le v\le2.01\) for arithmetic errors. Put
\[
 R^2=(\sin s-u\cos s)^2+v\cos^2s,\qquad
 D_0^2=\operatorname{sinc}(s-\alpha)\operatorname{sinc}(\beta-s)
\]
where \(\operatorname{sinc}(w)=\sin w/w\). Then
\[
 \sin t_0=\frac{eR D_0 s'}{2\cos s\sqrt{\cos\alpha\cos\beta}}.
\]
This gives the periodic odd continuation. In \(|\Im\theta|\le.075\) we have \(|\Im s|<.12\), \(|\Re s|<1.538\), \(|\cos s|>.03\).

Both factors \(\sin s-(u\pm i\sqrt v)\cos s\) have modulus \(>.15\). For real \(s\) the lower bound is \(\sqrt{v/(1+u^2+v)}>.38\) by determinant and trace. The hyperbolic sine term for complex \(s\) costs at most \(\sqrt{1+u^2+v}\sinh(.12)<.23\). Also \(|D_0|>.018\) by \(|\operatorname{sinc}(z)|\ge|\operatorname{sinc}(\Re z)|\) for \(|\Re z|\le3.08\). Thus the apparent singularities cancel in the first integrand, bounded by \(10^4\). Moreover \(|\cos t_0|<4.7\), so \(|e^{\pm it_0}|<10\), and the periodic logarithm has modulus below \(10^4\) on the smaller strip of width .07, using Cauchy's derivative bound as in 16-kink. The second integrands are bounded by \(10^{35}\) there. Shifting the contour by .07 bounds either quadrature error by \(2\cdot10^{35}/(\exp(.07M)-1)<10^{-26}\).

## Arithmetic details

The C++20 verifier uses signed 128-bit integers and the GMP low-level integer operations on 64-bit limbs. Run with assertions and signed-overflow checking. Multiplication, division and square root of numbers with scale \(B=2^{108}\) in mul, divi and root round toward zero, with errors below one unit \(1/B\). For multiplication the low and high limbs are combined at the bit-108 split. The middle unsigned sum fits by \(2(2^{63}-1)(2^{64}-1)+(2^{64}-1)<2^{128}\). The other two routines divide or take the integer square root of the input integer times \(2^{108}\).

Here are conservative absolute error details for the real quadratures, in units \(1/B\) until otherwise specified.

* For atan the five halvings and the 20-term series are as in 16-kink, with initial magnitudes below 5. After halving the argument is below \(1/8\) in magnitude and the series remainder is below one unit. Rounding a half step costs less than 10, and power recursion costs under four units per power, including the rounded square of the argument. Thus the final error is below \(10^4\) for exact input. The Machin formula error is below \(3\cdot10^5\). In trig on arguments of magnitude at most 2 the two degree-44 and 45 Taylor series have remainder below a unit. The factorial recurrences cost below \(10^3\) by summing local errors (at most four each, subsequent product of ratios at most two). This gives errors below \(2\cdot10^6\) on the computed grid cosines and sines. Hence errors in \(h,k\) are below \(3\cdot10^5\).
* For endpoint bisection, the tested function \(f=e(1+z^2)+2\sigma kz-2h-2\sqrt{1+z^2}\) on \([4,26]\) has evaluation error below \(2\cdot10^7\). Its quotient by \(2z\) is increasing with derivative at least \(e/2\). Thus sign ambiguities occur within \(4\cdot10^7\) units of the true root. This gives bounds \(10^{12}\) on the errors of \(u,v\) by substitution, and \(4\cdot10^6\) on \(\alpha,\beta\) via reciprocal, atan, and \(\pi/2\). Errors in \(s,s'\) and \(\sin s,\cos s\) are below \(2\cdot10^7\).

* At midpoint nodes the code checks \(\cos s>1/28,\ \cos t_0>-.9,\ \sin t_0>1/300,\ s'/(\cos s\sin t_0)<40\). The bound for \(\cos t_0=e/(2\cos s)+k\sin s-h\cos s\) is \(2\cdot10^9\) using the preceding errors. Hence the computed positive sine has error below \(7\cdot10^{11}\), by the square-root difference quotient, and the angle via half-angle atan below \(2\cdot10^{13}\). For \(J\) each quotient has error below \(10^{16}\), since the relative error of the sine is at most \(301\cdot7\cdot10^{11}/B\). Thus including quadrature and final division, \(J\) differs by less than \(4\cdot10^{-17}\). It is checked to lie between 1 and 5.
* For the disk moments the phases are rounded to scale \(2^{60}\) and their powers computed by complex multiplication. Each step costs at most \(\sqrt2/2^{58}\) for the weighted powers and \(\sqrt2/2^{60}\) for the others in ordinary units. The rounded multiplier costs at most \(\sqrt2/2^{60}\) times the magnitude of the current product. By telescoping, through 60 steps the weighted powers \(s'e^{ims}\) have error below \(5\cdot10^{-16}\), including the initialization of \(s'\) at scale \(2^{58}\); the other factors \(\sin(nt_0)/n\) or \(t_0\), rounded to scale \(2^{57}\), have error below \(2\cdot10^{-16}\). The exact sum of products has scale \(2^{125}\) after allowing for the 1024 nodes. The code shifts by 17 bits, divides by \(\pi\), and converts to scale \(2^{60}\). Each real component of \(M_{mn}\) has error below \(10^{-15}\) including quadrature.

For the Fourier products, the bivariate Chebyshev basis values are products of cosines at grid multiples, kept at scale \(2^{75}\). Each row is transformed into the two exponential coefficients at opposite horizontal frequencies, exactly as in 16-kink. The integer sum is then shifted by 52, allowing one bit for the half, to scale \(2^{54}\). The error per exponential coefficient is below \(1.2\cdot10^{-16}\), allowing both contributions for \(m=0\). The program checks individual half coefficients below 16 and total absolute input below 1024. Multipliers \(h,k,e,\nu\) use scale \(2^{58}\), with errors below \(4\cdot10^{-18}\) for the first three and \(5\cdot10^{-17}\) for the fourth.

The arrays Q,W,F,U,V before take represent \(\nu q,Wq,(H+h-e)P,WA,\nu A\) at scale \(2^{112}\), using the stencil of 16-kink. Each resulting exponential coefficient after take for \(Q,Wq,F,WA,(W+\nu)A\) has error below \(2.5\cdot10^{-14}\) in complex modulus. Indeed the four diagonal shifts have total multiplier \(\max(|m|,|n|)\) at an output frequency, by cancellation of the shifts in \(ni-mj\). The two horizontal shifts together contribute at most \(|n|(|h|+|k|)\). Thus the input error costs at most \(60\cdot1.2\cdot10^{-16}\) for \(W\), with another \(2\cdot18\cdot32\cdot4\cdot10^{-18}\) for the rounded parameters. Forming the sums with the frequency term and taking both components at scale \(2^{50}\) stays within the stated bound. The multiplication stencil for \(F\) has smaller costs. Each polynomial occupies at most 1400 exponential modes, giving whole-torus \(L^2\) errors below \(10^{-12}\).

The sum of squares check total bounds each of \(\|Q\|,\|F\|,\|WA\|,\|(W+\nu)A\|\) by 256 in the computed coefficient arrays on the full torus, using \(F=(H+h-e)P\) before restriction. Also \(\|Wq\|\le1300\) by the input bound. Apply the integrated expression of 16-kink, using its products as written after rounding (no boundary condition on rounded coefficients is needed). The bulk term is \(\bar Q(-\Delta Q-Wq)\). The disk terms are
\[
 \bar F[-\Delta F+2(-\Delta Q-Wq)-2WA]+\overline{WA}(W+\nu)A .
\]
For either domain, errors in each of the four Laplace products counted with multiplicity are at most \(324\cdot514\cdot10^{-12}\) by full-torus Cauchy and Parseval. The other six products cost at most \(2602\cdot10^{-12}\) each. The total is below \(7\cdot10^{-7}\).

For these rounded arrays the integer bulk and cap coefficients have scale \(2^{100}\), with the factor four as in 16-kink. The program checks the sum of absolute real and imaginary cap coefficients below \(2^{23}\) in ordinary units. Multiplication by the disk moments thus costs less than \(10^{-8}\), including shifting coefficients down by 58 before the products (at most 1900 complex terms of modulus bounded by one for the moments). Rounding the final shift and the subsequent multiplication by \(J^2\) are negligible at this precision. In particular, the computed sample after multiplying by \(J^2\) is checked below 1 in modulus, so the error from \(J\) itself is below \(10^{-14}\). Including the conversion to scale \(2^{46}\) the node error \(\delta=2\cdot10^{-5}\) suffices.

## Tensor sign check

The usual cosine interpolation transform is applied in each direction using endpoint half weights in the sample and coefficient indices. The code dct initially stores the samples in units \(2^{-46}\), with cosines in units \(2^{-60}\). Each row has absolute weight sum at most 2. The first rounding therefore contributes less than \(2^{-45}\) per coefficient and the second pass gives total error below \(2^{-43}\), since intermediate values have magnitude below 3. The sum of errors over all \(145^2\) coefficients is below \(3\cdot10^{-9}\).

Evaluate this polynomial on a finer mesh \(\theta_j=\pi j/G,\ G=1024\) of both angles. The checked coefficient sum below 100 and the same two rounding scales give evaluation error below \(10^{-10}\) (at most 145 inner sum roundings). Only vertices whose lower neighbors in both physical parameters violate the ellipse by over \(10^{-5}\) are omitted. All four vertices of each fine mesh rectangle meeting (1) are therefore included, by monotonicity and the computed precision of the cosines. Within a rectangle the linear interpolation error in each angle is bounded by \(\pi^2/(8G^2)\) times the second derivative supremum. The two errors sum to less than
\[
 \frac{5}{4G^2}\sum_{i,j}(i^2+j^2)|c_{ij}|
\]
for the stored cosine coefficients. Adding this to the mesh upper bound leaves less than \(-1/600\), enough for all errors including \(49\delta\).

Commands in the experiments directory, adding local GMP header and library search paths if needed:

    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all 16-domain.cpp -lgmp -o /tmp/check16
    /tmp/check16 16-domain0.txt 0
    /tmp/check16 16-domain1.txt 1

The observed triples (mesh maximum, weighted coefficient sum, upper bound) in units \(2^{-46}\) are

    -137494170707   41575333441571  -137444609047
    -128391848192  196402991387923  -128157717581
