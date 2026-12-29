# [1970-6](../../../catalog/1970/1970-6.json) · Physical harmonics between the polygonal estimates

29 December 2026. **Candidate proof for independent review.** This note treats only the symmetric triangular triple of [17-deltoid](17-deltoid.md) on its basic torus. Target bands are \(.005\le\omega\le.32\) for rotation character \(j=1\), through \(.34\) for \(j=-1\), through \(.33\) for \(j=\pm2\). The remaining characters and other frequency ranges need separate arguments.

Let \(D\) be squared gradient norm in area average, \(V=8\pi^2/\sqrt3\), and use the angle \(\theta\) from [20-position](20-position.md). For \(h=(L+i\omega)f\) write \(T_n h=\langle h\exp(in\theta)\rangle\) with angle average. The sign test on outputs is
\[
 D(h)-\|h\|^2-
 \sum_{c,n}\int b_n|T_n h|^2d\mu,\qquad
 b_n=\omega/(n\Omega-\omega).
 \tag{1}
\]
Here \(d\mu=(2\pi/V)|dH|/\Omega\) on a polygon, doubled for the positive triangle if the opposite triangle is omitted. Use outputs with zero trace \(T_nh\) on every regular resonance \(n\Omega=\omega\). In the rotation convention \(h(e^{i\pi/3}P)=e^{ij\pi/3}h(P)\) the orders are \(n=j\bmod6\) on the hexagon and \(n=-j\bmod3\) on the triangle. These assertions follow by transport and the time shifts of [20-position](20-position.md). We aim for strict positivity on every nonzero output in the indicated characters.

## A common variable

