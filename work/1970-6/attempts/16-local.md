# [1970-6](../../../catalog/1970/1970-6.json) · Enlarging the first principal resonance

29 December 2026. **Candidate local comparison**, following [18-passage](18-passage.md) and [18-local](18-local.md), with their notation and conventions. The goal here is to allow a larger frequency and Fourier radius in the six-row method. Separate estimates are required at the secondary resonance and for the final sign.

### Range and claims

Take
\[
 .75\le h\le .824,\quad 0\le k\le .19,\quad
 \omega=.048,\quad R=.16,\quad N=80 .
\]
This rectangle satisfies the ellipse in [16-collars](16-collars.md). Directly
\[
 \kappa>.850,\quad C<4.40,\quad .0554<\epsilon<.0565,\quad
 Q_n\le4.4(9.2\cdot10^{-7})^n,\quad
 Q=Q_1<4.05\cdot10^{-6},\quad Q_2<3.73\cdot10^{-12}.
\]
Indeed \(D_0>.533,\ A<2.224,\ C^2=4l^3A/(dD_0)\). Also \(Q>2\cdot10^{-6}\) and \(10.58<L_0<11.30\). Retain all four functions \(U_j\), angular models and radial plateau of 18-local, substituting the present frequency. We bound their energy, the moment and projection errors, and the higher-resonance corrections. All gradient norms below use area mean.

### Passage estimates

The proof of 18-passage applies with the following updates. The log error \(|\log(q/Q_n)|\le110n Q_n^2\) follows from (3) of 16-collars and \(e^{-15n}\le Q_n\) as there. The size condition \(|XY|\le10^{-14}\) on the local rectangle is replaced by \(|XY|\le 1.7\cdot10^{-11}\) everywhere, since one coordinate has modulus below .000005. Thus all the estimates through (2) hold, including the section-time allowances. In the local integral we will use the variable \(w\) in (1), instead of shifting the position by the full time error in (2).

