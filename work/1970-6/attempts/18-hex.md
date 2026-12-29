# [1970-6](../../../catalog/1970/1970-6.json) · Three equal-length waves on the triangular lattice

29 December 2026. **Candidate partial proof.** Let \(p,q\) have squared length one and \(p\cdot q=-1/2\). Use phases \(u,v\) on their standard \(2\pi\) phase torus. Then the following streams give times conjugate to zero with bounded gaps.

1. \(a\cos u+b\cos v+c\cos(u+v+\phi)\) with \(a>b\ge c>0\).
2. \(\cos u+\cos v+c\cos(u+v+\phi)\) with \(0<c<1,\ 0\le\phi\le\pi/2\) and
\[
 \frac{c\cos\phi}{\sqrt{1-c^2\sin^2\phi}}\ge\sqrt3/2 .
 \tag{1}
\]

Permuting the three waves with signed phases summing to a constant, translating, inverting space and changing overall sign reduce ordered nonnegative coefficients to these phase conventions. Homothety, finite phase covers and nonzero overall rescaling preserve the existence result. The main remaining cases are a smaller ratio in (1) and three equal coefficients. [17-cubic](17-cubic.md) treats the exceptional equal triple at \(\phi=\pi/2\); its arc correction inspired the exact gluing step below.

## An essential regular orbit

More generally, take a nonconstant Laplace eigenfunction \(H\) on a flat two-torus, with a regular nonseparating level circle and only finitely many isolated critical points, all Morse. Let \(L=X_H\). On a thin annulus around that circle take the closed form \(\xi=\chi(H)dH\), supported there, with transverse integral one. Extend by zero. It has nonzero cohomology by a curve crossing once, constructed by joining the sides outside the annulus. Subtracting it from the constant one-form with the same periods gives \(df_*\). Thus \(Lf_*\) is a constant directional derivative of \(H\), nonzero unless \(H\) is a shear. It lies in the same eigenspace. The density and two-factor argument of [16-low-frequency](16-low-frequency.md) applies unchanged to these Morse levels by regular annuli, edge sectors and logarithmic point cutoffs as in [18-cover](18-cover.md). After dividing the gradient form by the eigenvalue it gives a negative temporal test.

For case 1 one can bypass the Morse assumption. At fixed \(v\) the range of the stream is
\[
 [b\cos v-R(v),b\cos v+R(v)],\qquad R(v)=|a e^{iv}+c e^{-i\phi}| .
\]
These intervals have common open interior because \(b(\cos v-\cos w)<R(v)+R(w)\) by the triangle inequality and \(a>b\), including \(v=w\) since \(a>c\). Each common interior level is two regular graphs winding once in \(v\). Moreover, globally the stream is \(b\cos v+R(v)\cos(u+\gamma(v))\) for a smooth \(\gamma\), since \(a>c\). Its critical points project to zeros of the derivatives of \(b\cos v\pm R(v)\), finite since neither analytic function is constant (squaring an alleged identity produces a second harmonic). Every critical level is a finite union of regular circles, isolated points and finitely many arcs between critical points by the graph formula and the same analytic zeros.

For clarity, to obtain an approximation one only needs the smooth \(f_*\) just constructed to lie in the closure of the range plus invariants. The density argument works here even for tangent branches. Regular circles in critical levels have their own regular annuli. At a singular point of one of the graphs, after a smooth local change in \(u\) the level has form \(x^2=\pm y^m\) for some finite \(m\ge2\), by factoring the analytic one-variable height difference. For a single incident ray choose a small angular sector excluding branches with different tangents. If two branches have the same tangent, use instead coordinates \(x,y\) in a band \(r<|y|<2r,\ |x|\lesssim r^{m/2}\) with a smooth bump of fixed shape under that scaling meeting one branch only. Its squared \(H^1\) norm is \(O(r^{1-m/2})\), while its time integral is bounded below by a positive constant times \(r^{1-m/2}\), since \(|Ly|\asymp |x|\) there. This contradicts a nonzero edge coefficient as \(r\to0\) if \(m>2\). For \(m=2\) sum over disjoint scales as before. Thus all the annihilator coefficients vanish, completing case 1.

