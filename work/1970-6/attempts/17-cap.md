# [1970-6](../../../catalog/1970/1970-6.json) · First disk through unit frequency

29 December 2026. **Candidate certificate.** This replaces the three frequency ranges of [17-anchor](17-anchor.md), [17-anchor22](17-anchor22.md) and [17-anchor10](17-anchor10.md) by one calculation. In the principal hexagon of the basic equal triple \(H=\sum_{j=1}^3\cos u_j\), use unit covectors at \(120^\circ\) with first covector horizontal, phase sum \(-\phi\) and \(0\le\phi\le .56714\). Write \(L=-H_y\partial_x+H_x\partial_y\) in Cartesian coordinates. From here on use \(y\) for energy drop. Put
\[
 d=\cos(\phi/3),\quad s=\sin(\phi/3),\quad H_c=3d,\quad \Omega_c=3d/2,\quad y=H_c-H .
\]
By [18-hex-period](18-hex-period.md) angular speed \(\Omega\) decreases from \(\Omega_c\) to zero. Use \(\theta\) increasing in flow time from the maximum of the first phase and coefficients in \(e^{-in\theta}\). Let \(1\le\omega<\Omega_c\). The disk \(\mathcal B=\{\Omega>\omega\}\) in this cell has outer energy drop \(Y\). Write \(r^2=2\int_0^y d\xi/\Omega(\xi)\), with outer radius \(R\), so \(dA/(2\pi)=r\,dr\,d\theta/(2\pi)\). The subtracted multipliers are \(V_n=n\Omega/(n\Omega-\omega)\).

For any nonzero \(H^1\) output of orders \(1\bmod3\), with \(h_1(R)=0\), I obtain
\[
 \mathcal F(h)=\int_{\mathcal B}\left(|\nabla h|^2-\sum V_n|h_n|^2\right)
             \frac{dA}{2\pi}>.90\,|h_{-2}(R)|^2 .                    \tag{1}
\]
No condition is placed on the other traces. This is a cap estimate only.

## Geometric inputs

Use the gradient matrix \(G\) in the frame \(\partial h=(h_r,h_\theta/r)\), and
\(M=(G_{11}-G_{22})/2+i G_{12}\). The unit-frequency bounds of [18-warp](18-warp.md) needed for \(0<y\le1.90\) are
\[
 |M|\le .148\sqrt y,\qquad |M-c_0r e^{-3i\theta}|\le .042\sqrt y,\quad c_0=.45s .
\]
Since \(\det G=1\), replace half its trace by one for a lower bound. The resulting gradient matrix is at least \(.795\,\mathrm{Id}\).

By the speed brackets of [17-chiral](17-chiral.md), \(Y<1.90\) and \(-\Omega_y\ge.249\) through this range. In detail, take \(u=y/(4d^3)\le .504,\ c=s^2/.036,\ k_0=3/(8d^2)\). In the notation \(F_\pm=1-u(Q\mp.0012)\) of those brackets, substitution at \(c=0,1\) gives
\[
 k_0(Q(.475,c)-.0012)>.266,\quad
 k_0(Q(0,c)-.0012)>.2495,\quad F_+(.504,c)>.637 .
\]
At \(y=1.90\) we have \(u\ge .475\), so \(\Omega<1\). The derivative estimate follows by the logarithmic slope comparison and concavity of \(F_+\) since \(.2495(1-.0024\cdot.504/.637)>.249\).

For given \(s,Y\), enclose \(k=(\Omega_c-\omega)/Y\) between \(k_0(Q(Y/(4d^3),c)\pm.0012)\), and \(\omega=\Omega_c-kY\), intersecting with \(\omega\ge1\). Write \(k_+\) for the pointwise upper bound. We have \(\Omega(y)\ge\Omega_c-k_+ y\) by monotonicity of \(Q\) in \(u\).

Let \(B\) be the composite trapezoid sum with eight equal pieces on \([0,1]\) for \(2/(\Omega_c-k_+Yt)\). Then \(R^2\le BY\) by convexity. The finite test checks \(BY\le3.15\). Also \(y\le .75r^2\) and \(y/Y\ge r^2/R^2\) since \(dy/d(r^2)=\Omega/2\) decreases.

## Choosing an affine stream

Write \(Z\) for physical complex position from the center, \(f=(\omega-iL)Z\). Since \(Z_1>0\) in the open radial interval by [20-signed](20-signed.md), \(f_1=(\omega-\Omega)Z_1<0\) there. Choose a scalar \(\beta\) so \(u=h-\beta f\) satisfies \(\int_0^R r^2 u_1\,dr=0\). It also satisfies \(u_1(R)=0\).

