# [1970-6](../../../catalog/1970/1970-6.json) · Free outer trace on the principal disk

29 December 2026. **Candidate proof.** In the setting of [17-chiral](17-chiral.md), assume \(0\le\phi\le.56714\) and \(1.30\le\omega<\Omega_c\). On the principal disk \(\Omega>\omega\) the form
\[
 \mathcal F(h)=\int \left(|\nabla h|^2-
                 \sum_n V_n|h_n|^2\right)\frac{dA}{2\pi},
 \qquad V_n=\frac{n\Omega}{n\Omega-\omega}
\]
is strictly positive for every nonzero complex \(H^1\) output with orders \(n\equiv1\bmod3\) and zero first trace at \(\Omega=\omega\). All other boundary values are free. The angular coefficients are in \(e^{-in\theta}\). This uses the speed brackets of 17-chiral, the position coefficients of [20-signed](20-signed.md) and the polar metric bound of [18-cap](18-cap.md). The proof is independent of the signed inequality (1) of 17-chiral. The affine solution that attains that inequality is used to remove the almost critical first coefficient at one interior radius.

## Geometry

Write \(d=\cos(\phi/3),\ s=\sin(\phi/3)\), \(H_c=3d,\ y=H_c-H\). The outer contour has \(y=Y=H_c-E_*\). Use area radius \(r=\sqrt{2I}\), \(I=\int_0^y d\eta/\Omega(\eta)\), with outer radius \(R\). The reflection section for \(\theta\) is a maximum of the first phase. We use
\[
 0<Y<.8,\qquad -\Omega_y\ge .249,\qquad
 .249\le \frac{\Omega_c-\Omega}y\le .261,\qquad
 R^2\le1.48Y,\qquad y\le .75r^2 .                                 \tag{1}
\]
Indeed, for \(0\le y\le.8\) put \(u=y/(4d^3)\le .212,\ c=s^2/.036\). In 17-chiral the bounds \(F_\pm=1-u(Q\mp.0012)\) for \(F=\Omega/\Omega_c\) use \(Q\) increasing in \(u\), affine in \(c\), with \(k_0=3/[8(1-.036c)]\). Direct substitution gives
\[
 k_0(Q(0,c)-.0012)>.2495,\quad
 k_0(Q(.2,c)-.0012)>.255,\quad k_0(Q(.212,c)+.0012)<.261
\]
at \(c=0,1\), hence throughout. These give the secant bounds, including \(\Omega(.8)<1.30\). Also \(F_+>.84\) here. By the logarithmic derivative comparison and concavity there, \(-\Omega_y\ge k_0(Q(0,c)-.0012)(1-.0024u/F_+)>.249\). For the radius use \(1.473-.261 y\le\Omega\le1.5\) and integrate the upper chord of \(1/(1.473-.261 y)\).

Write \(\partial f=(f_r,f_\theta/r)\), using \(r\,dr\,d\theta/(2\pi)\) in all norms and inner products below. The physical Dirichlet integral uses the real symmetric matrix \(G\) on \(\partial f\) with
\[
 \det G=1,\qquad \|G-\mathrm{Id}\|_{\rm op}\le .105\sqrt y\le .094   \tag{2}
\]
by 18-cap. The determinant follows from the area convention.

## An anchored comparison

First let \(u\) be in the indicated character, with both \(u_1(R)=0\) and \(u_1(R/\sqrt2)=0\). Denote its outer traces by \(u_n\) when no radius is shown. We claim
\[
 \mathcal F(u)\ge
 \sum_{m=2,5} m(1-l_m Y)|u_{-m}|^2
          + .29\sum_{n\ne1,-2,-5}|n|\,|u_n|^2 ,
 \quad l_2=.0981+.0059Y,\quad l_5=.036+.0006Y.                     \tag{3}
\]
The comparison is strict if \(u\ne0\).

