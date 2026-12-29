# [1970-6](../../../catalog/1970/1970-6.json) · A quantitative interval below the critical phase

29 December 2026. **Candidate computer-assisted proof for review.** In the normalization of [18-critical](18-critical.md), the equal triangular triple on its basic torus admits a smooth negative harmonic test at
\[
                \omega=1/500,\qquad .567\le\phi\le.56714 .         \tag{1}
\]
The upper endpoint lies in the regime of [18-hex-low](18-hex-low.md) at its lower end, giving the explicit upper bound .567 radians on the first transition. Indeed \(.567<\arctan C_*<.56714\) by elementary sine and cosine bounds. This neither locates the transition nor proves monotonicity. It does not use the asymptotic sign of [20-onset](20-onset.md).

The proof uses the elementary quadratures and vertex scales in [20-band-kernel](20-band-kernel.md), with its two commands for [20-band-green.cpp](../experiments/20-band-green.cpp) and [20-band.py](../experiments/20-band.py). All index norms and inner products below use area average. Use the character \(h(\zeta x)=\zeta h(x)\), hence allowed resonant orders \(1\bmod3\) on the hexagon and \(2\bmod3\) on each triangle. Write \(D(h)=\|\nabla h\|^2,\ Q(h)=D(h)-\|h\|^2\) and \(J_0=iL^{-1}\) on functions of zero orbit mean, where \(L\) is transport. In this character all orbit means vanish.

## The three constraints