## Geometry for case 2

Set \(h=c\cos\phi,\ k=c\sin\phi,\ l=\sqrt{1-k^2},\ t_*=h/l\). Write \(s=(u+v)/2,\ t=(u-v)/2\). Physical orthonormal coordinates are \(x=2s,\ y=2t/\sqrt3\), taking this orientation. The area is \(8\pi^2/\sqrt3\). With \(H\) the stream,
\[
 H+h=2\cos s(\cos t+c\cos(s+\phi)).
\]
In \(-\pi/2<s<\pi/2\) the positive side of this level is the disk \(|t|<\theta(s)=\arccos(-c\cos(s+\phi))\). The negative side is the disk \(|t-\pi|<\pi-\theta(s)\) modulo \(2\pi\). On the boundary there are two saddles, each appearing twice in each polygon, with eigenvalues of the velocity derivative \(\pm\kappa,\ \kappa=\sqrt3\,l/2\). Indeed in \(s,t\) the mixed Hessian is \(\pm2l\) and its \(tt\) entry is zero. The angle in the positive disk is \(L_+=\pi/2+\delta\), in the negative disk \(L_-=\pi/2-\delta\), where \(\delta=\arctan(t_*/\sqrt3)\) from the endpoint slopes of \(\theta\).

All other critical points are Morse. The positive disk has one maximum on \(t=0\), since \(\sin s+h\sin 2s+k\cos 2s=0\) has the sole root \(s=-z,\ 0\le z<\pi/4\) by monotonicity there and signs elsewhere. For \(k>0\) the negative disk has three critical points on \(t=\pi\). The equation is \(\sin s-h\sin 2s-k\cos 2s=0\). For \(s>0\) it gives \(h=1/(2\cos s)-k\cot 2s\), strictly increasing from \(-\infty\) to infinity. For \(s=-z<0\) it gives \(h=1/(2\cos z)+k\cot 2z\) with minimum at \(\sin^3 z=k\), decreasing then increasing. Its minimum divided by \(l\) is
\[
 \frac{1+2b}{2\sqrt{1+b+b^2}}<\sqrt3/2,\qquad b=k^{2/3}<1 .
\]
Thus all roots are simple. For \(k=0\) use \(\sin s(1-2h\cos s)=0\). These give two minima and a saddle by the signs of the second derivatives. Its critical edges are loops in the open negative disk. Every nearby orbit at that saddle has at most two visits to it per period. At the principal level \(-h\) each neighboring orbit has four visits in total to its saddles. Indeed along each side of the level the successive edges and turns trace the boundary polygon once. These counts also follow by cutting out disks about the saddles and using continuation on the regular edges.

## The leading skew term

Take \(Z=x+i\sqrt3 y,\ P=LZ\), globally defined as a periodic function for \(P\) and in separate lifts of the two open disks for \(Z\). Both components of \(P\) are in the first eigenspace. Every regular orbit is contractible inside one disk, so \(P\) has zero orbit mean. Put \(g^0=Z-\Pi Z\), with \(\Pi\) time average on each orbit. Using unnormalized area,
\[
 \operatorname{Re}\int i\overline P\,g^0
 =\sqrt3\int (x H_x+y H_y)=-16\pi^2 h .
 \tag{2}
\]
Indeed the orbit-mean term pairs to zero and the divergence theorem applied to \(H+h\) in each lifted disk gives the displayed integral. We seek \(g_\omega\) with \(P_\omega=(i\omega+L)g_\omega\) close to \(P\). By [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6), the harmonic form equals
\[
 Q_1(P_\omega-P)+\omega\operatorname{Re}\int i\overline{P_\omega}g_\omega .
\]
A negative value at any fixed positive frequency suffices by temporal dilation and the Wronskian argument in [the paper](../paper.tex).

