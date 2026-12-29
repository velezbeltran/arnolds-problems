# [1970-6](../../../catalog/1970/1970-6.json) · Green trace estimates through frequency .04

29 December 2026. **Candidate auxiliary estimate.** Use the basic equal triangular triple and notation of [20-subcritical](20-subcritical.md). Here
\[
               0\le\phi\le .20,\qquad 0<\omega\le .04 ,
\]
so \(l>.98,\ \kappa>.8487,\ \epsilon=\omega/\kappa<.0472\). Replace \(S_\alpha\) by the multiplier \(S\) which vanishes through the first shell, is \(1/(3-1-.10)\) on \(\Lambda=3\), and \(1/(\Lambda-2)\) on the remaining shells \(\Lambda\ge4\). The estimates below control only the trace matrix, without a spectral comparison for the residual skew term. The latter must be supplied separately.

The more demanding input here is passage through a rounded saddle at first frequency. I use a uniform position comparison on the whole section followed by local estimates for the logarithm. The integer verification follows the scheme in 20-subcritical with both signs of frequency on the radial row.

**Claim.** The trace inputs in [16-middle](16-middle.md) hold. Explicitly the analogue of (4) in 20-subcritical has componentwise error at most \(.1\omega(U+A)\). In (5) there
\[
 E\le1.7,\qquad |H_1|\le2.5,\qquad G\le2.
\]
In (6), writing \(\mathcal T S B p=(X_1 u+Y_1 a,X_2 u+Y_2 a)^t\), we have
\[
 -2\le X_1\le-.15,\quad |Y_1|\le.6,\qquad |X_2|,|Y_2|\le .45 .
\]
In the conjugate sector use (7) of 20-subcritical with
\[
 |\mathcal T p-2l\bar a|\le(2U+A)\omega,\quad
 \mathcal T S\mathcal T^*\le g_-/\omega+7,\qquad
 |\mathcal T S Bp|\le1.3(U+A).
\]

## Geometric estimates

Use the matching coordinates of [20-beyond](20-beyond.md) with \(L=\pi/(6\epsilon)>11.09\), \(J=L,2L,4L\) on the three types of passages, \(C=2l/d\), \(Q=C e^{-J}\le3.55\cdot10^{-5}\), \(q^2=|H+l|/(d^2l)\). For \(h=C e^{-x}\), \(0\le x\le J\), let \(R(h)\) be the straight radius \(r_s(x)\) of that edge, and \(R_2\) the corresponding radius on the other ray of the turn. Write \(D_0=Q^2/h\). We will compare with
\[
                   \mathbf a R(h)+\mathbf b R_2(D_0).
\]


The logarithmic series in [20-band](20-band.md) gives
\[
 |\log(q/Q)|\le15 Q^2(1+|\log Q|).
\]
Indeed \(x_E=d^2 l q^2,\ |z|\le5.6 q^2\) in that series for \(q<2Q\). The tail past the first term in the sum is at most \((2/9)(|z|/(1-|z|))(\log(27/|z|)+4)\). The prefactor \(l/v\) differs from 1 by at most \(.76 q^2\), and replacing \(v\) by \(l\) in the logarithm costs at most \(2.3 q^2\). Thus half the period times \(\kappa/m\) differs from \(\log(C/q)\) by at most \(5 q^2(1+|\log q|)\), with \(m\) the visit count. Bracket first with \(q/Q\in[.99,1.01]\), then apply that bound again. In particular \(q^2/Q^2\in[.99999,1.00001]\).