Use the real constants \(d,k,l,\kappa,C,B_0,T_0,T,\epsilon,a,b\) of 20-band-kernel. Write
\[
 D_*=\pi^2/12-\pi d/12,\quad J=4\pi/9+d/3,\quad
 B_r=2+6/(\pi J),\quad A_p=2\tan\phi/B_r,\quad L_0=\pi/d .
\]
Take \(p=P-i A_p R\) with the first spatial harmonics of 18-critical and \(Z=L^{-1}p\). The rows \(\mathcal T=(A,B,D')^t\) are \(a_\omega,i b_\omega,a_\omega^c-a_\omega\). Vanishing of all three imposes the first true hexagonal trace and makes each of the six truncated edge integrals \(I_{j,\pm}\) zero, by the character. This last condition will allow the remaining traces to be corrected with very small energy.

Let \(N=256\). Use span of the phase indices as in (13) of 18-critical. Let \(S_N\) vanish on the zero and first shells, multiply spatial waves of squared length \(\Lambda>1\) through span \(N\) by \(1/(\Lambda-1)\), and use \(1/\Lambda\) beyond that span. Write \(z\) for the projection of \(iZ\) to span \(\le N\). With adjoints in area mean put
\[
 M=\mathcal T S_N\mathcal T^*,\qquad
 M\lambda=\mathcal T p/\omega-\mathcal T S_N z,\qquad
 U=S_N(z+\mathcal T^*\lambda),\qquad h_0=p-\omega U .
\]
The following bounds are used below,
\[
\begin{gathered}
 |\lambda_1|\le.588,\quad |\lambda_2|\le.231,\quad
 |\lambda_3|\le10^{-6},\quad |\lambda_2|b+|\lambda_3|a<.032\omega,\\
 \|U\|_2<1.825,\qquad \|U\|_4<11.4,\qquad D(U_{>N})\le1200,\\
 Q(U)-2\Re\langle iZ,U\rangle+
          \langle p,J_0p\rangle/\omega-\|Z\|_2^2<- .43+.019.     \tag{2}
\end{gathered}
\]
In particular \(M\) is invertible and \(\mathcal T h_0=0\). We give the computation before correcting the remaining zeros.

### Interval computation of (2)

The starting Green matrix is given by 20-band-kernel. In its leading \(2\times2\) block subtract the first spatial shell and on the remaining finite waves add the multiplier difference \(1/(\Lambda(\Lambda-1))\). Write the result as
\[
       \begin{pmatrix} g_a/\omega+E&H\\ H&g_b/\omega+F\end{pmatrix},
 \qquad g_a=\frac{2D_* L_0^2}{3l},\qquad g_b=\frac{2\pi lJ}3 .
\]
Here \(E\) includes the homogeneous remainder of the companion note. All entries are real. Reflection across the first covector direction swaps the other two phases, reverses flow time, and fixes the perpendicular section through the midpoint of the positive edge of label zero. The edge signs are preserved and labels are negated modulo three. Thus reflecting the argument and conjugating the function takes each row to minus its conjugate. Both \(p\) and \(iZ\) transform to their negatives under this operation.

For the finite waves one may replace \(A\) by the full straight angular integral \(A_T\) to error \(10^{-17}\) per wave. Indeed first use the estimate of 20-band-kernel, then note that angular weights cancel on opposite rays at each vertex, so the extra integral of any constant there cancels, and the remaining displacement has exponentially small integral. Thus \(D'\) vanishes to this accuracy on the low waves.

Here is the Fourier recurrence used in the integer calculation. Define \(v=\alpha_{j+1}-\pi\) as in 18-critical. Let \(A_m,B_m\) denote the signed angular and averaged radial integrals on a **single circle**, tested on \(e^{imv}\), including \(ia,ib\) in dimensionless time but omitting \(\bar e_j\). In this paragraph \(i\) denotes the imaginary unit. Write \(\rho=\pi\epsilon/2,\ X=\epsilon\phi,\ K=\rho/\sinh\rho\). For \(h=\pm1\),
\[
 \begin{split}
 A_0&=0,\quad B_0^{\rm row}=i/3,\\
 A_h&=-\frac{h L_0}{3\cosh\rho}\exp(ih\phi+hX),\\
 B_h&=-\frac{e^{ih\phi}}{3d}
            \left(l K e^{hX}+l/2-h k d\right).
 \end{split}
\]
These formulas ignore exponentially small terms bounded below. To derive them use, for signed \(x=\kappa t\) on the arc of sign \(s\),
\[
 \cos(v-\phi)=\frac{l\sinh x}{\cosh x-sk},\qquad
 k+\sin(v-\phi)=\frac{s l^2}{\cosh x-sk}.
\]
For \(\theta=\pi/2-s\phi\), the sine and cosine series on \(x>0\) give
\[
\begin{aligned}
 \int_0^\infty\frac{\cos(\epsilon x)}{\cosh x-\cos\theta}dx
 &=\frac{\pi\sinh(\epsilon(\pi-\theta))}{l\sinh(\pi\epsilon)},\\
 \int_0^\infty\sin(\epsilon x)
      \left(\frac{\sinh x}{\cosh x-\cos\theta}-1\right)dx
 &=\frac{\pi\cosh(\epsilon(\pi-\theta))}{\sinh(\pi\epsilon)}-1/\epsilon.
\end{aligned}
\]
Indeed expand in \(e^{-x}\) and use the cosine coefficients of \(\cosh(\epsilon(\pi-\theta))\) on \(0\le\theta\le\pi\), differentiating on the interior for the first identity. The geometric partial sums are bounded on \(0<x<1\) at the indicated \(\theta\), and have exponential tails on \(x>1\). Restore the constant or sign terms by integrating to \(T/\epsilon\). The omitted analytic tails cost \(<10^{-100}\).

Let \(\tau_h=-e^{2ih\phi}\), \(p_r=(1-\tau_h^r)/(1-\tau_h)\), and \(C_m=A_m\) or \(B_m\). Integrating the derivative of \(e^{i(\omega t+h j v)}\) and using \(\dot v=-d(k+\sin(v-\phi))\) gives
\[
 C_{h n}=C_0+(C_h-C_0)p_n+
   \sum_{j=1}^{n-1}\frac{p_{n-j}}{j}
   \left[2i e^{ih\phi}\epsilon l C_{h j}
    -\mathbf1_{B}4i b l e^{ih\phi}
                    (e^{iT}-e^{-iT}\tau_h^j)\right].
\]
This is the solved recurrence for the first differences with constant multiplier \(\tau_h\). The boundary values at the finite cuts differ from their vertex evaluations by at most \(10^4e^{-T/\epsilon}\), and \(|p_r|\le1/l\), so the accumulated error through span 256 is below \(10^{-90}\) by the product \(\prod_{j\le256}(1+2\epsilon/j)\).

On the spatial wave \((-1)^{\sum m_j}\exp(i\sum m_j\alpha_j)\) the entire row is
\[
 \sum_j \bar e_j \tau_+^{m_{j-1}} C_{m_{j+1}-m_{j-1}} .
\]
The \(iZ\) coefficient in this signed convention is \(2(-1/n+i A_p/|n|)/3\) on \((n,0,0)\) and zero on distinct-index representatives. Cyclic rotation gives the other axes. In particular
\[
 Ap=L_0\frac{\cosh X+2d A_p\sinh X}{\cosh\rho},
 \qquad Bp=l K(\sinh X/d+2 A_p\cosh X)
\]
to the stated accuracy. Use all signed representatives of 18-critical (13), multiplying by three for rotation. There are \(<2\cdot10^5\) waves and individual row coefficients have modulus below 100 (also immediate from the recurrence using \(|p_r|\le1/l\) and the harmonic sum below 7). Thus the finite-row approximation errors in all matrix entries and forcing terms after division by \(\omega\) where needed are \(<10^{-8}\).

Write \(l_0=(L_0/g_a,2l A_p/g_b)^t,\ M_0=\operatorname{diag}(g_a,g_b)/\omega,\ E_0=M_{1:2,1:2}-M_0\), and \(r=(\mathcal T p/\omega-\mathcal T S_N z)_{1:2}-M_0 l_0\). With \(P_1,Q_1\) the two diagonal entries of this block, the integer program bounds
\[
 3000<P_1<3100,\quad 1450<Q_1<1500,\quad |H|<3,\qquad
 |(r-E_0 l_0)_j|<6 .
\]
The third diagonal lies between 10000 and 16000 by 20-band-kernel, and the other two entries in its row have modulus at most .012. The third forcing is below \(10^{-8}\). Substitution into the last equation and the two-dimensional inverse proves \(|\lambda_3|<10^{-6}\), with a change in either of the other components \(<10^{-7}\) from ignoring this equation and the finite-wave errors. These are included in the program. More explicitly the block inverse has norm \(<1/1400\), the uncoupled solution has norm \(<.7\), and the Schur denominator exceeds 9900. These first give \(1.3\cdot10^{-6}\) for the third component, sufficient to control the first two. Substituting their bounds then gives \((.012(.588+.231)+10^{-8})/9900<10^{-6}\).

Since \(Q(U)\le\langle U,S_N^{-1}U\rangle\) on the projected space, the left side of (2) with \(z\) in place of \(iZ\) is at most
\[
 \frac{\mu}{\omega}+2l_0^t r-l_0^t E_0 l_0+
 (r-E_0 l_0)^t(\lambda_{1:2}-l_0)-
 \langle z,S_Nz\rangle-\|Z\|^2+10^{-5},
 \quad
 \mu=l\left(\frac{3}{2D_*}-2-\frac{4 k^2}{l^2 B_r}\right).
\]
This follows by expanding \(\lambda^t M\lambda\) and using 18-critical for \(\langle p,J_0p\rangle\) and \(\|Z\|^2\). The allowance covers the third component and finite-wave errors. The program gives an upper bound below \(-.43\). The omitted \(iZ\) tail costs at most \(2\sqrt{1200}\sqrt{8(1+A_p^2)/(9N^3)}<.019\) by the signed axis coefficients and weighted Cauchy.

Indeed \(D(U_{>N})\le\lambda^t M\lambda<1200\) by dropping all low nonnegative terms. The low coefficients of \(U\) are the conjugate row combination plus \(z\), divided by \(\Lambda-1\). Their squared \(L^2\) norm plus \(4\cdot1200/(3N^2)\) gives the claimed \(L^2\) bound. Their \(L^4\) norm is at most the geometric mean of their \(L^2\) norm and the sum of absolute coefficients. The high \(L^4\) norm is bounded by
\((16/(3N^2))^{1/4}\sqrt{1200}\)
by Fourier convolution and \(\sum_{\operatorname{span}>N}\Lambda^{-2}\le16/(3N^2)\). These follow by counting \(6j\) waves at span \(j\), with \(\Lambda\ge 3j^2/4\). The program verifies these inequalities with slack \(>10^{-5}\) on the norms for the finite-wave errors.


The computation uses the outward integer intervals in 16-diagonal, in units \(10^{-36}\). The \(\pi\) enclosure follows from 32 terms of Machin's formula, using alternating remainders. The trigonometric series use degree 36 or 37 at absolute argument below .6, with a one-unit remainder. For \(K\) use the reciprocal of \(1+\rho^2/6\) plus a remainder **in the denominator** between zero and \(4\cdot10^{-12}\), by the positive series. In the signed powers, evaluate the phase at midpoint and enlarge each coordinate by \(2|j|\cdot.00007\) by differentiation. Diagnostic decimals are not used in any comparison.

## Imposing all higher traces

We give details because merely zeroing the first few poles would not suffice. Put \(q_*=C e^{-M_t}\) where \(M_t=T/\epsilon\), and \(q_0=C e^{-T_0/\epsilon}\). Here \(q_*<e^{-760}\), \(q_0>e^{-192}\). Near a vertex the two straight charges from \(B,D'\) start at radii \(q_*(1+O(q_*))\), with relative error below \(5q_*\) by the explicit radius. On each of its four rays they give in \(h_0\) a logarithmic potential with density in \(dr/r\) bounded by \(.24\omega^2\) for \(r\le e^{200}q_*\). Indeed the kernel factor is \(B_0\), the coefficient is bounded by \(\omega\cdot.032\omega\) by (2), and the dimensionless time density is within \(10^{-10}\) of one there.

All remaining terms on the disk \(|z|\le e^{110}q_*\) in local physical coordinates have gradient bounded by \(e^{-150}/q_*\). For this estimate use total absolute row masses \(<10^4\), distance at least \(e^{200}q_*/2\) from omitted straight sources and \(q_0/2\) from the first turn, and the logarithmic derivative with the bounded smooth part of 20-band-kernel. The added spatial polynomials through span 256 have gradient \(<10^{15}\) by coefficient count, the mass bound and \(\Lambda\ge1\) on nonconstant modes. The same estimates imply a convenient global crude bound. On annuli of radii \(r\le .01\), and on compact portions away from these disks taking \(r=.01\), use
\[
 |h_0|\le10^9,\qquad |h_0(x)-h_0(y)|\le10^{12}(|x-y|/r)^{1/2}
                       \quad (|x-y|\le r/4) .                     \tag{3}
\]
Here one may take \(r\) equal to distance of \(x\) to its nearest vertex capped at .01. For clarity, the crude polynomial bound can be reduced in (3) by using only the finite **difference** from the full Green kernel. Each row coefficient is \(<10^4\), and \(\sum_{\Lambda>1}|\xi|/(\Lambda(\Lambda-1))<100\) by shell counting. The finite \(iZ\) terms have total gradient \(<10^4\) by their axis formula. The first shell correction also costs \(<10^6\). Choose the arbitrary additive Green constant so the smooth remainder in the lattice series vanishes at zero. On each unit dimensionless time interval the ball-length bound \(10^3 u\) in 20-band-kernel gives log convolution bounded by \(10^3\) after removing the constant log in the rescaled singular part, by integrating lengths of balls of radii \(e^{-s}\). The absolute constant logs needed are \(<10^3\). On comparable pieces splitting at twice the relative displacement \(v\) and summing doubled annuli gives a log change in integral \(<10^6\sqrt v\), by \(v(1+|\log v|)\le2\sqrt v\). Else use the derivative away from the arc. For the first bound one may count \(2\cdot10^4\) unit pieces and multiply by \(B_0\omega\), likewise for the second bound. These give (3) with room.

### Inner constant cutoff

Write \(H(z)=h_0(z)-h_0(0)\) at each vertex. For \(|z|\le(1+5q_*)q_*\) one has
\[
 |H|\le2\omega^2,\qquad
 |\nabla H|\le 2\omega^2/q_*\quad (|z|\le q_*/2).
\]
For the value, each ray costs at most \(2\cdot.24\omega^2\). Indeed the integral of \(-\log(1-|z|/r)\) from \(r=|z|\) to infinity in \(dr/r\) is \(\pi^2/6\), and if the lower limit is slightly smaller the extra interval costs below .01 by integrability at the endpoint. This dominates absolute log changes by the triangle inequality. For the derivative integrate \(1/(r-|z|)\) instead, obtaining less than \(1.5/q_*\) per ray before the density factor.

Change \(H\) only inside radius \(r_0=q_*/2\). With \(s=\log(r_0/r)\) on \(0\le s\le2\), replace it by
\[
 (1-s/2)H(r_0 e^{i\theta})+(1-|s-1|)\,W(\theta)
\]
and set it to zero farther in. At each of the four ray angles choose \(W\) so that along the straight arc from its truncation endpoint **toward the vertex**, the integral of the modified difference from the vertex value with its own time weight is zero. This means the originally omitted infinite part of the critical ray, after subtracting the vertex constant. On \(r_0\le r\le r_{\rm cut}\) the unchanged part costs at most \(2\omega^2\cdot.70/\kappa\). The first term in the display costs at most \(2.01\omega^2/\kappa\); the triangular coefficient of \(W\) integrates in modulus to at least \(.99/\kappa\), by the density bound and phase variation below .006. Thus \(|W|\le4\omega^2\). Interpolate linearly in angle on the four sectors. Since their widths are at least \(\pi/3\), \(|W'|\le8\omega^2\). The modification has squared gradient norm at most \(230\omega^4\) on the torus. Indeed the new log-radius and angle derivatives are bounded by \(5\omega^2,9\omega^2\) and the old gradient on the disk was bounded above. Apply the triangle inequality in gradient norm, using \(3\cdot 4\pi/V\) as the log-cylinder measure for the new part. Rotation preserves the construction. All three row values are unchanged.

### Bounds per turn

Take any remaining allowed resonance in a cell with \(m\) visits and denote \(q_n=C\exp(-\pi n/(m\epsilon))\). First suppose \(q_n=q_*\), the hexagonal order 4 or either triangular order 2. At each section the critical integral on the two adjacent halves of the full edge is zero with the phase measured from that section. The true resonance is therefore bounded by the sum of the differences from straight half-edges, multiplied by their actual section phases. Half-time endpoint errors are negligible by the companion estimates. In the inner region, writing \(s\ge0\) for dimensionless time from the turn toward the midpoint, we may compare
\[
           z=q_*(u e^s+u'e^{-s}),\qquad z'=q_*u e^s                \tag{4}
\]
for \(0\le s\le100\), with \(u,u'\) the unit tangents bounding the sector. Both norms are at least \(q_*\) so the cutoff does not intervene. The errors in the positions relative to their radii are below \(10^{-120}\) by the chart and the section-time matching of 20-band-kernel. Thus the error in the half-time integral is \(<10^{-12}\) by (3), also after accounting for endpoints. For \(s>100\), compare directly at equal section time by relative error \(\le10^{24}e^{-2s}\), using the exact critical radial formula and the same companion estimates. The integrated error is \(<10^{-12}\) by (3).

For each ray of sources in the local potential, the absolute log difference between (4) integrated in \(ds\,dr/r\) is below 16. Here is an explicit bound. Rescale by \(q_*\), put \(r/q_*=e^y\) with \(y\ge-.001\), and take one source direction \(v\). With \(\sigma=|u e^s+u'e^{-s}|\) or \(e^s\), each of the two log changes is bounded in the sum by
\[
       \log(1+e^{-s}/|\sigma-e^y|),\qquad
               .86 e^s\le\sigma\le\sqrt3 e^s .
\]
This uses the distance change at most \(e^{-s}\), bounding the absolute log ratio by the sum of the expressions for the two possible smaller denominators. At \(y<s-1\) use \(|\sigma-e^y|\ge .49e^s\); at \(y>s+1\) use \(.36e^y\). These two regions cost less than 1.1 together per term. For \(|y-s|\le1\) the distance in the denominator is at least \(e^{s-1}|y-\log\sigma|\). Center the interval of length two at the logarithmic singularity for an upper bound and integrate, using
\[
  \int_{-1}^1 \log(1+a/|t|)\,dt\le 2a(1+\log(1+1/a)),\qquad a=e^{1-2s}.
\]
The last bound integrates to at most \(e(2+\log(1+1/e))<6.3\) in \(ds\) from zero to infinity. This proves the claimed 16 for both terms. The smooth remainder of the potential changes by at most \(e^{-150}e^{-s}\). Each turn including both halves therefore costs at most \(45\omega^2\) in the unnormalized time integral, by \(2\cdot4\cdot .24\cdot16/\kappa<43\).


All later orders within each polygon have \(q_n/q_*\le e^{-560}\), and successive ratios are also at most \(e^{-560}\). Subtract the vertex values on each half-edge, changing the subtracted constant at the midpoint. The integrated steps on the true orbit telescope to the sum of section phases times \((h_{\rm start}-h_{\rm end})/(i\omega)\) per edge. These are precisely the truncated straight step integrals since \(e^{-iT}h_{\rm start}=e^{iT}h_{\rm end}\) by character symmetry. The modified straight remainders now extend to infinite time without changing their integral. On both paths the difference from the vertex is identically zero below \(r_0 e^{-2}\). Compare at equal section times down to half that radius. The relative displacement is at most \(10^{26}(q_n/q_*)^2\), and (3) still holds with doubled constant by the cutoff bounds. The compared halves have dimensionless time below 800 each. The omitted pieces lie entirely in the constant regions. Thus the residual per visit is bounded by \(10^{31} q_n/q_*\), including both halves.

### Local bump corrections

In the chart \(X=q e^{u+v},Y=q e^{u-v}\) of a given true turn with its exact saddle scale \(q\), take the bump
\[
                    (1-|u|)_+(1-|v|)_+ .
\]
It avoids the edges and other resonances by sector and scale. Its time integral on that passage with the phase weight has modulus \(\ge.99/\kappa\), by integrating the triangle on \(u=0\) and using the chart estimates. Its squared gradient in area average is below .16. To see this use the linear physical chart first, with angle \(\theta=\pi/3\) or \(2\pi/3\). For a product \(f(u)g(v)\) the integral before division by \(V\) is
\[
 \frac1{\sin\theta}\int
 \Big[(\cosh(2v)-\cos\theta) f'^2g^2+
       (\cosh(2v)+\cos\theta) f^2g'^2\Big]du\,dv
\]
since the mixed term integrates to zero in \(u\). Here \(\int f^2=2/3,\ \int f'^2=2,\ \int \cosh(2v)g'^2dv=\sinh2,\ \int\cosh(2v)g^2dv=(\sinh 2-2)/2\). The physical derivative perturbation in this region is below \(10^{-100}\).

Use one bump per passage distributing the residual equally after correcting its complex phase. Each integral is independently adjustable and the supports are disjoint. Project the sum onto the character by rotation averaging, which preserves every targeted integral by the cyclic time shift. The first group has 12 turns in all; thus the sum of squared gradient costs including all later groups is below \(2300\omega^4\) by \(12\cdot .16(45\kappa/.99)^2<2200\) and the geometric tail. The series converges in \(H^1\) and on each fixed regular trace. The resulting perturbation \(\Delta h\), including the constant cutoff, satisfies
\[
 D(\Delta h)\le 5000\omega^4,\qquad
 \|\Delta h\|_\infty\le100\omega^2,\qquad
 \mathcal T\Delta h=0 .
\]
Its support lies within \(100q_*\) of the three vertices. In particular \(h=h_0+\Delta h\) is admissible, and \(\Delta h\) has negligible \(L^2,L^4\) norms (below \(10^{-100}\)). The cross term in \(Q\) with \(h_0\) is negligible too. Indeed the distribution \((-\Delta-1)U\) is the charged combination \(\mathcal T^*\lambda\) plus a finite Fourier polynomial and a high tail \(-U_{>N}\) in \(L^2\). The charge term vanishes on \(\Delta h\), the other terms have \(L^2\) norm below \(10^{15}\) by the coefficient bounds. Consequently, with \(Y=U-\Delta h/\omega\),
\[
 h=p-\omega Y,\qquad
 Q(Y)-2\Re\langle iZ,Y\rangle+\langle p,J_0p\rangle/\omega-\|Z\|_2^2
       <-.39,\qquad \|Y\|_2<1.83,\quad\|Y\|_4<11.41 .             \tag{5}
\]


## Period estimates and the sign

Write \(\mathscr R=P_{\rm orb}/(2\pi)\), and let \(R_-\) equal \(\mathscr R/2\) on the hexagon and \(\mathscr R\) on the triangles. In our character \(J_0\) has multiplier \(-\mathscr R/n\) on \(e^{-in\theta}\), so \(R_-\) bounds the positive part. For \(x=|H+l|\le .05\) we use
\[
 \mathscr R\le1.4\log(2.86/x),\qquad
 R_-\le.8\log(2.86/x).                                            \tag{6}
\]
For larger \(x\) the same bounds with \(x=.05\) follow by monotonicity. Here is a verification. For a triangle put \(v=l+x,\ z=27x/(4v^3),\ m=3\), and for the hexagon put \(v=l-x,\ z=-27x/(4v^3),\ m=6\). Then
\[
 \mathscr R=\frac{m}{2\pi d v}
   \sum_{j\ge0} b_j z^j\big(\log(27/|z|)-d_j\big),
 \quad b_0=1,\quad d_0=0,
\]
\[
 b_{j+1}/b_j=\frac{(j+1/3)(j+2/3)}{(j+1)^2},\qquad
 d_{j+1}-d_j=\frac1{j+1/3}+\frac1{j+2/3}-\frac2{j+1}.
\]
Indeed the equation for \(H P_{\rm orb}\) in [18-hex-period](18-hex-period.md) is \(z(1-z)y''+(1-2z)y'-2y/9=0\) on both sides near the graph. Substitution verifies this logarithmic solution and the independent bounded series with coefficients \(b_j\). The logarithmic and constant terms are fixed by \(P_{\rm orb}=(m/\kappa)\log(4l^3/x)+o(1)\), since \(x=d^2 l q^2\) and the section delays are those of 20-band-kernel. The \(d_j\) increase to \(3\log3\) by the harmonic sums. For the hexagon \(|z|<.68\), so the alternating sum is bounded above by its first term. For a triangle \(z<.48\) and the factor beyond the initial logarithm is bounded by \(1+(2/9)z/(1-z)\). Direct substitution, using \(4v^3<2.86\), proves (6). These series also give
\(3/x\le |P'_{\rm orb}(H)|\le9/x\)
for \(x\le10^{-50}\), by absolute differentiation with \(|z|<15x,\ |dz/dx|<15\), and the leading coefficients \(m/\kappa\).

The area density in \(dx\) is \(\mathscr R/B_0\) per cell. It follows that
\[
           \|(\mathscr R-6)_+\|_4<2.2,\qquad
           \|(R_--4)_+\|_4<1.1.                                  \tag{7}
\]
Indeed for a bound \(c\log(2.86/x)\) and threshold \(b'\), the fourth moment is bounded above by
\[
 \frac{3a'}{B_0}\,2.86 e^{-b'/c}\,c^4(24 b'+120 c)
\]
with \(a'=1,2\) respectively, using \(\mathscr R\le a' c\log(2.86/x)\) in each case and integrating after the logarithmic substitution.

Also \(\|Z\|_2<2.3,\ \|Z\|_4<3.4\). For the latter add \(\log2\) to each logarithm as allowed by \(\sum e_j=0\), so that the real summands are \(f(t)=t-2A_p \log(2|\cos(t/2)|)\) on \((-\pi,\pi)\). They are pairwise independent for the three phases, and \(|Z|^2\le(2/3)\sum f_j^2\). The second moment of \(f\) is \((1+A_p^2)\pi^2/3\) by Fourier series and oddness. The log term alone without its coefficient has second moment \(\pi^2/12\) and fourth moment below 12.25, by bounding its positive part by .7 and its negative tail above \(s\) by \(e^{-s}/2\) from the linear chord bound for cosine. Thus the fourth moment of \(f\) is at most
\(\pi^4/5+24 A_p^2\pi^4/12+16 A_p^4\cdot12.25\).
Use \(|A_p|<.407\) and independence in the squared sum.

### Large periods

On \(\mathscr R>250\) the absolute integral of the potential against an admissible output of \(D\le 25\) costs less than \(10^{-12}\). We include the pole estimate. In this range \(x<10^{-76}\) by (6). With \(P=P_{\rm orb}\), \(P_n=2\pi n/\omega\), \(m(P)=P/(V|P'|)\) as in [20-brackets](20-brackets.md), we have
\[
 m(P)\le P x,\quad x\le2.86 e^{-P/(2\pi\cdot1.4)},\quad
 m(P')/m(P)\le 6\quad (|P-P'|\le1)
\]
where in the ratio \(P'\) is another period. Away from \(|P-P_n|<1\) the absolute multiplier is at most \(1+P\), so use Cauchy in area and \(\|h\|_4^2\le4D(h)\) from 20-brackets. On these unit collars the argument of (3)–(4) there works also on the negative side with integration reversed. In detail the minimum squared speed satisfies \(v_{\min}^2\ge .04x\): order the three numbers \(|\cos(\alpha_j/2)|\) as \(a_1\le a_2\le a_3\). Their product is \(x/4\), and \(a_3>.3\) since \(6\arcsin(.3)<\pi-2\phi\) and the phases sum to \(2\phi\) modulo periods. Differentiating the product perpendicular to the second covector gives speed at least \(2d a_2(a_3\sqrt{1-a_1^2}-a_1)>.4a_2\), with \(a_2^2\ge x/4\). Thus the derivative coefficients in 20-brackets (3) obey \(A\le3x,\ B\le10^4(1+P)^2\), and the integrated zero-trace prefactor is at most \(6(P+1)\) because collars do not overlap. They occur only for \(P\ge 2\pi/\omega-1>3100\). Applying (3) there bounds their cost by
\[
 36\sup_{P>3100}(P+1)x\,D(h)+
 12\cdot10^4\| (1+P)^3\mathbf1_{P>3100}\|_2\|h\|_4^2 .
\]
These estimates are below the asserted tolerance by integrating the exponential density (for instance \((1+P)^6\le e^{P/30}\) for \(P>1570\)). The same tolerance covers ordinary terms involving up to three powers of \(\mathscr R\) and two of \(p,h,Y,Z\) in the expansion below by (5)–(7) and Hölder. The trial obeys \(D(h)<25\) since \(D(p)=\|p\|_2^2=3(1+A_p^2)/2,\ D(U)<1300\) by the spectral calculation and the correction is bounded above.


### Completion

On the remaining periods \(1+\omega J_0\ge1/2\). The potential on this character is precisely the multiplier \((1+\omega J_0)^{-1}\). Use
\[
 (1+\omega J_0)^{-1}=1-\omega J_0+
         \omega^2 J_0(1+\omega J_0)^{-1}J_0
\]
and bound the last positive quadratic form, without \(\omega^2\), from below by testing its dual square with \(iZ=J_0p\). This gives
\(2\Re\langle iZ,J_0 h\rangle-\|Z\|^2-\omega\langle iZ,J_0 iZ\rangle\)
on these periods. Restore the tails by the preceding estimates. In the full constrained output form of 18-phase the resulting bound is
\[
 \frac{F(h)}{\omega^2}
 \le -.39+10^{-4}+\omega\left[
 \int R_- (|Y|^2+|Z|^2)+2\|Y\|_2\|\mathscr R Z\|_2\right]
\]
by (5) and \(h=p-\omega Y\). By (7) and \(\|f\|_{8/3}^2\le\|f\|_2\|f\|_4\), the bracket is below
\[
 4(1.83^2+2.3^2)+1.1(1.83\cdot11.41+2.3\cdot3.4)
                   +2\cdot1.83(6\cdot2.3+2.2\cdot3.4)<150 .
\]
This proves strict negativity. The regular-resonance density lemma of [18-resonance](18-resonance.md) gives a smooth negative temporal test and [18-index](../proofs/18-index.md) yields conjugate times with bounded gaps. These implications use the separate density and index arguments. The finite arithmetic alone verifies only (2) given the analytic reduction.

