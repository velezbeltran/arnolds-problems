# [1970-6](../../../catalog/1970/1970-6.json) · Secondary crossing at frequency .048

29 December 2026. **Candidate quantitative lemma for the two tied leaders.** Assume
\[
 .75\le h\le .824,\quad 0\le k\le .19,\quad \omega=.048 .
\]
Use [17-secondary](17-secondary.md) for notation, including (2)–(3), the graph labels, the sections at \(t=\pi\), the operators \(T,m,n,I_\pm\), and the time convention. Use [16-adverse](16-adverse.md) for the period bounds, under the same absence of a positive local period maximum as there. Take all physical Fourier orders \(0<|K|\le80\). Write \(D\) for the area-mean gradient pairing, \(\|X\|_D=\sqrt{D(X,X)}\). The arguments below use the disk Green construction of [18-local](18-local.md) with different parameters. They treat the secondary resonances only.

Set \(B_0=V/(2\pi), R=.035,\epsilon=\omega/\sigma,\ L_0=\pi/(2\epsilon), Q_i=C e^{-iL_0}, Q=Q_1,\ L=\log(R/Q), \alpha_0=\pi-2\theta\). Define
\[
 E=\frac{2B_0}{\sigma^2}
 \sum_{j>0\ {\rm odd}}\left[
 \frac{2L+\cos(j\alpha_0)\sin(2\epsilon L)/\epsilon}{j^2+\epsilon^2}
 -\frac{2}{j^2+\epsilon^2}\Re\frac{1+\cos(j\alpha_0)e^{2i\epsilon L}}{j+i\epsilon}\right].
\]
On the exponential \(X=e^{i(ms+nt)}\) with physical frequency \(K=(m/2,dn)\), \(\beta=\arg K\), define
\[
 \begin{split}
 J_j={}&i^j e^{i\epsilon\log(C/R)}
 \sum_{a\ge1}\frac{(-1)^a(|K|R/2)^{j+2a}}{a!(j+a)!}
 \left(\frac1{j+2a-i\epsilon}-\frac1{j-i\epsilon}\right),\\
 \mathcal W X={}& \frac{2X_*}\sigma\sum_{j>0\ {\rm odd}}
 \left(\cos(j(\beta-\theta))J_j-\cos(j(\beta+\theta))\overline{J_j}\right).
 \end{split}
\]
There is \(U\) supported in the radius \(R\) disk around the secondary vertex with
\[
 |D(U,U)-E|\le .03,\quad |T(U)-E|\le 7,\quad
 |(T-m)X|\le .0015\|X\|_D,\quad |D(U,X)-\mathcal W X|\le .0015\|X\|_D . \tag{1}
\]
Here and below the last two bounds concern arbitrary polynomials on these frequencies. If \(T(X-\alpha U)=0\), one can correct \(X-\alpha U\) by \(J\) supported at physical radius \(r<.14Q\) to have all secondary resonant zeros, with
\[
 D(U,J)=0,\qquad
 \|J\|_D\le 2|\alpha|+.0001\|X\|_D+.8\sqrt{\omega/500}\,|n(X)|. \tag{2}
\]
Subtracting a spatial constant afterwards is allowed.

## Parameters

In addition to (2) of 17-secondary we have
\[
 .555\le\sigma\le.698,\quad .375\le\theta\le.44,\quad
 9.7\le C\le20.3,\quad t_*\le.38,\quad D_0\ge1.87,\quad p,q\ge1.70 .
\]
When \(\sigma\le.565\) use \(C\le10.7\), and when \(\sigma\le.590\) use \(C\le12\). The rational checks are [17-cross.cpp](../experiments/17-cross.cpp), with precisely the fixed point rules of 17-secondary, now skipping \(k>.19\) and checking the extra elementary bounds. The printed result with

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all 17-cross.cpp -o /tmp/cross17
    /tmp/cross17