Set \(u=\log\tau\) using the two Fourier parameters of 20-position. Write \(t=\exp u\), \(s=2t,t\) respectively on the hexagon and triangle. Put
\[
 a=\vartheta_3(e^{-s}),\quad b=\vartheta_3(e^{-3s}),\quad z=3b^2/a^2,
 \qquad \vartheta_3(q)=\sum_{k\in\mathbb Z}q^{k^2}.
\]
Then with \(r=\sqrt{2H+3}\),
\[
\begin{array}{c|cc}
 &r&\Omega\\ \hline
 \text{hexagon}&z&3b/(2a^3)\\
 \text{triangle}&(3-z)/(1+z)&12b/(a^3(1+z)^2)
\end{array}
\tag{2}
\]
Indeed the one-phase periods from 20-position give
\(\Omega=\sqrt{3r}/(2a^2)\) or \(\sqrt{3(3-r)(1+r)^3}/(4a^2)\).
The deltoid periods give \(\sqrt{3r^3}/(6b^2)\) or \(\sqrt{3(3-r)^3(1+r)}/(12b^2)\). Equating gives (2). This uses [DLMF 20.9.2](https://dlmf.nist.gov/20.9.E2), \(2K/\pi=\vartheta_3(q)^2\) with \(q=\exp(-\pi K'/K)\). By the period monotonicity in [18-hex-period](18-hex-period.md), \(\Omega\) increases with \(u\) from zero to the center maximum. In either case
\[
 m=\frac{d\mu}{du}=\frac{\sqrt3}{4\pi}\frac{rz'}{\Omega}
  \begin{cases}1&\text{hexagon},\\8/(1+z)^2&\text{triangle}.\end{cases}
\]
For small \(s\) use Poisson summation to replace \(a,b\) by \(\sqrt{\pi/s}\,\vartheta_3(e^{-\pi^2/s})\) and \(\sqrt{\pi/(3s)}\,\vartheta_3(e^{-\pi^2/(3s)})\).

## Physical basis

Split \(h=h_L+h_H\) at physical eigenvalue \(N^2\). Choose one representative \(\xi=k e_1+l e_2\) from each sixfold orbit, with \(\lambda=k^2-kl+l^2\). If \(U\) denotes rotation through \(\pi/3\), use the orthonormal waves
\[
 \frac1{\epsilon\sqrt6}\sum_{a=0}^5
 e^{ij a\pi/3}e^{i U^a\xi\cdot P},
 \qquad \epsilon=i\ \text{for odd }j,\quad 1\ \text{for even }j .
\]
Take variables \(x_\xi\) equal to their low coefficients multiplied by \(\sqrt\lambda\), so \(D(h_L)=|x|^2\). In a retained angular order the row \(v\) giving \(T_nh_L=vx\) has entries
\[
 \sqrt{6/\lambda}\,\langle e^{in\theta}
 \operatorname{trig}(\xi\cdot P)\rangle ,
\]
where the trigonometric function is sine or cosine respectively. Pairing opposite waves and then using the threefold time shifts proves this formula in both polygons. Here \(P\) is centered position from 20-position, with \((2\pi/3,2\pi/\sqrt3)\) added on the positive triangle.

Use representatives \(0\le l\le k/2\), \(k>0\), with both signs of the angle for interior representatives. The entries at opposite angles are conjugates since \(P(-\theta)\) is the reflection about the first axis, modulo a period. The two entries thus become \(\sqrt2\) times real and imaginary parts by a fixed unitary change. The entry on the first axis is real. On the \(\pi/6\) boundary the reflected wavevector is \(U^{-1}\xi\), so multiply the entry by \(e^{ij\pi/6}\) to make it real. This is the row convention of the calculation. Positivity of its real symmetric matrices implies positivity for complex inputs.

## Truncations and the band parameters

Keep \(-2.88\le u\le2.76\) on the hexagon and \(-2.16\le u\le2.76\) on the triangle. Keep respectively the allowed orders in \([-12,21]\) and \([-12,10]\). On these intervals \(\Omega\ge.0309,.0635\) respectively, by (2) at the lower endpoints. In particular the first omitted positive order \(n\) satisfies \(n\Omega\ge2\omega\) throughout the bands in question. Thus omitted orders there have \(b_n\le1\).

The total excluded area fraction is below \(10^{-10}\). For a lower end set \(q=\pi^2/(3s)\), so \(q>29.2,28.5\) respectively. The transformed theta sums give \(1\le z\le1+4.1e^{-q}\), \(0<z'\le4.1q e^{-q}\), \(\Omega>.55t\) by summing geometric tails from the second term. Thus \(m\le 2.2q e^{-q}/t\) and the area up to each cutoff is bounded by \(1.35(q+1)e^{-q}\) at that cutoff. For \(u\ge2.76\), \(t>15.79\), and the original sums give \(r\ge3-13e^{-2t}\) on the hexagon and \(r\le4e^{-t}\) on the triangle. Use the action measure in \(H\) with \(\Omega>1,.5\) respectively. These bounds include both triangle copies. The same estimates allow the lower cutoffs to move right by .04 with total excluded area still less than \(7.3\cdot10^{-11}\). In fact the new exponents exceed 28.15 and 27.40, respectively, so adding the two bounds \(1.35(q+1)e^{-q}\) and the center remainder below \(2\cdot10^{-13}\) suffices.

Use a closed frequency band \([l,h_*]\), where \(h_*\) denotes the upper frequency and \(l\) no longer indexes a wave. The low regime ends at .028 for \(j=1\), .05 for the others. The middle regime ends at .09999. Take
\[
 (Y,\eta)=(22,.044),\quad (90,.095),\quad (160,.125)
\]
respectively in the low, middle and upper regimes. Write \(F(d)=Yd/(Y-d)\). For every \(d<Y\), signed either way,
\[
 d|v+w|^2\le F(d)|v|^2+Y|w|^2. \tag{3}
\]
Use \(v=T_nh_L,\ w=T_nh_H\), and charge \(Y\|h_H\|^2\) once by Parseval.

## Positive-side collars

Write \(u_0\) for the lower cutoff. A retained positive order is active if \(h_*\,50/(49n)\) is not certified below \(\Omega(u_0)\). For each active order choose cuts \(a_*,b_*,c_*\), bracketing as follows,
\[
 \Omega(a_*)\le l/n,\qquad
 \Omega(b_*)\ge 50h_*/(49n),\qquad
 \Omega(c_*)\ge63h_*/(64n).
\]
The program uses tight dyadic endpoint brackets, verifies \(c_*<a_*<b_*\), \(\Omega(a_*)/\Omega(b_*)\ge.975\) and \(\Omega(a_*)\ge.029,.060\) respectively. No positive order is active in the low regime.

Off the collar \([a_*,b_*]\), use (3) with an upper bound \(d\) on \(b_n\). For \(n<0\) evaluate at \(l\). For \(n>0\) evaluate at \(h_*\) if inactive or \(u>b_*\) or \(u<c_*\), and take \(-64\) for \(c_*<u<a_*\). This uses the fact that \(b_n\) increases in frequency on **both** branches for \(n>0\). On the collar put \(d=0\) and use the derivative correction below. The displayed cuts imply \(d\le49\) in the middle and upper regimes, while \(d<12\) in the low regime.

Set \(u_R=\Omega^{-1}(\omega/n)\). Only \(u_R<u<b_*\) on the collar can cause a loss. Write
\[
 T_nh=(v(u)-v(u_R))x+(w(u)-w(u_R)).
\]
Take the square bound with factors \(Q,Q/(Q-1)\) for the two parts respectively, \(Q=8\) in the middle regime and 3 in the upper. For the low part add the loss
\[
 L\int_{a_*}^{b_*}|v'(u)x|^2\,du,\qquad
 L=Q(b_*-a_*)\frac{\sup_{[a_*,b_*]}m}{\inf_{[a_*,b_*]}(\log\Omega)'} . \tag{4}
\]
Indeed \(b_n\le1/(\log\Omega(u)-\log\Omega(u_R))\) on the positive side and Cauchy from \(u_R\) cancels \(u-u_R\). The program may restrict (4) to the retained interval in the cutoff case treated below.

For the high difference use [18-collar](18-collar.md), (2), on this slightly larger collar. Specifically \(y=\Omega_c/\Omega,\ R=n\Omega_c/\omega,\ \Omega_c=1.5,.75\). The length is at most \(.025R\). On the hexagon \(R\le1.5/.029\), \(y\ge.975(1.5/.34)>4.3\). On the triangle \(R\le.75/.060\), \(y\ge.975(.75/.34)>2.15\). Therefore the logarithmic derivative and radial metric bounds there give \(k(.025R)<.81\), with \(k=.62,2.5\) respectively. The series \(\sum_{m\ge1}(.81)^{m-1}/(m!\,m)\) is below 1.3. Thus the cost relative to the radial Dirichlet form is at most
\[
 .025\cdot1.3/(.6\cdot.975^2)<.08
\]
before multiplying by \(Q/(Q-1)\). The radial form is that of the diagonal frame in [17-deltoid](17-deltoid.md). Its bound can be localized on any radial subset and summed over all orders.

## Ends and omitted poles

If an active collar starts below \(u_0\), its upper end is below \(u_0+.04\), by (2) and the checked ratio. In this case apply the .08 radial estimate to the full output on the whole positive-side collar before splitting derivatives with factors \(Q,Q/(Q-1)\). This charges the low gradient only on the extended tail. The program's additional nonnegative low loss from the retained portion of (4) is then harmless.

The only other poles are below the cutoff. For these use (2) and (3) of 18-collar directly, with parameter 150 in the low regime and 50 otherwise. The inner collar of (2) lies entirely below the cutoff by inactivity or the omitted-order bound. For (3), \(R>4N'\) on the hexagon or \(R>N'\) on the triangle for parameter \(N'\). Thus \(y\ge175,47\) on its larger collar and this too is below the cutoff. The terms now cost at most 149 times tail mass and .026 times radial form in the low regime, 49 and .08 otherwise. For active orders the lower tail outside the collar has nonpositive multiplier. On the center tails all positive multipliers are below 149. No radial charges overlap for any single order.

With \(P\) low physical modes, the program checks \(P<650,\ \sum1/\lambda<18\). Pointwise Cauchy gives
\[
 |h_L|^2\le108|x|^2,\qquad |\nabla h_L|^2\le3900|x|^2.
\]
For the high part, \(\|h_H\|_4^2\le (3/N)D(h_H)\) by convolution and Cauchy. Indeed the shells \(k=\max(|a|,|b|,|a-b|)\) for wave indices \(a,b\) have \(6k\) points with \(3k^2/4\le\lambda\le k^2\), giving \(\sum_{\lambda>N^2}\lambda^{-2}<6/N^2\). Use factor two on each part of the tail mass. For derivative charges from the nonactive tails in the middle and upper regimes use factors \(Q,Q/(Q-1)\), so the high charges are bounded by \(\eta D(h_H)\) including the mass. Explicitly the mass costs at most \(298(3/N)10^{-5} D(h_H)\), and in the low regime use derivative factors 3 and \(3/2\) to get \(.039D(h_H)\). The combined low-gradient and low-mass charges are below \(3\cdot10^{-6}|x|^2\), since \((298\cdot108+.08\cdot8\cdot3900)\,7.3\cdot10^{-11}<3\cdot10^{-6}\).

## One remaining trace

The high gradient coefficient after these payments is
\[
 B=1-\eta-(1+Y)/N^2>0.
\]
For \(j<0\) we discard it from the matrix test. For \(j>0\) take the hexagon resonance \(\Omega=\omega/j\). Its low scaled row is \(a_R\). Let \(W\) be any upper bound on the full squared Dirichlet dual norm of \(T_j\). Use [18-hex-small](18-hex-small.md) for \(j=1,\ \omega\le.0155\) or \(j=2,\ \omega\le.03\), giving \(4.767\omega+25\omega^2\) and \(1.02/\omega\) respectively. Otherwise use the interpolants of [05-green](05-green.md) with its .0001 allowance. Since the low coordinates are orthonormal in gradient norm, the exact high dual squared norm is at most \(W-\|a_R\|^2\). Vanishing of the total trace gives
\[
 |a_R x|^2\le(W-\|a_R\|^2)D(h_H).
\]

To move this estimate over a band, subdivide the interval for \(u_R\), enclose \(W\) on each piece, and take a row \(a\) with \(\|a-a_R\|\le e\). Then
\[
 B D(h_H)\ge |ax|^2/d-e|x|^2,\qquad
 d\ge \bigl(W-(\|a\|-e)_+^2\bigr)/B+e.
\]
This is the scalar weighted Cauchy inequality, including the case of zero high trace norm. For negative characters set \(a=0,\ d=1,\ e=0\).

The matrix comparison for each piece is therefore
\[
 A=D_0-G+ a^ta/d-eI>0,\qquad
 (D_0)_{ii}=1-.00006-(1+F(1))/\lambda_i .
 \tag{5}
\]
Here \(G\) is a signed sum of outer products approximating
\[
 \sum_{c,n}\int_{\rm retained}(F(d_n)-F(1))v^tv\,m\,du+
 \sum_{\rm active}L\int_{\rm retained\ collar}(v')^tv'\,du ,
 \tag{6}
\]
where the first sum uses the retained orders, and \(d_n\) denotes the multiplier envelope in (3). Use (3) with the baseline 1 on unretained orders. Charging \(F(1)\|h_L\|^2\) globally, including the omitted tails, only weakens the bound. The diagonal reserve .00006 covers the low tails and quadrature and rounding errors below. For \(x=0\) retain the original \(BD(h_H)\) to conclude strictness unless the output vanishes.

## Analytic error bounds

Use universal bounds \(N\le32,\ P<650\). Represent \(P\) also as a point in the plane where unambiguous. For \(d>0\), sum \(e^{-d|n|}\) over the allowed position orders of 20-position. The sum times \(d\) is
\[
 d\cosh(2d)/\sinh(3d)\le1/2
 \quad\text{or}\quad
 d\cosh(d/2)/\sinh(3d/2)\le2/3
\]
by the power series coefficient comparisons. These sums give two estimates.

* At real \(u\), shifting angle by \(i\sigma t\), \(|\sigma|=.3\), gives \(|\Im(\xi\cdot P)|\le |\xi|\,2\sqrt3\,|\sigma|/(1-|\sigma|)\) using \(\sinh(\sigma x)\operatorname{sech} x\le2\sigma x\exp(-(1-\sigma)x)\) for \(0\le\sigma<1\). The two complex continuations of \(P_x\pm iP_y\) use opposite indices, so the phase estimate follows by averaging with coefficients of modulus \(|\xi|/2\). Use the \(M_\theta\)-point angular trapezoid with \((M_\theta-24)t\ge360,\ |n|\le24\). Summing aliases at multiples of \(M_\theta\) by contour shift costs less than \(10^{-22}\) in row norm since \(2\sqrt{12\cdot18}\exp(48-108)/(1-\exp(-108))<10^{-22}\).
* For real angle and \(|\Im u|\le.05\) the phase derivative has magnitude below \(3.7|\xi|\). Indeed \(|\sinh w/\cosh^2w|\le2.1\exp(-\Re w)\) on the sector \(|\arg w|\le.05\). For \(\Re w\le10\) use \(|\sin\Im w|/\cosh\Re w\le .051\Re w/\cosh\Re w\) to bound the denominator and \(|\sinh w|\le\cosh\Re w\). For larger arguments use exponentials. Apply the same two sums with \(d=\Re t\). Hence the complex row norm is at most \(15\exp(3.7N|\Im u|)\).

Interpolate each row in \(u\) at the 40 Chebyshev roots on panels of length .06. The Bernstein ellipse of parameter 3 has imaginary radius .04, giving norm below 1800. The real-interval interpolation error is below \(10^{-14}\) and its derivative below \(10^{-9}\). Indeed the coefficient bound \(3600\cdot3^{-k}\) follows from Laurent expansion on the ellipse, and the aliased errors starting at \(k=40\) have factors at most 2 and \(2k^2/.03\), respectively, using \(|T'_k|\le k^2\).

For integration we use the 100-point Fejér rule at Chebyshev roots on each panel or piece thereof. We give analytic bounds for the **exact** integrand of (6) before approximating the rows. On a Bernstein ellipse of parameter 1.55 the real extension is below .003, and the imaginary radius below .0136.

Here are details for the theta functions on this ellipse. The real logarithmic derivative of \(\Omega\) lies in \([0,1.5]\). Indeed \(A(s)=-s\,d\log\vartheta_3(e^{-s})/ds\) is nonnegative and \(A(s)+A(\pi^2/s)=1/2\). The logarithmic derivative is \(3A(s)-A(3s)\) for the hexagon and \((3-4v)A(s)+(4v-1)A(3s)\), \(v=z/(1+z)\in[1/2,3/4]\), for the triangle.

At each real part choose the theta representations with real base arguments \(x\ge\pi/2\) (use Poisson for both when \(s<\pi/2\) on the real axis, withdrawing elementary square-root factors). On the vertical segment each resulting sum \(D=\vartheta_3(\exp(-x e^{\pm i\Im u}))\) satisfies
\[
 |D'|<.70,\qquad |D''|<2.05,\qquad |D|>.99 .
\]
Indeed \(2\sum_{k\ge1}(k^2x)^j\exp(-.999k^2x)<.70,1.35\) for \(j=1,2\), using the maximum of the first term and summing the decreasing tail from \(k=2\) at \(x=\pi/2\). Integrate vertically for the last inequality. Thus \(|(\log D)'|<.71\), \(|(\log D)''|<2.6\). The elementary prefactors of the two sums have the same log derivative. Hence \(|(\log z)'|<2.84\), \(|\arg z|<.039,\ |z|<3.13\) and \(|v(1-v)|<.251\) on the segment. In particular \(v\) moves by less than .010. In the triangle formula the second log derivative of \(\Omega\) is
\[
 (1-4v)(\log b)''+(4v-3)(\log a)''
 -8v(1-v)((\log b)'-(\log a)')^2.
\]
This and the simpler hexagon formula give \(|(\log\Omega)''|<11\), whence \(|(\log\Omega)'|<1.66\) and \(|\Omega''|<15\Omega(\Re u)\). These estimates also give \(|m|<500\) directly from (2), using \(\Omega(\Re u)>.029\).

Consequently \(\Re\Omega\) on the ellipse lies between .993 and 1.007 times the respective minimum and maximum on the real piece. Use the real extension with logarithmic slope 1.5 and integrate the second derivative vertically, since the first-order displacement has zero real part. In each rational branch of (3) with \(n>0\) only the denominator \(n\Omega/\omega_*-(1+1/Y)\) needs checking, with \(\omega_*=h_*\). On the positive branch \(n\Omega/h_*\ge50/49\), and \(Y\ge90\) except in the low regime where the stronger ratio \(n\Omega/h_*\ge1+1/12\) applies. On the negative rational branch \(n\Omega/h_*\le63/64+10^{-6}\) by the verified cut brackets. Thus \(|F(d_n)-F(1)|<1000\) throughout. At internal cuts take one analytic extension per side.

The row bound gives \(\|v\|<80\) and \(\|v'\|<30000\) on this ellipse, the second by Cauchy on circles of radius .01. A Fejér average is positive and exact through degree 99, so its error is at most
\[
 4(1.55)^{-100}/(1-1/1.55)
\]
times the supremum norm there by the Chebyshev tail. The program checks positivity of the weights and uses \(1-2\sum_{k=1}^{49}\cos(2k\theta)/(4k^2-1)\) divided by 100 at the points \(\theta=(2i+1)\pi/200\), which integrates every indicated Chebyshev mode by discrete orthogonality. The sum of interval lengths over all retained orders is below 90. The length sum weighted by the derivative coefficient in (4) is below .002 by the weight checks below. Thus the total operator error is below \(10^{-6}\).

## Grid arithmetic and row errors

Use signed 128-bit products, 64-bit storage, \(S=2^{50}\) and inclusive integer intervals in units of \(1/S\). The primitive functions through the trigonometric terms use the arithmetic of [20-trace-integer](20-trace-integer.md), including its initial \(\pi/2\) enclosure, degree-17 exponential after reduction by 64 and sine and cosine through degrees 21 and 20 at absolute argument at most one. Explicit checks and undefined-behavior sanitization guard the integer range. In the theta sums stop at nine terms or before \(k^2x>36\). On \(x>.5\) the omitted absolute errors in the sum and its derivative are below 1 and 30 units by geometric tails. Inverse proposals use monotonicity of \(\Omega\) with both bracket ends checked. Their distance from the requested cut in \(u\) is below \(2\cdot10^{-7}\), giving the allowance at the negative clip.

For angular sampling the stored coefficients are dyadic midpoints of the intervals in 20-position, using the signs \(2\sqrt3/n\) on the hexagon and \(-\sqrt3/n\) on the triangle before the sech factor. The omitted tail beyond \(|n|t>36\) costs below \(10^{-15}\). For \(t<1\) sum geometrically using \(1/|n|\le t/36\) and the step 6 or 3 in each sign. For \(1\le t<15.81\) the omitted indices have \(|n|\ge5\) on the hexagon and \(|n|\ge4\) on the triangle, again allowing a geometric bound. The code tests a sum of interval diameters below 16000 grid units, and coefficient absolute sum below 10.

The radix-two forward transform recovers \(P_x+iP_y\) about the polygon center. Each twiddle has absolute error below 128 units by the root checks and a rounded complex product costs at most two additional units. At a fixed output, each original input appears once in its butterfly tree, multiplied by at most 17 twiddles. Each addition is exact. Thus a position error bound in grid units, including the coefficient error, is
\[
 16002+1.001(10\cdot17\cdot128+2M_\theta).
\]
This follows by telescoping product errors with \((1+128/S)^{17}<1.001\) and counting rounding errors at the \(M_\theta-1\) internal nodes. On integral panels \(M_\theta\le8192\), so the displacement is below \(5\cdot10^{-11}\). On all extra trace panels \(M_\theta\le131072\), giving \(2.7\cdot10^{-10}\).

For a sharper extra-panel bound replace \(M_\theta\) in the tree count by \(17\cdot2900\). Indeed these panels are hexagonal, \(u\ge-5.46\), so at most \(2+12/t<2900\) inputs can be nonzero. Only nodes above a nonzero input can have nonzero rounding errors. This gives displacement below \(1.24\cdot10^{-10}\) there.

For each angle take the two phase coordinates \(x,(\sqrt3 y-x)/2\) of the computed position and add \(2\pi/3\) to each on the triangle. Each unit exponential of these phases and the boundary rotation has total rounding error below 1024 units by test. Taking powers by successive complex multiplication thus costs below \(1100(k+l)\) units, apart from the position error already bounded. Here \(k+l\le2\sqrt\lambda\). The test uses a half mesh on the hexagon by inversion and matching parity, the full mesh on the triangle. The angular sums themselves use integer products with a floor after division. Their errors after physical scaling are bounded in row norm by
\[
 \sqrt{12P}\,(\text{displacement}+4000/S)+
 300\sqrt P/S .
\]
The first term includes the angular roots and the extra boundary rotation (for the latter \(\sqrt\lambda\ge\sqrt3\), and the roots cost at most 128 units). The second term allows the checked scale diameters of 128, multiplication and division floors. Thus sample errors are below \(5\cdot10^{-9}\) on integration panels and \(1.2\cdot10^{-8}\) on extra panels.

For the degree-39 interpolant the real-interval sample error grows by at most \(\sqrt{80}\) by cosine orthogonality. The derivative of this error is bounded by \(39^2/.03\) times the same bound by Markov applied to scalar projections. Forming the stored coefficients from samples costs less than \(3\cdot10^{-10}\) in the sum of coefficient error norms by the 10-unit transform weight check, 40 inputs of norm at most 15 and one vector floor per coefficient. The same Markov factor suffices for differentiation.

On full panels the precomputed evaluation weights have widths below 160 units. At other arguments of the stored polynomial, clip the normalized abscissa to \([-1,1]\), enclosing the exact point with diameter at most 1024 units. The resulting displacement in \(u\) is below \(3\cdot10^{-14}\). For this displacement alone compare the exact analytic profile at the exact point and at the midpoint used, with derivative and second derivative bounds 6000 and \(10^6\) by Cauchy on circles of radius .01. At the midpoint the floors in the value recurrence perturb \(T_k\) by at most \(2k^2\) units, since an error propagated for \(i\) steps has multiplier at most \(i+1\) by the sine quotient for the second-kind Chebyshev polynomial. Likewise the derivative recurrence has per-step error at most \(2+4\cdot39^2\) units including the preceding value errors. Its accumulated error is at most \(800(2+4\cdot39^2)\) units, then divided by .03. The stored coefficients are tested below 31 in norm. These estimates include the final vector floors with room to spare and give
\[
 \|v-v_{\rm stored}\|<7\cdot10^{-8},\qquad
 \|v'-v'_{\rm stored}\|<.003
\]
at integration queries, including the analytic interpolation errors. At trace queries including the extra panels the value error is below \(1.3\cdot10^{-7}\).

For each quadrature summand replace the signed scalar weight by its interval upper endpoint **before** replacing the row. This only increases the loss matrix in semidefinite order. The tests bound the sums of absolute weights for ordinary and derivative terms by 12 and .002, and the corresponding sums multiplied by stored row norms by 10 and .005. Hence replacing rows costs at most
\[
 20(7\cdot10^{-8})+12(7\cdot10^{-8})^2+
 .010(.003)+.002(.003)^2 <.000033 .
\]
Together with the integration and tail allowances this fits within the reserve in (5).

## Moving rank and a codimension-one test

For each secondary trace interval take the midpoint row and the maximum, over intersecting panels, of
\[
 \frac{\operatorname{length}}{2\cdot.03}
 \sum_{k=1}^{39} k^2\|v_k\|
\]
with stored Chebyshev coefficients \(v_k\), allowing two extra units in the length. Add \(5\cdot10^{-7}\) to cover value errors, panel transitions and grid floors. Indeed the band meets at most two panels in \(u_R\). These frequencies give \(t<.6\) on the resonant hexagon by (2), and \((\log\Omega)'>.98\) there by using the transformed expression, bounding the contribution of the denominator by \(3A(\pi^2/(2t))<.014\). Every positive-character band has relative width below .016. Crossing one boundary costs two value errors in addition to one at the far endpoint. A midpoint outside a closed panel by at most one grid unit can equally use its projection to the panel. The allowance covers the resulting tiny shift. Use this bound as \(e\) after subdivision to at most \(1/12000\).

In the Green lookup, \(T=(\pi/2)\exp(-u_R)\). The program intersects the whole enclosure with the panel endpoints read from the [05-green](05-green.md) output, checking coverage and exact adjacency. Interval cosine transformation of the data gives the degree-17 coefficients. At a normalized argument with diameter \(d_*\) in grid units the rounded midpoint recurrence for degree \(k\) is widened by \(k^2(d_*+3)\) units, using the same recurrence bound and \(|T_k'|\le k^2\). Add the .0001 interpolation allowance. For the small-frequency formulas evaluate directly on the frequency band.

Separate the first physical eigenvalue (one mode in a character) from all remaining modes. For one band, let \(a_0\) be a reference row among the secondary pieces, \(\delta=\max\|a-a_0\|\), \(c=\max d+\lfloor .05 S\rfloor/S\). Then
\[
 a^ta/d\ \ge\ a_0^ta_0/c-\delta^2 S/\lfloor.05 S\rfloor\,I.
\]
Let \(J\) denote the subspace with first coordinate zero. To show \(A|_J\ge m_* I\) with \(m_*=\lfloor.04S\rfloor/S\), restrict all vectors and matrices to \(J\) and put
\[
 D_1=D_0-(m_*+\lfloor S/12000\rfloor/S+\delta^2 S/\lfloor.05 S\rfloor)I .
\]
Use dyadic downward endpoints here, rounding .04 and \(1/12000\) down by at most a unit each as in the implementation. Equivalently the target margin is the dyadic floor of .04, and \(e\) was already tested at most the floor of \(1/12000\). The program checks \(D_1>.1I\) and, for the sum \(G_+\) of positive-weight terms only,
\[
 \operatorname{tr}\big((D_1+a_0^ta_0/c)^{-1}G_+\big)<1.
\]
This suffices by positivity and congruence. The routine qtrace upper rounds \(U=D_1^{-1}\) entrywise, which increases the inverse after the rank-one update. For each positive outer product of a row \(v\) the trace factor before its scalar weight is
\[
 vUv^t-\frac{(vUa_0^t)^2}{c+a_0Ua_0^t}.
\]
The 1024-unit allowances cover each numerator dot product before squaring, since the intervening vector floors cost \(\sqrt P\) units in norm, \(\|v\|\le16\), \(\|a_0\|\le4\), plus one final floor. Similarly the denominator takes 256 units.

Finally use any witness \(x\) with first coordinate one. If \(\Pi\) is projection to \(J\), a sufficient test is
\[
 x^tAx>\|\Pi Ax\|^2/m_*,\qquad m_*=\lfloor.04 S\rfloor/S .
\]
This follows by completing the square on \(J\). The program proposes \(x_0\) by a short conjugate-gradient iteration with a cheaper matrix product using only one in five radial nodes. Nothing about convergence is needed. In the actual test use the full products at \(x_0\) and \(y=\Pi a_0^t\), then take \(x=x_0+c_* y\) with a piece-dependent dyadic scalar \(|c_*|<2\) suggested by the two products. For negative characters the correction is zero.

Each full Gram product has norm error below \(3\cdot10^{-9}\). For each of at most 150000 rows of norm at most 16, the inner dot and weight multiplication floors together cost \(1+|w|\) units for signed weight \(w\), with absolute weight sum below 13. Then there is one final vector floor. The rank product costs fewer than 5000 units by \(d>.001\), \(\|a\|<4\). The diagonal products add at most \(2\sqrt P\). Combining the products and flooring the vector sum still costs below \(10^{-7}\), including the effect of flooring \(x\) by \(\sqrt P\) units since (5) has norm below 17000 by the same bounds. The tested vector has norm below eight, so allowance .000002 suffices in the scalar energy including the last dot. The routine gap applies both allowances with an upward-rounded squared residual penalty. A failed trial may prompt subdivision. A leaf must pass both strict comparisons for every secondary piece.

## Reproduction and status

Generate the default 82-panel data by the instructions in [05-green-integer](05-green-integer.md), using the interpolation statement of [05-green](05-green.md). The remaining calculations in [20-physical.cpp](../experiments/20-physical.cpp) are integer only. From the repository root with a fresh temporary directory in the variable tmp and the table saved as green.txt there, run

    clang++ -std=c++20 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/20-physical.cpp -o "$tmp/physical"
    for p in 1 3 2 -1 -2
    do
      "$tmp/physical" "$p" < "$tmp/green.txt" > "$tmp/log-$p" || exit 1
      tail -1 "$tmp/log-$p"
    done

Require normal exit and the success line for every part. No inverse or matrix library is involved. Endpoints are integers divided by 100000. Part 1 is \(j=1,\ N=32\) from .028 through .32, part 3 is \(j=1,\ N=20\) from .005 through .028, part 2 is \(j=2,\ N=20\) and negative parts use \(j\) equal to the part number with \(N=16\). Adjacent bands share an endpoint and each split checks both children.

I ran all five parts under Apple Clang 16.0.0 with UBSan and the default integer Green table. The source SHA-256 was `9b7c920f2ddf50a6b8853ee0ee588df12f6b17713e9dd8695f137a5184517147` and the table SHA-256 was `64faede4353e935acc8c3522ff0591bb706621f2c3842441a28b7c5a896a5b7a`. All comparisons exited successfully, totaling about 940 CPU seconds. Subsequent removal of trailing whitespace changed the source SHA-256 to `a0f50eb1e161c09bbf5dc92b99e3c442f0048a7447c84ee74513ac83f439dab2`. Here the score is after both residual allowances. Only accepted leaves count.

| Part | Accepted bands | Score above | Trace below |
|---|---:|---:|---:|
| 1 | 532 | .00131 | .189 |
| 3 | 129 | .000002 | .000001 |
| 2 | 566 | .00110 | .265 |
| −1 | 453 | .00649 | .911 |
| −2 | 447 | .00646 | .059 |

Part 3 subdivided four trial bands between .01465 and .0155. Thus the negative scores printed on those parent bands do not enter the final test. This is a finite comparison conditional on the orbit formulas, collar and trace estimates and arithmetic analysis above. It makes no claim about the nonzero-phase problem.
