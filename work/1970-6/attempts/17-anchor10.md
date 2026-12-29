# [1970-6](../../../catalog/1970/1970-6.json) · An integral anchor for the first cap

29 December 2026. **Candidate extension conditional on a refined metric estimate.** Use [17-anchor](17-anchor.md) and [17-anchor22](17-anchor22.md) notation. I claim the free trace conclusion on \(1.10\le\omega\le1.22\), even with
\[
               \mathcal F(h)>.30|h_{-2}(R)|^2
\]
for nonzero \(h\), under the following metric bounds. Put
\[
 M=(G_{11}-G_{22})/2+iG_{12},\qquad c_0=.4\sin(\phi/3).
\]
The required estimates at \(0<y\le1.54\), with the angle origin at the maximum of the first phase and the physical position measured from the center, are
\[
 \|G-\mathrm{Id}\|\le.132\sqrt y,\qquad
 |M-c_0 r e^{-3i\theta}|\le.045\sqrt y .                           \tag{1}
\]
Here \(G\) acts on the gradient frame \((h_r,h_\theta/r)\). These are external hypotheses in this note.

## Range and anchor choice

We have \(.94<Y<1.54,\ .249\le(\Omega_c-\Omega)/y\le.269,\ -\Omega_y\ge.249,\ R^2\le1.60Y\). Indeed for \(y\le1.54\), \(u=y/(4d^3)\le.41\). In the speed bounds of [17-chiral](17-chiral.md) substitute \(u=.41\) and \(.385\) and \(c=0,1\) to get
\[
 k_0(Q(.41,c)+.0012)<.269,\quad
 k_0(Q(.385,c)-.0012)>.262,\quad F_+(.41,c)>.71 .
\]
The arguments of 17-anchor22 now give the assertions, using \(u\ge.385\) at \(y=1.54\) and four trapezoids for \(2/(1.473-.269\cdot1.54t)\).

Choose \(u=h-\beta f\) by \(\int_0^R r^2 u_1(r)\,dr=0\), possible since \(f_1\) has one strict sign throughout the open radius interval. In the split \(u=v+b\) of 17-anchor this gives the same orthogonality on \(b_1\). We still have
\[
 D_1\ge24\int_0^R\frac{|b_1|^2}{R^2-r^2}r\,dr .
\]
Indeed \(b_1\) is orthogonal to \(r(R^2-r^2)\) for this weight and thus also in \(D_1\) by the order-one equation with eigenvalue 8. Subtract a multiple of this function to force vanishing at \(R/\sqrt2\). The original two-interval inequality gives the result by orthogonality since \(8<24\).

## Directed square

For a complex field write \(d_\pm b=(b_r\pm i b_\theta/r)/\sqrt2\). For a single order, \(\|d_+b_n\|^2=(D_n+n|b_n(R)|^2)/2\), with the angular exponential understood. By (1) the metric is at least \(.836\,\mathrm{Id}\). I first claim
\[
 \mathcal F(b)\ \ge\
 .21\|d_+b\|^2+.395(D_{-2}+D_{-5})+.23D_{-2}
 +.525\sum_{n\ne1,-2,-5}|n||b_n(R)|^2.                              \tag{2}
\]
On order 1 use \(V_1\le 3/[.249\cdot1.10(R^2-r^2)]\) and the anchor inequality. The orders \(-2,-5\) use \(p_2=.732,\ p_5=.873\), hence cost less than .101 by the improved zero-trace test of 17-anchor22. All three of these orders use only .105 of \(D_n\) for the first square in (2).

On the remaining orders \(m=|n|\ge4\), after .105 is spent for the interior part of \(d_+\), use \(r^m e^{-.21r^2/2}\) for the remaining .731. It pays potential
\(.731(2(m+1)\cdot.21-.21^2 r^2)>4/3\) and trace \(.731(m-.21R^2)>(.525+.105)m\). This proves (2) strictly when \(b\ne0\).