is 1284 passed, 69 skipped. Hence \(18.16<L_0<22.85,\ \epsilon<.087,\ Q<1.4\cdot10^{-7},\ L>12.4,\ L<18\). The secondary annular energy distance is at most \(39\exp(-2\pi/(4.06\omega))<4.1\cdot10^{-13}\), less on disks. Thus (3) of 17-secondary applies by the root estimates of [16-collars](16-collars.md), and initially \(a<1.6\cdot10^{-6}\). We use
\[
 |\log(D_0a/(2Q_i))|\le3a,\quad a<1.51\cdot10^{-7}.
\]
Indeed in the proof of 17-secondary (4) the parameter replacement costs at most \((500\log(40/a)+1000)a^2<.02a\), by (3) there. The same integration as there gives the half-times (in \(\sigma\)-units) within \(2a\) of \(iL_0\) on index one. Their mean is \(iL_0\) and each lies within \(a\) of its leading logarithm up to the common factor \(\sigma/\sigma_1\). On this crossing the time error per half from replacing \(x/\sqrt{x^2+a^2}\) by 1 against \(f-1\) even has the bound \(.42 a\) by the first integral of 17-secondary (4).

## Polynomial moments

For every index and Lipschitz function \(Y\), we use (5) of 17-secondary with \(300a\) as there. The estimates remain valid up to \(a=1.51\cdot10^{-7}\) using the following refinement, which also gives
\[
          |(T-m)Y|\le32a\,\operatorname{Lip}Y                         \tag{3}
\]
on the first crossing. Compare at the same fraction \(x/p\) of the critical interval and write \(a'=ap/p_1\), so \(a'/a\) is within \(400\mu\) of one. Take the Lipschitz constant as one. In the \(\sigma\)-time integral of **one** half at \(x\le a'\) on the crossing, use
\(r_{\rm actual}\le2.5\sqrt{x^2+a'^2}\), \(r_{\rm critical}\le2.5 x\). These follow from the sine formula in 17-secondary (5), \(s=\arctan z\) and (3) there, giving a cost below \(3.8a\).

For \(x\ge a'\) on that crossing the normalized density error relative to \(f\,dx/x\) is at most \(5000\mu+.501 a'^2/x^2\). The integrated phase error is at most
\[
 \epsilon(10^4\mu\log(40/a)+7 a'^2/x^2).
\]
For \(x\le.01\) one can use .31 instead of 7 by integrating \(f\,dx/x^3\) using \(f\le1.083\) through .2 and the outer bound 6 of 17-secondary. The positions differ by at most
\[
             10^5\mu+.6 a'^2/x\quad(x\le.01),
        \qquad 10^5\mu+5 a'^2/x\quad(x>.01).
\]
Indeed the change in \(z\) is at most \(620\mu\). In the sine formula, after separating the replacement of \(x\) by \(\sqrt{x^2+a'^2}\), the remaining factors have combined relative change below \(2000\mu\) using (3) of 17-secondary, \(|(\log\cos s)_z|\le1/2\) and fixed fraction \(x/p\). The cosine formula costs at most \(3000\mu\) by differentiation with \(|z|\le10\). For the square-root term use \(\sqrt{x^2+a'^2}-x\le a'^2/(2x)\), \(1/f\le 2.8\), the chord estimate of 17-secondary or direct arcsine below .01.

Integrating gives a cost below \(4.6a\) on \(x\ge a'\). To see the constants, on \([a',.01]\) the non-\(\mu\) terms cost at most \(2.1a\), using the critical distance bound \(2.5x\). Above .01 use \(6x\) and \(f\le1.083\) through .2, paying less than \(.01a\) for those terms. The \(\mu\) terms cost at most
\[
 2\log(40/a)10^5\mu+
 (5000+.087\cdot10^4\log(40/a))\mu\,6(1.083\cdot.2+6\cdot9.4)
\]
which in this crude form can be improved using \(\int f\,dx\le2p\le18.8\) in the last factor. With that replacement the cost is below \(1.1a\). Hence \(2(3.8+4.6)a/.555<32a\). For the remaining indices simply use 17-secondary (5), as \(a<2.1\cdot10^{-15}\) there.

The unit Lipschitz norm of the polynomial is bounded by \(114\|X\|_D\) by Cauchy. Indeed there are at most \(161^2\) disjoint radius \(1/2\) disks about frequencies and the sum of the projections onto their unit directions is scalar by symmetry. Thus \(|(T-m)X|\le .00056\|X\|_D\).

## Linear crossing

Use complex physical coordinates centered at the saddle. Let \(v_i=e^{i\theta}\), \(v_o=-e^{-i\theta}\), and \(z(y)=Q(e^{-y}v_i+e^yv_o)\). Define \(U\) by the same Dirichlet representation as 18-local, now for the single disk of radius \(R\) and the functional
\[
 \mathcal T Y=\frac i{2\sigma}\int_{|z(y)|<R} e^{i\epsilon y}
              \{Y(z(y))-Y(-z(y))\}\,dy .
\]
Here \(y\) increases along the upper passage, from the incoming right ray to the outgoing left one. The right time phase at the vertex cut is \(i\) in the model, and the left phase is \(-i\), multiplied by its negative row sign. Thus
\[
 U=-i\frac{B_0}{2\sigma}(F-\mathcal P F)
\]
with \(F,F_0,H,\mathcal P\) as in 18-local. We give the relevant changes in its estimates. One has \(|H|\le5,\ |H'|\le\pi,\ |F|\le10\). The gradient of \(F\) has modulus at most \(14/Q\), improving to \(8/r\) at \(r\ge4Q\). In the root argument there, each first derivative in log coordinates has norm at most 3.2. When the root denominator is below \(Q/2\), the midpoint angle has distance at least \(\alpha_0/2>1.1\) from \(0,\pi\) modulo \(2\pi\) and the Hessian norm along the log segment is below 1 by \(\epsilon<.087\). The approximation \(|F-F_0|\le14(Q/r)^2\) holds from \(4Q\) onwards. Hence the harmonic extension error at the rim is below \(2.3\cdot10^{-10}\).

The diagonal computation in 18-local (1) gives \(D(U,U)=\mathcal T U\) within .03 of \(E\). The prefactor before integrating over \(y\) is now \(B_0/(2\sigma^2)<11.8\). With \(t=e^{-L-y}\) the harmonic replacement error before this factor is bounded by
\[
 16\int_0^L t(6+\log(1/t))\,dy+10^{-7}<.0014 ,
\]
using \(L>12.4\). The \(10^{-7}\) includes the rim comparison, the trims by \(3e^{-2L}\) and the harmonic tails of length in scaled radius \(e^{-2L}\). The trigonometric sum in \(E\) includes both incoming and outgoing rays, with angle \(\alpha_0\).

For the projection \(D(U,X)\) apply \(\mathcal T\) to \(X\) minus its harmonic extension, extended by zero. Exactly as after 18-local (7), replacing this functional by the two full straight legs costs at most
\[
 \frac{32}{\sigma}|K|Q
\]
on each exponential. Indeed the odd part vanishes at the origin and the Lipschitz bound \(8|K|\) there applies also here as \(R|K|\le2.8\). Each half differs from its longer leg by \(Q e^{-|y|}\) and a missing straight tail contributes another \(Q\) in integrated distance. This costs less than \(.0015\) in dual norm using \(161\) times the uniform bound after division by \(|K|\). The resulting series is \(\mathcal W\) by the same Bessel expansion. On the outgoing leg \(v_o\), the angular cosine changes sign for odd orders, canceling the minus from conjugating \(i^j\), with the left loop sign as in \(m\). Equivalently the right loop alone integrates the odd part on the rays of angles \(\theta,-\theta\) with phases \(e^{i\epsilon\log(C/r)},e^{-i\epsilon\log(C/r)}\) respectively.

## Actual and critical moments of \(U\)

We claim
\[
 |(T-\mathcal T)U|\le6.8,\qquad |(T-m)U|\le 9,\qquad |n(U)|\le 7. \tag{4}
\]
In this comparison each of four halves has prefactor \(B_0/(4\sigma^2)\), with total below 23.6. Write \(G=F-\mathcal P F\) extended by zero.

On the crossing use \(y=\pm\operatorname{arsinh}(x/a)\), with the sign of time from the cut. The critical comparison uses the straight rays at radius \(D_0x\). The dimensionless measures in both models before the density change are \(dx/\sqrt{x^2+a^2}\), putting \(a=0\) on a critical ray. In these measures the density change from 1 is at most \(.32x+1000\mu\). The absolute phase change is at most \(.03x+2a\) by integration from the cut and the half-time estimate above. On a critical ray integrate the density difference from zero, using the exact asymptotic constant \(C\). Only \(0\le x<.020\) matters, by the model radius bound \(r\ge 1.8x\) and its physical counterpart. Indeed the physical horizontal distance exceeds .035 for \(x\ge .021\) by \(t_*\le.38\) and arctangent monotonicity. On \(.020\le x\le.021\) it exceeds .034, and the vertical distance exceeds .011 by the sine formula and \(\sigma\ge .555\). For the physical radius and angle relative to their models use
\[
       |\delta\log r|\le.62x+100a,\qquad
       |\delta\arg|\le.18x+100a.                                   \tag{5}
\]
Here are details. First center the horizontal coordinate at \(\arctan z_0\), not \(s_*\). Its absolute value is \(2\arcsin(x\cos s/\sqrt{1+z_0^2})\). The vertical absolute value is \(\arcsin((\sigma_1/d)\cos s\sqrt{x^2+a^2}/f(x))/d\). In the model use coordinates of absolute values
\[
 \frac{2Q}{D_0 a}\left(2x/A^2,\; \sigma\sqrt{x^2+a^2}/(d^2 A)\right)
\]
with unit leading factor on the critical graph. The logs have common changes bounded by \(.39x+4a\) using \(|z|\le.401\) and the scale and root estimates. The vertical term adds \(|\log f|\le.31 x\) and the log arcsine ratios each cost at most \(.005x+a\) since \(\log(\arcsin u/u)\le .2u^2\) at these arguments. For \(x\ge 2a\) the weight on the vertical log in the radius is below .26, for \(x<2a\) use the \(100a\) allowance. The angular log-ratio sensitivity is at most \(1/2\). Restoring the horizontal center costs at most \(40\mu\) in displacement and hence at most \(65a\) in log or angle since the minimum model radius is at least \(.67a\). These estimates prove (5).

For \(0\le x\le b=10^{-4}\), first compare the actual crossing to the model turn, or the critical graph to straight rays. On the crossing \(r\ge1.8x\) and \(r\ge.70Q\) in the model. The total displacement is at most \(r( .83x+210a)\) by (5). For \(x<4Q\) use the gradient bound \(14/Q\) for \(F\), \(500\) for the harmonic part by the interior Poisson estimate, and \(r<10Q\), with \(\operatorname{arsinh}(4Q/a)<2.3\). The cost per half is below .011. On critical rays in that range take \(a=0\) in the displacement and integrate \(x\) directly. For \(4Q\le x\le b\) use gradient \(8.2/r+500\). The integrated cost is below
\[
 8.4(.83 b+210 a\log(b/(4Q)))<.003
\]
using \(a\le1.071Q\), \(Q\le1.4\cdot10^{-7}\). The density and phase terms on the inner part cost less than .001 per half using \(|G|\le20\).

Above \(b\), replace \(F\) by \(F_0\) at cost below .00004 per half in all comparisons, by \(14(Q/r)^2\) and the harmonic error integrated up to .020. For \(G_0=F_0-\mathcal P F_0\) extended by zero we have the angular Lipschitz bound \(2\pi\) of 18-local on this range (\(\epsilon\log(R/r)<.5\)). In log radius the derivative is bounded on \(0<r<R\) by
\[
             .87+8\operatorname{atanh}(r/R).
\]
Its integral in \(dr\) is at most \(6.42R\). Also \(\int |G_0|\,dr\le6.42R\) uniformly even for changing angles, since the sum of the moduli in its harmonic series is bounded by \(8\sum_{j>0\ {\rm odd}} (1-(r/R)^j)/j^2+10\epsilon\log(R/r)\). Along the log interpolation of the two radii, \(dr/dx\ge1.78\) on \([b,.020]\). Indeed the model radius is
\[
 \frac{2Q}{a}\sqrt{x^2+a^2\sin^2\theta}
\]
or \(D_0x\), so its log derivative in \(\log x\) exceeds .999. In the physical coordinate formulas above, the log derivatives of \(\cos s,\ f\) change the individual coordinate log derivatives by at most \(.39x,.31x\) respectively, the arcsine ratio increases them, and restoring the center changes the horizontal one by at most \(10^{-6}\). Thus the radial log derivative is at least .98 and the radius is at least \(1.84x\).

The density and phase terms together cost at most \(.36\cdot6.42R/1.78\) per half. For the radial change integrate the derivative along the interpolation, using \(100a/x<.152\), at cost at most \(.78\cdot6.42R/1.78\). For the angle use \(2\pi(.18\cdot.020+100a\log(.020/b))\). Including the inner estimates, the total per half is below .19. This proves the first and third bounds of (4), the latter since \(n\) is zero on the straight antipodal pairs for odd \(U\).

To compare \(T\) and \(m\) more precisely, all outer geometric errors cancel up to .001 per half. Indeed use the same fraction \(x/p\) as in (3). For \(x\ge b\) the displacement between actual and critical rays is at most \(10^5\mu+5a'^2/x\), hence log or angular error below .00003 using \(r\ge1.8x\). The angular allowance over the entire interval can be sharpened by integrating
\((10^5\mu/x+5a'^2/x^2)\,2\pi\) in \(dx/x\), costing below .0002. For the radial error, on \(x\le .01\) the log derivative bound is below 8, giving the same cost with .0003. On \([.01,.020]\) use the interpolation bound above with \((10^5\mu/x+5a'^2/x^2)/x<.000024\). The actual phase and density comparisons of (3) cost below .0001 by direct integration. The linear versus straight comparisons here use \(\frac{2Q}{D_0a}=1+O(a)\) with log error below \(3a\), and the shorter leg costs at most \(2a^2/x^2\) in log radius and angle. These cost below .001 per half by the same estimates (the phase of a leg differs by at most \(\epsilon(3a+2a^2/x^2)\)). Thus the net allowance for replacing the difference by its linear counterpart is below 1 after all four halves, using both inner comparisons.

For the linear counterpart apply the diagonal argument of 18-local (5). The prefactor is \(B_0/(2\sigma^2)\). The harmonic cancellation costs below .03 by the same bound as for \(E\), including the tails from \(-\infty\) in log radius. With \(a_0=\alpha_0/2,\ u+iv=\log(e^{s+ia_0}+e^{-s-ia_0})\), one has \(|u|\le s+.7,\ 0\le v\le a_0,\ |u-s|,|v-a_0|\le1.48 e^{-2s}\), since \(\sin\alpha_0>.68\). The integral interchange in 18-local (5) uses only the exponential closeness at infinity and finiteness of the log integral at a crossing. Its bounds for the derivatives in \(u,v\) thus give a cost at most
\[
 11.8\cdot 2\cdot1.48\epsilon^2
 \int_0^\infty e^{-2s}\{10(s+.7)+3.9+2\pi s(s+.7)\}\,ds < 2.81 .
\]
Inside the finite rim formula, the omitted tail from \(L\) to infinity costs below .001 by the exponential bound. This proves the middle assertion of (4).

## Inner corrections

Reuse \(W,S\) of 17-secondary with interval \(L_0+2\le v\le2L_0-7\), length \(K_0=L_0-9\), and taper widths \(1.5\) for \(\chi\). Thus \(W=-\chi\cos\psi\) and \(S\) is the radial linear ramp with unit value inside. They are orthogonal in gradient energy and supported within \(e^{-2}Q\). The first actual crossing misses them by (5), and the linear crossing also misses them. In particular \(U\) is harmonic on their support. We have
\[
 D(W,W)=\pi (K_0-2/3)/V,\qquad D(S,S)=2\pi/(VK_0).
\]
The ideal \(m(W)=M_W\) and \(n(S)=N_S\) from straight rays satisfy
\[
 M_W\ge\frac{2\cdot.90}{\sigma}(K_0-1.5)\frac{L_0-5}{2L_0}>8.7,
 \qquad |N_S|>30 .
\]
For the first bound use \(\sin(\epsilon(v-L_0))\ge(v-L_0)/L_0\) and the symmetry of \(\chi\). For the second use \(\cos u\ge1-u^2/2\) in the average of \(\cos(\epsilon(v-L_0))\), where the average of \(u^2\) is
\(\epsilon^2((L_0-7)^2+2(L_0-7)+4)/3<.48\).
The straight-model other two entries are zero. Each entry differs from the actual critical one by less than .0001 by (5) with \(a=0\), the density and phase bounds, and \(r\le e^{-2}Q\), as in 17-secondary. For the ramp use the same critical time on both legs or the differentiated moment, so the subtraction of its value at zero causes no tail error.

For \(T(X-\alpha U)=0\), first kill both critical moments of \(X-\alpha U+\beta W+\zeta S\) by solving the two by two linear system. The letter \(n\) still denotes the half-sum. By (3)–(4) and the preceding bounds we obtain
\[
 8.69|\beta|\le .000561\|X\|_D+9.01|\alpha|+.00001|n(X)|,\qquad
 29.99|\zeta|\le 10^{-8}\|X\|_D+7.01|\alpha|+1.001|n(X)| .
\]

In the first displayed lower bound for \(M_W\), use \(\sigma=.096L_0/\pi\), so the expression increases from \(L_0=18.16\).

At every remaining index \(i\ge2\) put \(\nu=Q_i/Q_2\). We claim that on either side
\[
\begin{array}{c|cccc}
 Y&X&U&W&S\\ \hline
 |I_\pm(Y)-M_\pm(Y)|&
 \le10^{-10}\nu\|X\|_D &\le .001\nu&
 \le .00016\nu^2&\le .00004\nu^2 .
\end{array}                                                       \tag{6}
\]
For \(X\) use \(a\le 2.1\cdot10^{-15}\nu\) and 17-secondary (5). For \(W,S\) use 17-secondary (11) with \(x_{\min}=e^7 Q_2/(1.1D_0)\), \(a/x_{\min}\le 2.21e^{-7}\nu\), with derivative bounds \((1,2/3,1),(1,1/K_0,0)\). The error from \(\mu\) is still covered by the .001 allowance as \(x_{\min}<2\cdot10^{-12}\). For \(U\), inside radius \(R/2\) its Lipschitz constant is at most \(100/Q\) by the gradient estimate and the harmonic derivative bound \(500\). On the outside it may have a logarithmic derivative singularity at the rim. To apply 17-secondary (5), retain its same integrated density and phase errors with \(|U-U_*|\le(100/Q)r\) everywhere. For the displacement use that Lipschitz bound whenever both points are within \(R/2\). The part where one is farther requires \(x>.007\), and the displacement is then below \(10^6 a^2\). Here \(F-\mathcal P F\) extended by zero has modulus of continuity at displacement \(\delta\le10^{-10}\) bounded by
\[
 10^5\delta(1+|\log\delta|).
\]
Indeed the boundary values of \(F\) have angular Lipschitz constant at most 8. The Poisson extension to the unit disk has angular Lipschitz constant 8 and radial derivative at radius \(r'\ge1/2\) bounded by \(100(1+|\log(1-r')|)\). This follows by subtracting the boundary value in the differentiated Poisson formula, using \(|\partial_{r'} P_{r'}(t)|\le 2/|1-r'e^{it}|^2\) for the kernel with angular mean one and integrating \(8|t|\) against that bound. Together with \(|\nabla F|\le8/r\), these bounds give the displayed modulus by radial and angular integration, also across the rim. The outer displacement term therefore costs below \(10^{-10}\nu\) using the finite outer integral of \(f/x\). The other terms give \(300 a\cdot100/Q\le .00042\nu\) by \(a/Q\le1.071e^{-L_0}\nu\). This proves (6).

Finally add the conical bumps of 17-secondary (12). Their supports lie within \(.14Q\) for all indices in (6), and the same disjointness and integral proof applies, with the Hessian and speed bounds unchanged. For the resulting correction \(J\) the additional cost in gradient norm is at most
\[
 66(10^{-10}\|X\|_D+.001|\alpha|+.00016|\beta|+.00004|\zeta|).
\]
They are orthogonal to \(U\) by harmonicity. Also \(\|W\|_D<.96,\ \|S\|_D<.124\). Substitution gives (2).

For review the most sensitive steps are the opposite-leg phase in the disk projection, the changes of angular and radial arguments in (4), and orthogonality on the inner support. Applying these bounds to an actual overall sign test still requires primary and global estimates.
