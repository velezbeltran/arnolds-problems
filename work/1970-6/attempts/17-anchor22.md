# [1970-6](../../../catalog/1970/1970-6.json) · Extending the free trace comparison to 1.22

29 December 2026. **Candidate addendum to [17-anchor](17-anchor.md).** Use its notation, input estimates and proof except for the following replacements. On the same phase range the conclusion extends to \(1.22\le\omega\le1.30\). This uses the extended metric bound of [18-cap](18-cap.md).

## Radial range

The geometry in (1) now reads
\[
 .65<Y<1.13,\qquad -\Omega_y\ge .249,\qquad
 .249\le (\Omega_c-\Omega)/y\le.264,\qquad
 R^2\le1.521Y,\qquad y\le .75r^2 .
\]
Indeed \(u\le .30\) through \(y=1.13\). At \(c=0,1\), \(k_0(Q(.30,c)+.0012)<.264\) by substitution, and \(F_+>.79\) throughout. Thus the same derivative argument gives \(.2495(1-.0024\cdot.30/.79)>.249\) as a lower bound on \(-\Omega_y\). Compare endpoints with \(1.473<\Omega_c\le1.5\). For \(R^2/Y\) the composite trapezoid rule on two equal pieces for \(2/(1.473-.264\cdot1.13 t)\) on \([0,1]\) gives an upper bound below 1.521 by convexity. In (2) use
\[
 \|G-\mathrm{Id}\|_{\rm op}\le .115\sqrt y<.123.
\]

## Anchored estimate

In (3) use trace factor .35 on \(n\ne1,-2,-5\), with
\[
 l_2=.1039+.006Y,\qquad l_5=.0432+.0005Y .
\]
The replacement for (4) is
\[
 \mathcal F(b)\ge .462\sum D_n+.344(D_{-2}+D_{-5})
    +.35\sum_{n\ne1,-2,-5}|n||b_n(R)|^2 .
\]
Use .415 of each \(D_n\) beyond the common .462. At \(n=1\), \(3/(.249\cdot1.22)<24\cdot.415\). For \(n=-2,-5\), \(V_n\le p_m\), with \(p_2=.711,\ p_5=.861\). The stronger zero-boundary test
\(r^m(1-x)(1-x/2),\ x=r^2/R^2\), gives potential at least \(6(m+1)/R^2\) for \(m=2,5\). Indeed the numerator in units \(r^m/R^2\) is \(6(m+1)-4(m+2)x\). Thus \(p_m R^2/(6(m+1))<.071\).

For the remaining orders \(m=|n|\ge4\), use \(r^m e^{-.35 r^2/2}\) to complete the square. The potential paid is \(.415(2(m+1)\cdot.35-.35^2r^2)>4/3\), leaving boundary coefficient \(.415(m-.35R^2)>.35m\).

The diagonal potential cost on \(v\) can use \(p_2^*=.685,\ p_5^*=p_5\) in place of \(p_m\). Indeed \(y\) is concave as a function of \(r^2\) since its derivative is \(\Omega/2\), so \(y\ge xY\). The tangent bound
\[
 V_{-2}\le 2/3+2(\Omega-\omega)/(9\omega)
 \le 2/3+2Y(.264-.249x)/(9\cdot1.22)
\]
has average below .685 in density \(x^2dx\). Still use \(p_m\) in the potential pairing. The total loss divided by \(Y E_m\) is at most
\[
 \frac{1.521p_m^*}{2m(m+1)}+
 \frac{(1.521p_m)^2Y}{.344\cdot8m(m+1)^2(m+2)}+
 \left(\frac1{.462}-\frac1{2.123}\right).115^2\cdot .75\cdot1.521
                  \frac m{m+1}<l_m .
\]

## Boundary estimates

The signed pair in (5) now satisfies \(P<.435\) initially by \(P/(1+YP^2/4)\le1/(2\omega)\). The positive roots obey \(.28<w_\pm<.310,\ w_+<.302\). The bound by subtraction gives \((w_--w_+)/\sqrt Y<.0153\) and \(T<.0094\). For the mean \(W=(w_++w_-)/2\), convexity of \(3w^2-2Yw^4\) on the relevant interval gives
\[
 d(3W^2-2YW^4)\le1/4+3sY(.310)^2\cdot .0153,
\]
using the upper derivative bound \(3(.310)^2\) on \(w^3\sqrt{1-Yw^2}\) in the averaged equation. This yields \(W<.3025\). Thus \(.323<S<.3561\), using \(\arcsin z/z<1.0191\) up to \(z=.310\sqrt{1.13}\).

If \(P\le p,\ |Q|\le q,\ z=(p+q)/2\), put
\[
 b=\frac{2(1.13)^2z^5}{5(1-1.13z^2)},\qquad
 a=\frac{1.13p^2}{2(1-1.13p^2)} .
\]
The odd remainder in \(S\) is at most \(b\) by bounding \(A^m+B^m\le2z^m\), and the even relative error in \(T\) at most \(a\). Hence one may replace \(p,q\) by upper bounds for
\[
 (.3561+b)(1+1.13p^2/4),\qquad
 .0188/((.323-b)(1-a)).
\]
Starting at \((.435,.435)\), take \((.386,.070)\) then \((.372,.065)\). Thus in (5) use \(.036Y,\ .035Y\) for the first two ratios and .219 in place of .212 in the higher powers.

## Final comparison

Here
\[
 \frac{.472Y}{1.5-.249Y}\le\kappa\le .502Y/1.22 .
\]
For \(m=2,5\), \(\chi_{-m}/L_{-m}\ge.95\) by the upper bound. The gains per \(m|F_{-m}|^2\) are at least
\[
 .95Y\left(\frac{.472}{(m+1)(1.5-.249Y)}-l_m\right) .
\]

For the other orders \(|\chi_n|\le1.156|n|\), so the loss factor is at most \(4.98|n|\). The total even and odd costs in the respective units are at most \(.013Y^2,\ .0092Y^2\). Indeed the higher tail series in 17-anchor with \(5.32,.212,.8\) replaced by \(4.98,.219,1.13\) is below .00004. The gains dominate by replacing \(1/(1.5-.249Y)\) by its lower tangent at .65 and comparing the resulting affine bounds after division by \(Y\) at .65 and 1.13.