We give details and sharpen a few constants for \(n=1\). Measure dimensions of time in units \(1/\kappa\) throughout these comparisons. Split the turn at \(w=0\). On either half let \(u=q e^{|w|}\) be the larger exponential radius of the model, so the other radius is \(q^2/u\). For \(q\le u\le .18\), the position relative to the vertex is
\[
 Z_j(\pm u)+ Z_{j'}(\pm q^2/u)+e,\qquad |e|\le10q^2               \tag{1}
\]
and time density relative to \(d\log u\) differs from 1 by at most \(5q^2\). The phase without its section factor is the critical phase \(\exp(\pm i\epsilon\log(C_j/u))\) to within \(2200\epsilon q^2\), by integrating the density error from the cut using 18-passage. Including all section factors, and replacing \(q\) in the split and the model by \(Q\), the cumulative time shifts are at most \(30000 Q^2\). In particular all the section phases differ from their ideal values by \(<1700Q^2\).

For precision, write \(\rho=uQ/q\in[Q,.179]\), and put \(z= \rho v_j + (Q^2/\rho)v_{j'}\) in the physical tangent plane, with the two rays pointing out. Then
\[
 |z_{\rm act}-Z_j(\pm\rho)-Z_{j'}(\pm Q^2/\rho)|
 \le (11+450\rho)Q^2.                                             \tag{2}
\]
This uses the derivative bound 2 for \(Z_j\), absorbing both rescalings. The absolute phase error relative to the ideal phase is below \(1800Q^2\) and relative density error below \(6Q^2\). For \(\rho\ge .179\) compare directly to the critical leg at equal times from each section. The position error is at most \(21000Q^2\) by (2) of 18-passage and the outer comparison there. The mismatch at the switch in time is at most \(2500Q^2\). The dimensionless outer leg has length \(<4.3\) up to each section, since \(C_j<11\). The outer bound of 18-passage applies from .179 as well because its argument requires only the inverse chart and monotonicity at the cut.

### Linear disk and angular energies

Keep \(F,H,F_0\) and \(\mathcal P\) of 18-local. Its root formula, oddness, bounds \(|F|\le10,\ |\nabla F|\le14/Q\) and \(|\nabla F|\le8/r\) for \(r\ge4Q\) apply. For the derivative at complex-log midpoint, \(|H'|\le\pi,\ |H''|\le5\epsilon^2\) off the two seams and \(2\pi\epsilon+10\epsilon^2<1\) still holds. The half-angle stays \(>.55\) from a cusp at the midpoint.

Also \(|F-F_0|\le 14(Q/r)^2\) for \(r\ge4Q\), in particular
\(|\mathcal P (F-F_0)|<10^{-8}\). The angular Gram is diagonal by the same rotation argument as in 18-local. Its entries differ from (1) there by at most .0001. To check this last tolerance, write \(t=e^{-L_0}<.000026\) and \(a=t e^y,\ b=t e^{-y}\) for \(0\le y\le L_0\). Cut off \(3t^2\) from the upper endpoint as before. In replacing \(\mathcal P F_0\) at the sum of legs by the sum of the separate values, order one cancels exactly. For \(m\ge3\) odd, the normalized complex monomial error is bounded by
\(m b(a+b)^{m-1}+b^m\) with coefficient at most \(8/m^2\). Now
\(b(a+b)^{m-1}\le 2t^2(a+b)^{m-2}\). On \(y\le1\), \(a+b<4t\); above 1 use \(d\log(a+b)/dy\ge.75\). The integrated cost of the monomial errors, summed with coefficients over either half, is below \(100t^2\). Adding the endpoint losses, harmonic replacement, and truncated powers as in (1) there fits .0001 even with the prefactor \(B_0/(4\kappa^2)\).

### Actual traces of the angular potentials

We claim
\[
 |A_i(U_j)-D(U_i,U_j)|<.16,\qquad
 |(A_i^e-A_i)U_j|<.33 .                                         \tag{3}
\]

The geometric bounds (2)–(3) of 18-local continue up to \(r=.17\). In fact \(|c|\le.262\) on \(|\beta|\le.085\), so the bound on the angular error improves from \(.082\) to \(.060\) times \((k+.43r)r\), using
\[
 \frac{.438}{(1-.262^2)^{3/2}}\,
 \frac{2d}{4d^2+.73^2}\frac1{2\cdot2.16}<.060.
\]
In its (3) one may use .24 instead of .23, retaining .30 and .19 by the same exponential estimates.

In the comparison of \(F-\mathcal P F\), take \(u_0=.0004\) instead of the small split in 18-local. The following errors per half are prior to the prefactor \(B_0/(16\kappa^2)<.628\).

* Up to \(u_0\) the position error relative to the straight turn is at most \(.6\rho^2+12Q^2\) by (2) here and the critical geometry. On \(Q\le\rho\le6Q\), integrate this against \((14/Q+100)d\log\rho\), at cost below .0019. On \(6Q\le\rho\le u_0\) use \(11/\rho+100\), at cost below .0029. The radial minimum on the segment here exceeds \(.95\rho\). The bound 100 for the harmonic derivative near zero follows from the Poisson formula.

* From \(u_0\) to .10 the displacement to the critical ray plus the linear displacement to the straight ray is at most
\(Q^2(11+450\rho+2.1/\rho)\)
by (2). With Lipschitz constant \(10/\rho+500\) as in 18-local this costs \(<.0013\). From .10 to .179, the summed displacement is \(<2\cdot10^{-9}\). Use \(F_0-\mathcal P F_0\) there with error below \(5\cdot10^{-8}\) per point. The angular monomial estimate in 18-local with displacement \(2\cdot10^{-9}/R\) gives cost below \(10^{-5}\), also across the rim. No contribution comes from the outer pieces by the same support comparison as there. Time-density and phase errors are below \(10^{-5}\) by (2) and the supremum 20.
* Now use physical \(r\) for the critical rays. Moving the cutoff back to \(u_0\) costs below .0018 per half by the bound \(.22r\) on the change of log radius. Replacing \(F-\mathcal PF\) by \(F_0-\mathcal PF_0\) on both critical and straight rays costs \(<.0016\) per half by integrating \(14(Q/r)^2+10^{-8}\) from \(.99u_0\) with density at most 1.04.
* The preceding costs sum to below .0096 per half. The weight and angle argument in (4) of 18-local applies since
\(\epsilon\log(R/(.99u_0))<\pi/3\). The total is bounded by
\[
 .628\{8(.0096)+4(.49)(2.15)R^2+
      4(1.04)2\pi(.060)R(k+.215R)\}<.16 .
\]

For the second comparison in (3), keep the same inner displacement errors, comparing also the critical rays to the straight ones below \(u_0\) with individual displacement \(.3\rho^2\) down to zero. This last integral costs below .0016 per ray using the same two Lipschitz constants. Thus the geometric errors cost below .05 in total. The harmonic cancellation on the two legs costs below .001 by the monomial bound above. The tail from extending the linear difference to infinity in (5) of 18-local costs below .0001 since \(e^{-2L_0}<7\cdot10^{-10}\). Its same reversed-integral argument bounds the resulting diagonal difference by \(13 B_0\epsilon^2/(2\kappa^2)<.21\); the linear off-diagonal is zero. This proves (3).

### Radial comparisons

For angular indices \(a\) and radial indices \(r,s\), we obtain
\[
 |T_a U_r|<.38,\quad |T_r U_a|<.038,\quad
 |T_r U_s-\mathbf1_{r=s}D_r|<.008,\quad
 |(A_a^e-A_a)U_r|<.022.                                        \tag{4}
\]
For the radial block use \(\epsilon(.22)R B_0/2<.008\). For the radial row of an angular potential, as in (6) of 18-local use
\[
 \epsilon\frac{B_0}{4\kappa}
 \left[.24 R(8\log 2+10\epsilon)+
 .52(2\pi)(.060)R(k+.215R)+.01\right].
\]

The allowance .01 here includes the core \(r<u_0\), where one may bound \(F-\mathcal PF\) by 20 and its angular derivative by 100 using \(14/Q\) up to radius \(4Q\) and \(8/r\) thereafter; the harmonic bound follows from the boundary values. Integrate the density and angle errors there as before with these suprema instead. The replacement by the straight kernel outside the core costs below .0016 in dimensionless integral. For \(A_a^e U_r\) subtract the antipodal straight values and use \(2(B_0/2)(.22)(1.04)^2R/\kappa<.33\). For the difference \(A_a-A_a^e\) the full linear turn cancels by oddness of the row. Up to \(u_0\) use a log radial error bounded by \(2(.6\rho^2+12Q^2)/\rho\) against \(d\log\rho\), since the model radius exceeds \(.87\rho\). Beyond \(u_0\) use \(2Q^2(11+450\rho+1.1/\rho)/\rho\) relative to the critical position. The critical legs below \(u_0\) cost an additional \(.24u_0\) in log error integral. The sum is below .001 per half before multiplication by \(B_0/2\). The density and phase errors cost below .0002 after summing, by \(|U_r|\le 100\) and the bounds in (2). This proves (4).

### Low Fourier modes

For a mean-zero trigonometric polynomial \(Y\) of physical radius 80 and \(\|Y\|_D=1\), the supremum and the operator norms of gradient, Hessian and scalar Laplacian are bounded by 7, 154, 12400 and 12400 respectively. Indeed there are fewer than 23600 modes by the hexagonal Voronoi cells of area \(d\) and circumradius \(1/\sqrt3\), and the sum of inverse squared frequencies is below 49 by the hexagonal shell count \(8\sum_{j\le93}1/j\).

We claim
\[
 |(A_a-A_a^e)Y|<.00008,\quad
 |D(U_j,Y)-D(U_j,Y)_{\rm formula}|<.00035.                          \tag{5}
\]
The formulas are unchanged from 18-local after (7), using the full series.

Use both legs simultaneously for the first inequality. To make the outer-leg error small, integrate the chart all the way up to \(|X|=.25\) or \(|Y_{\rm chart}|=.25\) in the notation of 18-passage. Keep \(u=q e^{|w|}\) in this comparison. At the chart endpoint its log differs from the critical log radius by less than \(5q^2\), and \(u<.33\). The bound (1) with \(10q^2\) applies here as well on extending the inverse coordinates up to their actual values plus \(10^{-8}\). Indeed \(\chi'=F e^f>.73\) through that extension.

Compare the actual integral on this half to the sum of the two critical integrals, one at radius \(u\ge q\) on the main leg and one, with its vertex constant subtracted, at \(q^2/u\le q\) on the other leg. The phase of the latter agrees with that of the former up to \(220\epsilon Q^2\), by the \(\gamma\) identity of 18-local with \(Q\) replaced by \(q\). The endpoint constants for the regularized critical integrals therefore cancel at the two cuts at \(q\) with error at most \(220\cdot7 Q^2\) in dimensionless integral. This is just integration by parts as in (7) there. The tail of the second leg not covered by this comparison costs at most \(2\cdot154 q^2/.19\). The mixed Taylor error including (1) is at most
\[
 (10\cdot154+4\cdot12400)q^2
\]
pointwise, since each axis map is 2-Lipschitz. Density, phase, endpoint and mixed errors together cost below \(900000 Q^2\) on each half, using length \(<12.1\) in \(\log u\) and phase error \(<1800Q^2\).

On the regular piece compare at the same \(s\) or \(t\), with position error \(20q^2\), integrated absolute density error \(2000q^2\), phase error \(1800Q^2\), and endpoint allowances \(100q^2\) from 18-passage. This costs below \(100000 Q^2\) in dimensionless integral. Multiplying by \(8/(4\kappa)\) gives the first claim of (5).

For the angular projection take \(g=E_K-\mathcal P E_K\), a physical exponential minus its harmonic extension from the disk boundary. Write \(p=R|K|\le12.8\). If \(b_m\) are the angular Fourier coefficients of its boundary exponential, then
\[
 \sum m^2 |b_m|^2=p^2/2,\qquad
 \sum m^2(m^2-1)|b_m|^2=3p^4/8
\]
by differentiating twice. Thus on the disk \(|\nabla g|\le14 |K|\) and \(\|\nabla^2 g\|\le13 |K|^2\), with directional operator norms. Indeed the corresponding derivative norms on each harmonic monomial are at most \(|m|/R,\ |m|(|m|-1)/R^2\). Use Cauchy up to order 100 in both signs and bound the remaining tail using
\[
 |b_m|\le \frac{(p/2)^{|m|}}{|m|!}\exp(p^2/(4(|m|+1))).
\]
For vector estimates on the gradient one can separately take the real directional derivative after an arbitrary phase rotation of \(g\).

On each half of the model turn from \(Q\) to \(R\), subtract the straight-ray contributions on the two legs. Only the odd part of \(g\) is used. The Taylor defect is bounded by \(13 |K|^2 Q^2\) pointwise. If the sum of the two legs passes the rim, compare instead over the common interval and charge both endpoints within \(3(Q/R)^2\) of \(L_0\) using the bound 2 on \(|g|\). Each omitted tail of a shorter leg costs at most \(14 |K|Q^2/R\).

Consequently the summed dual error is bounded by
\[
 \frac{2 Q^2}{\kappa}
 (13\cdot12400\cdot11.30+36\cdot 7/R^2+14\cdot154/R)<.00008 .
\]
Here we used the \(\ell^2\) norm with weights \(1/|K|\) as in the low polynomial estimates above. For the radial projections the omitted tail costs at most \(2|K|e^7Q_2\) per exponential as in 18-local, proving (5).

### Higher resonances

In (8) of 18-local, keep the notation \(X,P,S\) for the polynomial gradient bound and the two sums of absolute coefficients. Replace its right side by
\[
                 .012 P^2+.0003 S^2+10^{-8} X^2.                \tag{6}
\]
To see this, take \(\eta=.33P+.022S+.00008X\) and \(B=P+S+.003 X\). Then \(|m_j|\le2\eta,\ \sum |m_j|^2\le8\eta^2\) by (3)–(5). Use the same eight angular tents but the taper supported on \([2,8]\), equal to 1 on \([3,7]\), in \(\log(Q/r)\). Its integral is 5, so use \(\kappa m_j/10\) as coefficient before rescaling. The relative change to match the critical integral is now at most \(10^{-6}\) by (2)–(3) of 18-local on \(r\le Qe^{-2}\). Opposite corrections still cancel before this rescaling.

The summed energy is below
\[
 1.00001\cdot16(\kappa/10)^2
           (20+(2+5\epsilon^2)/3)\eta^2/V_{\rm area}<.055\eta^2 .
\]
The pairing with the polynomial costs below \(10^{-10}\eta X\), by the bound \(12400 X\) on the Laplacian and the physical area of the support. Its pairing with the angular potentials vanishes and with the radial potentials costs below \(4\cdot10^{-6}\eta S\) by Cauchy applied to the rescaling differences, using \(\|U_r\|_D<13\).

Replace the right side of (9) of 18-local by \(.0005 B (n/2) Q_n/Q_2\). Indeed, for \(n\ge2,\ q'=Q_n\), use the equal-time comparison of 18-passage, which retains its constants. The phase and length errors are below \(10^{-8} B Q_n/Q_2\) even using the old supremum 130000 times \(B\). The following bounds are per half in units \(B (n/2) Q_n/Q_2\):

* Below radius .05 and on the critical tail the integrated displacement is at most \(4q'\), with the vertex value subtracted. This uses the displacement \(2(q')^2/\rho+4000 n (q')^2\) and \(1.1\rho\) on the tail. The polynomial hence costs below \(10^{-6}\) by \(154X\), and the angular functions below .00013 by \(33P/Q\). On .05 and above the polynomial and angular errors together cost below .00001 by \(21000 n (q')^2\) and the same \(1/2\)-Hölder estimate 1000 as in 18-local.

* The radial error is below .000021 by the same plateau estimate \(20e^{-14}\), since \(e^7Q_2/2>500q'\). The added angular tents have gradient bounded by \(.14B/r\). Use \(.28 B/\rho\) on the segment, starting at \(Qe^{-8}/2\), so their leading integrated cost is at most \(1.12 e^{16}(q'/Q)^2 B\). Including the \(4000 n (q')^2\) term gives less than .00001 in the indicated units.

After multiplication by \(8/(4\kappa)\) these fit .0005. Use the last tents of 18-local with the same radii and normalization. The lower moment bound .03 persists: \(\cos\epsilon>.998\), so integrating the lower tent on \([-.15,.15]\) and dividing by \(4\kappa\) suffices. They are disjoint as there and lie within the radial plateau. Their total energy is below
\[
             2.001 (\pi/V_{\rm area})(.0005/.03)^2 B^2
             <.00004 B^2 ,
\]
summing the squares of \((n/2)Q_n/Q_2\), and their polynomial pairing is below \(10^{-15}BX\). Finally \(.055\eta^2+.00004B^2\) plus twice the stated mixed losses fits (6) by Cauchy. The same correction thus applies if \(X\) bounds both polynomial norms in the version of (8) with a reference polynomial.

