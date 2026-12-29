# [1970-6](../../../catalog/1970/1970-6.json) · Computing the six rows

29 December 2026. **Candidate auxiliary certificate.** This supplies the sample construction and error bounds for [18-six](18-six.md) and [16-six](16-six.md). It treats two polynomial families. The sign between samples, the diagonal lower bounds and the parameter coverage are separate checks in [16-check](16-check.md). All Fourier integrals use area mean. The node terms called \(S,d_i\) below have absolute arithmetic error below .0002 each. The exact degree-240 tensor interpolants from exact nodes have error below .001 each on the real square. These claims do not require any sign assumption.

## What is sampled

In either family let \(x,y\in[-1,1]\), with \(t=t_*\) as in [16-collars](16-collars.md). The angle coordinate previously called \(t\) will be denoted by \(\theta\) here. Define \(A=\sqrt{1+t^2}\), \(k=t(2h-A)/(1-t^2)\).

| family | \(\omega\) | Fourier radius \(R\) | \(h\) | \(t\) | inner degree \(M\) |
|---|---|---|---|---|---|
| low | .033 | 40 | \(.8085+.0585x\) | \((.62-3.4(h-.75))(1+y)/2\) | 768 |
| high | .048 | 64 | \(.787+.037x\) | \(.195(1+y)\) | 1024 |

Use [18-six.cpp](../experiments/18-six.cpp), built with HIGH18 for the second line only. The .033 witness is [18-table.txt](../experiments/18-table.txt). The [high witness](../experiments/16-table.txt) uses the same layout. The first two header integers are degrees in the Chebyshev basis of the first kind and the third is the physical radius of \(f\). Each following row gives coefficients in units \(2^{-24}\), with the second index running fastest. In order they specify

* \(a,r\) with \(b=1\) in the primitive of 18-six.
* The real parts and then the imaginary parts of the coefficients \(f_{mn}\) of \(E_{mn}=\exp(i(ms+n\theta))\), through the input radius, for \(m\ge0,\ m+n\) even, \(0<m^2+3n^2\), ordered by increasing \(n\), then increasing \(m\). Set \(f_{-m,n}=\bar f_{mn}\), ignoring any supplied imaginary part at \(m=0\).
* Six real coordinates \(\lambda\) in the order of the six rows. Transform each of the last three rows by multiplication by \(-i\), both in the raw matrix \(R_0\) and in the projected matrix \(B_1\). The transformed matrices satisfy \(R_{0,-m,n}=-\overline{R_{0,m,n}}\), and likewise for \(B_1\). The polynomial coefficients of \(p=Lg\) have the same symmetry. It follows that \(W\) and \(R_0Y_0\) are real.

The witnesses were selected by finite matrix minimizations with regularization, followed by tensor interpolation and rounding. Only the supplied integers matter. The sum of the absolute row sums is below 2000, below 7 for \(a,r\) together and below 5 for the \(\lambda\) rows together. By summing the absolute coefficients in each row and using the squared row sums for \(f\), with an extra factor two for the reflected modes, the following bounds hold on the entire square.
\[
\begin{array}{c|ccc}
 & |a| & |r|&\|f\|_2\\ \hline
 .033&2.4&.62&112\\
 .048&5.25&1.05&249
\end{array}
\]