## Correcting the open edges

Number the four positive-disk edges clockwise starting with the right vertical edge and write \(j=1,\ldots,4\). With \(\theta_0=\arccos k\), their successive \(Z\)-displacements, equivalently the integrals of \(P\) in flow time, are
\[
 J_j=2\pi(-i)^j+2i(\pi-2\theta_0)(-1)^{j+1}.
\]
In fact the four vertices in physical coordinates are
\((\pi,2\theta_0/\sqrt3),(\pi,-2\theta_0/\sqrt3),
(-\pi,-2(\pi-\theta_0)/\sqrt3),(-\pi,2(\pi-\theta_0)/\sqrt3)\).
Opposite vertices coincide on the torus.

Near each of these saddles use physical polar coordinates \(r,\vartheta\) centered at the saddle. Set \(\xi=(\omega/\kappa)\log(1/r)\). Fix smooth functions compactly supported in \(0<\xi<T=\pi/4\). Prescribe a correction \(\omega F(\xi,\vartheta)\) to \(P\) along the outgoing and incoming limiting rays of edge \(j\), respectively,
\[
 F_{\rm out}=(-i)^j A_+(\xi)+(-1)^{j+1}C(\xi),\qquad
 F_{\rm in}=(-i)^j A_-(\xi)+(-1)^{j}C(\xi).
\]
At every vertex the \(C\) term is common to all four rays. Time relative to a fixed interior point of an edge is \(-\xi/\omega+O(1)\) near its outgoing end and \(+\xi/\omega+O(1)\) near its incoming end. The leading conditions for zero integrals with weight \(e^{i\omega \tau}\) are
\[
 \int_0^T(e^{-i\xi}A_++e^{i\xi}A_-)\,d\xi=-2\pi,
 \qquad \int_0^T(-2i\sin\xi)C\,d\xi=-2i(\pi-2\theta_0).
 \tag{3}
\]
The second can always be imposed.

Interpolate linearly in the physical angle between adjacent rays. Up to \(o(\omega)\), the energy of both saddle corrections together is
\[
 4\kappa\omega\int_0^T
 \left(\frac{|A_-+iA_+|^2}{L_+}+
       \frac{|A_--iA_+|^2}{L_-}\right)d\xi .
 \tag{4}
\]
There are four corners on each side, and the outgoing ray at a positive corner is the next edge after the incoming ray. At the opposite type of corner it is its negative in the \((-i)^j\) pattern. The angular derivative uses \(dr/r\) and radial derivatives cost \(O(\omega^3)\). One can make the interpolation smooth and constant near each ray while retaining its values, increasing the coefficient in (4) by arbitrarily little by approximating the linear slope on each angular interval.

Write \(A_+=e^{i\pi/4}B,\ A_-=\overline{A_+}\), \(\theta=\pi/4-\xi\). Then \(\int\operatorname{Re}(e^{i\theta} B)=-\pi\), and (4) becomes \(16\kappa\omega\int((\operatorname{Im}B)^2/L_++(\operatorname{Re}B)^2/L_-)\). Its infimum under (3) is \(16\kappa\omega\pi^2/S\), with
\[
 S=\int_0^T (L_+\sin^2\theta+L_-\cos^2\theta)\,d\xi
   =\pi^2/8-\delta/2 .
\]
This follows by Cauchy, with optimizing direction \((-L_-\cos\theta,L_+\sin\theta)\), approximated by compact smooth cutoffs and renormalization. For \(t_*\in[\sqrt3/2,1]\), \(t_*S>\sqrt3/2\): the left side is increasing by differentiation, and at the left endpoint \(S>1\) using \(\arctan(1/2)<.464\) and \(\pi>3.1415\). Thus \(\kappa/S<h\). Fix the profiles and smoothing with a strict gap below \(16\pi^2 h\) in the coefficient of \(\omega\).

## Exact harmonic realization