When applying (2) below discard the nonnegative trace excess
\((\operatorname{tr}G/2-1)|\partial u|^2\) from the full metric first. The remaining metric on \(b\) is still at least \(.836\,\mathrm{Id}\) since \(|M|\le.132\sqrt y\), so (2) applies unchanged. Its trace-free perturbation on \(v\) alone gives zero because \(d_+v=0\). Its cross term is
\[
 2\Re\int M\, d_- v\,\overline{d_+ b}\, r\,dr\,d\theta/(2\pi).
\]
The part from \(M-c_0r e^{-3i\theta}\) costs at most
\[
 .21\|d_+ b\|^2+\frac{.045^2\cdot.75 R^2}{.21}
                         \sum_{m=2,5}\frac m{m+1}E_m .
\]
The leading harmonic from \(v_{-2}\) pairs only with \(b_1\), and vanishes because
\[
 \int_0^R r^3(b_1'+b_1/r)\,dr=-2\int_0^R r^2 b_1\,dr=0 .
\]
For \(v_{-5}\) that harmonic pairs only with \(b_{-2}\), with squared \(d_+\) norm \(D_{-2}/2\). The cost is at most
\[
 .23D_{-2}+\frac{c_0^2 R^2}{2\cdot.23}\frac56 E_5 .
\]

As in 17-anchor22 the diagonal pressure costs can use \(p_2^*=.693,\ p_5^*=.873\), since
\(2/3+2\cdot1.54(.269-.249\cdot.75)/(9\cdot1.10)<.693\).
Spend the .395 terms on the pressure pairing. The loss per \(Y E_m\) is at most
\[
 \frac{1.60p_m^*}{2m(m+1)}
 +\frac{(1.60 p_m)^2 Y}{.395\cdot8m(m+1)^2(m+2)}
 +1.60\frac m{m+1}\left(
 \frac{.045^2\cdot.75}{.21}+\mathbf1_{m=5}\frac{(.4\cdot.188)^2}{.46}\right).
\]
This gives (3) of 17-anchor with trace factor .525 and
\(l_2=.1002+.0061Y,\ l_5=.0494+.0005Y\).

## Affine trace

In the signed pair estimate use \(P<.5\) initially. The endpoint roots satisfy
\(.28<w_\pm<.318,\ w_+<.307\). As in 17-anchor22 one obtains
\((w_--w_+)/\sqrt Y<.0176,\ T<.0111,\ W<.308\) by substitution. Use \(\arcsin z/z<1.028\) on \(0\le z\le.318\sqrt{1.54}\), giving \(.323<S<.366\).
Use the iteration of 17-anchor22 with \(1.13,.3561,.0188\) replaced by \(1.54,.366,.0222\). Starting with \((.5,.5)\) take
\[
 (.455,.123),\quad (.398,.095),\quad (.390,.087),\quad (.389,.082).
\]
Thus (5) of 17-anchor applies with \(.040Y,\ .041Y\) for the two leading ratios and .238 in the higher powers.

Finally
\[
 \frac{.462Y}{1.5-.249Y}\le \kappa\le .502 Y/1.10.
\]
Subtract \(.30 |h_{-2}(R)|^2\) by reducing both \(L_{-2}\) and \(\chi_{-2}\) in the final comparison by .30. This follows immediately by expansion of \(h=u+\beta f\). The ratio of the resulting coefficients \(\chi_{-m}/L_{-m}\) for \(m=2,5\) is still at least .90 by the upper bound and the displayed \(l_m\). Their difference is unchanged. The gain per \(m|F_{-m}|^2\) is therefore at least
\[
 .90Y\left(\frac{.462}{(m+1)(1.5-.249Y)}-l_m\right).
\]
The other orders have \(|\chi_n|\le1.235 |n|\), hence loss factor at most \(4.15 |n|\). Their even and odd costs in the respective units are bounded by \(.01355Y^2,\ .0098Y^2\). Indeed after the first term in each, the tail sum of 17-anchor with \(5.32,.212,.8\) replaced by \(4.15,.238,1.54\) is below .00026 and .000008 respectively. The gains exceed these bounds using the tangent of \(1/(1.5-.249Y)\) at \(Y=.94\) and checking the affine bounds after division by \(Y\) at .94 and 1.54.