Use the bulk term \(\mathcal B\), output polynomial \(Y_0=Gp\) and matrix of 18-six or 16-six. We use a smaller \(W\) in positive semidefinite order. In both primary angular diagonal entries first expand \(1/(j^2+\epsilon^2)=j^{-2}-\epsilon^2/(j^2(j^2+\epsilon^2))\) in the first fraction of (1) of [18-local](18-local.md). Sum the \(j^{-2}\) terms exactly via
\(\sum_{j>0\ {\rm odd}}\cos(j\alpha)/j^2=\pi(\pi/2-\alpha)/4\) on \([0,\pi]\). Retain odd \(j\le63\) in all remaining terms and deduct .004. Indeed their absolute tail on the real square is below
\[
 11\sum_{j>63\ {\rm odd}}(4j^{-3}+.3j^{-4})<.004
\]
by the midpoint integral bound starting at 64, using \(L_0<19,\ .037<\epsilon<.063\). In fact \(k<.34\) on both real squares, giving \(B_0/\kappa^2<11\). For the low family use \(h\le.75+(.62-t)/3.4\) and \(A\ge 1+.45t^2\), obtaining
\[
 k\le t(.865-.588t-.45t^2)/(1-t^2)<.34
\]
by differentiation through \(t=.62\). For the high family use monotonicity through \(h=.824,t=.39\). For the high family use \(E-.001\) in place of the secondary energy \(E\), by [17-projection](17-projection.md). Keep all the other diagonal deductions. Put
\[
 v=R_0Y_0/\omega,\quad d=v-W\lambda,\quad
 S=\frac{\mathcal B+\delta D(Y_0,Y_0)+\delta'}{\omega^2}
                   +2\lambda^t v-\lambda^t W\lambda .
\]
Here \((\delta,\delta')=(2\cdot10^{-6},10^{-8})\) at .033 and \((2\cdot10^{-5},10^{-6})\) at .048. The first coefficient in the low family is increased from the sufficient test. Thus if \(W\ge\operatorname{diag}(l_i)>0\), a sufficient sign is \(S+\sum d_i^2/l_i<0\) by completing the square.

The seven columns produced by trial are \(S,d_1,\ldots,d_6\) in units \(2^{-40}\), in order of
\(x=\cos(i\pi/240)\), then \(y=\cos(j\pi/240)\), endpoints included. The code forms \(W\lambda\) as the diagonal product plus \(B_1 G B_1^*\lambda/1.002\). The stencil for \(Lf\) from \((m-i,n-j)\) to \((m,n)\) is \(d_0(jm-in)H_{ij}/2\), where \(d_0=\sqrt3/2\) and \(H_{ij}\) are the stream coefficients. At \(m\ge0\) the primitive contributes \(LZ\) supported on the first shell with coefficients \(-d_0(h+ik)\) at \((2,0)\) and \((nr-d_0-i n d_0 a)/2\) at \((1,n),\ n=\pm1\).

## Critical integrals

Put \(\rho=\tanh(\nu\tau/2)\), where \(\nu=\kappa\) at the primary graph, \(\nu=\sigma\) at the secondary, and \(\epsilon=\omega/\nu\). The functional on an exponential \(Y\) along the critical edge is
\[
 \frac{i}{\omega}\int_{-1}^1 \left(\frac{1+\rho}{1-\rho}\right)^{i\epsilon}dY .
\]
Take the Chebyshev interpolant in \(\rho\) through the \(M+1\) cosine extrema. Before the factor \(i/\omega\), the integral on \(T_j\) is \(i^{j-1}b_j\) where
\[
 b_0=0,\qquad b_1=\frac{2\pi\epsilon}{\sinh(\pi\epsilon)},\qquad
 b_{j+1}=-b_{j-1}+4\epsilon b_j/j .
\]

For \(j=1\) substitute \(u=2\operatorname{atanh}\rho\) and integrate \(e^{i\epsilon u}/(2\cosh^2(u/2))\) on the strip of height \(2\pi\). The double pole at \(i\pi\) has residue \(-2i\epsilon e^{-\pi\epsilon}\). For the recurrence put \(\rho=\cos\theta'\) and integrate the derivative of \(\sin\theta'\sin(j\theta')\) times the weight by parts. The routine weights applies the cosine transform to this recursion with both endpoint half weights. The resulting quadrature weights satisfy \(w_{M-j}=\bar w_j\).

The vertical positions use the arctangents of 18-tied, in rational sine and cosine form. For the upper curved primary edge, in the next formulas let \(f_0=1-\rho^2,\ f_2=1+\rho^2,\ l=\sqrt{1-k^2},\ D=\sqrt{l^2-h^2}\). Set
\[
  P=l^2 f_0,\quad Z=2D\rho-hk f_0,\quad
  X=kZ-hP,\quad Y=lD f_2 .
\]
The unit phases for \(s,\theta\) are \(P+iZ,X+iY\) divided by \(\sqrt{P^2+Z^2}\), by substitution into the formulas of 18-tied. For the reversed reflected lower edge \(M_2(E_{mn})=\overline{M_4(E_{-m,n})}\). This yields precisely the half-sums in process, since \(M_4-\overline{M_4(E_{-m,n})}\) takes twice \(i\) times the imaginary part of the weighted vertical factor, times the unchanged horizontal phase. On each vertical and secondary edge the reflected half takes the conjugate of the weighted vertical factor. These symmetries explain the real half-array evaluation. The first two pairs of rows are formed with the directed phases of 18-tied, including the additional \(-i\) on the common row.

For the secondary edges write
\[
 w=u_*=1/A-(2h-A)/(1-t^2),\quad g=t/A,\quad s_0=\sqrt{1-w A},\quad
 v_0=\sqrt{s_0^2-g^2},\quad \sigma=d_0 v_0 .
\]
Indeed \(k+wt=t/A\), and the two positive distances to the outer roots, called \(p,q\) in 17-secondary, are \(2(s_0+g)/w,\ 2(s_0-g)/w\), respectively. In Geo::edge take \(a=p,\ b=p/q\) or \(a=-q,\ b=q/p\) and set
\[
 z=-t+\frac{a f_0}{1+b\rho^2},\quad
 x_0=-w(1+z^2)/2-h+kz,\quad
 y_0=-v_0 a(1+b)\rho f_0/(1+b\rho^2)^2 .
\]
The phases are \(1+iz,x_0+iy_0\) divided by \(\sqrt{1+z^2}\), as follows by direct substitution. The ratios giving their **squares** also admit polynomial pairs of lower dependency under interval operations. Write \(\delta=\operatorname{sgn}a,\ K=g/s_0,\ J=s_0/v_0\), and
\[
 P=f_2-\delta K f_0,\quad Z=\frac{2v_0^2}{s_0 w}\delta f_0-tP,\qquad
 X=\frac{w A s_0}{2 v_0^3}P^2+J f_0(f_0-\delta K f_2),\quad Y=2\rho f_0 .
\]
Then \(z=Z/P\) and \(x_0:y_0=X:\delta Y\) by multiplication. In particular \(e^{2is}=(P+iZ)/(P-iZ)\) and \(e^{2i\theta}=(X+i\delta Y)/(X-i\delta Y)\).

## Ellipse certificate

The helper [18-ellipse.cpp](../experiments/18-ellipse.cpp) checks the following modulus bounds, both for each squared phase above and its reciprocal, varying just one of \(x,y,\rho\) in its complex Bernstein ellipse and keeping the rest in \([-1,1]\).
\[
\begin{array}{c|cc}
 &x\text{ or }y&\rho\\ \hline
 .033&2.42&9.40\\
 .048&1.70&7.20
\end{array}
\]
The log radii are \(2\operatorname{atanh}(.3145)\in(.65,.652)\) for the parameters and \(2\operatorname{atanh}(.1)>.2\) for \(\rho\). The following details verify pole exclusion as well as size.

Use the signed integer intervals of 17-cross.cpp with scale \(2^{40}\). Addition is exact, products enclose all four corners with arithmetic shifts, and division has positive denominator with outward allowance of one unit. Root uses integer inequalities to verify both endpoints. Overflow of the fixed representation or an interval crossing a forbidden denominator requests subdivision. In particular fit caps all endpoints at \(2^{60}\). Root of a complex number with positive real part uses real part \(\sqrt{(|z|+\Re z)/2}\) and imaginary part \(\Im z\) divided by twice the real part.

For the first two modes of the check, para varies the complex parameter over \(|\Re|\le1.221,\ 0\le\Im\le.700\), and the other over its real interval. Conjugation supplies the rest. All radicands defining \(A,l,D,s_0,v_0\) have positive real part and their denominators are separated from zero. Besides \(|h|<.89\) by the parameter ranges, the verified bounds are
\[
\begin{gathered}
 |t|\le.8,\ |k|\le .5,\ |\Im k|\le .195,\quad
 .68\le |l|^2\le1.4,\quad .08\le|D|^2\le1.2,\quad
 .25\le|s_0|^2\le1.5,\quad .16\le|v_0|^2\le1.4,\\
 |K|^2\le .96,\qquad .1\le\Re(wA)\le.8,\quad |wA|^2\le.8 .
\end{gathered}
\]
For the phase test parametrize the upper boundary of log radius \(2\operatorname{atanh} a\) by
\[
  \pm\frac{1+a^2}{1-a^2}\frac{1-b^2}{1+b^2}
      +i\frac{2a}{1-a^2}\frac{2b}{1+b^2},\qquad 0\le b\le1.
\]
The routine ratio18 checks the pairs \((P,Z),(X,Y)\) for both graphs. For a pair \((U,V)\) and target \(c>1\), put \(s=|U|^2+|V|^2\). Either compare both squared moduli of \(U\pm iV\) directly using factor \(c^2\), requiring both above \(1/4000000\), or check
\(s\ge 1/65000,\ 2(c^2+1)|\Im(\bar U V)|\le(c^2-1)s\).
The threshold in the second test is rounded down from \(1/64000\) by less than \(2^{-40}\). Either implies both denominators have modulus \(> .0005\).

The subdivision bisects either of the first two intervals, always the wider. For any box it may also bisect the last interval recursively to check all its subboxes, to depth 10 for a complex parameter and 13 for complex \(\rho\). The printed counts, in order of parameter and orientation, were
\[
 \begin{array}{c|cc|rr|rr|rr}
 &\multicolumn{2}{c|}{\rm para} &\multicolumn{2}{c|}{x}&\multicolumn{2}{c|}{y}&
 \multicolumn{2}{c}{\rho}\\
 .033&330&607&35829&2298&1395&16923&4440&4440\\
 .048&6&15&583&707&697&4384&543&543 .
 \end{array}
\]
The lower boundary follows by conjugation, interchanging the two signs of \(i\).

There are no zeros in the ellipse interiors either. With one of \(x,y\) complex, the number of zeros is unchanged as real \(\rho\) runs from 1 to the desired value. At 1, primary factors are nonzero multiples of \(D\), possibly times \(k\pm il\) whose product is 1. For the secondary graph \(P=2,\ Z=-2t,\ X=4 w A s_0/(2v_0^3),\ Y=0\). With \(\rho\) complex use homotopy in the real parameter square from \(h=.75,t=0\). At that point the primary roots have imaginary parts of magnitude \(\sqrt7/4\), by \(P^2+Z^2=X^2+Y^2\). For the secondary pairs \(P=1+\rho^2,\ Z=\delta\,2\sqrt2(1-\rho^2),\ X=P^2/2+(1-\rho^2)^2,\ Y=2\rho(1-\rho^2)\), and \(X^2+Y^2=P^2(P^2+Z^2)/4\). The minimum absolute imaginary part of a zero is \(1/3\), greater than the ellipse height.

For the verticals the unit angular factors are signed Möbius ratios \((1+i a\rho)/(1-i a\rho)\), with \(a\) equal up to sign to either \(\sqrt{(1-k)/(1+k)}\) or its reciprocal. For complex parameters its argument modulo \(\pi\) has modulus at most \(\tfrac12\arctan(.39/.75)<.24\). Thus the squared modulus lies between \(1/1.70\) and \(1.70\), by the ratio \((1+\sin .24)/(1-\sin .24)\). For complex \(\rho\) use \(|a|\le\sqrt3,\ |\Im \rho|<.203\), giving either squared ratio below 4.5. This finishes the phase bound by the maximum principle. It also gives the stated lower bounds on the individual nonvertical factors inside by applying the same principle to their reciprocals. Each Fourier exponential is rational in \(\rho\) since \(m+n\) is even. For clarity one may take square roots of the phase ratios analytically on each ellipse with signs fixed from the real interval.

## Analytic errors

For \(m^2+3n^2\le4R^2\) we have \(|m|+|n|\le4R/\sqrt3\). Thus on the inner ellipse in \(\rho\) each exponential has modulus at most \(c^{2R/\sqrt3}\), \(c=9.40,7.20\), respectively. The Chebyshev coefficients of order \(j\) are bounded by twice this maximum times \(e^{-.2j}\), by integrating the cosine series on the displaced line. Lobatto interpolation aliases order \(j>M\) to an order between 0 and \(M\). Each order has weighted differentiated integral before the factor \(i/\omega\) bounded by \(\pi j\) at real parameters, using absolute value in the angular integral. Thus each error before row combinations is at most
\[
 \frac{4\pi}{\omega}c^{2R/\sqrt3}
 \sum_{j>M} j e^{-.2j}<4\cdot10^{-16}.
\]

For either parameter ellipse, keep real \(\rho\). The same exponential bound with \(c=2.42,1.70\) gives at most \(e^{41}\). We need a bound on the **exact** critical integrals. One direct estimate uses total variation. As a rational function of \(\rho\), the exponential has degree at most 300 in numerator and denominator after cancellation. Indeed its square is the product of two ratios of degrees at most 2 and 4, to powers \(m,n\); its being a rational square follows from the common normalization in the original formulas and even parity. Thus the real and imaginary parts are real rational functions of degree at most 600, each with at most 1200 stationary points unless constant. Their combined variation on the real interval is bounded by \(6000e^{41}\). Also the absolute derivative is below \(10^{10} e^{41}\) by logarithmic differentiation of the squared phase ratios. Each factor polynomial has derivative below \(10^4\) on \([-1,1]\) by the preceding parameter bounds (\(|A|\le1.29,\ |2v_0^2/(s_0w)|\le73,\ |w A s_0/(2v_0^3)|\le9\)), and modulus at least .0005. For the verticals use the explicit Möbius formula. Since \(|\epsilon|\le.14\), on deleting length \(10^{-10}\) at either end the weight has modulus below 28. On the deleted portions integrate the derivative bound against \((2/(1-|\rho|))^{.14}\). The resulting bound per critical moment including \(1/\omega\) is below \(4\cdot10^{24}\). Holomorphy follows from the same integrable domination, using the analytic branches above.

In bounding the remaining formulas extend conjugates by reflection from the real axis. The primary projection sums in 18-local are holomorphic and bounded by \(10^{21}\) on either parameter ellipse. Here are details. With \(v=h/\kappa\), one has \(|v|\le1.25,\ |\sqrt{4+v^2}|\ge1.56\).

The unit directions of the curved ray and their reciprocals in complex notation thus have modulus below 2.1. The vertex phase costs at most \(e^{.226|n|}\), since \(\theta=\arccos k\) satisfies \(|\sinh\Im\theta|\le.195/\sqrt{.75}\). The two log delays \(\log(C_j/.16)\) have modulus below 10 using the sum of principal logs of the separate factors \(l,\sqrt{4+v^2},D\). Their exponential phases cost less than 3. For the order sum, weight the order-\(j\) harmonic by \(2.1^j\), use absolute bound 3 on the reciprocal differences and on the radial rational factor, and sum the two factorial powers independently to bound the factorial sum by \(\exp(10.24\cdot2.1)\). The high family's fifth projection is bounded by \(10^{11}\) and its secondary diagonal energy by \(20000\), as checked in 17-projection. The other diagonal entries are bounded by \(10^{30}\), using the 63-order formula with the same direction bound, \(|\pi/(4\epsilon)|\le26\) for primary \(\epsilon\), and \(|\arctan(v/2)|<1\). In particular all primary terms have analytic extensions with no pole on the ellipses.

Thus all raw and projected row coefficients have modulus below \(5\cdot10^{24}\). Also
\(\sum_{0<|K|\le R} |K|^{-2}<34\) by direct summation (for example round each reciprocal up to the nearest \(10^{-6}\)). The absolute row sums of witness coefficients gain at most \(e^{14\cdot .652}\) by the Chebyshev formula. In particular \(\|\lambda\|_1<47000\), the sum of the absolute Fourier coefficients of \(f\) is below \(4\cdot10^7\), and \(|a|+|r|<65000\). The stencil of \(L\) on this polynomial has column sum below 100, so the other terms in \(S,d_i\) are considerably smaller than the Gram term.

Specifically \(\|p\|_1<3\cdot10^8\) in Fourier coefficient norm, hence \(|v_i|<5\cdot10^{34}\) for the vector \(R_0Y_0/\omega\), and the bulk and the two scalar allowances after dividing by \(\omega^2\) are below \(10^{22}\) in sum. The contribution of \(W\) in the scalar expression is at most
\[
  47000^2(10^{30}+34(5\cdot10^{24})^2)<2\cdot10^{60}.
\]
Use \(3\cdot10^{60}\) for each of the seven quantities. On a line parallel to either axis the interpolation error at degree 240 is bounded by
\(4\cdot3\cdot10^{60} e^{-240\cdot.65}/(e^{.65}-1)\), again by the displaced cosine series and aliasing. Decompose the tensor error as the error in one variable plus its interpolation operator applied to the error in the other. The latter operator has norm at most 482 even by summing its coefficient bounds. This gives the asserted .001 margin.

## Real arithmetic budget

The implementation uses the 64-bit GMP limb utilities from [16-domain.cpp](../experiments/16-domain.cpp) with signed 128-bit integers, scale \(B=2^{108}\). Multiplication, division and square root cost at most \(1/B\) each where used on the full scale. Signed shifts are arithmetic. The input and output orders of all loops are fixed. A successful run requires all assertions and no integer overflow. Use an undefined-behavior sanitizer as in the commands below.

### Coordinates and moment weights

Use \(\eta=10^{-25}\). The errors in \(\pi\), full-scale cosines ch and cgl, and the elementary functions at, trig and log18 at their supplied arguments are below \(\eta\). For example five arctangent halvings leave argument below \(1/8\), with the odd series through degree 39 and factor 32. In the log, four square roots give atanh argument below \(1/5\), with odd series through degree 57 and factor 32. For trig use the degree 44 and 45 Taylor remainders at absolute argument at most 2. The bounds in [16-domain](16-domain.md) and 17-projection apply here too. To detail the rounding allowances, the half-angle map has derivative at most one, and each rounded step costs under \(10/B\). The log square roots start at values above 1. The short series powers after these reductions contract by at least a factor of 16, with amplification of a rounded square at most two summed over all subsequent powers. The trigonometric factorial recurrence has amplification at most two on any subproduct of ratios. Thus \(10^4/B\) for each arctangent evaluation at the exact Machin inputs, \(3\cdot10^5/B\) for \(\pi\), and \(10^7/B\) for the angle cosines suffice, including argument rounding. Division by exact integers uses an error less than one unit of the prevailing scale.

Here are further absolute allowances in multiples of \(\eta\) at real nodes. The first column includes input errors, and all bounds permit a final rounding of \(1/B\) per elementary operation.
\[
\begin{array}{c|rrrrrrrrr}
 &h&t&A& k&w&l,D& p &q&\sigma\\\hline
 &.061&1&1&3&7&8&1800&24000&200
\end{array}
\]

For a verification, \(0\le t\le .62,\ |k|\le .5,\ A\le1.18\), and the checks give \(w>1/6,\ 1<q\le p<13,\ \sigma>.4,\ D>1/3\), allowing \(10^{-12}\) slack. These inequalities can be used successively in the quotient error formula, using the computed lower bounds on denominators once their errors have been bounded. The error in \(t\) is at most \(.62(.501)+3.4(.061)<.52\) in the indicated units, giving the next four entries directly by substitution. In \(pq=4(A^{-2}-w A)/w^2\) the relative error is at most \(11/.16+14\cdot6+1<155\) since \(v_0^2\ge .16\). In \(c_0=2k/w+2t\) the absolute error is at most 300. Thus \(p=\sqrt{c_0^2+pq}+c_0\) costs at most \(600+13\cdot155/2+1\), and \(q=pq/p\) has relative error at most 1800 using that sharper \(p\) bound. This also gives the stated speed bound from \(\sigma=d_0 w\sqrt{pq}/2\). The frequency ratios cost less than \(100\eta\).

Before conversion to scale \(2^{60}\), the unit phases in line and process have errors below \(10^{-18}\). For the secondary formulas \(b=p/q\) or \(q/p\) has relative error at most \(4000\eta\), hence \(1+b\rho^2\) costs at most \(4100\eta\) relatively. This gives absolute error at most \(10^5\eta\) in \(z\), since \(|a|\le13\) there. The real part \(x_0\) costs at most \(2\cdot10^6\eta\) by substitution. The imaginary numerator \(y_0\) costs below \(10^6\eta\) by the product rule: all factors other than \(\rho f_0\) have combined relative error below \(2\cdot10^4\eta\), the product has modulus at most 15, and the remaining factor has absolute error below \(4\eta\).

Normalize by \(\sqrt{1+z^2}\). For the primary pair the components before normalization have error below \(100\eta\), the length is above \(1/2\) at the tested nodes, and the vertical rational formulas likewise have denominators at least one.

For the moment weights, \(|\epsilon|<.121\) and the recursion values are checked below 4. The initial coefficient uses the series for \(\sinh z/z\) through \(z^{32}\), \(z=\pi\epsilon\), with remainder below \(1/B\). The error through order \(M\) is below \(10^{-19}\). Indeed the maximum of the last two errors grows at step \(j\) by a factor at most \(1+.484/j\), with additive error at most \(1700\eta/j+10/B\). Their product of amplification factors is below 40. Rounding \(b_j\) to scale \(2^{54}\) and using cosines at \(2^{60}\) costs below \(6.2\cdot10^{-17}\) per product. The endpoint correction uses half of the last coefficient with a further error below \(2^{-54}\). The transform has absolute weight sum at most \(2/\omega\) for each spatial sample. Thus the complex error per weight is below \(5\cdot10^{-15}\), including the conversion to \(2^{53}\). In this computation real and imaginary orders are disjoint. The asserted sum of the absolute component values of the computed weights is below 2048, with each complex modulus below 256.

After rounding the unit phase pairs to \(2^{60}\), their errors are below \(3\cdot10^{-18}\). By telescoping the powers using one product rounding \(\sqrt2\,2^{-60}\) per step, the two factors for a single mode together cost below \(8\cdot10^{-16}\) since \(|m|+|n|<148\). The weighted multiplication by the vertical factor rounds again to \(2^{53}\), then the horizontal accumulation is exact until the shift to \(2^{77}\). Using \(M+1\le1025\) and the weight sum, the error is below \(10^{-11}\) per raw moment including quadrature. The row combinations preserve this allowance.

### Projection and product rounding

For the primary projections use the series after (7) of 18-local, with \(p=|K|\, .16\le 6.4,10.24\), angular orders through 31,39, radial summation through 27 and reciprocal expansions of degrees 14,18 in \(i\epsilon\). The omitted absolute factorial mass is below \(10^{-17}\). For example with \(z=p/2\) the omitted angular orders starting at \(j\) cost at most
\(2 z^j e^{z^2/(j+1)}/j!\); for radial orders starting at 28 use \(3z^{56}/(28!)^2\) by geometric comparison in both indices. The reciprocal tails cost below \(10^{-15}\) after all fixed factors using
\(\epsilon<.045,.065\), absolute factorial sum below \(e^p\), and the respective geometric powers 15 and 19.

For a check of the cache arithmetic, the full-scale recurrence starts at \(z^j/j!\) and uses ratio \(-z^2/(a(j+a))\). Summed absolute weights are bounded by \(e^{10.24}<28100\). Rounding these powers through 40 angular and 27 radial steps costs less than \(10^{-20}\) per term: the amplification of a local error is at most \(e^{5.12}\) for the angular steps and \(e^{10.24}\) for radial steps, and \(z\) costs at most \(100/B\). For the latter input error one may differentiate each monomial, bounding the sum of absolute derivatives by \(2e^{10.24}\). The reciprocal powers use only division by positive integers, with error below \(20/B\). Each power-series coefficient before conversion therefore costs below \(10^{-18}\).

For magnitude control these coefficients before the \(i^j\) factor are bounded by 13. Indeed a reciprocal power \(1/a^{k+1}\) represents the integral against \(u^{a-1}(-\log u)^k/k!\) on \([0,1]\). For \(j>0\) the coefficient therefore integrates
\((J_j(pu)-u^jJ_j(p))/u\)
against \((-\log u)^k/k!\). The exponential's angular coefficient \(J_j\) with its phase removed and its first derivative have modulus at most 1 by the defining circle integral. Use \(J_j(0)=0\), giving the bound \(p+1\). At order zero the corresponding differentiated-series bound is \(p\), using the derivative of \(J_0\). The finite truncation adds less than .01.

The shift to scale \(2^{57}\), Horner evaluation in \(-\epsilon^2\), and odd-power multiplication by \(\epsilon\) together cost below \(3\cdot10^{-16}\) per complex coefficient. Indeed the stored errors in \(\epsilon,\epsilon^2\) are each below \(2\cdot10^{-18}\), each Horner step costs below \(6\cdot10^{-17}\) including its rounded inputs, and the propagation factor is below .005. Magnitudes stay below 14. The complex unit directions and their powers use scale \(2^{60}\), with initial rounded directions accurate to \(3\cdot10^{-18}\) and final powers accurate to \(10^{-15}\), by telescoping at order at most 39. Each ray sum costs below \(4\cdot10^{-13}\). In the vertex factors the functions of \(k,\kappa,D\) use the full scale and their errors are below \(10^{-18}\), using the elementary function bounds and the real denominators above. Thus the primary projections are accurate to \(4\cdot10^{-12}\), including conversion to the row scale. The real primary diagonal series in diag18 uses the 63-term expansion, the weighted cosine recurrence and
\(\sin(2\psi_{\rm end})=\sin(14\epsilon)\)
with \(\psi_{\rm end}=\pi/2-7\epsilon\) for the radial entries.

This full-scale computation contributes less than \(10^{-12}\) per diagonal. For example each input phase, delay, prefactor, direction and \(L_0\) is accurate to \(10^{-19}\) by the preceding bounds, using \(D>1/3,\ \epsilon>.037\). The powers through order 63 are accurate to \(10^{-16}\), and the angular formula before the factor 11 costs at most \(10^{-14}\) by summing with weights \(j^{-2},j^{-3}\). In the high family the hypotheses on the including routines in 17-projection hold by the coordinate estimates. Use \(10^{-12}\) for its row projection and \(2\cdot10^{-6}\) for its diagonal, the latter relative to the analytic proxy.

It remains to propagate the errors. Here are useful per-entry absolute bounds at real samples:
\[
 |R_0|<200,\quad |B_1|<500,\qquad
 |\Delta R_0|\le10^{-11},\quad |\Delta B_1|\le 2\cdot10^{-11}.
\]
To see the size of \(R_0\), integrate the critical derivative formula by parts up to dimensionless times \(\pm20\), retaining the two original derivative tails. The middle costs at most \(2/\omega+40/.4\); each tail has \(\rho\)-length below \(2e^{-20}\) and exponential derivative bounded by \(10^7\) per unit \(\rho\). For example \(|\partial_\rho z|\le364\) on the secondary branch by \(a,b\le13\) in modulus. The derivatives of \(x_0,y_0\) are each below 20000 by substitution, and normalization by \(\sqrt{1+z^2}\) costs at most another 364 on a unit vector. The primary branches satisfy the derivative bound directly by their rational formulas (on the tails \(|Z|>.6\) for the curved pair).

The angular projections equal the weighted integrals of the odd part of the exponential minus its harmonic extension on the straight rays. Its modulus at fraction \(u\) of the radius is at most \(\min(2,12pu)\): apply the Parseval argument of (7) in 18-local through angular order 80, with the remaining tail negligible by the factorial series. Integration against \(du/u\) thus costs less than 11 per ray before row factors. The radial integral uses the derivative and costs at most \(p\). The secondary projection costs below 160 by \(2\cdot2\cdot2 e^{2.24}/.5\) in the formula of 17-cross. These bounds imply the displayed size estimates.

The polynomial basis is evaluated at scale \(2^{90}\), multiplying the integer coefficient table without intermediate rounding. The final shift to \(2^{77}\) costs one unit of that scale. By the input sums and the \(10^7/B\) bound on individual cosines, the errors in coefficients of \(f,a,r,\lambda\) are each below \(10^{-20}\). The stencil uses the full-scale multipliers and the \(2^{77}\)-scale input, so each output in \(Lf\) costs below \(2\cdot10^{-18}\) including the six additions and integer divisions, by the row sums below 100. Similarly the first-shell \(LZ\) coefficients cost below \(10^{-18}\). There are under 15000 modes and \(\|Lf\|_2\le 3\cdot20\cdot250\). Thus Euclidean coefficient errors below \(4\cdot10^{-16}\) suffice in these arrays. Before the final shift the direct bulk and \(z^2=D(Y_0,Y_0)\) terms together after normalization cost below \(10^{-8}\) using Cauchy, where the \(1/\omega\) multiplier applies only on the first shell in the normalized bulk. The allowance includes all rounding in these products (below \(10^{-18}\) per mode for direct multiplies, integer divisions and adds on already rounded inputs).

The Fourier coefficient sum of \(Y_0/\omega\) is below \(10^5\), by the first shell formula, \(\|Lf\|_2\le15000\) and \(\sum |K|^{-4}\le34\). Hence the error in \(v\) is below \(1.1\cdot10^{-6}\) in each coordinate, including the error in the polynomial inputs. The error in each Gram entry from the rows is at most \(34\cdot1001\cdot2\cdot10^{-11}<7\cdot10^{-7}\), with an additional \(2.01\cdot10^{-6}\) allowance for the diagonal. Direct product roundings after the row computations in trial cost less than \(10^{-9}\) in each sum. In detail, dot shifts its first input up by 31 so the products round to scale \(2^{77}\). The same scale applies to muls with a full-scale multiplier. In computing \(v\), the factor \(1/\omega\) and the two row factors cost at most \(10^5\) amplification of unit roundings per mode. In forming the Gram product the six rounded multiplications in \(B_1^*\lambda\) have amplification below 2000 each before summation, and the last factor \(2000/(501(m^2+3n^2))\) is \(1/(1.002 |K|^2)\). Even \(10^6\) units per mode across 15000 modes are below \(10^{-9}\). The \(\lambda\)-input error is negligible since each entry of \(W\) at the nodes is below \(10^7\), and the final output scale is \(2^{40}\). With \(\sum|\lambda_i|\le5\), this gives errors in \(S,d_i\) below .0002 as stated.

For integer ranges the checked bound on the absolute sum of the rounded weights gives an absolute accumulator bound below \(2^{126}\) for the raw moment arrays. In the cosine transform before these weights, at most 512 terms have magnitude bounded by \(2^{60}2^{56}\) in each component. In the projections the cached coefficients have modulus below 14 at scale \(2^{57}\) in either component, and the sum of their products against rounded cosines at scale \(2^{60}\) stays below \(2^{126}\) for at most 20 orders. The table dot products have bound \(2^{90}2^{24}\cdot2000<2^{126}\). Full-scale arguments in shifted dot products stay below \(2^{19}\) by the real size bounds. The arithmetic utilities handle the larger intermediate products by unsigned limbs, as in 16-domain. In particular the middle unsigned sum in mul fits since both magnitudes are less than \(2^{127}\).

## Reproduction

From the experiments directory, adding the local GMP include and library paths if necessary, use

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all 18-ellipse.cpp -o /tmp/e18
    /tmp/e18
    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all 18-six.cpp -lgmp -o /tmp/s33
    /tmp/s33 18-table.txt > /tmp/sample33
    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all -DHIGH18 18-six.cpp -lgmp -o /tmp/s48
    /tmp/s48 16-table.txt > /tmp/sample48

Each table gives 58081 rows. Use the terminal verifier in 16-check. The first low-family run used an equivalent .033-only compilation before inclusion of the .048 branch and gave SHA-256 \(\mathtt{059502b5845f4c4b17c36ce80d5a317bcb189dd9e628b5910a5968c9f73f2433}\). The high-family SHA-256 is \(\mathtt{558a3dc26cc418a5b720c9be09659a31d301c210ba7f2d850180d7021f37a8c5}\). Both terminal runs passed as recorded in [16-check](16-check.md).

