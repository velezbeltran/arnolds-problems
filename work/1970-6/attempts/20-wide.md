# [1970-6](../../../catalog/1970/1970-6.json) · Extending the quantitative phase interval

29 December 2026. **Candidate extension.** In [20-band](20-band.md) and [20-band-kernel](20-band-kernel.md) replace the parameter range by
\[
                        .5655\le\phi\le.567,\qquad \omega=1/125 .
\]
The test uses the same three constraints. To control the skew term more sharply I use a finite Fourier approximation to an orbit primitive as a trial in a quadratic identity. The optimization algorithm for selecting that trial needs no accuracy assumption. The other improvements concern the geometric turn estimates and the final displacement corrections.

## Geometric accuracy at the new parameters

Use notation of the two band notes, writing \(L_*=T_0/\epsilon,\ M_t=T/\epsilon\). Now \(.730<\kappa<.732,\ 47.77<L_*<48,\ 191<M_t<192\). Thus \(q_0=C e^{-L_*}<4\cdot10^{-21}\), \(q_*=C e^{-M_t}<e^{-190}\). We need a more accurate matching bound here than cutting directly at \(\sqrt q\).

In the chart of 20-band-kernel compare time from the section at common \(X\) on the outgoing arm all the way to \(X=q\), and at common \(Y\) on the other arm. Keep a fixed outer cut at coordinate \(10^{-4}\). The time-density error in \(dX/X\) or \(dY/Y\) is bounded by \(100q^2/X\) or \(100q^2/Y\) as there. These estimates hold down to \(q\) since the transverse coordinate is at most \(q\), and no conversion to physical radius is made. Including the change at the cut, dimensionless time error down to coordinate \(r\) is below \(100q^2/r+10^{18}q^2\). On a critical ray at coordinate \(q\), physical distance is \(q\) up to \(20q^2\) and dimensionless time differs from \(\log(C/q)\) by at most \(30q\). Thus each half-time differs from \(\log(C/q)\) by at most \(140q\). As in the companion note, bracketing and summing gives \(|\log(q/Q_n)|\le300 Q_n\), for \(Q_n=C\exp(-\pi n/(m\epsilon))\) in the respective cells. As before, bracketing uses these local charts up to \(2Q_n\); their estimates used only smallness relative to the fixed chart.

