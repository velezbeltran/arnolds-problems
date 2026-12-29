# [1970-6](../../../catalog/1970/1970-6.json) · A local disk test at the principal graph

29 December 2026. **Draft quantitative estimate** for an upper trial at \(\omega=.033\). Hypotheses, branches, exponential radii and time origins are those in [18-passage](18-passage.md). This estimates the primary angular rows. The first remaining step for a sign test is to combine it with the radial rows and finite-dimensional estimates.

Use area mean for all energy pairings, linear in the second argument. Write \(D(f,g)=\langle\nabla f,\nabla g\rangle\), \(B_0=V/(2\pi),\ \epsilon=\omega/\kappa<.0403,\ R=.16,\ Q=C e^{-\pi/(4\epsilon)},\ L_0=\log(R/Q)\). Then \(15.89<L_0<18\), \(e^{-L_0}<1.25\cdot10^{-7}\). Take the two actual first-resonance rows \(A_\pm\) of [18-tied](18-tied.md) with the same order and origins there. On an infinite critical edge \(j\) use instead
\[
 M_j(Y)=\frac{i}{\omega}\int_{\mathbb R}e^{i\omega\tau}\frac{dY}{d\tau}\,d\tau,\qquad
 A^e_\pm(Y)=\tfrac14\sum_{j=1}^4(\pm i)^j M_j(Y).
\]
For functions vanishing at all vertices with exponential decay at both ends \(M_j\) is the ordinary weighted time integral.

### Linear model

There are two physical disks of radius \(R\), one at each principal vertex. At either vertex choose one incoming edge \(j\) and its paired outgoing \(j'=j\pm1\) in the indicated order, using cyclic indices. Let \(v_i,v_o\) be the unit tangent rays pointing out of the vertex along these two edges. The angle between them is \(\alpha_\pm=\pi/2\pm\arctan(h/(\sqrt3 l))\) respectively. The other passage is antipodal in this model. Set
\[
 \gamma=(\pm i)^j e^{i\epsilon\log(C_j/Q)},\qquad
 z(y)=Q(e^{-y}v_i+e^y v_o).
\]
Indeed \(\gamma=(\pm i)^{j'} e^{-i\epsilon\log(C_{j'}/Q)}\) and the other passage has the opposite weight. Define \(\mathcal A_\pm\) by summing over the two vertices
\[
 \frac{\gamma}{4\kappa}\int_{|z(y)|<R} e^{i\epsilon y}\{Y(z(y))-Y(-z(y))\}\,dy
\]
in coordinates centered at that vertex. Use this row on functions in \(H^1_0\) of the two disks, and let \(U_\pm\) represent it under \(D\), extended by zero outside. The two disks are disjoint and contained in embedded physical charts since the shortest lattice translation has length \(V/(2\pi)\) and the vertex separation exceeds 2.

