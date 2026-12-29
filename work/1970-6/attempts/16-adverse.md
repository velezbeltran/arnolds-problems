# [1970-6](../../../catalog/1970/1970-6.json) · Adverse multipliers up to frequency .065

29 December 2026. Candidate bound using the period and loss identities in [16-collars](16-collars.md), whose notation and parameter range apply. We extend its frequency window and improve the constants by changing the transverse derivative at the principal saddles. Only the period analysis and the argument from (6)–(7) are used as inputs. No negative witness is asserted by this note.

## Period parameters

Let \(0<\omega\le.065,\ P\ge P_1=2\pi/\omega>96.66\). We use the following bounds on \(x\), distance in energy, and \(b=-x\,dP/dx\):
\[
\begin{array}{c|c|c}
 & x\text{ at most}& b\\\hline
 \text{principal}&18 e^{-P/4.90}<4.9\cdot10^{-8}&[4.5,4.90]\\
 \text{secondary annulus}&39 e^{-P/4.06}<1.8\cdot10^{-9}&[2.2,4.30]\\
 \text{secondary disks}&8000 e^{-P/2.05}<3\cdot10^{-17}&[.8,4.30].
\end{array}                                                   \tag{1}
\]
The principal row follows from 16-collars. On the secondary disks apply (2) there with \(\rho>1.298,\ r<.0086,\ G\le\tfrac12\log(89/\sqrt x)\).

On the secondary annulus use \(D>1.30\) and
\[
 C(D)=4D^2/(A_*^3 u_*^2),\qquad
 A_*^{3/2}u_*=A_*^{-3/2}-D\sqrt{A_*}/4.
\]
The bounds on the derivatives of \(\log\rho\) and \(\log(r/x)\) in 16-collars give
\[
 P\sqrt{3D}/8\le e^{200x}(1+6x)(\log(C(D)/x)+3700x)
 \le\log(C(D)/x)+.01 .
\]
Here \(x<6\cdot10^{-8}\) by (4) there, and \(C(D)\le140 D^2\). Also \(b\ge .98\cdot8/\sqrt{3D}>2.2\) directly by differentiating (2), since \(x(3700+400G)<.001\). For \(D\in[1.30,1.7]\) use \(A_*\le1.177\) in the second expression above. Then \(4D^2(1.177^{-3/2}-D\sqrt{1.177}/4)^{-2} e^{-P\sqrt{3D}/8}\) decreases by log differentiation and the factor before the exponential starts below 37. For \(D\ge1.7\) use \(140D^2 e^{-P\sqrt{3D}/8}\), decreasing as well. Both prove (1).

## Adapted derivative

Take a smooth vector \(N\) on the tails with \(NH=1\). In (5) of 16-collars use \(\rho=(dP/dH)^{-1}\operatorname{div}N\). The formula for \(Xq\) is unchanged since it uses only the energy derivative and the area density. We require

\[
 x |N|^2\le1/a,\qquad \int |\rho|\,dt_{\rm fl}\le R,\qquad b|\rho|\le12 .
\]
One may use
\[
\begin{array}{c|cc}
 &a&R\\\hline
 \text{principal}&.41&1.02\\
 \text{secondary annulus}&1.4&15\\
 \text{secondary disks}&.27&180.
\end{array}                                                  \tag{2}
\]

For the secondary disks use exactly (5) of 16-collars. For the secondary annulus keep \(N=\nabla H/v^2\). The same radius .007 balls suffice. Outside, \(v>.0004\): otherwise \(\cos s>.04,\ |\sin t|<.0058,\ |f|<.00042,\ |H(s,\pi)-H_{\rm saddle}|<1.4\cdot10^{-6}\). The same minimum exclusion applies (within .0071 of a minimum the energy changes by at most \(3\cdot.0071^2\)). Between the minima we obtain \(|s-s_*|<.0025\), since \(2\int_0^{.0025}(.325u-2.5u^2)\,du>1.4\cdot10^{-6}\). Hence \(\cos s>.84,\ |\sin t|<.00028\), proving the inclusion. Inside, if \(y\) is the physical displacement in the positive Hessian direction, then
\[
 x\le .75 y^2+.0035r^2,\qquad
 1.27|y|\le v+.0105r,\qquad v\ge .15 r .
\]

Thus \(x\le v^2/1.4\), using \(H>H_{\rm saddle}\) here. At the ball boundary \(2x/r^2<.001\). The same convexity comparison applies and now gives
\[
 \int |\rho|\,dt_{\rm fl}
 \le (3/2.2)\left(4\pi/1.4+Px/.0004^2\right)<15.
\]