In the coordinates \(\mathbf a u+\mathbf b y\), the smooth factor of \(q^2=u y f\) equals
\[
 f=\operatorname{sinc}(du/2)\operatorname{sinc}(dy/2)
       \cos(\phi\pm du/2\pm dy/2)/l ,
\]
with signs fixed by the sector and \(\operatorname{sinc}(t)=\sin(t)/t\). For \(0\le u\le 2.05,\ 0\le y\le.001\) this gives
\[
 |f_y|\le .09+.193u,\qquad |1-f|\le .089(u+y)+.13(u+y)^2 .
\]
Use \(|\operatorname{sinc}'t|\le |t|/3\), \(|\sin\phi|<.20\), the angle addition formula and the quadratic remainders.


On the whole axis through the section \(f(u,0)\in[.5,1.021]\) by the radius formula. The section lies at \(u+y\mathbf a\cdot\mathbf b=R(C)\in[1.58,2.05]\), so from there to \(u=Q/2\) the graph has \(y\le2.01q^2/u\) and \(f+yf_y>.499\), by continuation as in 20-beyond. This includes a possible extension of at most \(q^2\) past the critical section. Relative to \(du/u\), dimensionless time densities differ by at most
\[
 \frac{2(.09+.193u)y}{.499^2}
 \le (1.46/u+3.13)q^2 .
\]
The section adjustment costs at most \(2q^2\). Integrating down to \(u=.20\) costs at most \(17q^2\) including this adjustment. For \(u\le.20\), \(f,\ f+y f_y>.975\), so the density discrepancy is bounded by \((.20/u+.42)q^2\). Convert back to distance with critical logarithmic speed bounded by 1.022. This gives \(|u-R(h)|\le 37q^2\) everywhere, and, for \(u\le .2\),
\[
 |u-R(h)|\le1.023 q^2(.20+.42u\log(.2/u)+17u)
          \le(.24+17.4u)q^2.
\]
These estimates ensure the graph covers the whole half-time, since \(R(Q)\) differs from \(Q\) by at most \(.12Q^2\). The conversion uses \(e^t-1\le1.0001 t\) for the positive upper bound \(t\) on the change in logarithmic position, which is below .0001 on this graph.


By \(R'(h)=1/(1-2sk h/C+h^2/C^2)\), on \(h\le.18\) we have \(|R(h)-h|\le.12h^2\), while on the whole interval \(.64h\le R(h)\le1.05h\) by the arctangent lower bound and this derivative. Thus \(h\le.18\) implies \(u<.20,\ u/h\in[.975,1.025]\). On this range \(u>.999 Q,\ y\le1.03Q\), using monotonicity of \(u\) and the endpoint estimate. In \(y=q^2/(u f)\), replacing \(f\) by 1 costs \(.26Q^2\) by the bound on \(|1-f|\). Replacing \(q^2\) by \(Q^2\) costs \(.014Q^2\) after division by \(u\). Finally
\[
 \frac{|u-h|}{uh}\le
    \frac{(.24+17.4u)q^2+.12h^2}{uh}<.38 ,
\]
and replacing \(D_0\) by \(R_2(D_0)\) costs at most \(.12Q^2\). For \(h>.18\) use \(u>.63h\) and the global graph bounds. Altogether the physical position error from the mapped curve is at most
\[
 \delta(h)=
 \begin{cases}
 (1.2+20 h)Q^2,&h\le.18,\\
  70 Q^2,&h>.18.
 \end{cases}                                                     \tag{1}
\]


## Log errors

As in 20-beyond use the physical logarithm for the same vertex, and add to the straight interaction the rounded-minus-straight **linear** logarithmic difference. Here are explicit errors in this comparison. They are for one moving half of length \(J\) integrated against another of length \(K\), before row factors. In the following bounds the expressions polynomial in \(J,K\) times \(Q\) or \(Q^2\) are maximal at \(L=11.09\) for the indicated multiples of \(L\), by logarithmic differentiation. Use \(Q\le2.31e^{-J}\).

The radii of actual, mapped and linear points of scale \(h\) are between \(.62h\) and \(1.8h\), by (1) and the angle, splitting at \(h=.18\) beyond which the transverse part is negligible. For \(h\le.08\) the lower bound improves to \(.84h\). Near either endpoint of the motion between actual and mapped, a ball of radius \(th,\ 0<t\le.1\) meets at most \(7t\) of the other half in parameter length if \(h\le.08\), and \(40t\) otherwise. Indeed the other scale \(h'\) is at least \(.4h\) and below .25 in the first case. Its projected derivative perpendicular to the other turn direction is at least \(.80 h'\), by \(d h'R'(h')\) on the mapped half and \(d u(f+y f_y)\) on the actual one. The latter differs by at most \(10^3 Q_{\rm other}^2\) by the derivative bounds above. In the second case \(h'\ge .28h\) and the projected derivative is at least \(.34 h'\). The same estimates hold for straight or linear halves.


Thus the actual-to-mapped log cost is at most
\[
 I_1(J,K)=(10K+14(1+2J))(1.2+20J Q)Q+
                       (10K+80(1+2J))875 Q^2 .
\]
Indeed use the ball integral of 20-beyond with displacement \(\delta(h)\), noting \(\log(1+.1h/\delta)\le 2J\). On \(h>.08\) use \(\int 70Q^2/h\,dx\le875Q^2\). This estimate accounts also for the possibility of a logarithmic change when the displacement is small compared to a contact distance.

Next compare the mapped log change to the linear one. Use the signed coordinate map \(\Phi\) of 20-beyond and \(\Psi(u,v)=\log(|\Phi u-\Phi v|/|u-v|)\) on planar vectors. When both oblique coordinates have modulus \(\le.125\), the axis second derivative has modulus below .24 by \(R'\), so \(\|D^2\Phi\|\le.48\), using squared coordinate norms at most \(2|u|^2\). Here \(|u|,|v|\le.25\), and
\[
 |\Psi|\le .55\max(|u|,|v|),\qquad
 |\nabla_u\Psi|\le1.2(|u|+|v|)/|u-v|.
\]
Indeed \(\|D\Phi-I\|\le .48|u|\) and for vectors \(a,b\) the difference of the log gradients has norm \(|a-b|/(|a||b|)\). These arguments apply to the same signed map at every ray of this vertex.


Move a linear point of scale \(h<.025\) by \(D_0\), keeping the other linear or linearly rounded point fixed. At other scale \(h'<.125\), start at distance \(r\). For \(r\ge.4h\) the change in \(\Psi\) is at most \(23D_0\), by the gradient bound for \(r\ge2D_0\) and the value bound otherwise (then \(h\le5D_0\)). For \(r<.4h\) use \(\min(2h,7hD_0/r)\) by the same split. On this latter region the length within \(r<th\) is below \(7t\) for \(t\le.4\), since \(h'\ge .6h/\sqrt3\) and the projection speed is \(d h'\). Thus the integrated bound is \(23KD_0+49D_0(1+\log(h/D_0))\). For \(h'\ge.125\) use distance to the vertex directly, bounding the two log changes together by \(6D_0/h'\). Here both moving radii stay below \(1.8h\), both fixed radii exceed \(.62h'\), and mapped displacement is at most \(1.05D_0\). This contributes at most \(48D_0\) in integral.

For \(h\ge.025\) use the direct ball estimates on both log changes with displacement \(1.05Q^2/h\), whose integral after division by \(h\) is at most \(840Q^2\). Thus with \(\int D_0\le Q,\ \int D_0\log(h/D_0)\le2Q\) the mapped-to-linear distortion costs at most
\[
 I_2(J,K)=(23K+195)Q+1680(10K+80(1+2J))Q^2.
\]


For the smooth parts at one vertex, or at distinct vertices when the moving scale is below .25, use Lipschitz constant 2. Indeed the other half-edge stays at distance at least 1.58 from the moving vertex, by projection as in 20-band-kernel, up to positional error less than .001. The derivative bound follows from the lattice series in a nearest image, using
\[
 |F'|_{\rm phys}\le
 1/r+\big[(\pi/d)t+7.2t^5/(1-t^6)\big]/B_0 ,
 \qquad t=r/B_0\le1/\sqrt3 .
\]
At the same vertex drop \(1/r\) for the regular part on the original image, where \(t<.51\). On larger moving scales and distinct vertices use Lipschitz constant 11 away from the .1-neighborhood of a contact. The only such contact is at a shared edge midpoint by the separation estimates of 20-band-kernel, and then both scales exceed 1. The source portion in a ball of radius \(t\le.1\) there has length \(\le 6t\), by projection. The moving time interval with \(h>1\) has length below one. Hence all these changes together cost at most
\[
 I_3(J,K)=
 2K(1.05Q+70J Q^2)+11K(70J+5)Q^2+
       (10K+12(1+2J))80Q^2 ,
\]
using the ball estimate on the logarithm for the last term. Here we compare directly between actual and straight positions. Smooth derivatives are estimated along the joining segments.


Each motion costs at most \(B_0\) times the two absolute row weights times \(48(I_1+I_2)+144 I_3\). Thus both motions together cost below 1.20 for the angular diagonal, .031 for the cross term and .00001 for either radial diagonal, using weights .197 and .0046. For instance at \(J=K=11.09\) the three bounds are below \(.02069,.01998,.00101\).

In the homogeneous angular diagonal the endpoint errors are below .012 by the series of 20-band-kernel. In detail \(e^{-L}<.0000153\), each omitted \(J_\nu\) term costs at most \(10e^{-mL}/m^2\), and in the rounded correction the tail of the double exponential integral outside the half-lengths costs at most \(2e^{-mL}/m^2\) per exponential. Sum with the two signs and factor \(2/m\) on odd orders, and multiply by \(12B_0a_0^2\). Use the upper estimate
\[
  -1.60\cdot12 B_0 a_0^2
\]
for the homogeneous remainder after subtracting \(g_a/\omega\), including those errors. Indeed the first negative term has magnitude at least \(1.48\) before multiplication, the third at least .109, and the fifth and seventh together at least .016.


The mixed homogeneous term still vanishes to \(10^{-6}\), as in 20-subcritical, since \(Q_{\rm tri}/Q_{\rm hex}=e^{-3L}\). Using the ball argument there costs at most \(L(40L+80(1+8L))e^{-3L}\) per pair before weights. The radial not-leading terms cost at most .40 in either character including rounding since
\[
 12 B_0 b_0^2(8(T/\epsilon)\pi^2/24+1.203)
                   +48B_0 b_0^2\cdot8<.35
\]
for the larger \(T=2\pi/3\), where \(\epsilon\) here is positive.

### Extension of the regular terms

The regular integrands of 20-band-kernel obey
\[
 |R(x,y)|\le 12 e^{-\max(x,y)}\quad(\max(x,y)\ge11),\qquad
 |f_u(x)|\le 6 e^{-x}\quad(x\ge11).
\]
To verify the double estimate set \(x\ge y\). Distinct vertices give a bound \(2\cdot1.3 h\) by the physical derivative at distance above 1.57 and \(R(h)\le1.001h\), plus at most \(2e^{-x-y}\) for the contact subtraction. At the same vertex the lattice regular part has physical derivative below one and contributes at most \(2.1h\). In the log ratios write \(h'=Ce^{-y}\). Direct integration of the radius derivative gives \(|R(h')-h'|\le .28(h')^2\).


For different directions compare \(R(h)/R_2(h')\) with \(h/h'\). Their difference has modulus at most \(2\cdot.28h/.64\), and the scalar log derivative for this ratio has modulus at most \(1/d\) by angular separation. For equal directions the divided difference of \(R\) at \(h,h'\) changes by at most \(.6h\) upon replacing \(h\) by zero, using \(|R''|\le1.2\) and the integral of \(R'\) on the segment. It is at least \(1/2.4\) by the derivative formula. In both cases the small-radius single logarithm costs at most \(.13h\). This proves the bounds, the single-ray case being immediate from the same estimates.

Consequently extending the regular terms beyond their actual cuts to infinity costs at most .20 per angular diagonal and .025 per mixed term. The check uses \(144B_0 a_0^2\cdot24(L+1)e^{-L}\) for the double integral in the angular case, with the separate contact term below .001. In the mixed case replace \(a_0^2\) by \(a_0 b_0\) and allow also \(24 B_0 a_0\cdot6e^{-L}\) for singles. In the radial cases \(J\ge2L\) so these errors are below .001.


## Integer computation

For the mixed entry the radially rounded turn is much smaller than the angular one. The two interact with the same label factors as in 20-subcritical. On conjugating the second character's fields we may work with signed \(\epsilon'=-\epsilon\) and \(T'=-\pi/3\) instead of \(+\epsilon\) and \(2\pi/3\). In particular the radial weight uses signed \(b'=\epsilon'/(12d)\). After this conjugation the sum of the four integrated weights on each vertex again equals \(i\bar e_j/3\). Hence the regular formulas extended to infinity use the same coefficients with signed frequency.

Use the integer scheme of 20-subcritical with the first five interpolation panels. Include twelve signed ranges \(\pm[.008j,.008(j+1)]\), \(0\le j<6\), in a common evaluation of each kernel value. On positive arguments \(0\le x|\epsilon'|\le1.008\) use endpoint monotonicity of sine and cosine, changing the sine sign for negative frequencies. Their Taylor evaluations remain within the previous degree bounds. The contour arguments there still apply since on complex section time the imaginary part of the cosine argument has modulus below .007, and in the phase continuation frequency is held fixed. All row weights remain below .197.


The same .046 interpolation allowance and .011 quadrature allowance per node apply. The tail from 21 costs less than .001 by the preceding bounds. With the sum of absolute interpolation weights bounded by three, .15 per entry covers these estimates. The consumer checks the regular extended values against
\[
                     4.50,\qquad .90,\qquad .50
\]
in absolute value in the angular, cross and radial entries respectively, using the radial bound alone for negative frequencies. The extension from the actual finite cuts is accounted for separately.

## Finite spatial comparison

Use the recurrence in 20-band with **signed** frequency on the conjugated fields. In the conjugate case use \(B_0^{\rm row}=-i/3\) for the single-circle constant integral, because the sign of \(\sin T\) reverses. Its value at signed index \(h=\pm1\), for both choices of sign, is
\[
 -\frac{e^{ih\phi}}{3d}
       \left(l\frac{\rho}{\sinh\rho} e^{hX}
                      -l\cos T-h k\sin T\right),
\]
where \(\rho,X\) also carry the sign. This follows from integrating the signed constant and step parts through \(T/\epsilon\) in the two identities of 20-band. Consequently all constant and boundary terms from the single-circle formulas cancel on the full first spatial shell as there, since \(\sin T=-2d\cos T\) in both conventions. Use the same recurrence with \(e^{iT}\) negated in the conjugate case, and \(b_0\) signed. The primitive coefficients after conjugation also take an overall minus sign on account of \(i\); only magnitudes in this sector are used.


On the first 28 spans the signed-wave recurrence and actual profiles differ by less than \(6jQ\) for the angular row at span \(j\), with \(Q=C e^{-L}\), and \(10^{-6}\) for either radial row. Indeed the angular positional error and extension past the vertex constants cost at most
\[
           12 a_0 j(1.05Q+70LQ^2+1.05Q)<5.1jQ .
\]
The radial positional comparison uses no extension past its cut and \(Q\le2.31e^{-2L}\). For the recurrence endpoint errors at a cut \(M\ge2L\), on one circle the first signed coefficients cost at most \(30\gamma e^{-M}\) in cut errors for weight \(\gamma=a_0\) or \(|b_0|\), by the exponential tails of the sine and cosine formulas. At recurrence step \(j\) the four endpoint exponentials have error at most \(4j e^{-M}\) each by the radius bound. Multiply by \(2l\gamma/j\) from solving the first difference, then by at most \(1/l\) in the explicit recurrence. Propagate the sum by
\(\prod_{j<n}(1+2|\epsilon|/j)\le\exp(.096(1+\log n))\)
and sum three circle contributions. For \(n\le28\) this is below \(10^{-7}\) on the radial rows, and even through \(n=1000\) is below \(10^{-11}\) on the angular row since there \(M=4L\). These errors decrease at least linearly with \(\omega\) by their exponential bounds.


On \(p\) this proves the first claim using (4) of 20-subcritical and \(18Q<.017\omega\). The conjugate radial expression is the complex conjugate of the second entry there with signed arguments, up to \(10^{-4}\omega(U+A)\), so its difference from \(2l\bar a\) is below \((2U+A)\omega\) using \(|X|<.24\omega,\ |\rho|<1.86\omega\).

For spans up to 100 and 1000 the absolute angular row bounds are 6.5 and 8.4 respectively, from the starting bound 1.221 and
\[
 3\cdot 1.221\cdot1.021\exp(.096(1+\log n))+6nQ.
\]
For larger spans use \(5(1+\log(2n))\) by the vertex constant cancellation and the bound \(\min(2,4n e^{-x})\) on wave differences at the vertex. The radial rows have total variation at most 2.42.

The script applies the change from the Green multiplier to \(S\) through span 28. It uses \(-1\) on the first shell for this change, \(1.1/[\Lambda(\Lambda-1.1)]\) at 3, and \(2/[\Lambda(\Lambda-2)]\) at larger squared frequencies. Beyond span 28 the angular diagonal therefore costs below .65 using the integral
\[
 22\int_{28}^\infty g(t)^2 t^{-3}dt
\]
where \(g\) is successively 6.5 through 100, 8.4 through 1000, and the logarithmic bound afterwards. This uses \(6j\) waves of \(\Lambda\ge3j^2/4\) per span and integration starting at the integer immediately below each first included span. Use 2.42 instead to obtain .083 on the radial diagonal. Cauchy gives .24 on the cross term.


Through span 28 the omitted row errors cost below .11, .04 and .001 respectively on the angular, cross and radial entries. Indeed above the first shell the sum of the positive multiplier changes times span is at most
\(43\sum_{j\ge2}j^{-2}<28\),
using \(\Lambda-2\ge\Lambda/2\) on \(\Lambda\ge4\) and the specified change at 3. Include the six first harmonics for a bound 34 on the absolute sum times span, and use \(6Q<.000214\), \(10^{-6}\) and the row bounds. In the primitive entries (6), through span 28 the error is at most \(4\cdot .000214\sum_{j\ge2}(j^2-2)^{-1}<.001\). Only axes occur with primitive amplitude \(2/(3j)\). Above 28 use
\[
             4\sum_{j>28} \frac{g(j)}{j(j^2-2)}<.019
\]
by the same piecewise integral comparison.

The script uses 100 phase intervals of width .002 and ten frequency intervals of width at most .005 in absolute \(\epsilon\) through .048. In the recurrence for \(\rho/\sinh\rho\) bound the denominator beyond \(1+\rho^2/6\) by \(3\cdot10^{-7}\). Other interval conventions are the same as in 20-subcritical. On the first character the tests, before the extension and geometry errors and the finite-wave allowances, are
\[
 E<-.55,\quad |H_1|<1.65,\quad G<1,\qquad
 -1<X_1<-.25,\quad |Y_1|<.48,\quad |X_2|,|Y_2|<.36 .
\]
On the second character they are \(G<6,\ |X_2|,|Y_2|<1\).


The angular diagonal thus has remainder below
\(-.55+1.20+.20+.65+.11=1.61\).
The cross remainder is bounded absolutely by \(1.65+.031+.025+.24+.04\). Each radial remainder increases by at most \(.001+.083+.001\) since the .40 homogeneous allowance includes the radial geometric error. These prove the claimed estimates, with .02 allowed per primitive entry.

## Reproduction

The integer verifier [20-middle.py](../experiments/20-middle.py) specializes [20-band-green.cpp](../experiments/20-band-green.cpp). Run with assertions enabled and available temporary paths from the repository root.

    check=work/1970-6/experiments/20-middle.py
    python3 "$check" --green > /tmp/green20m.cpp
    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined \
      -fno-sanitize-recover=all /tmp/green20m.cpp -o /tmp/green20m
    /tmp/green20m > /tmp/green20m.txt
    python3 "$check" /tmp/green20m.txt

The split-run convention END START from 20-subcritical applies on node indices 0 through 54. Each node emits twelve consecutive rows ordered by the six positive and then the six negative ranges, with absolute frequency increasing in each group.


My sanitized 660-row run took 8m53s on one CPU, with table SHA-256 `b3007fa2be8df730a532def754fa4cd2a1f44c5ed364b35839f513d07ab49bae`. The Python checks passed in 2m35s. Independent review of the geometry, interpolation and signed recurrences is needed.