The following trace estimate is the key step. Write \(u_n\) without radial argument for its outer trace when evaluating boundary forms. For \(m=2,5\) set
\[
 p_m=\frac{m\Omega_c}{m\Omega_c+\omega},\qquad
 a_5=p_5,\quad a_2=\frac23+\frac{2Y}{9\omega}(k-.249\cdot3/4),
\]
\[
 l_m=\frac{Ba_m}{2m(m+1)}+
 \frac{B^2p_m^2Y}{.340\cdot 8m(m+1)^2(m+2)}
 +\frac{Bm}{m+1}\left(\frac{.042^2\cdot.75}{.210}
                      +\mathbf1_{m=5}\frac{c_0^2}{.434}\right).
\]
Then
\[
 \mathcal F(u)\ge\sum_{n\ne1}L_n|u_n|^2,\quad
 L_{-m}=m(1-l_m Y)\ (m=2,5),\qquad
 L_n=.465|n|\ \text{otherwise},                                 \tag{2}
\]
strictly for \(u\ne0\).

### Proof of (2)

Write \(u=v+b\), lifting just two boundary coefficients by \(v=\sum_{m=2,5}u_{-m}(r/R)^m e^{im\theta}\). In the identity metric these are Dirichlet orthogonal to \(b\). Put
\[
 E_m=m|u_{-m}|^2,\qquad
 D_n=\int_0^R (|b_n'|^2+n^2|b_n|^2/r^2)r\,dr,\qquad
 d_\pm b=(b_r\pm i b_\theta/r)/\sqrt2 .
\]
The cap norm uses \(dA/(2\pi)\). On a single order
\(\|d_+ b_n\|^2=(D_n+n|b_n(R)|^2)/2\), including its exponential. The form on \(b\) after the trace reduction is bounded below by
\[
 .210\|d_+b\|^2+.340(D_{-2}+D_{-5})+.217 D_{-2}
                  +.465\sum_{n\ne1,-2,-5}|n||b_n(R)|^2 .           \tag{3}
\]
Here are the scalar comparisons, all strict for nonzero data after accounting for the constants.

* For \(n=1\), \(D_1\ge24\int |b_1|^2r\,dr/(R^2-r^2)\). Indeed \(b_1\) is orthogonal to \(r(R^2-r^2)\) in this weight, hence in the radial energy by its order-one equation with eigenvalue 8. Subtract a multiple of this function to force vanishing at \(R/\sqrt2\). On both intervals complete against the logarithmic derivative of \(r(1-r^2/R^2)(1-2r^2/R^2)\), with eigenvalue 24. Orthogonality gives the assertion. The potential is at most \(3/[.249(R^2-r^2)]\) by the frequency derivative. The first square costs only \(.105D_1\).

* For \(n=-2,-5\) use \(r^m(1-x)(1-x/2)\), \(x=r^2/R^2\), in the square completion. This gives potential at least \(6(m+1)/R^2\) since the radial Laplacian with negative sign has numerator \(6(m+1)-4(m+2)x\) in units of \(r^m/R^2\). Thus \(V_{-m}\le p_m\) costs at most \(p_m R^2/(6(m+1))\), below .133. Again the first square uses only .105.
* Otherwise \(m=|n|\ge4\). Use .105 of \(D_n\) for the first square and compare the remaining .690 against \(r^m\exp(-.22 r^2/2)\). This pays \(.690(2(m+1)\cdot .22-.22^2r^2)>4/3\ge V_n\) and trace \(.690(m-.22R^2)>(.465+.105)m\).

All endpoint terms at interior and outer Dirichlet zeros vanish by Cauchy on the shrinking final interval. At zero use subsequences by integrability of \(|b_n|^2/r\).

The trace-free perturbation on \(v\) gives zero since \(d_+v=0\). Its pairing with \(b\) contributes
\(2\Re\int M d_-v\,\overline{d_+b}\,dA/(2\pi)\).
Spend the .210 term in (3) against the part from \(M-c_0r e^{-3i\theta}\), leaving cost
\[
 \frac{.042^2\cdot.75R^2}{.210}
                    \sum_{m=2,5}\frac m{m+1} E_m
\]
by \(y\le.75r^2\) and angular orthogonality in the resulting radial weight. The leading term from \(v_{-2}\) pairs only with \(b_1\), vanishing by \(\int r^3(b_1'+b_1/r)\,dr=-2\int r^2 b_1\,dr=0\).

The leading term from \(v_{-5}\) pairs only with \(b_{-2}\) where \(\|d_+b_{-2}\|^2=D_{-2}/2\). Spend \(.217 D_{-2}\), leaving \(c_0^2 R^2(5/6)E_5/.434\).

The diagonal potential cost on \(v\) is at most \(\sum a_m R^2 E_m/(2m(m+1))\), since \(V_{-2}\le 2/3+2Y(k-.249x)/(9\omega)\) by concavity of the multiplier in \(\Omega\) and the mean of \(x\) in density \(x^2dx\) is \(3/4\). For its pairing with \(b\), test \(|b_{-m}|\) against the zero-boundary solution \((r/R)^m(R^2-r^2)/(4(m+1))\) with source \((r/R)^m\). Taking modulus can only decrease radial energy. Integration by parts and Cauchy bound the absolute pairing by
\[
 \left(\sum_{m=2,5}\frac{p_m^2R^4E_m}{8m(m+1)^2(m+2)}\right)^{1/2}
               (D_{-2}+D_{-5})^{1/2}.
\]
Spending the .340 terms against twice this pairing gives (2). If \(b=0,\ v\ne0\), unused positive loss allowances give strictness as well.

## Trace coefficients

Put \(F_n=f_n(R)\). By 20-signed, writing \(a=\sqrt Y A,\ b=-\sqrt Y B_0\) for the signed pair, both \(A,B_0>0\) since the nome is negative. For \(m=|n|\) we have
\[
 Z_n(R)=\frac{2\sqrt3}{m}\operatorname{sign}(\sin(2\pi m/3))
                 \frac{a^m-b^m}{1-(ab)^m},
 \qquad F_n=(1-n)\omega Z_n(R).
\]
This follows by summing the three phases with the unit covectors, the orientation being fixed near the center.

Put \(P=A+B_0,\ Q=A-B_0\) locally in this section. Since \(\|\nabla^2 H\|_{\rm op}\le1.5\), Taylor expansion in the gradient direction gives \(|\nabla H|^2\le3Y\). Thus \(|Z_1(R)|\le\sqrt{3Y}/\omega\) by angular differentiation, and \(P/(1+YP^2/4)\le1/(2\omega)\). The left side increases through \(2/\sqrt Y>P\), so \(P<.590\).

The maximal and minimal first phases correspond to equal second and third phases. The real positions there are \(4\arcsin(\sqrt Y w_+),-4\arcsin(\sqrt Y w_-)\). Indeed the first phase equals \(-\phi/3\) plus this displacement, the other phases \(-\phi/3\) minus half of it. Direct substitution gives
\[
 4w_\pm^2[d(3-2Yw_\pm^2)\pm2s\sqrt Y w_\pm\sqrt{1-Yw_\pm^2}]=1.
\]
The left sides increase on \([1/4,1/3]\) and bracket one there, as is also seen from the diagonal monotonicity of 17-chiral. Define
\[
 S=\frac{\arcsin(\sqrt Y w_-)+\arcsin(\sqrt Y w_+)}{\sqrt{3Y}},
 \qquad T=\frac{\arcsin(\sqrt Y w_-)-\arcsin(\sqrt Y w_+)}{\sqrt3\,Y}.
\]
For \(T\) subtract the two equations to get
\[
 \frac{w_--w_+}{\sqrt Y}=
 \frac{2s\sum w_\pm^3\sqrt{1-Yw_\pm^2}}
      {d(w_-+w_+)(3-2Y(w_-^2+w_+^2))},
\]
then use the mean-value theorem.

The odd terms of \(Z\) give \(S\) after division by \(2\sqrt{3Y}\). Their first term is \(P/(1+YAB_0)\). The signs then alternate starting negative at \(m=5\), with decreasing magnitudes since \(Y P^2<.662\) and \(YAB_0<.166\). Hence \(P\ge S\) and an upper bound \(p\) updates to
\[
  (S+Y^2p^5/5)(1+Yp^2/4).
\]
After four iterations use \(q=p\) to bound \(|Q|\). The even terms give \(-T\) after division by \(2\sqrt3 Y\). Their first magnitude is \(P|Q|/(2(1-Y^2 A^2B_0^2))\). Since \(|A^m-B_0^m|\le|A^2-B_0^2|P^{m-2}\), the higher even terms cost at most a relative fraction \(Yp^2/(2(1-Yp^2))\). Thus with \(z=(p+q)/2\), simultaneous updates are
\[
 p\gets(S+2Y^2z^5/5)(1+Yp^2/4),\qquad
 q\gets\frac{2T}{S(1-Yp^2/(2(1-Yp^2)))}.
\]
The first update uses \(A^5+B_0^5\le2z^5\). If an intermediate bound is larger than the initial .590, the signed series still decreases by the initial bound. The code checks the denominators and \(z\le1/4\) after six updates.

It follows that
\[
 |F_4|\le Y f_4 |F_{-2}|,\quad f_4=(p^2+q^2)/4,\qquad
 |F_7|\le Y f_7 |F_{-5}|,\quad f_7=5z^2(1+(Yz^2)^5)/7.
\]
Indeed the first ratio uses \((a^2+b^2)/(2(1+a^2 b^2))\). For even \(m\ge8\), the geometric sum gives
\[
 |F_n|\le ((m+1)/3)(\sqrt Y/4)^{m-2}|F_{-2}|,
\]
since the ratio of the factors \(1-(ab)^j\) at orders \(2,m\) is at most one. For odd \(m\ge11\) use
\[
 |F_n|\le (\sqrt Y/4)^{m-5}|F_{-5}|
\]
by direct comparison of sums of powers, using \(5(m+1)(1+(Y/16)^5)/(6m)<1\). The bounds include vanishing even coefficients.

## Closing the boundary comparison

We have \(-\Delta f=Vf\) in the disk, as \(-\Delta Z=0,\ -\Delta(-iLZ)=-iLZ\). On the boundary the flux per angle is
\[
 \partial_\nu f\,ds/d\theta
   =i(\omega-H_c+Y)Z_\theta-\omega Z_{\theta\theta}.
\]
Indeed outward normal times \(ds/d\theta\) is \(iZ_\theta\). In Cartesian notation \(f=\omega Z+\nabla H\), identifying vectors with complex numbers. Apply \((\mathrm{Hess}\,H)i Z_\theta=-iH Z_\theta-i\partial_\theta\nabla H\) and \(\nabla H=-i\Omega Z_\theta\).

The flux coefficients are \(\chi_n F_n\) for \(n\ne1\), with
\[
 \chi_n=-n-\frac{(1-2k)Y}\omega\frac n{n-1}.
\]
Hence by Green integration
\[
 \mathcal F(h)=\mathcal F(u)+\sum_{n\ne1}\chi_n
                  (2\Re(\beta F_n\bar u_n)+|\beta F_n|^2).
\]
Both first traces vanish, and the first potential is integrable in the form by its simple pole and the trace. Subtract \(.90|h_{-2}(R)|^2\) by lowering both \(L_{-2}\) and \(\chi_{-2}\) by .90. Completing squares in \(u_n\) after (2) leaves
\[
     |\beta|^2 \sum_{n\ne1}(\chi_n-\chi_n^2/L_n)|F_n|^2
\]
with these changes.

For \(m=2,5\) put \(g=(1-2k)/((m+1)\omega),\ x=.45\mathbf1_{m=2}\). The term of order \(-m\), divided by \(Y m|F_{-m}|^2\) when nonzero, gives
\[
             (g-l_m)\frac{1-gY-x}{1-l_m Y-x}.
\]
The other terms of the same parity cost in total at most
\[
 Y\left[\frac{m+2}{m}\left(1+gY+\frac{(1+gY)^2}{.465}\right)
                   f_{m+2}^2+\epsilon_m\right],
 \qquad \epsilon_2=.000145,\quad\epsilon_5=.000009 .
\]

Indeed the leading cost uses \(|\chi_{m+2}|/(m+2)=1+gY\). The higher loss factors are below \(5|n|\) since \((1-2k)Y/\omega<1\) by the radial estimates above, specifically \(k\ge.249,\ Y<1.9\). The sums
\[
 5\sum_{j=6,8,\ldots} \frac{m+j}{m}\,
       d_j^2\,4^{-2j}1.90^{j-2}<\epsilon_m,
 \qquad d_j=(m+j+1)/3\ (m=2),\quad d_j=1\ (m=5),
\]
follow by geometric summation. The interval check verifies \(1-gY-x>0,\ 1-l_mY-x>0\), and strict excess of the gain over this cost. Thus (1) follows since \(F_{-5}\ne0\), and for \(\beta=0\) use (2) directly.

[17-cap.cpp](../experiments/17-cap.cpp) checks the rectangle \(0\le s\le .188,\ 0\le Y\le1.90\), bisecting on failed inequalities. The speed bounds use the same degree-five polynomials and arithmetic as 17-chiral, with \(Q\) increasing in \(u\) and decreasing in the phase parameter \(c\). For the diagonal roots it uses 28 bisections per endpoint, and evaluates \(\arcsin z/z\) through \(z^{40}\) with one unit at scale \(2^{40}\) for the tail, since \(z^2\le1/4\). Signed integer interval rounding is as in 17-chiral. A C++20 run with undefined behavior sanitizer passed 109 boxes including frequency exclusions, with minimum accepted gain excesses of 15600138 and 648388470 in units of \(2^{-40}\).