For the principal ends use signed coordinates \(U,V'\) equal to \(X,Y\) in [18-passage](18-passage.md), retaining \(V\) for torus area and \(X\) for the flow field. Set \(S=U^2+V'^2\) and \(q_0^2=|UV'|=Ax/(2\kappa)<1.40 x\). These charts at the two saddles extend to \(|U|,|V'|\le.25\) on the band, with time density \(F/\kappa\) against \(|d\log|U||\). We have \(.94<F<1.24\), both first derivatives below 1 in modulus, and both physical position derivatives bounded by 1.3. Indeed the estimates in the local comparison in 18-passage apply here too since \(\min(|U|,|V'|)<.00027\), giving \(|c|\le .538\) in that notation by \(k\le\sqrt{29.6875/293}<.3184\). The physical area density is a constant times \(F\), by changing variables from energy and elapsed time.

In each chart define \(N_0\) by
\[
 (H+h)N_0=UV'\,(V'\partial_U+U\partial_{V'})/S.
\]

Then \(N_0H=1,\ x|N_0|^2\le 1.3^2 q_0^2/x<1/.41\). In these coordinates
\[
 b\rho_0=1-\operatorname{div}((H+h)N_0)
  =4U^2V'^2/S^2-(H+h)N_0\log F .
\]
Consequently \(b|\rho_0|<1.01\), and only the last term can be negative. On each of at most four passages (the four incoming half-edges at two saddles), the integral of its absolute value against physical time is at most
\[
 \frac{2q_0^2}{\kappa}\int_\mathbb{R}\frac{d\log|U|}{\sqrt S}
 \le 4q_0/\kappa.
\]
Here \(\sqrt S\ge q_0\exp(|\log(|U|/q_0)|)\).

Interpolate by \(N=\chi N_0+(1-\chi)\nabla H/v^2\) with a smooth cutoff equal to 1 at \(\max(|U|,|V'|)\le.20\), zero at .25, and \(|\nabla\chi|\le 40\), possible by \(|\nabla U|,|\nabla V'|<1.3\), the two transition regions in one chart being disjoint. Anywhere outside the inner charts \(v>.025\). Indeed with \(c=\cos s\ge0\) choose the perpendicular seam representative near \(\pi/2\) by translation if necessary. If \(v\le .025\), then \(c<.09\) since otherwise \(|\cos t|\le\sqrt{.8}+10^{-6}\) contradicts \(|H_y|\le.025\).

Then \(|\cos t+h\cos s-k\sin s|<.107,\ |\cos t|<.51,\ c<.017\), so the point lies in an inner chart. Thus the unadapted field where used has norm at most 40 and \(b|\rho|\le4800x\) for its own divergence. Also \(|N_0|\le13\) in the transition since \(\sqrt S\ge.20\). The cutoff contributes no more than \(40\cdot53x\) to \(b|\rho|\). These inequalities give the pointwise bounds and
\[
 \int\max(0,-\rho)\,dt_{\rm fl}
 \le(16 q_0/\kappa +7000xP)/4.5<.01.
\]
As \(\int \rho\,dt_{\rm fl}=1\) by the divergence identity, (2) follows.

## Loss

One small saving in the centered sawtooth estimate of 16-collars is useful. Convolution against \(1/P\) vanishes identically, so \(\int |q|dt_{\rm fl}\le PR/4,\ |q|\le R/2\) with \(q\) the tangential component there. Thus
\[
 L_n=1+R+n\pi R/2,\qquad b r_n\le 12+4.90/P_1+4.90\omega R/2<41.
\]
In (6)–(7) take \(a,R\) as in (2), \(L_n\) as here, replace 124 by 164, and use \(b_0\) from (1). For \((C,B)\) use respectively \((18,4.90),(39,4.30),(8000,4.30)\); one may retain the smaller \(x_n\) in (1) for the bounded estimate.


More precisely use the sharp \(x_n\) from (1) throughout, and split Fourier shells at \(\lfloor16/\sqrt{x_n}\rfloor\). Put
\[
 s=(P_n+B)x_n/(ab_0),\quad t=(1+B/P_n)L_n x_n,\quad
 e=\sqrt{8(1+\log(16/\sqrt{x_n}))B L_n/45}+\sqrt{164/3}/16.
\]
Then, summing over orders and ends,
\[
 \sqrt{\mathcal L(Y)}
 \le \min\left(
 \sqrt{A D(Y)},\
 \sqrt{B' D(Y)}+\sqrt{C'}\|Y\|_\infty
 \right),
\quad
 A=\sum(\sqrt{s}+e\sqrt{t})^2,\quad
 B'=\sum s,\qquad C'=\sum t B L_n/45 .
\]
We used the triangle inequality on the order and end indices. For the measure \(M\) and log-square integral \(T\) on \(\{P>P_1\}\) use 16-collars, with the exponential constant and scale in (1) for the log-square formula. These estimates give:

| frequency at most | \(A\) | \(B'\) | \(C'\) | \(M\) | \(T\) |
|---|---:|---:|---:|---:|---:|
| .033 | 3.7e−13 | 5.2e−14 | 7.4e−16 | 2.1e−15 | 3.1e−12 |
| .040 | 2.9e−10 | 3.8e−11 | 7.4e−13 | 1.6e−12 | 1.6e−9 |
| .045 | 9.8e−9 | 1.2e−9 | 3e−11 | 4.9e−11 | 3.9e−8 |
| .050 | 1.7e−7 | 1.9e−8 | 6.1e−10 | 7.7e−10 | 4.9e−7 |
| .055 | 1.9e−6 | 1.8e−7 | 7.7e−9 | 7.3e−9 | 3.8e−6 |
| .060 | 1.4e−5 | 1.2e−6 | 6.7e−8 | 4.7e−8 | 2.1e−5 |
| .065 | 7.6e−5 | 5.5e−6 | 4.3e−7 | 2.3e−7 | 8.4e−5 |

For reproduction substitute \(n=1\), using \(3.14159<\pi<3.14160\) and a factor 1.00001 throughout. Higher orders for the first three columns have relative costs bounded by \(n^3\exp(-(n-1)P_1/4.90)\). The entries decrease for increasing \(P_1\) by inspection factoring out the exponential. The same dual trial rule as in 16-collars adds at most \((\omega/2)(a_0\sqrt M+a_1\sqrt T)\) to the square-root cost when the dual function is bounded by \(a_0+a_1|\log|\cos s||\).
