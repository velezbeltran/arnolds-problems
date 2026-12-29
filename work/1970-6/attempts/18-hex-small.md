# [1970-6](../../../catalog/1970/1970-6.json) · An explicit low-frequency band on the symmetric triangular triple

29 December 2026. **Candidate proof.** Use the equal triple \(\phi=0\) in [18-hex-low](18-hex-low.md) on the basic torus. For smooth mean-zero outputs \(h=(i\omega+L)f\) I obtain strict positivity of the harmonic index on nonzero outputs at \(0<\omega\le1/200\). The estimates use only \(H^1\) and zeros of the resonant traces. This is an effective version of the small-frequency obstruction in that note at this phase. It leaves the band between this threshold and the other estimates unresolved.

Use area averages, area \(V=8\pi^2/\sqrt3\), \(D(h)=\|\nabla h\|^2,\ Q=D-\|h\|^2\), \(x=|H+1|\) and \(\varphi=1/\Omega\) on each polygon, using [17-deltoid](17-deltoid.md). Write \(\Pi\) for time average on each orbit and \(B\) for the multiplier \(-\varphi/n\) on nonconstant angular orders \(e^{-in\theta}\), zero on constants. Put \(\kappa=\sqrt3/2\).

## Reducing the form

I use
\[
 {\cal E}_\omega\ge Q(h)+\|\Pi h\|^2+
 \omega\langle h,Bh\rangle-2\omega^2\|Bh\|^2-.005\omega D(h).
 \tag{1}
\]
Indeed on \(\varphi\le 1/(2\omega)\) expand the subtracted multiplier \(n/(n-\omega\varphi)\) through first order. Here are details controlling the remaining tail.

From the elliptic parameters in 17-deltoid,
\[
 \varphi\le 3.5+1.11\log(4/x),\qquad
 \operatorname{avg}\varphi^2<8,\qquad \operatorname{avg}\varphi^4<160 .
\]
For the first bound use \(\alpha\ge\kappa,\ 1-m\ge x/4\) and \(K\le\pi/2-\log\sqrt{1-m}\), since \(-a K_a=\int_0^{\pi/2}\cos^2 t/\sqrt{\cos^2t+a^2\sin^2t}\,dt\le1\) for \(a=\sqrt{1-m}\). For the moment bounds run **python3 work/1970-6/experiments/18-hex-small.py**. Divide each \(x\) interval in half successively 32 times toward zero. On \([b,2b]\) use \(\varphi(b)\) as upper bound by monotonicity, with the AGM enclosures of [18-deltoid](18-deltoid.md). The area weight after angle integration is \(\varphi\,dx\) divided by \(V/(2\pi)>7.25\). On the remaining \([0,b]\) use \(31+2\log(b/x)\), integrating integer powers by \(\int_0^1(-\log t)^j\,dt=j!\). The upper sums for moments two and four were below \(7.560,157.787\), respectively.

On \(x\le e^{-80}\) use
\[
 .2<-x\varphi_x<2,\qquad x^2/R\le20/\varphi^2, \tag{2}
\]
where \(R\) is 17's radial coefficient. Indeed with \(r=\sqrt{2H+3}\), the quantities \(L_0,F_0\) in its scalar reduction are bounded by \(2,\ 1.001\) and \(F_0>.999\). For \(p=d\log\operatorname{AGM}(1,a)/d\log a\) use \(\pi/4\le Kp\le1\). Thus \(-x\varphi_x=\varphi(xL_0+F_0p/2)\) gives (2) by \(\varphi/K=6/(\pi\alpha)\) or \(3/(\pi\alpha)\) and \(\alpha\in[.866,.867]\). For the second use \(Bx^2/R=x^2+(r/3)[2x-\sigma r(1+r)(-x\varphi_x/\varphi)]^2\) with \(B\) here only 17's coefficient \(r^2(3-r)(1+r)/4>.999\) and \(\sigma=\operatorname{sign}(H+1)\).

