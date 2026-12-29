# [1970-6](../../../catalog/1970/1970-6.json) · Finite-frequency triangular trace kernel

29 December 2026. **Candidate auxiliary certificate.** Here are the Green integrals for [20-band](20-band.md). Use exactly
\[
             .567\le\phi\le.56714,\qquad \omega=1/500
\]
and the notation of [18-critical](18-critical.md), including \(d=\sqrt3/2,\ k=\sin\phi,\ l=\cos\phi,\ \kappa=dl,\ C=2l/d,\ B_0=2\pi/d,\ T_0=\pi/6,\ T=2\pi/3\). Denote by \(A,B,D'\) the three complex rows
\[
       a_\omega,\qquad i b_\omega,\qquad a^c_\omega-a_\omega .
\]
Use \(x=\kappa |t|,\ \epsilon=\omega/\kappa,\ a=1/(6\kappa),\ b=\epsilon/(12d)\), \(L=T_0/\epsilon,\ M=T/\epsilon\). Write \(G\) for the inverse Laplacian kernel of area mean with the zero spatial mode removed. By [05-green](05-green.md) in complex physical coordinates
\[
 G(z)/B_0=F(z/B_0)+{\rm const},\quad
 F(p)=-\log|p|+\pi|p|^2/(2d)+\sum_{j\ge1} c_j\Re p^{6j},
 \qquad |p|<1
\]
after translation by a lattice vector if needed. All rows have total mass zero. The lattice in these units has generators \(i,d+i/2\).

### Reducing to straight rays

Use indices modulo 3 from 0, \(\zeta=e^{2\pi i/3}\), \(e_j=\zeta^j\). Each of the twelve half-edges has vertex \(z_i\), time sign \(h=\pm1\), edge sign \(s=\pm1\), circle label \(j=i+h\), and position
\[
 z_i+v r_s(x),\qquad v=h s i_{\mathbb C} e_j,\qquad
 r_s(x)=\frac2d\arctan\frac{l e^{-x}}{1-sk e^{-x}} .
\]
Here \(i_{\mathbb C}\) denotes the imaginary unit. These formulas follow by inverting the critical time primitive of 18-critical, with \(z_i\) the exceptional-phase vertex. The positions are in physical length. Define straight rows \(A_Z\), \(Z=T_0,T\), and \(B\), by the respective weights
\[
  i_{\mathbb C} a s\,\bar e_j e^{i_{\mathbb C} h\epsilon x}dx
       \quad(0<x<Z/\epsilon),\qquad
  i_{\mathbb C} b\,\bar e_j e^{i_{\mathbb C} h\epsilon x}dx
       \quad(0<x<M).
\]
Thus \(D'=A_T-A\). Near \(x=L\) in \(A_{T_0}\) one must join the incoming and outgoing rays of a hexagonal passage by replacing each half \(v C e^{-x}\) by
\[
             v C e^{-x}+v' C e^{-2L+x},                            \tag{1}
\]
where \(v'\) is the other unit tangent, with dot product \(-1/2\) with \(v\). The two opposite passages use antipodal rays with opposite weights. The small errors in this prescription are controlled below. A straight replacement without (1) would give an incorrect constant at this frequency.

We include quantitative geometric details also used for the higher resonances. In a saddle sector let \(z-z_i=\mathbf a u+\mathbf b v\) in its two unit edge directions, ordered so the first is outgoing. The neighboring phase deviations from \(\pi\) are, up to signs, \(du,dv\). The product formula for \(H+l\) gives
\[
 |H+l|=d^2 l u v f(u,v),\qquad f(0,0)=1.
\]
On \(|u|,|v|\le .01\) the smooth signed factor \(f\) has first and second derivatives bounded by 5, by averaging the mixed derivative of \(H\) over the rectangle from zero and using the three unit waves. In \(X=u,\ Y=v f\), the level is \(XY=q^2\), \(q=\sqrt{|H+l|/(d^2 l)}\). The time element on the branch parametrized by \(X=q e^\tau,\ Y=q e^{-\tau}\) is \(d\tau/(\kappa (f+v f_v))\), by the area Jacobian. The physical map differs from the linear map by at most \(30(|X|+|Y|)^2\) with derivative error at most \(100(|X|+|Y|)\) for \(|X|+|Y|\le .001\). The dimensionless time from \(\tau=0\) differs from \(\tau\) by at most \(50 q e^{|\tau|}\) there. On a ray with \(X\ge 10q\) the comparison at the same \(X\) to its critical time density relative to \(dX/X\) has error at most \(100 q^2/X\), by differentiation in \(Y\). The exchanged comparison at fixed \(Y\) works with the same bound. Comparing at equal physical radius instead gives relative displacement and time-density error bounded by \(10^4 q^2/r^2\) where \(r\ge100q\) and \(r\le10^{-4}\), by differentiating the two radial graphs, whose logarithmic radial derivatives have modulus at least \(1/2\). These estimates only use the chart at \(q<10^{-60}\).


Outside radius \(10^{-4}\) use the perpendiculars to each straight edge through its regular points, including the midpoint section. The speed on the edge is \(\kappa C e^{-x}/(1-2sk e^{-x}+e^{-2x})\), hence exceeds \(10^{-5}\) on these portions even on extension down to half that radius. On a normal strip of width \(10^{-7}\) the normal derivative of \(H\) therefore has modulus \(>9\cdot10^{-6}\). The nearby orbit is a graph displaced by at most \(2\cdot10^5 q^2\) with first derivative at most \(10^{12}q^2\), using the Hessian bound 3. The time density is the reciprocal absolute normal derivative there. Thus time and density differences at the projected section coordinate are \(<10^{18}q^2\), including the bounded endpoint adjustments where the graph meets the chart. Integrating the chart estimates from this fixed cut and comparing at a matching radius \(\sqrt q\) gives the following bounds.
* The dimensionless time from the midpoint to a turn \(\tau=0\) is \(\log(C/q)\) within \(10^6\sqrt q\). Indeed at the cut the straight time is \(\log(C/\sqrt q)\) within \(5\sqrt q\), by the exact \(r_s\). The inner contribution is \(\log(\sqrt q/q)\) within \(10^3\sqrt q\) by the linear normalization at the cut and the time estimate above.
* For resonance order \(n\) and \(m=6,3\) visits on hexagon and triangle respectively, put \(Q_n=C\exp(-\pi n/(m\epsilon))\). Then \(|\log(q/Q_n)|\le10^7\sqrt{Q_n}\). Indeed bracket with \(Q_n/2,2Q_n\), add the \(2m\) half-times, and use period monotonicity of [18-hex-period](18-hex-period.md). Here \(Q_1<10^{-82}\) for the hexagon. All \(Q_n\) considered are smaller or equal.
* For \(r\ge100q\) on either half-ray up to the section, the relative position error at equal section time is bounded by \(10^{22}q^2/r^2\). This follows by integrating the time-density difference and using bounded speed divided by \(r\) in the chart. On \(r\le10^{-4}\) the same bound also follows without inversion of the radial parameter by comparing \(X\) or \(Y\) first. The ordinary sections have bounded length. The statement for the matching to (1) on the inner portion uses the chart time estimate from \(\tau=0\), with the additional dimensionless time shift \(<10^8\sqrt q\) at either end.

For the first orbit split at \(x=L/2\) on each half. Up to this cut use exact straight positions and thereafter (1). Use the straight weights throughout. The preceding bounds give relative position error below \(10^{-29}\) in the relevant radial scale on the inner part and below \(10^{-50}\) on the outer part. The endpoints and the section time origins of this prescription are correct to \(10^{-30}\) in dimensionless time (the two halves may use slightly different cuts). The exact time weights on the different sections have the marked phases up to that error by adding the half-times. In particular each physical Fourier coefficient through span 256 is reproduced to \(10^{-19}\).

Here and below the effect of these geometric approximations on any one Green entry is \(<10^{-6}\). For detail, the total absolute \(dx\) lengths of the twelve halves, even through \(M\), are less than \(10^4\) and all weight densities have modulus at most one. Distances on nonintersecting scales can be compared directly. To include contacts, on each unit \(x\)-piece the affected arc, in its own radial scale, has length in a ball of radius \(u<1\) bounded by \(100u\) in parameter measure. For straight rays use monotonicity and \(|r'_s|/(C e^{-x})\ge1/4\). For turns project onto a normal of the other direction, using \(d> .86\) and the chart bounds. Take radial scale \(C e^{-x_{\rm left}}\) on such a piece. On the torus the same bounds with \(10^3\) allow the few translates in a disk of radius 2 and splits at the cut. To move a point on this arc by \(10^{-29}\) in scale, compare to any fixed second point. Within twice this displacement, integrate both absolute rescaled logarithms by the ball bound. At distances \(2^j\) times the displacement, bound log change by \(2^{1-j}\) up to unit distance. Beyond unit distance use the direct bound. Thus the integrated log error per such piece is \(<10^{-22}\), including the smooth part by the lattice series. One can move the two variables successively. The absolute constant logarithms removed on rescaling are \(<10^3\). Even counting \(2\cdot10^4\) pieces against \(10^4\) length and multiplying by \(B_0\), these errors and the endpoint and density errors give the allowance above.


### Homogeneous terms

In a same-vertex interaction set \(p_s=v C e^{-x}/B_0\). Separate the constant \(-\log(C/B_0)\) and the homogeneous logarithm
\[
 \min(x,y)+K_\theta(x-y),\qquad
 K_\theta(z)=\sum_{m\ge1}\cos(m\theta)e^{-m|z|}/m
\]
where \(\theta\) is the angle between the two rays. This is exactly the singular term for the linearized rays. For different vertices separate their kernel value at the two vertices. The regular terms left over in either case are treated in the next section. In applying (1) it suffices to change the same-vertex homogeneous logarithm alone. Indeed on \(x\ge L/2\), replacing a straight radius by \(C e^{-x}\) has relative error \(<10^{-39}\). Smooth terms vary by this much there. The use of the linearized comparison also for the second variable when its ray is further out can be justified by splitting at \(y=L/4\). If \(y<L/4\), the effect of (1) on the logarithm is \(O(e^{-L+L/4})\) by distance. Otherwise replacing the second straight radius costs a relative displacement below \(10^{-19}\), and it affects a singular comparison only for \(y\) within 3 of the moving point's scale, where this improves to \(10^{-38}\). For separated scales bound the change in the **difference** by twice differentiating the log at distance at least a quarter of the larger scale, giving \(100 e^{-L}\) since the straight displacement there is bounded by three times the square of the larger scale. The same ball estimate as above covers the comparable scales. Extending the correction (1) to the entire linear ray adds relative errors below \(10^{-80}\) on its outer half. These replacements together cost \(<10^{-6}\) in each entry.

At a vertex the angular weights on opposite rays have opposite signs and those of \(B\) agree, so the mixed homogeneous interaction vanishes exactly. Take the representatives with \(s=h\) for the angular weights. The resulting directions make angle \(2\pi/3\) and their weights are \(a e^{i_{\mathbb C} h(\epsilon x-T_0)}\), times a unit factor depending on vertex. For \(B\) take the same representatives and their opposites with weights \(i_{\mathbb C} b e^{i_{\mathbb C} h(\epsilon x-T)}\). Thus the min term contributes only to \(BB\), with value
\[
 48 B_0 b^2 \int_0^M\left(\frac{\sin(T-\epsilon x)}{\epsilon}\right)^2 dx
 =g_b/\omega.
\]
For two angular cutoffs \(X\le Y\), each either \(L\) or \(M\), the straight \(K\) sum is
\[
 12 B_0 a^2\sum_{m>0\ {\rm odd}}\frac2m\Re\big[J_{-1}(m)+
               c'_m e^{-2i_{\mathbb C}T_0}J_{+1}(m)\big],
 \quad c'_m=\cos(2\pi m/3).
\]
For \(BB\) replace odd by positive even, \(a\) by \(b\), \(T_0\) by \(T\), \(X=Y=M\). This follows by pairing antipodes and conjugate phases. For \(\nu=\pm1\), integrating
\(e^{-m|x-y|+i_{\mathbb C}\epsilon(x+\nu y)}\)
on \([0,X]\times[0,Y]\) gives, up to \(10e^{-mL}/m^2\),
\[
 J_\nu(m)=\frac{2m}{m^2+\epsilon^2}
    \int_0^X e^{i_{\mathbb C}\epsilon(1+\nu)x}dx
 -\frac{1}{(m+i_{\mathbb C}\nu\epsilon)(m-i_{\mathbb C}\epsilon)}
 -\frac{\mathbf1_{X=Y}e^{i_{\mathbb C}(1+\nu)\epsilon X}}
  {(m-i_{\mathbb C}\nu\epsilon)(m+i_{\mathbb C}\epsilon)} .
\]
Here \(M-L>L\) in the unequal case. The even-mode sum has absolute value below .016 by summing the bound with \((2M/m+2/m^2)\) for each \(J\).

For \(AA\), rounding both turns adds
\[
 12B_0a^2\sum_{m>0\ {\rm odd}}\frac2m
       \left(\frac{c'_m}{m^2+\epsilon^2}+
             \Re\frac1{(m-i_{\mathbb C}\epsilon)^2}\right).
\]
Indeed the antipodal log ratio for the rounded turn splits as \(U(s-t)+W(s+t)\) in the signed turn parameters, by the factorization in [20-potential](20-potential.md). The straight comparison already contains \(U(s-t)\) on equal sides and \(W(s+t)\) on opposite sides. Integrate the two missing kernels in the distance from the turn on the two half-lines, with difference and sum phases respectively. Extending the lengths to infinity here costs \(<10^{-50}\). The added expression cancels **exactly** the last endpoint term of the straight \(J\) sum for \(X=Y=L\).

The homogeneous \(AA\) entry therefore equals the **straight** \(A_{T_0},A_T\) entry to the stated errors. It is \(g_a/\omega+E\) where
\[
 E=12 B_0 a^2\sum_{m>0\ {\rm odd}}
 \left[-\frac{4\epsilon (T_0+c'_m d/2)}{m^2(m^2+\epsilon^2)}
       -\frac2m\left(\frac{m^2-\epsilon^2}{(m^2+\epsilon^2)^2}
                         +\frac{c'_m}{2(m^2+\epsilon^2)}\right)\right].
\]
Use \(\sum_{\rm odd}1/m^2=\pi^2/8,\ \sum_{\rm odd} c'_m/m^2=-\pi^2/24\). The absolute tail starting at 1001 inside the factor \(12B_0a^2\) is below \(2\cdot10^{-6}\) by integration at step two. In \(A_T,A_T\) the analogous leading term exceeds \(g_a/\omega\) by
\(12B_0a^2(\pi^2/2)(M-L)\),
since \(\cos(T-2T_0)\sin T=d/2\). The endpoint terms and the replacement of \(m^2+\epsilon^2\) by \(m^2\) in the leading term together cost less than 100 by \(\sum m^{-3}<2\).

For the **actual** \(A,A_T\) mixed term only the first variable is rounded. The extra correction has modulus below .01. Here is a direct bound. Put \(\alpha=\pi/3\),
\(z=e^{s+i_{\mathbb C}\alpha}+e^{-s-i_{\mathbb C}\alpha},\ u=\log|z|,\ v=\arg z,\ s\ge0\).
Then \(0\le v\le\alpha,\ |u-s|+|v-\alpha|\le4 e^{-2s}\), by integrating the complex logarithm of \(1+e^{-2s-2i_{\mathbb C}\alpha}\). Extend the second straight ray in signed logarithmic coordinate from \([L-M,L]\) to the real line and the first half-turn to \(s\ge0\), only for the difference. The extension costs \(<10^{-25}\). For \(s\le L/2\) the extra tails are bounded by \(10e^{-L/2}\) in integral for each \(s\). For \(s>L/2\) use the ball or one-dimensional logarithm estimate on the comparable region, \(100(1+s)e^{-2s}\) in integral, and geometric tails off it. The Fourier transform of the antipodal log ratio at angle \(0\le t\le\pi\) is
\[
 H(t)=4\sum_{m>0\ {\rm odd}}\frac{\cos(mt)}{m^2+\epsilon^2}
     =\frac{\pi\sinh(\epsilon(\pi/2-t))}{\epsilon\cosh(\epsilon\pi/2)}
\]
by integrating the hyperbolic sine against cosines. Thus the change divided by \(12B_0a^2\) is the integral over \(s\ge0\) of the difference between
\[
 \sum_{\nu=\pm1}\cos(\epsilon(s-\nu u)) H(\alpha-\nu v)
\]
and its value with \(u=s,\ v=\alpha\). In the sum the two derivatives of \(H\) have opposite signs on differentiation in \(v\). Indeed \(|H|\le5,\ |H'+\pi|\le10\epsilon^2\), and \(|1-\cos x|\le x^2/2\). Since \(0\le u\le s+1\), the difference is bounded by \(400\epsilon^2(1+s^2)e^{-2s}\). Its integral times the prefactor is below .011. More sharply \(0\le u\le s\) by \(|z|^2=e^{2s}-1+e^{-2s}\), so the derivative bounds in \(u,v\) are respectively \(20s\epsilon^2\) and \((20+4\pi s^2)\epsilon^2\). Their maximum times \(4e^{-2s}\) integrates to less than \(60\epsilon^2\). This proves the .01 bound with room.


### Regular terms and quadrature

Here are details for [20-band-green.cpp](../experiments/20-band-green.cpp). Work with the dimensionless \(F\), restoring the outside factor \(B_0\) at the end. Use half-rays \(u=(i,h,s),u'=(j,h',s')\), and \(Z=(z_i-z_j)/B_0,\ p=v r_s(x)/B_0,\ p'=v' r_{s'}(y)/B_0\) with their own directions. Define
\[
 \begin{array}{ll}
 i\ne j: &f_0=F(Z),\quad f_u(x)=F(Z+p)-f_0,\\
 i=j: & f_0=-\log(C/B_0),\quad f_u(x)=F(p)-f_0-x .
 \end{array}
\]
For \(f_{u'}\) exchange the two labels. In either case write
\[
 R(x,y)=F(Z+p-p')-f_0-f_u(x)-f_{u'}(y)-
           \mathbf1_{i=j}(\min(x,y)+K_\theta(x-y)).
\]
For the two ends of the same open edge subtract also \(-\log(1-e^{-(x+y)})\) from \(R\). Thus \(R\) hereafter means the regularized expression. These formulas are evaluated by cancellation before taking logs at coincident points.

The constant and single-variable terms use the total vertex weights, which are exactly 0 for either straight angular row and \(i_{\mathbb C}\bar e_i/3\) for \(B\). For the integrable terms extend the lengths to infinity. The same-edge contact term just subtracted adds
\[
             12 B_0\,\operatorname{diag}(a^2,b^2)
                  \sum_{m\ge1}\frac1m\Re(m-i_{\mathbb C}\epsilon)^{-2}
\]
in the angular and radial entries by the exponential series. The program bounds the tail after 5000 by \(1/(2\cdot5000^2)\). Every remaining row factor for an angular variable is \(s a\), for a radial variable \(b\), up to the common phase. The double integral of \(R\) uses the product of these factors times
\(\cos(2\pi(j+h'-i-h)/3+\epsilon(hx-h'y))\).
In the cross entry use \(ab(s+s')/2\) after interchange. The single terms use \(f_u\) with the same phase rule but \(h'=0,\ y=0\) and vertex factor \(1/3\). Thus the three regular entries are real. Rotation fixes the first vertex at 0 with multiplier three, and reflection allows \(h=1\) with factor two since it replaces \((h,h',j)\) by \((-h,-h',-j)\). Swapping the halves and restoring this convention takes \((j,s,s')\) to \((-h'j,s',s)\). These are the factors in the program. The full regular contribution to any entry involving \(D'\) vanishes to the geometric errors, since the angular cutoffs give the same regular terms.

For the tail bound one may use
\[
 |f_u(x)|\le10^3 e^{-x}\quad(x\ge30),\qquad
 |R(x,y)|\le10^4 e^{-\max(x,y)}\quad(\max(x,y)\ge30).
\]
Here are details. Take \(x\ge y\). In distinct-vertex pairs the other half-edge stays at physical distance at least 1 from the first vertex. Indeed on the line joining these vertices the shortest half-length is \(>1.15\). On a different circle the distance is at least the projection \(d\) times the shortest full arc distance, since the other circle does not contain that vertex. If it does contain the vertex, the shortest half-length bound applies. The real kernel derivative in physical distance is below 10 at distances \(\ge.9\) by the series on a nearest translate of modulus at most \(1/\sqrt3\). In same-vertex pairs its regular part is Lipschitz with the same bound, since all such differences have modulus at most \(1/2\) in lattice units. For the log ratio use \(r_s(x)=C e^{-x}(1+\delta_s(e^{-x}))\); the derivative of \(\delta_s(t)\) is bounded by 5 for \(0\le t\le1\), by the formula below. For equal rays the ratio of differences to linear differences is
\[
 \frac{r_s(x)-r_s(y)}{C(e^{-x}-e^{-y})}
       =\int_0^1\frac{dt}{1-2sk w+w^2},\qquad
             w=t e^{-x}+(1-t)e^{-y}.
\]
It is bounded below by \(1/4\) and changes by at most \(10e^{-x}\) from the value at \(x=\infty\). On different rays, for \(x-y\le3\) use that both radii differ relatively by \(\le5 e^{-y}\) and distinct directions are separated by at least \(\pi/3\). For \(x-y>3\), after subtracting the single-variable log at the larger radius, the remaining comparison uses the ratio \(r_s(x)/r_{s'}(y)\) against \(e^{y-x}\). Their difference is at most \(40 e^{-x}\), with both ratios below \(1/2\), proving the bounds. Thus truncating the single and double quadratures at 30 costs below \(10^{-5}\) per final entry by integrating these envelopes.

Here are analytic margins for the quadrature. Each regularized kernel \(f_u,R\), including its cosine but excluding its row factors, is bounded by 200 under either of the following separate continuations.
* Vary one integration variable within complex distance .132 of its real interval, with the other variable real.
* Vary \(\phi\) in the complex disk of radius .01 about .56707 keeping \(0\le x,y\le30\) real.

To detail the bounds, complexify each of the two plane factors \(p_x\pm i_{\mathbb C}p_y\) separately and average their logarithms with a minus sign. Use the nearest translate at the real base, so its modulus starts at most \(1/\sqrt3\). For the first continuation the change in radius is below \(.21r_s(x)\) and below .4 in physical units. Indeed \(|r'_s|/r_s\le1/l\) on the real half-line by \(\arctan v\ge v/\sqrt{1+v^2}\), and \(r'_s=-l/(d(\cosh x-sk))\). Along the shift the derivative grows by a factor at most 1.23 from the real base, by \(|\sinh x|/(\cosh x-sk)\le1/l\) on the real line and the cosine of the imaginary shift. In the second continuation each radius changes by less than \(.035r_s(x)\), from \(\partial_\phi r_s=2 e^{-x}(s e^{-x}-k)/(d(1-2sk e^{-x}+e^{-2x}))\); the short vertex displacement changes by \(<.024\). Hence the lattice series can be used below modulus .7. Its regular part is bounded by 2 using \(|c_j|\le1.2/j\) from 05-green.

On distinct circles the distance at the real base is at least \(d\) times either point's distance to its own nearest endpoint, by projection onto the normal of the other circle. The nearest endpoints on these half-rays are the specified vertices. For distinct vertices the distance is also at least .69, since if both radii are less than \(.69/d\), the shortest vertex separation \(>2.31\) gives an even larger lower bound. For the same circle and opposite edge signs on distinct vertices the distance is at least 1.15. Thus the logs off same-ray and same-edge contacts are continued with relative changes below \(1/2\), including the homogeneous comparison of distinct directions. Same-vertex log ratios of distinct directions are bounded directly using \(1/4\le r_s(x)/(C e^{-x})\le2\) and the angle separation, also for the single-ray log. For identical rays use the preceding difference quotient. For the two halves of the same edge use \(2r_s(0)-r_s(y)=r_s(-y)\) and the same quotient with \(e^{-y}\) replaced by \(e^y\), multiplying by \(e^y C/B_0\) for the ratio to \(1-e^{-x-y}\). Take the image meeting at that contact. Its real modulus is at most \((\pi+2\phi)/(2\pi)<.681\), so for this choice one can use modulus .75 instead of .7; the same bound 2 on the regular part holds. In these difference quotients \(w\) stays within angle .132 of the positive axis and \(|k|<.55\). The reciprocal integrand has real part at least \(.1/(1+|w|^2)\) and modulus at most \(3/(1+|w|^2)\), by examining the denominator. Hence the continuous logarithm of the quotient before multiplication has modulus below 65 even for \(e^y\le e^{30}\). Including the multiplier adds at most 33. The other subtracted single and constant logs have modulus below 6 each. These estimates give the claimed analytic bounds, with the cosine bounded by 1.01. Local choices of translate agree by analytic continuation.


Apply 16-point Gauss–Legendre separately on each interval of width \(1/4\) in \([0,30]\). The ellipse of parameter 2.5 has maximal distance at most .13125. Truncating Chebyshev coefficients at degree 31 and using positive weights gives an error in **averages** at most \(4\cdot200\cdot 2.5^{-32}/(1-1/2.5)\) per variable by exactness on polynomials of that degree. For the product rule add the two one-variable errors. The sum of absolute prefactors times integration volumes is below \(60000\) per final entry (in the largest case \(3B_0\cdot48 a^2\cdot900\)). Thus this error is below \(4\cdot10^{-5}\). The five phase values in the program are equally spaced by .000035. Quartic interpolation of the **integrals** has remainder below .00024 by the Cauchy contour formula on the indicated phase disk, using magnitude \(1.2\cdot10^7\) and factor \(.007^5/(1-.007)^6\). The sum of absolute Lagrange weights on these five nodes is below 3, for example by bounding their individual products on subintervals of width \(1/64\) in node-spacing units. The consumer [20-band.py](../experiments/20-band.py) bounds the polynomial by interval arithmetic and allows .001 for all these analytic errors.

### Integer evaluation

Build and run from the repository root, using temporary binary and table paths,

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/20-band-green.cpp -o /tmp/green20
    /tmp/green20 > /tmp/green20.txt
    python3 work/1970-6/experiments/20-band.py /tmp/green20.txt

The C++ program uses signed integers in units \(2^{-49}\), outward rounding at each operation, and signed 128-bit intermediate products with range checks before narrowing. The signed 64-bit sums and unary signs stay in range in the sanitizer run. Left shifts in log normalization use the 128-bit type with a shift of at most 39 and checks before narrowing. The nonnegative logarithm argument starts between \(1024/2^{49}\) and 4. Its scale is shifted into \([1,2]\) by the lower endpoint (one more halving if above 1.5), and the code checks the square of the atanh variable below \(1/21\). The log series through degree 21 has error below one unit by geometric comparison. The exponential at argument in \([-31/64,0]\) uses degree 18 and six interval squarings. The cosine through degree 26 uses argument squared below 3. For arctangent divide out the argument and use the alternating series through degree 52 at argument at most \(1/2\) in absolute value, first shifting by \(\pi/4\) as needed. In each series one unit encloses the unsquared or unrecombined remainder. The constants for \(\pi,\log2,d\) follow from Machin's formula, the positive atanh series at \(1/3\) and squaring. The seven lattice coefficients from 05-green-integer have been widened by \(24000000\) units each, covering the shell-64 tails and rounding in 05-green. At squared modulus below .34 the remaining regular series is below 4000 units by \(1.2\sum_{j\ge8}.34^{3j}/j\). The program checks this radius at every chosen image. In same-vertex comparisons the original image is used. At coincident Gauss nodes on one ray the exact derivative of the radius is used in the ratio. Else the scaled ratio uses \(e^{-|x-y|}\) computed directly. Tiny negative lower bounds from the last outward rounding of an exponential are harmless because a later real logarithm or division always checks positivity of its own argument.

The consumer verifies each of the eight positive Gauss nodes by exact opposite polynomial signs on disjoint brackets. Its integer recurrence evaluates \(j!\,10^{22j}P_j(x)\) for the Legendre polynomial at rational \(x\) of denominator \(10^{22}\). At a root of \(P_{16}\) the weight is \(2(1-x^2)/(16 P_{15}(x))^2\); the derivative of \(P_{15}\) is bounded by \(16\cdot15\) on the interval by summing the lower Legendre polynomials in the derivative recurrence. This verifies the two-unit brackets for nodes and weights. The output columns are the node index and pairs of integer endpoints for the regular \(AA,AB,BB\) contributions in that order.