Here are details of the passage from (3) to an actual periodic inverse, adapting the arc argument of [17-cubic](17-cubic.md). At the secondary saddle use no profile, since each loop has zero \(Z\)-displacement. Work separately near the two critical values, with \(E=H-H_{\rm saddle}\) and \(\kappa\) now denoting the positive linear rate of the saddle under consideration. For the principal graph choose \(T'<T\) strictly beyond all profile supports, and at the secondary saddle choose \(0<T'<\pi/2\). Use
\(\rho=\exp(-\kappa T'/\omega)\), \(\eta=c_0\rho^2\) with small fixed \(c_0\).
Cut \(P\) off smoothly to zero inside \(r\le2\rho\), retaining it for \(r\ge3\rho\). This costs \(O(\rho)\) in \(H^1\) by linear vanishing. Add the prescribed profiles away from the cutoff to obtain \(P_*\).

For \(|E|\le 2\eta,\ r\ge\rho\) in small saddle disks, the four arcs have
\[
 \vartheta=\Theta_j(r,E/r^2),\qquad
 |d\tau/dr|=r^{-1}B_j(r,E/r^2),\qquad B_j(0,0)=1/\kappa ,
\]
with smooth bounded functions and positive \(B_j\). Indeed \(E=r^2 b(r,\vartheta)\) with four simple angular zeros of \(b(0,\cdot)\), and \(|Lr|=|H_\vartheta|/r\). On a limiting ray the linearized flow has speed \(\kappa r\). Outside these disks use compact regular flow boxes, with time zero chosen at an interior section of each edge. These formulas also give the full period near the singular level with \(m\) visits as
\[
 P_{\rm orb}=(m/\kappa)\log(1/|E|)+O(1).
\]
Integrate from \(C\sqrt{|E|}\) to a fixed radius on each ray, absorbing \(O(r+|E|/r^2)\) in the factor into bounded time error. The turning arc inside that radius costs bounded time by scaling to a regular hyperbola at level \(\pm1\), using smooth convergence and transversality. Thus outside the two strips \(|E|<\eta\) one has \(\omega P_{\rm orb}\le 2\pi-\delta_1\) for some fixed \(\delta_1>0\) at all small \(\omega\).

In each strip \(|E|\le2\eta\) follow each open edge from the radius \(\rho\) back to that radius and put \(M(E)=\int e^{i\omega\tau}P_*\,d\tau\) over this arc. Then
\[
 |M|\lesssim\omega,\qquad |M'|\lesssim\omega/\rho^2 .
\]
For the first assertion the unweighted \(P\) integral equals the displacement up to \(O(\rho)\) since \(P=LZ\), including cutoff cost. Its exponential changes the integral by \(O(\omega)\) using \(\int|\tau P|\,d\tau=O(1)\). On the profile supports \(r/\rho\) is exponentially large, the angle tends uniformly to its limiting ray, and \(\tau=\mp\xi/\omega+O(1)\). In the time density the error \(O(r+|E|/r^2)\) there is exponentially small. Thus (3) cancels the displacement to the required order. For the derivative, angle and relative density derivatives in \(E\) cost \(O(r^{-2})\), cumulative time derivative from the interior section costs \(O(r^{-2})\), and \(P\) and its angular derivative are \(O(r)\). Differentiation at fixed radius therefore costs \(O(\rho^{-1}+\omega\rho^{-2})\) in integral, including the bounded profile derivatives and the exponential.

On each outgoing ray place a fixed smooth bump scaled to \(4\rho<r<5\rho\), angularly constant near the ray and avoiding all others. Its weighted arc integral \(N(E)\) is bounded away from zero since its positive time mass is bounded below and the phase varies by \(O(\omega)\) on the bump. Its derivative is \(O(\rho^{-2})\). Subtract the bump times \(M(E)/N(E)\) and a cutoff in \(E/\eta\) equal to one up to \(5/4\) in absolute value and zero above \(2\). This alteration has amplitude \(O(\omega)\) and gradient \(O(\omega/\rho)\) on area \(O(\rho^2)\). It costs \(O(\omega^2)\) in squared gradient and makes every weighted arc integral zero on \(|E|<5\eta/4\). This defines the smooth \(P_\omega\).

In each corrected strip solve \((i\omega+L)g_\omega=P_\omega\) by integrating from zero at the initial endpoint, with integrating factor \(e^{i\omega\tau}\). The solution is zero near both endpoints and extends by zero inside radius \(\rho\). Outside \(|E|<\eta\) use the unique periodic inverse, agreeing on the overlaps and smooth up to the centers by the smooth period formula in 17-cubic. On the corrected arcs \(g_\omega\) is bounded since \(\int|P_\omega|\,d\tau=O(1)\). Elsewhere the periodic formula and period bound give \(O(1/\omega)\) uniformly. Orbits meeting any modified region lie in exponentially thin level neighborhoods of total area \(O(e^{-c_1/\omega})\) by the support scales and logarithmic period estimate. On the rest \(P_\omega=P\) and \(g_\omega\to g^0\) in \(L^2\) by subtracting one from the exponential in the integral formula, using zero mean and the uniform bound on \(\int|P|\,d\tau\). Thus \(g_\omega\to g^0\) globally in \(L^2\).

By (4) and the strict choice of profiles, \(Q_1(P_\omega-P)<(16\pi^2 h-c_2)\omega\) for some \(c_2>0\) at small \(\omega\). Equation (2) now gives negative index. This proof involves no numerical optimization. The primary checks still needed are the orientation in (3), the angular energy in (4), and the uniform strip estimates at the turning points.

## Combining the third real null mode

The construction of [17-radial](17-radial.md) lets one work on just the principal level graph, using the exact primitive farther inside the polygons. In particular no condition on secondary critical points is needed. Its additional radial mode gives the following sufficient test for **any** \(0<c<1\). Use the notations in that note and put
\[
 S_\pm=\pi^2/8\pm\delta/2,\quad
 M=4\kappa\pi^2(S_-^{-1}+S_+^{-1}),\quad
 N=4\kappa\pi^2(S_-^{-1}-S_+^{-1})-8\pi^2h,\quad
 R=\frac{16\pi l^2}{\kappa(\pi/8+1/4)},\quad K=-16\pi^2k/\sqrt3 .
\]
Then
\[
                 \frac{N^2}{M^2}+\frac{K^2}{MR}>1 \tag{5}
\]
suffices for conjugate times with bounded gaps. Indeed \(2a_s s+2i a_t t\) is the combination of \(Z,\bar Z\) with coefficients \((a_s\pm a_t)/2\). For the opposite rotation pattern replace \(-i\) by \(i\) in (4)'s ray assignment, replacing \(\pi/4-\xi\) in the optimization by \(-\pi/4-\xi\) and giving \(S_+\). Mixed angular energies vanish on summing over the four vertices by the alternating signs. Thus the total leading coefficient can approach
\[
 M(a_s^2+a_t^2)+2N a_s a_t+R a_r^2+2K a_t a_r .
\]
Setting \(a_t=1,\ a_s=-N/M,\ a_r=-K/R\) proves (5). At \(h=0\) this reduces to the threshold of 17-radial. I checked its normalization using \(dx\,dy=4\,ds\,dt/\sqrt3\), and the two vertical delays via the common primitive with equal regular parts on both sides of each pole. In case 1 above, [17-essential](17-essential.md) independently proves the primitive and density argument under more general hypotheses.

## Equal triple with a large phase shift

Here is a further candidate result at \(c=1,\ 0\le\phi<\pi/2\). Write \(l=\cos\phi,\ k=\sin\phi,\ \kappa=\sqrt3\,l/2\). I obtain conjugate times when
\[
 4\tan^2\phi>
 \left(\frac{3}{2D}-2\right)\left(2+\frac6{\pi J}\right),\qquad
 D=\frac{\pi^2}{12}-\frac{\pi\sqrt3}{24},\qquad
 J=\frac\pi9+\frac{\sqrt3}6 . \tag{6}
\]
This includes \(\tan\phi\ge.81\). At \(\phi=\pi/2\) the distinct [cubic construction](17-cubic.md) applies. In this section fix oriented Cartesian coordinates so the three phase gradients \(\nabla u_j\) identify with \(e_j=e^{2\pi i(j-1)/3}\) as complex numbers and \(\sum u_j=-\phi\). The area is still \(8\pi^2/\sqrt3\). Write \(z=x+iy\).

The critical graph \(H+l=4\prod_j\cos((u_j+\phi)/2)=0\) has three straight circles meeting pairwise at three saddles. Saddle \(j\) has \(u_j=\phi,\ u_{i\ne j}=\pi-\phi\) modulo periods, and linear rate \(\kappa\) by the Hessian. The complementary disks are a hexagon with angle \(L_+=2\pi/3\) and two triangles with angle \(L_-=\pi/3\). Indeed the three shifted phases \(v_j=u_j-\pi+\phi\bmod 2\pi\), each between 0 and \(2\pi\), have sum \(\pi+2\phi\) modulo \(2\pi\). Intersections of the cube by these three planes give the polygons. The middle plane contains the maximum on its phase diagonal, and the triangles contain minima, as follows also by solving \(\sin u_1=\sin u_2=\sin u_3\). The hexagon is traversed clockwise; its successive vertices have labels cyclically repeated twice, with successive \(e_j\) in ratio \(\zeta=e^{2\pi i/3}\). Indeed rotation by \(-2\pi/3\) advances two steps and multiplies their labels by \(e^{-2\pi i/3}\). Opposite edges have the same ordered pair of saddle labels. The two arcs of a given circle have lengths \(2(\pi\pm2\phi)/\sqrt3\), so half the difference of their directed displacement vectors has modulus \(L_0=2\pi/\sqrt3\).

Use any complex \(a\) and
\[
 Z=z-\frac{4i}3 a\sum_j e_j\log|\cos((u_j+\phi)/2)|,\qquad
 P=LZ=-i\sum_j e_j\sin u_j+a\sum_j e_j\cos u_j .
\]
The primitive is single valued in each open disk, and its logarithms lie in \(L^2\). Indeed \(L\log|\cos((u_j+\phi)/2)|=-\sqrt3(\cos u_{j+1}-\cos u_{j-1})/4\). Thus the time means of \(P\) vanish. In area mean the linear coefficient is
\[
 \operatorname{Re}\operatorname{avg} i\bar P Z
       =-2l+2l|a|^2+4k\operatorname{Im}a . \tag{7}
\]
Use the divergence argument of (2) for the first term. For the others, pair the logarithmic primitive with both modes, using independence of any two phases, the cosine and sine moments \(l/2,-k/2\) of \(\log|\cos((u+\phi)/2)|\) by elementary integration by parts, and skewness on each orbit for the mixed pairing.

Use \(T=\pi/6\) in the saddle-ray construction, appropriate to six visits on the hexagon and three on each triangle. First consider \(Lz\). The opposite-edge displacement **difference divided by two** has pattern \(L_0 e^{i\gamma_j}\), with successive phases decreasing by \(\pi/3\). Assign outgoing and incoming profiles \(e^{i\gamma_j} A_\pm\) times \(\omega\) as before, taking \(A_+=e^{i\pi/6}B,\ A_-=\overline{A_+}\). The constraint becomes
\(\int_0^T \operatorname{Re}(e^{i(\pi/6-\xi)}B)d\xi=-L_0/2\).
The angular cost before division by area is
\[
 24\kappa\int_0^T ((\operatorname{Im}B)^2/L_++(\operatorname{Re}B)^2/L_-)\,d\xi
\]
in the coefficient of \(\omega\), by counting six corners of each type. Its infimum is \(6\kappa L_0^2/D\), since \(D=\int_0^T(L_+\sin^2(\pi/6-\xi)+L_-\cos^2(\pi/6-\xi))\,d\xi\). After division by area this gives \(3l/(2D)\). Equal residuals on each pair of opposite edges can be corrected by common radial profiles of amplitude \(\omega\) at each saddle at negligible cost. Indeed the three moment rows act on the three vertex coefficients by \(v_j\mapsto d_-v_j+d_+ v_{j+1}\), cyclically, where \(d_\pm=\int e^{\pm i\xi}\chi(\xi)\,d\xi\). A nonnegative smooth bump concentrated sufficiently near zero gives an invertible matrix by continuity from the identity plus the cyclic shift.

Next consider the radial mode \(R=\sum e_j\cos u_j\). Use [17-radial](17-radial.md) with the following changes, temporarily omitting the scalar \(a\). At saddle \(j\) its value is \(2le_j\). Modify it to \(e_j A(\xi)\) plus the original linearly vanishing remainder cut off near the vertex as there, with complex \(A\) starting at \(2l\), ending constant, and derivative compactly supported in \((0,T)\). From an initial saddle \(j\) to the next saddle \(j'\), the outgoing and incoming profiles have ratio \(e_{j'}/e_j=\zeta\). Integration by parts of the step profile against \(e^{i\omega\tau}\) after subtracting the constant-inverse endpoint terms gives the cancellation condition
\[
 \int_0^T \frac{e^{-i\xi}-\zeta e^{i\xi}}{1-\zeta}A'(\xi)\,d\xi=-2l .
\]
The multiplier equals \(\sin(\pi/3+\xi)/\sin(\pi/3)\), with squared integral \(J\). Thus the radial cost before area normalization has infimum \(3(2\pi/\kappa)(2l)^2/J\); in area mean this is \(6l/(\pi J)\). Multiplication by \(a\) multiplies this cost by \(|a|^2\).

To check the remaining finite moment, identify the two opposite edges by their common circle \(u_i=\pi-\phi\) and use \(v=u_{i+1}-\pi+\phi\) there. Then the signed speed is a fixed nonzero constant times \(k+\sin(v-\phi)\). The restriction of \(R\) is a constant plus a fixed multiple of \(\cos(v-\phi)\), since the remaining two cosines sum to zero. The two edges have the same regularized travel time: the reciprocal signed speed has a primitive periodic off its poles, given up to a constant factor by
\(\log|\sin(v/2)/\sin((\pi+2\phi-v)/2)|\).
On either side of a pole this primitive has the same finite part after removing its logarithm. Also, the cosine term integrates in time to a constant times the endpoint difference of \(\log|k+\sin(v-\phi)|\), which is \(O(\rho)\) between equal radius cutoffs. Here distance along the straight circle is \(2|dv|/\sqrt3\) in differential form, with the same factor at both ends. Choose time zero on the critical arc so the two logarithmic delays are negatives of one another, fixed by their difference. They agree on the two arcs. It follows that both the unweighted step-subtracted remainder and the finite part after the integration by parts are equal up to \(O(\omega)\) on the paired edges. In detail, if the delays are \(u_e,v_e\), the step term after subtracting endpoint terms is
\[
 \frac{e_j}{i\omega}\left[(1-\zeta)2l+e^{i\omega u_e}I_-
                           -\zeta e^{i\omega v_e}I_+\right]+o(\omega),
 \quad I_\pm=\int_0^T e^{\pm i\xi} A'(\xi)\,d\xi .
\]
The bracket has zero constant term. The remainder is \(O(r)\) on each ray, so its weighted integral differs from its unweighted integral by \(O(\omega)\). That integral agrees on paired edges up to \(O(\rho)\) by the travel time and cosine formulas. The same estimates on \(|E|\le2c_0\rho^2\) and their \(E\) derivatives follow as in 17-radial: the linearly vanishing remainder costs \(O(\rho^{-1})\) in differentiated integral, and the derivative supports of \(A\) are exponentially far in radius ratio from \(\rho\). Thus common radial profiles at the three vertices cancel these finite moments by the preceding cyclic matrix. Their radial cost is negligible, and all radial profiles are angularly constant, so no leading cross term occurs in the gradient costs.

With \(T'<\pi/6\) beyond all these fixed profile supports and derivative supports, the outgoing bumps and inverse construction of 17-radial give actual outputs. The elliptic extrema need no modifications, using \(Z\) itself away from a fixed graph neighborhood as in that note. Therefore the coefficient of \(\omega\) in area mean can approach
\[
 l\left(\frac{3}{2D}-2\right)
     +l\left(2+\frac6{\pi J}\right)|a|^2+4k\operatorname{Im}a .
\]
Minimizing over purely imaginary \(a\) gives (6). The argument remains a candidate pending a check of the label order, the regularized time pairing and the common radial correction. In particular it does not establish a result at the equal triple with \(\phi=0\).

## Small phase shift at the principal maximum

For any \(h,k\ge0,\ h^2+k^2\le1\), solve
\(\sin z+h\sin2z=k\cos2z,\ 0\le z<\pi/4\).
Set \(x=\sin z,\ C=\cos z,\ T=h\cos2z+k\sin2z,\ r=1+2T/C\).
A sufficient condition for a negative test in an arbitrarily small disk around the maximum is
\[
 F(r)+3\frac{x^2}{1-x^2}B(r)<8/\sqrt3,\qquad
 F(r)=\frac{6+r-3/r}{\sqrt r},\quad B(r)=\frac{1-2/r+5/r^2}{\sqrt r}. \tag{8}
\]
Indeed in \(S=s+z,t\) the Taylor expansion of \(H_{\max}-H\) starts with
\[
 Cr S^2+Ct^2-xS^3+xSt^2-(C+8T)S^4/12-CS^2t^2/2-Ct^4/12.
\]
Write \(d=\sqrt3/4,\ S=\sqrt d\,r^{-1/4}X,\ t=\sqrt d\,r^{1/4}Y\) so area is \(dX\,dY\). Normalize \(H\) by its center speed \(2dC\sqrt r\). If \(P,Q\) denote the cubic and quartic terms of the normalized stream on the unit circle, its angular speed has slope \(-\beta\) in action at zero, with
\[
 \beta=24\langle P^2\rangle+8\langle Q\rangle
 =\frac d8(F(r)+3\tan^2z\,B(r)).
\]
Indeed at normalized height drop \(w^2/2\) the radial boundary is \(w+Pw^2+(Q+5P^2/2)w^3+O(w^4)\). Average its squared radius divided by two to compute action, then differentiate the inverse series. For the second equality use the circle averages of \(X^4,X^2Y^2,X^6,X^4Y^2\), respectively \(3/8,1/8,5/16,1/16\). Thus (8) gives \(0<\beta<1/4\), as required by [19-center](19-center.md) for the eigenvalue one stream.

In particular \(k=0,\ h<1\) works since \(F(3)=8/\sqrt3\) and \(F'=(r-3)^2/(2r^{5/2})\). Also \(B'=(-r^2+6r-25)/(2r^{7/2})<0\). On \(a\le h\le b,\ 0\le k\le K\), use \(x\le X_*=K/(1+2a)\) by the defining equation. If \(X_*<1/\sqrt2\), then
\[
 1+2a\le r=\frac{1+2h/C+2x^2}{1-2x^2}
 \le R_*=\frac{1+2b/\sqrt{1-X_*^2}+2X_*^2}{1-2X_*^2}.
\]
For \(K=1/8,\ [a,b]=[.5,.55],[.55,.58]\) the upper bounds \(F(R_*)+3X_*^2 B(1+2a)/(1-X_*^2)\) are below \(4.616,4.618\), respectively, by direct substitution (bound square roots to within \(10^{-6}\) by squaring rational endpoints). Thus the entire rectangle is covered.