Put \(v=\sum_{m=2,5}u_{-m}(r/R)^m e^{im\theta}\), \(b=u-v\), \(E_m=m|u_{-m}|^2,\ D_n=\int_0^R(|b_n'|^2+n^2|b_n|^2/r^2)r\,dr\). In the identity metric \(v,b\) are Dirichlet orthogonal. We first have
\[
 \mathcal F(b)\ge .516\sum D_n+.32(D_{-2}+D_{-5})+
                           .29\sum_{n\ne1,-2,-5} D_n .              \tag{4}
\]
In fact the subtracted potential costs less than .39 of \(D_1\). On each of the two intervals cut at the anchor, complete the square against the logarithmic derivative of \(r(1-r^2/R^2)(1-2r^2/R^2)\). This function solves the radial order-one equation with potential \(24/(R^2-r^2)\). By (1),
\[
 V_1\le\frac{3}{.249\cdot1.30 (R^2-r^2)}<\frac{24\cdot.39}{R^2-r^2}.
\]
At a Dirichlet endpoint the boundary term vanishes by Cauchy on a shrinking interval. At zero use a subsequence from integrability of \(|b_1|^2/r\).

For orders \(-m=-2,-5\) use \(V_{-m}\le p_m\) with \(p_2=.698,\ p_5=.853\). Completing against \(r^m(R^2-r^2)\) with potential \(4(m+1)/(R^2-r^2)\) gives costs at most \(p_m R^2/(4(m+1))<.07\) since \(b_{-m}(R)=0\). The remaining orders use \(V_n\le4/3\) and \(|n|\ge4\), at cost at most \(R^2/12<.10\). With (2) these prove (4).

For the metric error \(U=(G-\mathrm{Id})\partial v\), the same chirality of both powers matters. Pointwise the components of \(\partial v\) differ by multiplication by \(i\), so
\[
 \langle U,\partial v\rangle\ge \|U\|^2/2.094,\qquad
 \|U\|^2\le .105^2\cdot .75 R^2\sum_{m=2,5} \frac m{m+1}E_m .
\]
Indeed the quadratic forms of \(G-\mathrm{Id}\) and its square on such vectors use half their traces. The second trace equals \(\operatorname{tr}(G)(\operatorname{tr}(G)-2)\) by determinant one. The norm estimate uses \(y\le.75r^2\) and angular orthogonality after this scalar bound.

The potential on \(v\) is at most \(\sum a_m E_m\), \(a_m=p_m R^2/(2m(m+1))\). Its pairing with \(b\) has absolute value at most
\[
 \left(\sum_{m=2,5}\frac{a_m p_m R^2}{4(m+1)(m+2)}E_m\right)^{1/2}
                   (D_{-2}+D_{-5})^{1/2}.
\]
To check this take absolute values inside each radial integral and test \(|b_{-m}|\) against the Dirichlet solution with source \((r/R)^m\), namely \((r/R)^m(R^2-r^2)/(4(m+1))\), using integration by parts and energy Cauchy. Taking modulus can only decrease \(D_{-m}\).

Spend the .516 and .32 terms in (4) against twice the metric pairing and twice the potential pairing respectively. Use \(D_n\ge |n||b_n(R)|^2\) on the remainder, by completing against \(r^{|n|}\). The total loss in units of \(E_m\) is at most
\[
 a_m+\frac{a_m p_m R^2}{.32\cdot4(m+1)(m+2)}
 +\left(\frac1{.516}-\frac1{2.094}\right).105^2\cdot .75 R^2\frac m{m+1}
 < l_m Y .
\]
This proves (3), with strictness also when \(v=0,\ b\ne0\) by (4).

## Boundary coefficients of the affine solution

Let \(Z\) be physical complex position from the center, and \(f=(\omega-iL)Z\). In particular \(f_1(R)=0\). Write \(F_n=f_n(R)\). The following bounds suffice:
\[
 \begin{split}
 |F_4|&\le.035Y |F_{-2}|,\qquad |F_7|\le .033Y|F_{-5}|,\\
 |F_n|&\le (m+1)(.212\sqrt Y)^{m-2}|F_{-2}|
                 &&(m=|n|\ \text{even},\ m\ge8),\\
 |F_n|&\le 2(.212\sqrt Y)^{m-5}|F_{-5}|
                 &&(m=|n|\ \text{odd},\ m\ge11).                  \tag{5}
 \end{split}
\]
Use \(a=\sqrt Y A,\ b=-\sqrt Y B\) for the signed pair of 20-signed. Here \(A,B>0\) since the principal cell has negative nome away from the center, by the discriminant formula there. With \(m=|n|\) for \(n\equiv1\bmod3\),
\[
 Z_n=\frac{2\sqrt3}{m}\epsilon_m
       \frac{a^m-b^m}{1-(ab)^m},\qquad F_n=(1-n)\omega Z_n,
 \qquad \epsilon_m=\operatorname{sign}\sin(2\pi m/3).
\]
This follows by summing the three phases with the unit covectors. The choice of rotation character follows at the center by clockwise orientation.

Here is a bound for the signed pair without an elliptic inversion. Put \(P=A+B,\ Q=A-B\). Since \(\|\nabla^2H\|_{\rm op}\le1.5\), Taylor expansion in the direction of the gradient gives \(|\nabla H|^2\le3Y\). Thus \(|Z_1|\le\sqrt{3Y}/\omega\) by angular differentiation, and
\[
 P/(1+YP^2/4)\le1/(2\omega).
\]
The left side increases up to \(2/\sqrt Y\), larger than \(P\) since \(a,-b<1\). Testing at .4 shows \(P<.4\).

At \(\theta=0,\pi\) the real positions are \(4\arcsin(\sqrt Y w_+),-4\arcsin(\sqrt Y w_-)\). These follow from the two-equal-phase diagonal of 17-chiral with center phases \(-\phi/3\), the two equal phases being the second and third. The positive roots satisfy
\[
 4w_\pm^2[d(3-2Yw_\pm^2)\pm2s\sqrt Y w_\pm\sqrt{1-Yw_\pm^2}]=1 .
\]
By direct endpoint substitution using \(d>.982,\ s\le.188\),
\(.28<w_\pm<.305,\ w_+<.299\). Their order is \(w_+\le w_-\). Write
\[
 S=\frac{\arcsin(\sqrt Y w_-)+\arcsin(\sqrt Y w_+)}{\sqrt{3Y}},
 \qquad
 T=\frac{\arcsin(\sqrt Y w_-)-\arcsin(\sqrt Y w_+)}{\sqrt3\,Y}.
\]

Then \(.323<S<.3533\), using \(1\le\arcsin x/x<1.013\) up to \(x=.305\sqrt{.8}\) by its Taylor series. Also \(0\le T<.0084\) since
\[
 \frac{w_--w_+}{\sqrt Y}
 \le\frac{2s(w_-^3+w_+^3)}
 {d(w_-+w_+)(3-2Y(w_-^2+w_+^2))}
\]
by subtraction, and the additional mean-value factor is at most \(1/\sqrt{3(1-.8\cdot.305^2)}\).

The odd terms in \(Z\) give \(S\), after division by \(2\sqrt{3Y}\). Thus
\[
 |S-P/(1+YAB)|\le \frac{Y^2P^5}{5(1-YP^2)}<.0016,
\]
and \(.321<P<.367\). The even terms give \(-T\) after division by \(2\sqrt3 Y\). Their leading term at \(m=2\) has magnitude \(P|Q|/(2(1-Y^2A^2B^2))\). Using \(|A^m-B^m|\le |A^2-B^2|P^{m-2}\), all higher even terms together cost at most a fraction \(YP^2/(2(1-YP^2))<.074\) of this. Hence \(|Q|<.057\) and \(\max(A,B)<.212\).

For \(n=4\) the factor against \(|F_{-2}|\) is
\((a^2+b^2)/(2(1+a^2b^2))\le Y(P^2+Q^2)/4\).
For \(n=7\) use \((5/7)(.212^2Y)(1+(.212^2Y)^5)\) against \(|F_{-5}|\). The remaining bounds of (5) follow from the geometric sum for the difference of even powers and direct comparison of sums of odd powers. These estimates include \(Q=0\), when all even coefficients vanish.

## Restoring the affine component

Since \(Z_1>0\) at every positive radius and \(\Omega>\omega\) in the interior, there is a unique scalar \(\beta\) for which \(u=h-\beta f\) obeys the anchor condition. The affine solution satisfies \(-\Delta f=Vf\) inside the disk since \(-\Delta Z=0,\ -\Delta(-iL Z)=-iL Z\). Its outer flux per angle is
\[
 \partial_\nu f\,ds/d\theta
   =i(\omega-E_*) Z_\theta-\omega Z_{\theta\theta}.
\]
Indeed the outward normal times \(ds/d\theta\) is \(iZ_\theta\), \(f=\omega Z+\bar D H\), and \((\mathrm{Hess}\,H)iZ_\theta=-iH Z_\theta-i\partial_\theta(\bar D H)\) by the trace of the Hessian. Also \(\bar D H=-i\Omega Z_\theta\). Thus the flux coefficients for \(n\ne1\) equal \(\chi_n F_n\) with
\[
 \chi_n=-n-\kappa n/(n-1),\qquad
 \kappa=(2\omega-E_*)/\omega,\qquad
 \frac{.478Y}{1.5-.249Y}\le\kappa\le .502Y/1.30 .
\]
The first trace of both functions vanishes. Integration by parts therefore gives
\[
 \mathcal F(h)=\mathcal F(u)
    +\sum_{n\ne1}\chi_n(2\Re(\beta F_n\bar u_n)+|\beta F_n|^2).
\]
This holds for \(H^1\) data by ordinary Green integration against the smooth affine solution. The first-mode potential pairing is meaningful by the simple pole and zero trace.

Write \(L_n\) for the trace coefficients of (3). Completing the squares in \(u_n\) leaves
\[
 \mathcal F(h)\ge |\beta|^2\sum_{n\ne1}
                    (\chi_n-\chi_n^2/L_n)|F_n|^2 .
\]
For \(m=2,5\) the terms at \(-m\) gain, per \(m|F_{-m}|^2\), at least
\[
 .89Y\left(\frac{.478(1+.166Y)}{1.5(m+1)}-l_m\right) ,
\]
since \(\chi_{-m}/L_{-m}\ge.89\). All other orders have \(|\chi_n|\le1.105|n|\), hence cost at most \(5.32|n||F_n|^2\). Against \(2|F_{-2}|^2\), the total even cost is at most \(.014Y^2\) by (5). Against \(5|F_{-5}|^2\), the total remaining odd cost is at most \(.009Y^2\). For example, after the first order in each cost the remaining coefficients divided by \(Y^2\) are bounded by
\[
 \sum_{j=6,8,\ldots} 5.32\frac{m+j}{m}
        d_j^2(.212)^{2j}(.8)^{j-2}<.00001,\qquad
 d_j=m+j+1\ (m=2),\quad d_j=2\ (m=5).
\]
The stated gains exceed these costs for \(0<Y\le.8\) by checking affine functions after division by \(Y\). Also \(F_{-5}\ne0\) by the opposite signs of the signed pair. This proves strict positivity for \(\beta\ne0\). For \(\beta=0\) use (3).