For the first resonant orbit the positions on the inner ray pieces at common dimensionless time \(x\) can now be written, up to relative error \(10^{-16}\), as
\[
        \Phi\left(v C e^{-x}+v' q_0 e^{x-L_*}\right),
\]
in coordinates centered at the vertex. Here \(\Phi\) is the map applying exact critical radius in place of the exponential on **each signed coordinate** in the basis of the two unit edge directions. Precisely, \(t=C e^{-x}\) on a positive axis is replaced by \(r_s(x)\) with sign label \(s\) of that ray, and a negative argument uses the opposite ray and opposite sign label. The arctangent formula makes the map smooth with derivative identity at zero and second derivative bounded by 100 in the chart. To verify the approximation, in Morse coordinates the critical longitudinal coordinate differs relatively from the true one by at most \(300 q^2/r+3\cdot10^{18}q^2\), by the preceding time bound and the logarithmic flow derivative. The true transverse coordinate is \(q^2/r\). Replacing it in physical coordinates by \(q_0^2/(C e^{-x})\) costs at most \(2000q^2+10^{19}q^3\) in absolute distance by \(f=1+O(r)\), with constant 20, and the scale comparison. This estimate applies with \(X,Y\) exchanged, including the conversion between \(Y\) and its physical coordinate. Indeed the difference in \(v\) at fixed \(Y\) from varying \(X\) down to zero is at most \(20XY\) by differentiating \(Y=v f\). The ordinary parts outside the chart use the exact straight positions to relative error \(10^{-16}\) by the outer graph bounds, with the second term negligible there. Turn endpoints and time origins differ from their ideal values by less than \(10^{-16}\) in dimensionless time, by adding at most twelve half-times.

Here is further detail on passing from \(\Phi\) to the linearized log ratios. Compare the logarithmic pairing on these mapped curves to that on mapped straight rays, and in the difference replace \(\Phi\) by the identity. Write
\(\Psi(u,v)=\log(|\Phi(u)-\Phi(v)|/|u-v|)\).
On the chart of radius \(5\cdot10^{-4}\),
\[
 |\Psi|\le200(|u|+|v|),\qquad
 |\partial_u\Psi|\le 1000(|u|+|v|)/|u-v|
\]
by the derivative bounds. When moving the first point of radius \(r=C e^{-x}\) by \(D=q_0^2/r\), on scales of the other point outside \([r/8,8r]\) the error is at most \(5000D\). In this comparison the segment from the straight to the rounded point stays at radius between \(.86r\) and \(2r\). On comparable scales the change is bounded by \(4000r\) inside distance \(2D\) of the original point and by \(20000r D/|u-v|\) elsewhere. The dimensionless length within any ball of radius \(s r\) on these comparable pieces is at most \(50s\) per half-ray, by projection perpendicular to the other turn direction. Integration on doubled distance intervals thus gives at most \(10^7 D(1+\log(r/D))\le2\cdot10^7 q_0\) per half-ray. Moving the second point gives the same bound. Outside the chart or on different vertices the effect on smooth separated terms is negligible by the ordinary derivative estimates. The analytic part of the local kernel also changes by \(O(D)\), with constant 10 in physical units. Extending the homogeneous correction to pieces with \(r\ge10^{-4}\) involves relative displacements at most \(10^8 q_0^2\), negligible by the log estimate.

For precision, a positional error \(10^{-16}\) in radial scale costs at most \(10^{-10}\) in logarithm integral against a unit dimensionless time interval by the ball argument in 20-band-kernel, with length factor \(10^3\); summing shells costs at most \(10^3\cdot 10^{-16}(30+10\log(10^{16}))\). One may also sum directly against an entire half-ray. On comparable pieces within a factor eight use the same ball estimate, by projection or the critical derivative bound, with length factor \(10^3\) over the whole comparable part. Else use relative log change \(\le 10^{-14}\) on length at most 192. With at most \(12\cdot192\) moving length against twelve half-rays, weight product below .06 and \(B_0<7.26\), these changes and the distortion estimates cost below \(10^{-4}\) per Green entry. Time endpoint changes cost less than \(10^{-6}\) using the absolute bound on an integrated log from 20-band-kernel. The first row on signed Fourier waves through span 256 differs from \(A_T\) by less than \(10^{-10}\) per wave of unit amplitude. Indeed on the ordinary parts positions differ by \(10^{18}q^2\) times at most 10, while the integral of the transverse displacement in the chart is at most \(2 q_0\) per half. Section phases differ by at most \(\epsilon 10^{-16}\). The critical continuation past \(L_*\) has cancellation of vertex constants.


## Finite arithmetic with the three constraints

Use the homogeneous formulas of 20-band-kernel with the following tolerances. The endpoint tails in \(AA\) cost below \(10^{-12}\) by integrating the exponential series past \(L_*\), since \(e^{-L_*}<2\cdot10^{-21}\). For the one-sided turn in \(A,A_T\) use
\(12B_0a^2\cdot60\epsilon^2<.034\)
by the sharper derivative estimate there. Its ray extension error is below \(10^{-6}\) by the same split at \(L_*/2\), since \(e^{-L_*/2}<5\cdot10^{-11}\). The even-mode error in \(BB\) is at most
\(12B_0b^2(8M_t\pi^2/24+1.203)<.064\).
The leading increase in \(A_T,A_T\) is between 3100 and 3300, with the endpoint and denominator errors bounded by 100 as there. The odd-mode sum uses its previous truncation bound. These estimates and the preceding geometric errors allow
\[
 |M_{13}|\le.04,\qquad |M_{23}|\le.002,\qquad
 2800<M_{33}<4000 .
\]

For the regular terms use the very same quadrature. In the bounds on the analytic continuations use phase disks of radius .01 about .566 and .5665. The estimates remain valid, in particular \(|k|<.55,\ |\epsilon|<.0112\) and the cosine has modulus \(<1.01\) by bounding the imaginary part of its argument. On complex phase disks one can use \(|\partial_\phi\epsilon|<.008\). Interpolate at nine equally spaced phases from the center minus .0005 to the center plus .0005, with indices \(-4,\ldots,4\) or \(0,\ldots,8\) in \(\phi=.566+j/8000\). The Cauchy interpolation bound is
\(1.2\cdot10^7(.05)^9/(.95)^{10}<.00005\)
since on the rescaled interval \([-1,1]\) opposite node pairs contribute \(|x^2-x_j^2|\le1\) in the numerator product. The absolute sum of Lagrange weights is below 13 by the script over 1024 subdivisions. Thus .003 for each computed entry covers interpolation, quadrature and truncation, the geometric and time errors and the finite Fourier corrections to the Green entries.

In the recurrence use the same formulas with \(\rho<.0173\) and a denominator remainder at most \(10^{-9}\) for \(K\). The cut errors at \(M_t\) are now below \(10^{-70}\) through span \(N=256\) by the product bound there. The finite-wave errors from \(A-A_T\) cost below \(10^{-6}\) per matrix entry or forcing component, since each wave error is \(\le10^{-10}\), the coefficients are bounded by 100, and \(\sum_{\Lambda>1}1/(\Lambda(\Lambda-1))<20\) by shell counting. For the forcing use the signed axis formula for \(z\) and the six first harmonics for \(p/\omega\). Signed powers are evaluated at phase interval midpoints and enlarged by \(.00011|j|\) on each coordinate for the phase \(2j\phi\), using interval widths at most .0001.

With the same \(P_1,Q_1,H,r,E_0,l_0\) as in 20-band the script verifies
\[
 700<P_1<780,\quad 340<Q_1<380,\quad |H|<3,\quad
 |(r-E_0l_0)_j|<6 .
\]
The third forcing is below \(10^{-6}\). The first block inverse has norm below \(1/330\), its separate solution has norm below .7, and the Schur denominator exceeds 2700. Thus \(|\lambda_3|\le 1.1\cdot10^{-5}\) initially. Allowing \(10^{-6}\) per component for neglecting this equation and the finite-wave errors gives
\[
 |\lambda_1|<.595,\quad |\lambda_2|<.231,\quad
 |\lambda_3|<10^{-5},\quad |\lambda_2| b+10^{-5}a<.032\omega,
\]
where the third bound follows by resubstitution in the third equation. Consequently \(D(U_{>N})\le\lambda^t M\lambda<320\). As in 20-band the finite coefficients give \(D(U_{\le N})<46,\ \|U\|_2<1.83,\ \|U\|_4<10.01\). In particular \(D(h_0)<24\). The script variable **lead** after solving the two equations bounds from above
\[
 Q(U)-2\Re\langle i Z,U\rangle+\langle p,J_0p\rangle/\omega-\|Z\|^2
\]
up to the extra \(2\sqrt{320}\sqrt{8(1+A_p^2)/(9N^3)}<.01\) for truncating \(iZ\). The \(10^{-5}\) allowance inside the script covers the effects of the third component on the scalar value and the above finite-wave errors, by the expansion in 20-band.


## Higher constraints

Here are the changes to the higher-trace construction of 20-band. Use straight sources out to \(e^{120}q_*\) in the local representation of \(h_0\) and evaluate on the disk of radius \(e^{75}q_*\). The remaining gradient bound is \(e^{-95}/q_*\), since \(q_0>e^{-48}\), the omitted straight sources are at least \(e^{120}q_*/2\) away, and the other polynomial and regular terms satisfy the bounds there. The density bound \(.24\omega^2\) holds unchanged. So does (3) there, with the reduced number of pieces compensating for \(\omega\). For instance the paired charge can be written by combining \(\lambda_1-\lambda_3\) on the first turn with \(\lambda_2,\lambda_3\) on the straight rays. It needs fewer than 3000 unit pieces with weight at most one. The constant cutoff still costs at most \(230\omega^4\), since a phase variation below .023 over the log-length two keeps the integral lower bound \(.99/\kappa\).

Use (4) of 20-band to compare to the straight halves through \(s=70\). The relative errors are below \(10^{-43}\), by the chart at scale \(q_* e^{70}<e^{-120}\), the section matching bound and the straight radius formula. The actual radii stay above \(.9q_*\). The integrated effect is below \(10^{-6}\) by (3). After \(s=70\) the relative error comparing directly to the critical path at equal section time is bounded by \(10^{24}e^{-2s}\), by the graph and chart estimates above, costing below \(10^{-6}\) per half by integration of (3). The endpoint errors at this scale are negligible by the same matching bound.

For a sharper bound on the displacement in (4), write the moving point in rescaled coordinates as \(u e^s+t u'e^{-s}\), \(0\le t\le1\), and a source as \(v e^y\), \(y\ge-.001\). First take \(v=u\). By projection perpendicular to \(u'\) both endpoint distances are at least \(d|e^s-e^y|\). Thus the absolute log change is bounded by
\[
 \log\left(1+e^{-s}/(d|e^s-e^y|)\right).
\]
On \(|y-s|\le1\) the integral in \(ds\,dy\) is bounded by \(1.84(2+\log(1+1/1.84))<4.5\) using the integral inequality in 20-band and \(1/(d(1-e^{-1}))<1.84\). The two tails together cost less than 1, by integrating \(1.84e^{-2s}\) on \(y<s-1\) and \(1.84e^{-s-y}\) on \(y>s+1\). For the other three directions the segment has radius at least \(d e^s\) and angular separation at least \(\pi/6\) from that ray, since it stays in the half-sector adjacent to \(u\). Hence the log derivative in \(t\) has absolute value below \(2.31e^{-2s}\) for \(y\le s+1.3\). Above this range use \(2e^{-s-y}\), since the radius is at most \(\sqrt3 e^s\). Their integrals total below 2.5 per direction. Thus the combined log bound is 13, and each first remaining turn, including both halves, costs below \(10\omega^2\) since \(2\cdot.24\cdot13/.730<9\). The later orders have successive ratios at most \(e^{-143}\), so their \(10^{31}q_n/q_*\) bounds from 20-band remain negligible.

Use the same bump profiles with \(f(u)=(1-|u|/.6)_+\) in place of the width-one transverse factor. On the first twelve bumps the radius is at least \(.54q_*\) by the two possible sector angles, so their supports avoid the constant cutoff. The squared gradient cost is still below .16 by the formula there with \(\int f^2=.4,\ \int f'^2=10/3\). Thus these cost at most \(12\cdot .16 (10\kappa/.99)^2\omega^4<110\omega^4\), and by the triangle inequality for the later negligible bumps
\[
 D(\Delta h)\le350\omega^4,\qquad
 \|\Delta h\|_2+\|\Delta h\|_4<10^{-36}.
\]
The latter bound follows from support in radius \(100q_*\) at three vertices and the unchanged supremum estimate. As there the cross term is negligible by the distributional identity and the preservation of the three rows. We obtain an admissible \(h=p-\omega Y\), \(D(h)<25,\ \|Y\|_2<2,\ \|Y\|_4<11\).


## Skew term and conclusion

For the period bounds (6) and (7) of 20-band replace 2.86 by 2.87, since \(4(l+.05)^3<2.87\). The same series and moment bounds give (7) unchanged and the derivative bounds hold already at \(x\le10^{-35}\) by the same argument. Apply the dual square with \(iZ\) on \(\mathscr R<125\), where \(1+\omega J_0\) is positive. One may first stop short of 125 and pass by integrability at the pole.

Here are explicit tail margins for this change. On \(P=P_{\rm orb}\ge784\), \(x\le2.87 e^{-P/8.8}<10^{-37}\), whence \(m(P)\le Px/(3V)\le P e^{-P/8.8}/45\). On the unit collars of these poles use \(A\le3x\) and
\(B\le13000(P/780)^2\)
in (3) of 20-brackets by \(v^2\ge.04x,\ |P'|\ge3/x,\ \omega=1/125\). The ratio bound 6 at unit separation still applies. The collar cost for the absolute potential in units of \(\omega^2\) is below .0003, using
\[
 \frac{36}{\omega^2}\sup_{P\ge784}(P+1)x\,D(h)
 +\frac{12\cdot13000\cdot100}{780^2\omega^2}
      \|(1+P)^3\mathbf1_{P\ge784}\|_2 .
\]
Indeed the squared norm is at most \( (3/45)\cdot 11\cdot 784^7 e^{-784/8.8}\) by the exponential bound and \(P/784\le\exp((P-784)/784)\). Off the collars the \(1+P\) multiplier is even smaller. The ordinary omitted terms before expanding \(h\) divide by \(\omega^2\) at worst for \(\|h\|^2\), by \(\omega\) for \(\langle h,J_0h\rangle\), and need at most one power of \(P\) for the dual square. Thus by Hölder with \(\|h\|_4\le10,\ \|Z\|_4\le3.4\) and \(1+P\le(1+P)^3/784^2\) their combined cost with the absolute potential is below .001 in these units.

Set \(V_1=Y+iZ\). Collecting the three skew terms **before** taking absolute values gives
\[
 \frac{F(h)}{\omega^2}\le
 \mathrm{lead}+.01+350\omega^2+.002+
                   \omega\langle V_1,J_0 V_1\rangle.
\]
The extra .002 covers the tail estimate and the negligible cross terms. Use any trigonometric polynomial \(f\) in the same character and put \(W=V_1-Lf\). Since \(J_0 Lf=i f\), self-adjointness and (7) give
\[
 \langle V_1,J_0V_1\rangle
 \le \Re\langle 2V_1-Lf, i f\rangle+
           4\|W\|_2^2+1.1\|W\|_2\|W\|_4 .
\]
The program chooses a rational trial on span 18 by finite integer iterations for the normal equations and averages it over rotations. Only its membership in that span and character and its explicitly evaluated coefficients are used. In ordinary Fourier coordinates the signed wave indexed by \(m\) contributes the phase \((-e^{2i\phi/3})^{\sum m_j}\) at lattice pair \((m_1-m_3,m_2-m_3)\). A left cyclic shift multiplies the coefficient by \(\bar\zeta\), so the averaging uses the opposite powers. Phase powers are enlarged by \(.00004|\sum m_j|\) at the midpoint on each coordinate. For a shift \(\nu=h'e_j\), \(h'=\pm1\), from wave \(\xi\) the multiplier of \(L\) is
\(-\det(\nu,\xi)e^{-ih'\phi/3}/2\)
by differentiating \(H\) and \(f\). The integer pair determinant is multiplied by \(d\). This computes \(Lf\) through span 19 with no omitted terms.

The variable **sk** evaluates the real pairing. The program temporarily uses \(U\) in place of \(Y\) and drops the negligible \(D'\) row on finite waves. Through span 256 use the squared sum for \(L^2\), and the geometric mean of \(L^2\) and the absolute coefficient sum for \(L^4\). Beyond this add the bounds for \(U\) already given and for \(iZ\) add respectively
\[
 \sqrt{8(1+A_p^2)/(3N)},\qquad 2 .
\]
The latter follows by Fourier convolution on the square or Hausdorff–Young, since
\((18\cdot .72^{4/3} N^{-1/3})^{3/4}<2\)
bounds the coefficient \(\ell^{4/3}\) norm on the six axes. The errors retained outside these intervals cost less than .005 on the total skew bound. Indeed each finite coefficient has error below \(2\cdot10^{-10}\) from the two angular rows, so the absolute sum error is below \(10^{-4}\), and the \(L^2\) error below \(10^{-7}\). The pairing error is at most \(2\cdot 1200\cdot10^3\cdot 2\cdot10^{-10}\) using the tested amplitude bound on the trial, and the difference \(Y-U\) has both norms below \(10^{-32}\). Use also the checked bounds 1 and 10 on the two computed residual norms.

Finally the program verifies \(\mathrm{lead}+\omega\,\mathrm{cost}<-.04\) on every phase interval, with **cost** the displayed skew bound before the .005 allowance. Thus \(F(h)/\omega^2<-.04+.01+350\omega^2+.002+.005\omega<0\). The same density and index arguments as in 20-band apply.


## Reproduction

The integer verifier [20-wide.py](../experiments/20-wide.py) also supplies a specialization of [20-band-green.cpp](../experiments/20-band-green.cpp) by changing only frequency, phase formula and loop bounds. Run from the repository root, with assertions enabled and temporary paths free for use.

    check=work/1970-6/experiments/20-wide.py
    python3 "$check" --green > /tmp/green20w.cpp
    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined \
      -fno-sanitize-recover=all /tmp/green20w.cpp -o /tmp/green20w
    /tmp/green20w > /tmp/green20w.txt
    for j in -6 -5 -4 -3 -2 -1 0 1 2 3 4 5 6 7 8 9
    do
        python3 "$check" /tmp/green20w.txt "$j" || exit 1
    done

For \(j=-6,-5\) take the consecutive halves of \([.5655,.5656]\). For \(j=-4,\ldots,9\) the band is \([.566+.0001j,.566+.0001(j+1)]\). As in 20-band all floating-point decimals printed are diagnostic. I ran the sanitized C++ calculation in two blocks of node indices \(-4\) to \(-1\) and 0 to 8. The SHA-256 of the concatenated table was `3120cc7580d32aea6238af27a38ab979eac4fad2eca7f79073f7fdcc2a94c223`. The first band's final upper diagnostic was \(-.0414822\).