The tail lies in \(x\le b=\exp(-.425/\omega)\). Take \(n>0\) with \(\varphi_n=n/\omega\) and \(x_n\) solving \(\varphi(x_n)=\varphi_n\). Except on \(x_n\le x\le x_n e^\eta,\ \eta=10^{-5}\), the positive part of \(n/(n-\omega\varphi)\) is at most \(1+\varphi/(.2\eta)\) by (2). Nonpositive orders have upper bound one. This part and the first-order term cost altogether at most \(10^6\|\mathbf1_{x\le b}\varphi\|_2\|h\|_4^2\). Here \(\operatorname{avg}\mathbf1_{x\le b}\varphi^2\le b/\omega^3\) by integrating the cube of \(.6/\omega+2\log(b/x)\) in \(dx\). Also \(\|h\|_4^2\le4D(h)\) by convolution and Cauchy, since on shell \(j=\max(|m|,|n|,|m-n|)\) of physical frequencies \(m\nabla u_1+n\nabla u_2\) there are \(6j\) points and \(\lambda=m^2-mn+n^2\ge3j^2/4\). Hence this loss is below \(.0001\omega D\).

On the small exceptional collar the multiplier is at most \(6\varphi_n x_n/(x-x_n)\). Use the zero trace at \(x_n\) and Cauchy from there. Its integral against \(|h_n|^2\varphi\,dx\) is bounded by \(7\eta\varphi_n^2 x_n^2\int|h_n'|^2dx\), while \(\varphi R\ge\varphi_n^3 x_n^2/21\) by (2). Summation using 17's diagonal gradient bound proves (1).

## The relevant traces

The six rotation characters are separate. On the first spatial eigenspace the six lines are \(H,\ S=\sum\sin u_j,\ P=LZ,\ \bar P,\ C=\sum e_j\cos u_j,\ \bar C\), using \(Z\) complex position and the unit phase vectors \(e_j\) of [18-hex](18-hex.md). The potentially adverse lines are \(P,\bar C\), with angular orders \(1,2\) modulo six on the hexagon. They have \(\langle P,BP\rangle=\langle\bar C,B\bar C\rangle=-2\), and the conjugates have opposite sign by (7) there. For \(l=1,2\), take the hexagonal orbit \(\Omega=\omega/l\). Let \(T_l\) be its normalized coefficient of order \(l\), so \(T_l(h)=0\). I claim for \(v\) in the same character orthogonal to first harmonics
\[
 \frac{|T_1(v)|^2}{|T_1(P)|^2}\le \frac{.426}{\omega}Q(v),\qquad
 \frac{|T_2(v)|^2}{|T_2(\bar C)|^2}\le \frac{.426}{\omega}Q(v). \tag{3}
\]
Here is the quantitative wedge argument for these claims.

### Coordinates near each vertex

Use \(e=H+1\) on the chosen orbit, so \(0<e\le e^{-.8/\omega}\) by the logarithmic estimate (the exponential notation on the right uses Euler's number). Take one of the six hexagon visits to a saddle. In a half visit from its radial minimum to the next edge midpoint use
\[
 u_1=2s,\quad u_2=\pi-s+t,\quad u_3=-\pi-s-t,\quad
 \cos t=\cos s-e/(2\cos s).
\]
The midpoint is \(3s+t=\pi\) by exchange of the two equal phases modulo \(2\pi\). Thus \(0\le s\le s_m<\pi/4,\ s\le t<.786\). The physical coordinates relative to the saddle are \(2s,t/\kappa\) in orthogonal directions. The radius, angle from the inward ray, and time from the turn obey
\[
 \rho=\kappa^{-1}\sqrt{3s^2+t^2},\qquad
 \theta=\arctan(\sqrt3\,s/t),\qquad
 d\tau=\frac{ds}{\kappa\cos s\sin t},\quad 0\le\tau\le T/\omega,\quad T=l\pi/6 .
\]
The other half has opposite angle. All visits have this geometry by the dihedral symmetry. The three distinct vertices have disjoint open disks of radius \(d=\pi/\sqrt3\) on the torus, half the nearest separation. At the endpoint \(d\le\rho_m\le d+100e^2\) since \(s_m=\pi/4+O(e)\), \(3s_m+t_m=\pi\) and \(t_m-s_m\le3e\) by the cosine formula. Thus the disks enlarged to \(\rho_m\) have multiplicity at most three. Opposite visits occur at the same vertex, related by central inversion, which is a torus symmetry. Inversion acts by \((-1)^l\) on this character.

Put \(a=\kappa\tau,\ a_0=a(\sqrt e)\), and denote \(\log\rho\) by \(y\). For \(0\le a\le a_0\) evaluate instead at \(\tilde y=y(0)+ba,\ b=(y(a_0)-y(0))/a_0\), keeping the angle, and then add back the radial difference. Elsewhere \(\tilde y=y\). The following generous inequalities suffice on this inner part,
\[
 .88<a_0<.882,\quad .91<b<.92,\quad
 |\tilde y-y|\le.16,\quad
 \theta\ge .99a,\qquad
 \frac1{\theta_a}\le\frac{1.01}{\sqrt3}(1+4\sinh^2 a).
 \tag{4}
\]
Indeed for \(s=\sqrt e\,v,\ 0\le v\le1\), the approximations to \(a,\ y-y(0),\theta\) are
\[
 \operatorname{arsinh}v,\quad \tfrac12\log(1+4v^2),\quad
 \arctan(\sqrt3 v/\sqrt{1+v^2}).
\]
All errors including first derivatives are below \(10^{-10}\). For explicit control use \(\sin^2t=\sin^2 s+e-e^2/(4\cos^2s)\), so \(\sin^2t/e\) differs from \(1+v^2\) by at most \(3e\) also in first derivative. Taking square roots and using \(t=\arcsin(\sin t)\) gives errors below \(30e\) in \(t/\sqrt e\) and its derivative. Substitute in the three formulas (all denominators after scaling exceed \(1/2\)). The limiting angle as a function of \(a\) is concave with derivative \(\sqrt3/(1+4\sinh^2 a)\). The limiting radial logarithm \(\ell(a)=\tfrac12\log(1+4\sinh^2 a)\) has \(\ell(a)/a\) increasing through .882, since \(\ell''\) changes sign once from positive to negative and \(.882\ell'(.882)>\ell(.882)\). The difference \(.92a-\tfrac12\log(1+4a^2)\) is below .15 on this interval by differentiation. This proves (4).

For \(\sqrt e\le s\le s_m\) use
\[
 \rho\,\frac{d\tau}{d\rho}\le\frac{s}{\kappa\cos s\sin s},\qquad
 0\le\pi/3-\theta\le .35e/s^2 . \tag{5}
\]
Indeed \(t^2-s^2\le1.6e\) by the cosine formula and \(\sin t/t>.89\). The second bound follows by differentiating the arctangent in \(t/s\). For the first write \(A=t/s,\ B_1=\sin t/\sin s,\ M=1+e/(2\cos^2s)\). The ratio of left to right is \((3+A^2)/(3B_1+AM)\). Use \(B_1-1\ge(A-1)\cos t\) and \(3\cos t>A\). On the whole visit, \(0\le y_\tau\le1.16\kappa\) since
\[
 y_\tau/\kappa=\cos s(3s\sin t+Mt\sin s)/(3s^2+t^2)
       \le (3+M)/(2\sqrt3).
\]

### Odd angular trace

Take \(l=1\) first. At equal shifted radii and angles \(\pm\theta\) let the two values be \(u,v_0\). Inversion oddness and angular interpolation give
\[
 \int_0^{2\pi}|v_\theta|^2d\theta
 \ge 2\left(\frac{|u-v_0|^2}{2\theta}+\frac{|u+v_0|^2}{\pi-2\theta}\right)
\]
for the spatial test \(v\). Thus the squared dual cost of \(e^{i\psi}u+e^{-i\psi}v_0\), \(\psi=\omega\tau\), is at most \(L/2\), where
\[
 L=(\pi-2\theta)\cos^2\psi+2\theta\sin^2\psi,\qquad
 L_0=(\pi/3)(1+\sin^2\psi).
\]
Cauchy in \(\tilde y\) costs \(\tfrac12\int L(d\tau/d\tilde y)\,d\tau\). The radial difference from unshifting on the inner part costs at most
\(\int|\tilde y-y|(d\tau/d\theta)\,d\tau\) in squared dual norm for the radial derivative. Indeed integrate that derivative at each of the two angles between the two log radii, change variable from time to angle, and use Cauchy. These two sectors are disjoint, and the antipodal copies contribute identical energy, accounting for the factor. Angular and radial costs add since Dirichlet energy is the sum of both squares in log polar coordinates.

Here are explicit upper bounds for twice the sum of costs on one visit.
* The baseline is \(\kappa^{-1}\int L_0\,d\tau=(\pi^2/12-\pi\sqrt3/24)/(\kappa\omega)\).
* On the inner part the angular excess is below \(1.8\), using
\[
 \kappa^{-2}\left[\int_0^{.882}\frac{\pi-1.97a}{.91}da-.88\pi/3\right]<1.8
\]
by (4) and \(\cos(2\psi)>.999\). The radial cost doubled is below \(.5\) by (4), since \(2\cdot.16\cdot1.01(\sinh(2\cdot.882)-.882)/(\kappa^2\sqrt3)<.5\).
* On the remaining arc use \(L\le L_0+.70e/s^2,\ L_0\le\pi/2\). For the time-density error in (5) use
\[
 \int_0^{\pi/4}\left(\frac{s}{\cos s\sin s}-1\right)\frac{ds}{\cos s\sin s}
 =1-\log 2 .
\]
This costs at most \(\pi(1-\log 2)/(2\kappa^2)<.65\). The added angle term costs at most
\[
 \frac{.70e}{\kappa^2}\int_{\sqrt e}^{\pi/4}
       \left(\frac{s}{\cos s\sin s}\right)^2\frac{ds}{s^3}<.49,
\]
by splitting at \(s=.01\), using \(s/(\cos s\sin s)\le1.001\) below that point and \(\pi/2\) above.
* To account for the enlarged disks multiply the angular cost for \(\rho>d\) by three in Cauchy so the energy there counts with weight \(1/3\). This adds less than .01 since (5) bounds \(d\tau/dy\) by two over a log interval of length \(<100e^2\).

There are three distinct vertices with visits repeated twice, and the trace is normalized by \(\omega/(2\pi)\). Therefore
\[
 \|T_1\|_{D^*}^2
 \le \frac{3V\omega^2}{2\pi^2}
       \left(\frac{\pi^2/12-\pi\sqrt3/24}{\kappa\omega}+3.5\right)
 <4.767\omega+25\omega^2. \tag{6}
\]
The same estimate holds on the whole mean-zero space by projection to the character, since rotating through \(\pi/3\) is a time shift of one sixth period and preserves Dirichlet norm.


To pass to \(Q\), note that \(|T_1(P)|=2\sqrt3\omega/\cosh\tau_0>3.46\omega\) by [20-position](20-position.md), since \(\tau_0=K(1-m)\omega/\alpha<2\omega\) on the resonant orbit. The first shell therefore contributes more than \(7.98\omega^2\) to (6), using \(\|P\|^2=3/2\).

On shells \(j\le8\), the trace of each unit physical exponential is at most \(2.75\omega\). In fact inversion removes its cosine part. Replace the sine on each half edge by its limiting expression \(\pm\sin(2b s)\) where \(b\) is one of the three integers \(m,n,m-n\) up to sign for the physical frequency. This follows by setting \(t=s\) and permuting the phases. Each integer occurs on two opposite full edges. The unweighted full edge integral has magnitude \(\pi/\kappa\) for odd \(b\), zero for even \(b\), by integrating \(\sin(bv)/(\kappa\sin v)\) on \((0,\pi)\). At most two of the three integers are odd. These integrals, multiplied by the phase at each edge midpoint, thus cost at most \(2\omega/\kappa\) after normalization.

On each half the phase differs from the midpoint phase by at most \(\omega\pi/(2\kappa)\log(\pi/(4s))\) by integration of the time density. Against the limiting sine this costs at most \(2|b|\omega(\pi/(2\kappa))^2\pi/4<.207\) before normalization. Replacing \(t\) by \(s\) costs \(O(\sqrt e/\omega)\) by \(t^2-s^2\le1.6e\). Replacing the time density by \(1/(\kappa\sin s\cos s)\) against that sine costs \(O(\sqrt e)\) by splitting at \(\sqrt e\), using a relative difference bounded by \(\min(1,3e/s^2)\) and \(|\sin(2b s)|\le16s\). The missing midpoint interval is \(O(e)\). The constants in these errors can all be taken below \(10^4\) by the displayed bounds, making their sum below .001. Summing twelve halves gives the claim.

On physical shells \(j\ge9\) multiply the Dirichlet dual by at most \(1+1/59\) in squared norm. On the other shells use the exact increment \(1/[\lambda(\lambda-1)]\), whose total over \(j\ge2\) is at most \(16\sum_{j\ge2}j^{-3}<3.3\) by summing to ten and integral comparison. Thus
\[
 \|T_1\|_{Q^*}^2\le
 (1+1/59)(4.767\omega+(25-7.98)\omega^2)+3.3(2.75\omega)^2
 <.426(3.46)^2\omega .
\]
This proves the first part of (3).

### Even angular trace

Here \(l=2,\ T=\pi/3\). By rotation each visit gives an identical normalized contribution, up to the common phase chosen for time zero. Each saddle value of \(\bar C\) has modulus two. Its variation from that value is at most \(3\rho^2/4\) by the Hessian and the linear phase identities. Also \(\int_0^{T/\omega}\rho^2d\tau<4\), using \(\rho^2\le(16s^2+6.4e)/3\), \(\cos s\sin s\ge 2s/\pi\), and the full interval length for the \(e\) term. Hence \(|T_2(\bar C)|\ge2\sin(T)/T-3\omega/T>1.63\).

For the test \(v\) in this character take its angular mean \(M(y)\) about a saddle. First use shifted radii as above. The circular-mean contribution to the normalized trace is
\[
 \frac{\omega}T\int_0^{T/\omega}\cos(\omega\tau) M(\tilde y)\,d\tau .
\]
After integration by parts the derivative term has squared Dirichlet dual norm bounded by
\[
 \frac{V}{6\pi T^2}\int_0^{T/\omega}\sin^2(\omega\tau)\tilde y_\tau\,d\tau
 \le .682/\omega .
\]
Indeed \(\tilde y_\tau\le1.16\kappa\), and the same three disks contribute by rotation. Count the part outside \(d\) with triple weight as before, costing less than \(1000e^2\) in the first bound and absorbed by the last rounding.

The endpoint mean has Dirichlet dual norm below \(1.5\) on the space orthogonal to the first shell. Indeed its value at \(d\) differs from its disk mean by the integral of \((\rho/d)^2 M'(\log\rho)\,d\log\rho\). This costs \(\sqrt{V/(24\pi)}\) in norm, while the disk average costs at most \(\sqrt{V/(9\pi d^2)}\) since \(\|v\|^2\le D(v)/3\). Replacing \(d\) by \(\rho_m\) adds less than \(100e\).

For the angular fluctuations use that a mean-zero \(\pi\)-periodic function has point-value cost \(\sqrt{\pi/24}\) times the derivative norm on the full \(2\pi\) circle, by Fourier Cauchy on even orders. Taking both angles and normalizing as above gives squared Dirichlet dual bound
\[
 \frac V3\frac{\omega^2}{T^2}\frac{\pi}{24}
      \int_0^{T/\omega}\frac{d\tau}{d\tilde y}\,d\tau < 5\omega ,
\]
including the triple weight above \(d\), since \(d\tau/d\tilde y\le 2\). The radial unshifting cost in norm is below \(2\omega\) by the earlier squared bound \(.5/2\) before multiplying by \(V/3\) and \((\omega/(2T))^2\). Combining by the triangle inequality and adding the \(Q^*\) increment bounded by \(3.3\) since each physical exponential has trace at most one gives
\[
 \|T_2\|_{Q^*}^2\le
 (\sqrt{.682/\omega}+1.5+\sqrt{5\omega}+2\omega)^2+3.3
 < .426(1.63)^2/\omega .
\]
This proves (3). All trace inequalities extend from smooth functions by density at each fixed frequency since the resonant orbit is regular.


## Closing the small band

Write \(h=\alpha p+v\) in one character, with \(p\) the corresponding first-shell vector above and \(v\) orthogonal. Put \(b=|\alpha|,\ c=\sqrt{Q(v)}\). Thus \(\|v\|\le c/\sqrt2,\ D(v)\le1.5c^2\). The shell estimate gives \(\|v\|_4^2\le\sqrt6 c^2\) by convolution, since \(\lambda-1\ge j^2/2\) for \(j\ge2\) and \(\sum_{j\ge2}j^{-3}\le1/4\). Therefore
\[
 |\langle v,Bv\rangle|\le7c^2,\qquad \|Bv\|\le6c .
\]
These follow from the two moment bounds and angular orthogonality.

For \(P,C\) and their conjugates, \(\|Bp\|\le2.1\) and \(|\langle Bp,v\rangle|\le.54c\). Indeed the inverse primitives up to factors of modulus one are \(Z\) and \((4/3)\sum e_j\log|\cos(u_j/2)|\). Their orbit means vanish by rotation, and \(Z=(2/3)\sum e_j u_j\) using principal phases. Both have sine or cosine amplitudes \(4/(3j)\) in the three phase directions for \(j\ge1\) by the elementary sawtooth and logarithm series (expand the logarithm first with a factor tending to one from below). Thus the full squared norm is \(4\pi^2/9\) and the squared dual on the remainder is \((8/3)\sum_{j\ge2}1/[j^2(j^2-1)]<.54^2\).

In the adverse characters use (3), giving \(\omega b^2\le.426c^2\). The sum of all possible losses in (1) divided by \(c^2\) is bounded by
\[
 2(.426)+1.08\sqrt{.426\omega}+7\omega+
  2\omega(2.1\sqrt{.426}+6\sqrt\omega)^2
       +.0075(.426+\omega)<.98 .
\]
If \(c=0\) then \(h=0\). In the two favorable characters the term \(+2\omega b^2\) absorbs all \(b\)-dependent losses by \(1.08bc\le b^2+.3c^2\) and squaring the norm sum with factor two, leaving strict positivity.

For \(H\) use \(\Pi H=H,\ BH=0\). Finally \(S\) is real so \(\langle S,BS\rangle=0\), while \(\|BS\|\le3\sqrt8\) and \(\|\Pi S\|\ge3/\pi\). Indeed on the triangle of phases in \((0,\pi)\) summing to \(2\pi\), each sine has integral \(\int_0^\pi t\sin t\,dt=\pi\) in two phase coordinates. This gives mean \(6/\pi\), with the opposite value on the other triangle, each of area fraction \(1/8\). Hence \(\|\Pi h\|\ge(3b/\pi-c/\sqrt2)_+\). For \(b\le2c\) direct substitution into (1) leaves more than \(.7c^2\) at nonzero \(c\). For \(b>2c\) the mean is at least \(.6b\), sufficient for every remaining loss.

The new estimates needing independent review are (2), the two changes from the physical radius at the turn, and the dual conversion in (3). This argument does not assume the outcome of the intermediate-frequency calculations.

## Larger range of the first trace alone

The Dirichlet trace bound (6) holds through \(\omega=.025\). This extension concerns only (6), not the sign of the full form. Indeed \(\varphi\ge40\) implies \(e<3\cdot10^{-14}\) from the global logarithmic estimate. In the proof of (4) the bounds \(3e,30e\) on the elementary inner substitutions therefore still give errors below \(10^{-10}\) for the values and first derivatives (the subsequent functions in the scaled variables have derivatives bounded by 50 on the indicated compact domains). The constants of (4) are unchanged. On the inner interval \(2\psi\le.051\), so replace \(\cos(2\psi)>.999\) by \(>.998\), still giving \(2\theta\cos(2\psi)\ge1.97a\). In the outer integral split at .01 the second piece contributes at most \(2e\cdot10^4\). The enlarged-disk charge remains less than .01. Thus the same cost proves (6).

### Improved second trace for the full Dirichlet norm

For \(l=2,\ 0<\omega\le.03\) I get \(\|T_2\|_{D^*}^2\le1.02/\omega\), including the first physical shell. In this range \(\varphi\ge 2/.03\), so (4) and (5) still apply with all stated errors. Projecting to the character does not increase the norm.

First improve the derivative term in the even angular trace proof. For \(s\ge5\sqrt e\) we have \(t/s<1.032\) by the squared difference estimate, hence \(y_\tau\le1.033\kappa\) by \((3+M)st/(3s^2+t^2)\le (1+e)t/s\). The exceptional portion has \(\tau<4\) since \(a\le .882+(\pi/2)\log 5\). On this portion \(\sin^2(\omega\tau)\le.12^2\), and \(\tilde y_\tau\le1.16\kappa\). The resulting squared derivative bound is at most
\[
 \frac V{6\pi T^2}\kappa
 \left[\frac{1.033}{\omega}\int_0^T\sin^2 v\,dv+4\cdot .13\cdot .12^2\right]
 +1000e^2< .608/\omega+.016 .
\]

Next combine the endpoint term before using Cauchy. Write \(s_T=\sin T/T\). The difference \(s_T(M(\log d)-\operatorname{avg}_{\rm disk}v)\) integrates the log-radius derivative of the circular mean with weight \(s_T(\rho/d)^2\). The integration-by-parts term uses weight \(-\sin(\omega\tau)/T\) on the range of shifted radii, thus the two weights have opposite signs. We can add their squared costs, the new one at most \(V s_T^2/(24\pi)<.414\). The angular term is orthogonal in energy and costs at most \(5\omega\) in squared norm. The endpoint shift from \(d\) to \(\rho_m\) still costs less than \(100e\) in norm. Finally the disk average costs \(s_T\sqrt{V/(3\pi d^2)}<1.01\) in norm by the full mean-zero Poincaré inequality and the three disjoint disks. With the earlier radial unshifting bound this gives
\[
 \|T_2\|_{D^*}\le \sqrt{.608/\omega+.430+5\omega}+1.01+100e+2\omega
 <\sqrt{1.02/\omega}.
\]