Here are explicit formulas and estimates for these two functions. At a vertex write
\[
 F(z)=\int_{\mathbb R} e^{-i\epsilon y}\log\left|\frac{z+z(y)}{z-z(y)}\right|\,dy,\qquad
 U_\pm=\frac{B_0}{4\kappa}\bar\gamma (F-\mathcal P F)
\]
where \(\mathcal P\) denotes harmonic extension from the circle of radius \(R\). These give the required weak gradients by the logarithmic fundamental solution, or by testing first against compact smooth functions and then taking the Dirichlet trace. Indeed factoring the quadratic in \(e^y\) gives, with multiplicity,
\[
 F(z)=\sum_{Q(v_o w+v_i/w)=z}e^{-i\epsilon\log|w|} H(\arg w),\qquad
 H(t)=4\sum_{m>0\ {\rm odd}}\frac{\cos(mt)}{m^2+\epsilon^2}
     =\frac{\pi\sinh(\epsilon(\pi/2-|t|))}{\epsilon\cosh(\pi\epsilon/2)}
 \quad (|t|\le\pi).
\]
For a single root expand the log ratio in odd powers of the smaller radius divided by the larger radius, then integrate. The series identity follows by the cosine coefficients. In particular \(F\) is odd, \(|H|<5,\ |H'|\le\pi,\ |F|\le10\). Its spatial Lipschitz bound at radius \(r\) is \(14/Q\), improved to \(8/r\) at \(r\ge4Q\). In fact the log derivatives of the two roots are opposite and bounded by \(1/|z^2-4Q^2v_iv_o|^{1/2}\). If the denominator is below \(Q/2\), the log roots differ by a branch of \(2\operatorname{arsinh}(\sqrt{z^2-4Q^2v_iv_o}/(2Q\sqrt{v_iv_o}))\), of modulus at most \(1.04|z^2-4Q^2v_iv_o|^{1/2}/Q\). Their midpoint argument has distance at least .53 from \(0,\pi\), and the Hessian of \(e^{-i\epsilon a}H(b)\) in \((a,b)\) there and along the joining segment is bounded by 1. Subtract the two first derivatives to cancel the denominator. The bounds extend across the finitely many smooth cuts by continuity. This also justifies the energy and trace assertion above.

For \(r\ge4Q\) we also use the approximation
\[
 F_0(z)=\sum_{\nu=\pm1}e^{-i\nu\epsilon\log(r/Q)}H(\arg(z/v_\nu)),\qquad v_+=v_o,\quad v_-=v_i .
\]
The log radii and arguments in the root formula change by at most \(2(Q/r)^2\) in complex log modulus, using the power series of the square root. Hence \(|F-F_0|\le14(Q/r)^2\). In particular \(\|\mathcal P(F-F_0)\|_\infty<3\cdot10^{-13}\). The angular Lipschitz constant of \(\mathcal P F_0\) is at most \(2\pi\), and its radial derivative is bounded by \(8R^{-1}\sum_{m\ {\rm odd}>0}(r/R)^{m-1}/m\), by its harmonic series. In comparisons across the boundary, extend \(F_0-\mathcal P F_0\) by zero.

### Diagonal energy

The cross energy \(D(U_+,U_-)\) vanishes. At both vertices the incoming rays are opposite, and outgoing rays are opposite, with the same oriented angle for the positive pairing. After rotation choose the same incoming ray in the two local models, so that the negative model uses the opposite outgoing ray. The incoming labels at the two vertices have opposite parity. Hence the product of the two phase factors changes sign, with the \(C_j\) dependence canceled. This argument also gives zero cross term for one straight linear ray model against the other rounded potential.

For either diagonal, to absolute error .0005,
\[
 D(U_\pm,U_\pm)=\frac{B_0}{\kappa^2}
 \sum_{m>0\ {\rm odd}}\left[
 \frac{2L_0+\cos(m\alpha_\pm)\sin(2\epsilon L_0)/\epsilon}{m^2+\epsilon^2}
 -\frac{2}{m^2+\epsilon^2}\Re\frac{1+\cos(m\alpha_\pm)e^{2i\epsilon L_0}}{m+i\epsilon}\right].             \tag{1}
\]
In fact evaluate \(\mathcal A_\pm(U_\pm)\), with factor \(B_0/(4\kappa^2)\) after pairing the two disks and antipodes. On \(z(y)\), \(F\) is \(e^{-i\epsilon y} H(0)+e^{i\epsilon y}H(\alpha_\pm)\). The integration ends are at \(|y|=L_0\) within \(3e^{-2L_0}\). For the harmonic subtraction replace \(\mathcal P F\) by the sum of \(\mathcal P F_0\) at the two separate legs \(Q e^{\pm y}v_\pm\). This gives the last term of (1) by integrating the powers from the outer end to infinity in log distance, with discarded tail bounded by \(40e^{-2L_0}\). To see the replacement error, on \(y\ge0\) the shorter leg has scaled length \(t=e^{-L_0-y}\). For a displacement of length \(t\) on the unit disk each harmonic monomial of order \(m\) changes by at most \(\min(2,mt)\). Thus the integrated error on both halves is at most
\(16\int_0^{L_0}t(6+\log(1/t))\,dy\)
plus \(10^{-9}\), by summing through \(1/t\) and using oddness at zero. Where an endpoint falls outside the disk, trim both formulas by \(3e^{-2L_0}\) before this comparison. These allowances fit the displayed accuracy.

### Critical versus straight rays

For physical radius \(r\le .17\) along a critical ray let
\(b=d\log\rho/d\log r\), with \(\rho\) the exponential radius. Label opposite rays by signs. We will use
\[
 |b-1|\le .22r,\qquad
 |(b_++b_-)/2-1|\le .28 r^2,\qquad
 |\arg (Z(\pm\rho)/(\pm Z'(0)))|\le .082(k+.43r)r .                 \tag{2}
\]
The last error is zero on vertical rays, where the second bound improves to \(.17r^2\). Indeed \(1/b=(\sin(dr)\pm(k/l)(1-\cos dr))/(dr)\) there. For the curved rays write \(\beta=\arcsin(X/A)\), \(\theta=\arccos c,\ c=k\cos\beta-h\sin\beta\),
\[
 B=(\theta(\beta)-\theta(0))/\beta,\quad
 J=(4+B^2/d^2)^{1/2},\quad r=|\beta|J,\quad
 b=\frac{\beta}{\sin\beta}\frac{l}{\sin\theta}\frac1{1+\beta J'/J}.
\]
On \(|\beta|\le.085\), \(|c|<.397,\ |\theta'|\le1,\ \theta''=c D_0^2/\sin^3\theta\), so \(|\theta''|\le.23,\ |\theta'''|\le.84\) by differentiation. Thus \(B\ge .73,\ J\ge2.16,\ |J'/J|<.039,\ |(J'/J)'|<.10\), from \(|B'|\le .115,\ |B''|\le.28\). The angle is bounded using \(|B-B(0)|\le|\beta|\sup|\theta''|/2\) on the segment to zero and Lipschitz constant \(1/(2d)\) for \(\arctan(B/(2d))\). The first two factors of \(b\) together have second derivative of absolute value below \(1.95\). For this use \(|c'|^2\le .8-c^2\) and
\[
 (l/\sin\theta)''=l\left[-c^2(1-c^2)^{-3/2}
                        +(c')^2(1+2c^2)(1-c^2)^{-5/2}\right].
\]
The remaining factor differs from \(1-\beta (J'/J)(0)\) by at most \(.103\beta^2\). Consequently \(b=1+c_1\beta+E\) with \(|c_1|\le .36,\ |E|\le1.13\beta^2\). Replacing \(\beta\) by \(\pm r/J(0)\) in the linear term costs at most \(.004r^2\). This proves (2). The estimates continue until \(r=.17\) on each side, with strictly monotone radius. In particular \(|\log(\rho/r)|\le .22r\). For later use the complex density
\(p=b e^{\pm i\epsilon\log(\rho/r)}\) satisfies
\[
 |p-1|\le .23r,\quad \left|\tfrac12(p_++p_-)-1\right|
   \le .30r^2\ \text{(curved)},\qquad
 \le .19r^2\ \text{(vertical)}.                                  \tag{3}
\]
Indeed integrate the second inequality of (2) for the average of the log terms and use the quadratic exponential remainder.

### First traces

For either \(i,j\) among the two signs,
\[
 |A_i(U_j)-D(U_i,U_j)|\le .123+.24 k .                              \tag{4}
\]
Here and below subscripts \(i,j\) on the paired rows or potentials are signs rather than edge numbers. Use prefactor \(B_0/(16\kappa^2)<.677\) per half-ray, of which there are four of each kind. First compare the actual paths with the linear ones up to exponential radius \(a=10^{-5}\) from the turn, and with the critical and straight rays respectively beyond \(a\).

* In the first part \(Q\le\rho\le a\), the two positions differ by at most \(.6\rho^2+4000Q^2\) by (2) and (2) of 18-passage. The Lipschitz bound for \(F-\mathcal P F\) is \(14/Q+100\) up to \(6Q\), and \(11/\rho+100\) above that, since the radius is at least \(.96\rho\) there. The harmonic derivative bound used here follows from \(|F|\le10\) inside \(r\le .001\) for the extension, by the Poisson formula. Integration with \(d\rho/\rho\) costs below .0024 per half.
* For \(\rho\ge a\) on the passage the error in replacing the actual path by the single critical leg is below \(4000Q^2+2Q^2/\rho\), and the linear one by a straight ray costs at most \(Q^2/\rho\) in position. For \(\rho\le .1\) both \(F\) errors are controlled by \(10/\rho\) times displacement, and the harmonic derivative by 500. Near the outer boundary, on \(.1\le\rho\le.18\), use \(F_0-\mathcal P F_0\) instead at cost below \(10^{-10}\) per point. A displacement of at most \(10^{-10}\) changes this expression by less than \(10^{-6}\), by the monomial estimate in (1), including extension by zero. No points beyond this range belong to the disk by the regular comparison and monotonicity of the vertical distance or the horizontal coordinate along the curved edge. The total cost here is below .0002 per half. The small time origin errors of 18-passage, including the end adjustments at the split, have effect below \(10^{-6}\) using the sup bound 20.
* On the remaining rays change the critical variable to physical \(r\), using (3). The change of the cutoff at \(a\) costs below .0001 per half by (2). Replacing \(F\) by \(F_0\) in all these comparisons costs below .0001 per half by integrating \(14(Q/r)^2\) from \(.99a\) and using the uniform harmonic error. At paired antipodes the potentials have opposite signs, so the change of weights alone uses the **average** in (3). At any angle,
\[
 \int_0^R |F_0-\mathcal P F_0|\,r\,dr
 \le R^2\left(8\sum_{m\ {\rm odd}>0}\frac1{2m(m+2)}
                      +\frac{10\epsilon}{4}\right)
 \le 2.11 R^2 .
\]
Indeed in the harmonic series first change the two radial phases to those at \(R\), then subtract the corresponding powers of \(r/R\). For the angular errors on curved rays, \(|\partial_\theta(F_0-\mathcal P F_0)|\le2\pi\) on \(.99a\le r\le R\). For each of the two terms, \(H'\) and its Poisson average have the same sign on each semicircle, by reflection of the Poisson kernel and its monotonicity with angle. Their moduli are at most \(\pi\) and the phases differ by less than \(\pi/3\). Apply (2) and \(b<1.04\).

The summed bound is therefore
\[
 .677\{8(.0029)+4(.49)(2.11)R^2+
     4(1.04)2\pi(.082)R(k+.215 R)\}<.123+.24k .
\]

### Critical moment after rounding

A useful additional estimate is
\[
           |(A_i^e-A_i)(U_j)|\le .16.                              \tag{5}
\]
Indeed outside \(\rho=a\) the two rows have the same critical paths up to the second error in the proof of (4). Inside, compare the actual turn to the linear one as above and the critical rays to their tangents all the way to zero. In this last comparison use a displacement \(.3\rho^2\) and the bounds for the potential gradient from (4). Thus the total geometric allowance here is below .02. For the linear difference the harmonic extension cancels to within .001. On \(|y|\le L_0\) compare its value on a turn with the sum of its values on the two separate legs as in (1). The extra tails of the shorter legs beyond \(L_0\) see an odd smooth harmonic function, with integral bounded by \(100 Q e^{-L_0}\) on each. We need only the unbounded \(F\). The off-diagonal linear differences are zero by rotation as before.

For the diagonal, divide by \(B_0/(4\kappa^2)\) and rescale by \(Q\). Each straight leg \(e^s v_\nu\) runs from \(s=-\infty\) to \(L_0\), with phase \(e^{i\nu\epsilon s}\). The linear turn runs from \(-L_0\) to \(L_0\) in \(y\), up to the negligible endpoint errors from (1). One can send \(L_0\) to infinity in this **difference**, at cost below \(10^{-9}\), since on either straight leg with \(s> L_0\), the value of \(F\) equals the corresponding \(F\) on the turn \(y=\nu s\) up to \(14e^{-2s}\), by \(F_0\). The straight ray against the turn may now be evaluated by reversing the integration order, with the same symmetric upper cut tending to infinity in the other variable. To justify this, split the turn into \(y=\pm t,\ t\ge0\), and subtract from the mixed kernel on \(s,t\ge0\) the straight-straight kernel. The latter gives equal real integrals under interchange by symmetry, and all mixed sums are real by reflection. The remainder is absolutely integrable. For \(t>2\) the turn is within \(e^{-2t}\) of its straight endpoint in scale \(e^t\), so integrating the log-ratio change over \(|s-t|\le1\) costs \(O((1+t)e^{-2t})\) by the integrability of the translated real log singularity, splitting at \(2e^{-2t}\). Away from this region the ratio change is \(O(e^{-2t-|s-t|})\) by differentiation. For \(s<0\) only the mixed kernel occurs, integrable by exponential separation outside a compact set and local logarithmic integrability inside. This proves the interchange.

Write \(a_0=\alpha_j/2\), \(u+iv=\log(e^{s+ia_0}+e^{-s-ia_0})\), \(s\ge0\). We have \(0\le u\le s+.7,\ 0\le v\le a_0\), and \(|u-s|,|v-a_0|\le1.17e^{-2s}\), by integrating the derivative of the log and using \(\sin\alpha_j>.87\). Integrating the straight rays first gives twice the integral from zero to infinity of the change in
\[
      \sum_{\nu=\pm1}\cos(\epsilon(s-\nu u))H(a_0-\nu v)
\]
from \(u=s,\ v=a_0\) to the indicated values. Indeed the subtracted value is precisely the turn paired with itself by the root formula. The derivative in \(u\) has modulus at most \(10(s+.7)\epsilon^2\). The derivative in \(v\) has modulus at most \((3.9+2\pi s(s+.7))\epsilon^2\), since the two \(H'\) values differ by at most \(\pi(1-\operatorname{sech}(\epsilon\pi/2))\) and \(0\le a_0\pm v\le\pi\). The integrated bound including the factor two and restoring the prefactor is below \(13 B_0\epsilon^2/(2\kappa^2)<.115\). This proves (5).


### Radial terms

Set \(b=i\omega\sum(-1)^j M_j/8,\ c=\omega\sum M_j/8\), now using the letters as row names, and \(T=(A_+,A_-,b,c)\). Write \(Q_n=C\exp(-n\pi/(4\epsilon))\) so \(Q=Q_1\), \(M=\log(R/Q_2)-7>0,\ \psi(s)=\epsilon(s+\log(C/R)),\ \beta=\frac12\epsilon\log(C_c/C_v)\). On the disk with vertex \(t=\eta\arccos k,\ \eta=\pm1\), define \(U_b,U_c\) as radial functions of \(s=\log(R/r)\), zero at the rim, with derivatives
\[
              -\frac{B_0}2 e^{-i\eta\beta}(\eta\cos\psi,\ \sin\psi)
                 \ \text{on }[0,M],\qquad 0\ \text{afterwards}.
\]
On radial tests the incoming pair has sign \((-1)^j=\eta\), the outgoing pair the opposite. The straight-ray radial rows are therefore
\[
 (b,c)(\phi)=-\frac12 e^{i\eta\beta}\int(\eta\cos\psi,\ \sin\psi)\phi'\,ds .
\]
Radial and angular gradients are orthogonal by parity. The radial energies are diagonal with entries
\[
       D_b=\frac{B_0}2\int_0^M\cos^2\psi\,ds,\qquad
       D_c=\frac{B_0}2\int_0^M\sin^2\psi\,ds.
\]
With \(a\) either angular index and \(r,s\) either radial index, we claim
\[
 |T_a U_r|<.34,\qquad |T_r U_a|<.025,\qquad
 |T_r U_s-\mathbf 1_{r=s}D_r|<.006,\qquad
 |(A_a^e-A_a)U_r|<.002 .                                         \tag{6}
\]

For the radial-radial entry only the phase changes after using physical radius in the differentiated integral. Its error is at most \(\epsilon(.22)R B_0/2<.006\). For a radial row against an angular potential use the undifferentiated integral. The ideal rays cancel at each antipodal pair. The physical rays contribute at most
\[
 \epsilon\frac{B_0}{4\kappa}
 \left[ .23 R(8\log2+10\epsilon)+
              .52(2\pi)(.082)R(k+.215R)+.001\right]<.025 .
\]
Indeed use (3), integrate \(|F_0-\mathcal P F_0|\) in \(dr\) by \(\sum_{m\ {\rm odd}>0}1/(m(m+1))=\log2\), and use the angular bound of (4). For \(r<10^{-5}\) use the bound 20 and angular Lipschitz constant 100 from the root formula and harmonic derivative. On \(r\ge10^{-5}\) the same replacement by \(F_0\) as in (4) suffices.

To check the other two bounds, the straight-ray contribution to \(A_a^e U_r\) vanishes by antipodal cancellation. Subtract the straight values at equal exponential radius in the undifferentiated integral. When \(\rho\) or the physical radius \(r'\) is in support, \(|\log(\rho/r')|\le.22r'\). Integrate over \(\rho\) using \(d\log\rho=b\,d\log r'\) up to physical radius at most \(1.04R\). The error is bounded by
\(2(B_0/2)(.22)(1.04)^2R/\kappa<.338\).

For \(A_a\), antipodes cancel on the linear turn. Below exponential radius \(10^{-5}\), replacing the actual path by this turn changes log radius by at most \(2(.6\rho^2+4000Q^2)/\rho\), since the linear radius is at least \(.87\rho\). Above \(10^{-5}\) comparison to the critical rays has log error at most \(2(4000 Q^2+2Q^2/\rho)/\rho\) up to the rim. On the critical rays below \(10^{-5}\) use the straight comparison again. All changes use Lipschitz constant \(B_0/2\) in log radius. Section phases and lengths contribute less than \(10^{-5}\), since \(|U_r|\le 140\). These errors total \(<.002\), as claimed.


### Low polynomials

Use \(E_{mn}=\exp(i(ms+nt)),\ m+n\) even, \(K=(m/2,dn),\ 0<|K|\le40\), and let \(\|F\|_D=D(F,F)^{1/2}\). We need
\[
       |(A_a-A_a^e)F|\le .000025\,\|F\|_D                         \tag{7}
\]
for angular indices and polynomials on these modes. For a single exponential, compare the actual integral to critical integrals cut at \(\rho=Q\). On each critical half the omitted constant after integration by parts is an endpoint value times \(e^{i\omega\tau}/(i\omega)\) with the directed sign. Vertex constants cancel between consecutive halves by the \(\gamma\) identity. The remaining tail costs at most \(1.1|K|Q/\kappa\) by the critical exponential decay, using the value with the vertex constant subtracted. By 18-passage, the integrated position change in dimensionless time up to each turn is bounded by \(2Q+4000Q^2\log(.18/Q)+20000Q^2\log(C_j/.18)\); for \(\rho\ge.18\) use only the last term. Time origin and splitting errors cost at most \(10^5Q^2\) per half in dimensionless integral. After adding the eight halves with weight \(1/4\) this gives error \(<10 |K|Q\). There are fewer than \(161\cdot94\) modes by the rectangular bound, so (7) follows by Cauchy.

Here are formulas to compute the energy projections \(D(U_j,E_{mn})\). The aggregate error per row as a dual norm on these polynomials is below .0002. On each ray use \(f=E_{mn}(\text{vertex}),\ u=\arg K-\arg v,\ p=|K|R\). Write \(\sigma=+1\) on an incoming ray and \(-1\) on an outgoing ray, and \(\zeta=\exp(i\sigma\epsilon\log(C_j/R))\) with \(j\) the edge label.

For an angular projection sum over all eight rays the quantities
\[
 \frac{(\pm i)^j f\zeta}{4\kappa}\!
 \sum_{m'>0\ {\rm odd}}\!2i^{m'}\cos(m'u)
 \sum_{a\ge1}\frac{(-1)^a(p/2)^{m'+2a}}{a!(m'+a)!}
 \left(\frac1{m'+2a-i\sigma\epsilon}-\frac1{m'-i\sigma\epsilon}\right).
\]
Indeed by weak representation project the exponential minus its harmonic extension to the turn, then replace the turn by its two full straight rays. Only odd orders survive. Expanding the exponential at \(r/R\) and subtracting the boundary value extended by \((r/R)^{m'}\) gives the formula. For the replacement estimate the exponential minus its extension has Lipschitz constant at most \(8|K|\) on the disk. To see this, expand the boundary in its angular series. The sum of the squares of order times coefficient is \(p^2/2\) by Parseval. Through order 40 in either sign use Cauchy on the absolute radial and angular derivatives, or pair the positive and negative orders to bound the real directional derivative by the sum of the absolute values of order times coefficient. The remaining tail costs below \(.01p\) by the exponential series above with \(a\ge0\) and \(p\le6.4\). For the odd part, each half-turn displacement and the missing radius interval cost at most \(2Q\) integrated against \(d\rho/\rho\), since the odd part vanishes at zero. Extend by zero across the rim. Summation gives an error below \(40 |K|Q\), within the stated aggregate error.

For the two radial projections sum over all eight rays
\[
 \frac{f\zeta}8(-\eta,\ i\sigma)
     \sum_{a\ge1}\frac{(-1)^a(p/2)^{2a}}{(a!)^2}
                         \frac{-2a}{2a-i\sigma\epsilon}.
\]
Indeed only the angular mean of the exponential contributes, and differentiating in log depth gives the numerator. Here the only approximation extends the active derivative interval to infinity, costing at most \(2 |K|e^7Q_2\) per exponential by integration. This proves the aggregate assertion.


### Completing the principal zeros

Suppose \(Y=F+\sum U_j\lambda_j\) with \(F\) a polynomial as above and \(TY=0\). Put \(X=\|F\|_D,\ P=|\lambda_+|+|\lambda_-|,\ S=|\lambda_b|+|\lambda_c|,\ B=P+S+.001X\). There is a correction \(V_*\) supported within \(Q/4\) of the primary vertices such that all primary resonance integrals vanish and
\[
 D(Y+V_*,Y+V_*)-D(Y,Y)\ \le\ .002 P^2+.00002 S^2+10^{-10}X^2 .    \tag{8}
\]
The same bound applies to \(D(Y-G,Y-G)\) instead of \(D(Y,Y)\) if \(G\) is another such low polynomial and \(X\) also bounds \(\|F-G\|_D\). The assertion only concerns the principal resonances in the collars of 16-collars.

First set \(m_j=-M_j(Y)\) on the four edges. Since \(b(Y)=c(Y)=0\), \(m_{j+2}=-m_j\) and
\[
          |m_j|\le 2\eta,\qquad
 \eta=.16P+.002S+.000025X
\]
by (5)–(7) and the four-point Fourier inverse. On each half-ray use a tent \((1-2|\theta|)_+\) in the signed angle from that ray and a piecewise linear taper \(g\) in \(u=\log(Q/r)\), one on \([3,11]\), supported in \([2,12]\), linear in between. Multiply by
\(e^{-i\sigma\epsilon\log(C_j/r)}\,\kappa m_j/18\).

These eight supports have disjoint interiors because the angle gaps exceed 1.07. They miss the first turns by 18-passage. Their straight-ray moments sum to \(m_j\) since \(\int g=9\). On the critical paths rescale each separately to give exactly \(m_j/2\). This changes coefficients by relative modulus below \(10^{-8}\), by (2)–(3) on \(r\le Qe^{-2}\) and the angular tent's Lipschitz bound. Call the resulting sum \(V\). It has zero first traces and \(M_j(Y+V)=0\).

Each tent has squared integral \(1/3\), squared derivative integral 4. Since \(\int g^2<9,\ \int(g')^2=2\),
\[
 D(V,V)\le 1.000001\cdot8(2\eta)^2(\kappa/18)^2
 (36+(2+9\epsilon^2)/3)/V_{\rm area}<.061\eta^2 ,
\]
where \(V_{\rm area}=4\pi^2/d\). Sharpen to \(.031\eta^2\) by using \(\sum_j|m_j|^2\le8\eta^2\) by Parseval. It pairs to zero in energy with the angular potentials by their weak definition, and to within \(10^{-7}\eta S\) with the radial part by cancellation of opposite tents before rescaling, then Cauchy and \(\|U_r\|_D<13\). Its pairing with the polynomial costs below \(10^{-13}\eta X\) by \(\|\Delta F\|_\infty\le5000 X\) and the area of support.

For \(n\ge2\) put \(q'=Q_n,\ r_0=e^7 Q_2\). Each actual order-\(n\) moment of \(Y+V\), using weight \(1/4\) times the integral in physical time as at order one, has modulus at most
\[
               .0001 B (n/2)(Q_n/Q_2).                                 \tag{9}
\]

To verify (9), subtract the corresponding sum of \(M_j\) weighted by \((\pm i)^{nj}/4\) as in (7). The same constant cancellation works even at multiples of four, since adjacent sections differ by \(n\pi/2\) in phase. The critical half-tails omitted below \(q'\) are estimated with the vertex value subtracted. Section length and phase errors cost below \(10^{-8}B(Q_n/Q_2)\), by \(25000n(q')^2\) in dimensionless time, \(|Y+V|\le 130000 B\) and total physical length in time \(2\pi n/\omega\). On each half from \(q'\) to .18 compare the actual and critical points at equal times, with displacement
\[
               \le 2(q')^2/\rho+4000n(q')^2
\]
by 18-passage. From .18 to the section the displacement is at most \(20000n(q')^2\). Here are explicit allowances per half in dimensionless integral, prior to multiplication by \(1/(4\kappa)\), all in units \(B (n/2)Q_n/Q_2\).

* The polynomial costs \(<10^{-7}\), including the tail, by its gradient bound \(123 X\). The angular part costs \(<2\cdot10^{-6}\). Indeed up to \(\rho=.05\) and on the omitted tail use Lipschitz bound \(33P/Q\) and \(Q_2/Q<3.5\cdot10^{-9}\). At larger radii use \(8/r\) for \(F\) in the potential formula (here \(F\) refers to the logarithmic kernel), and a \(1/2\)-Hölder bound \(1000\) for each potential, including across the rim. For this use boundary angular Lipschitz constant 8 of the exact \(F\) and Parseval. Each harmonic monomial changes by at most \(\min(2,mt)\) for scaled displacement \(t\), and \(\sum_{m\ne0}\min(2,|m|t)^2/m^2\le12t\).

* The radial part costs \(<2\cdot10^{-5}\). There is no tail error inside the plateau. Starting at \(\rho=r_0/2\) use Lipschitz bound \(5S/\rho\) on the segment of comparison from the physical radius bound (2) and the displacement estimate. Indeed \(r_0/2>500q'\) and the active interval lies within \(\rho<.18\). The integrated leading cost is at most \(20(q'/r_0)^2S\).
* The added tents cost \(<10^{-6}\). Their gradients are bounded by \(.1 B/r\) on their support by the amplitude, angular slope and taper bounds. Start at \(\rho=Qe^{-12}/2\) using \(.2B/\rho\) for the segment comparison. The leading cost is at most \(.8 e^{24}(q'/Q)^2 B\).

These bounds give (9) after summing eight halves. All the tail statements use only the rays below \(q'\), where the critical radius is at most \(1.1\rho\).

At each such resonance take a tent of physical radius \(.32q'\) about a model turn center \(q'(v_i+v_o)\) with the appropriate paired rays. Its value drops linearly from 1 to zero. In the signed coordinates of 18-passage both active coordinates on this ball have magnitudes between \(.6q'\) and \(1.4q'\) with fixed signs, by the inverse tangent norm \(1/\sin\alpha<1.15\) for each and the explicit coordinate formulas. Thus these balls miss all other resonant levels and each other, by the product law and scale ratios. They miss the tents of \(V\), lie in the constant radial plateau, and miss the model first turns. The time integral with the same normalization has modulus \(>.03\). Indeed for dimensionless time from the model center \(|y|\le .15\), the distance divided by \(q'\) is below \(2.04|y|+.001\) by 18-passage and the exponential formula. Within the entire intersection with the orbit the time deviation is below 1 by the signed coordinate bounds and the log time formula. It is a single local passage, by the disk topology of each primary level and monotonicity of the signed product coordinates in the quadrant. Thus the real part after phase rotation uses \(\cos(\epsilon)>.999\). Integrating the lower tent from \(-.15\) to \(.15\) suffices. Each unscaled tent has energy \(\pi/V_{\rm area}\).

Rescale these last tents to remove the residuals. They sum in \(H^1\) by disjoint supports, with energy below \(1.6\cdot10^{-6} B^2\) by (9). They pair to zero in energy with all the local functions by support or harmonicity. Their energy pairing with the polynomial is below \(10^{-15} BX\) by the same area estimate. Adding these bounds to those for \(V\) gives (8) by weighted Cauchy. All corrections are in the ordinary \(H^1\) space. Their spatial mean may be subtracted since this leaves the energy and all positive-order moments unchanged.

