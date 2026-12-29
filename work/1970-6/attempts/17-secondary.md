# [1970-6](../../../catalog/1970/1970-6.json) · Effective secondary resonance corrections

29 December 2026. **Candidate lemma for finite-frequency trials.** Assume the geometry and period bounds through (4) of [16-collars](16-collars.md), with
\[
 .75\le h\le .867,\quad k\ge0,\quad125h^2+293k^2\le100,\qquad
 \omega=.033 .
\]
Use its physical time and the normalized area measure \(dA/V,\ V=8\pi^2/\sqrt3\). Thus \(H=2\cos s\cos t+h\cos2s-k\sin 2s\), in physical coordinates \((2s,t/d)\), \(d=\sqrt3/2\). The graph in question is the figure eight in the negative disk with vertex \((s_*,\pi)\). Let \(\tau\) be flow time on each loop with origin at its regular intersection with \(t=\pi\). Label the loops by the sign of \(s-s_*\). For every mean-zero trigonometric polynomial \(Y\) of physical radius at most 40 define
\[
 M_\pm(Y)=\int_{\mathbb R}e^{i\omega\tau}(Y-Y_*)\,d\tau
          =\frac i\omega\int_{\mathbb R}e^{i\omega\tau}L Y\,d\tau,\qquad
 m=\frac{M_+-M_-}2,\quad n=\frac{M_++M_-}2 ,
\]
where the subscript star indicates the saddle and \(L\) is the flow derivative. Write \(D(Y)=\|\nabla Y\|_2^2\), and \(\Pi_{40}\) for Fourier truncation to the indicated disk. Put
\[
 B^2=\omega\left(\frac{|m(Y)|^2}{b}+\frac{|n(Y)|^2}{3000}\right),\qquad
 b=\begin{cases}45& h\le.80,\\43&h>.80.\end{cases}
\]
There is an \(H^1\) correction \(J\) supported in the physical radius .02 disk at the saddle, giving **all** the resonant zeros of \(Y+J\) at the three secondary ends. The following estimates are intended for use before any correction by a spatial constant:
\[
 \sqrt{D(J)}\le B+10^{-6}\sqrt{D(Y)},\qquad
 \sqrt{D(\Pi_{40}J)}\le .001 B+10^{-7}\sqrt{D(Y)}.                    \tag{1}
\]
The hypothesis on the mean is immaterial since constants give zero moments. Terms supported off these orbits may also be present unchanged. The argument below does not treat primary resonances or the sign of the final quadratic form.

## Geometry and moments

Write \(z=\tan s,\ z_*=-t_*\) as in 16-collars, \(u=-H-h,\ \mu=|u-u_*|\). At the secondary saddle the two outer quartic roots are \(z_*+p,z_*-q\). Put
\[
 A=\sqrt{1+t_*^2},\quad
 \sigma=\frac{\sqrt3}4 u_*\sqrt{pq},\qquad
 \tan\theta=\frac{2\sigma A}3,\qquad
 D_0=\frac2{A^2\cos\theta},\quad C=D_0\frac{4pq}{p+q}.
\]
The number \(\sigma\) is the positive linearized exponent. Directly integrating the quartic with a double root gives the exact moment curves
\[
 z=z_*+\frac{2pq}{\pm(p+q)\cosh(\sigma\tau)+q-p},\quad
 \cos t=-\frac{u_*(1+z^2)+2h-2kz}{2\sqrt{1+z^2}},\quad
 \sin t=\dot z\cos s/d.
\]
Thus the incoming ray on the right has physical polar angle \(\theta\), the outgoing one \(-\theta\), with both reversed on the left. The asymptotic physical radius is \(C e^{-\sigma|\tau|}\) on all four rays.

Bounds certified below are
\[
 .22\le u_*\le .51,\quad .5\le\sigma\le.745,\quad
 .36\le\theta\le.47,\quad8\le C\le31,\quad
 2.6\le p\le9.3,\quad1.45\le q\le6.8,\quad 1.53<D_0<2.25.           \tag{2}
\]
We also use \(\sigma\ge.505\), with \(C\le9.3\) when \(\sigma\le.52\) and \(C\le13\) when \(\sigma\le.56\). For a nearby orbit write the outer roots as \(z_0+p_1,z_0-q_1\) and the middle factor of the quartic as \((z-z_0)^2+\eta a^2\), with \(\eta=+1\) on the annulus, \(-1\) on each disk. Use \(a>0\) and \(\sigma_1=\sqrt3 u\sqrt{p_1 q_1}/4\). By 16-collars every resonance under consideration has \(\mu<2\cdot10^{-17}\). There
\[
 |z_0-z_*|\le20\mu,\quad |p_1-p|,|q_1-q|\le600\mu,\quad
 |\sigma_1/\sigma-1|\le500\mu,\qquad
 \mu\le a^2\le 6\mu .                                                \tag{3}
\]
Indeed in the \(y=u(z+t_*)\) coordinate of that note use the outer-root derivative bounds 100 and \(|M|\le4\mu\). Also \(a^2/\mu=\gamma/u^2\) has limiting value \(3A^3/(4\sigma^2)\), with logarithmic derivative bounded by 2610 there.

Use \(x=|z-z_0|\). In formulas for the left side interchange \(p_1,q_1\), and do the same for their limiting values. On a half-loop the element of positive time is
\[
 \frac{f(x)}{\sigma_1}\frac{|dx|}{\sqrt{x^2+\eta a^2}},
 \qquad f(x)=[(1-x/p_1)(1+x/q_1)]^{-1/2}.
\]
Take \(x=0\) as the dividing point on a crossing and \(x=a\) at a returning turn. Let
\[
 \epsilon=\omega/\sigma,\quad L_0=\pi/(2\epsilon)>23.79,\quad
 Q_j=C e^{-jL_0}.
\]
Index the \(j\)-th annulus resonance by \(j\) and the \(j\)-th disk resonance by \(2j\). Then at index \(i\)
\[
       |\log(D_0 a/(2Q_i))|\le 3a,\qquad
       Q_1<3.4\cdot10^{-10},\qquad a<4.5\cdot10^{-10}.              \tag{4}
\]
Indeed \(|f-1|\le .41 x\) through \(x=.2\) by (2), and \(\int_{.2}^{p_1}f\,dx/x<6\) by omitting \(1+x/q_1\). The dimensionless half-time, multiplied by \(\sigma_1\), differs from
\[
 \log(2p_1/a)+\int_0^{p_1}(f(x)-1)\,dx/x
       =\log(8p_1 q_1/((p_1+q_1)a))
\]
by at most \(a\). For the term 1 integrate explicitly. For the remainder the inner error is at most \(.82a\) by integrating \(|x/\sqrt{x^2+\eta a^2}-1|\), including the missing interval on a returning turn, and the outer error is below \(200a^2\). The equality follows from the double-root solution. Changing the parameters back costs at most another \(a\) by (3) and \(a\le1.1\cdot10^{-8}\). A period comprises four half-times on the annulus or two on a disk. This proves the log bound. The last two estimates follow from (2) splitting at \(\sigma=.52,.56\).

For the actual moments always subtract the value at the saddle before integrating. Define \(I_\pm\) by using the same time origin at the respective outer roots and integrating between the two cuts of the corresponding half-loops. On an annular resonance of index \(i\) the normalized condition we use is
\((I_++(-1)^i I_-)/2=0\). This is exact because the outer sections are half a period apart by reflection. On a disk it is \(I_\pm=0\). Write \(T=(I_+-I_-)/2\) at index 1.

Here are two comparison estimates used below.

1. For any Lipschitz \(Y\),
\[
                |I_\pm(Y)-M_\pm(Y)|\le 300a\,\operatorname{Lip}Y.    \tag{5}
\]
To check this take the same fraction \(x/p_1\) of the half-interval on both curves. Up to \(2a\) the distances to the saddle are bounded by \(6(x+a)\) on the actual curve and \(6x\) on the critical one. These last bounds hold throughout, using
\[
 |\sin t|=(\sigma_1/d)\cos s\,\sqrt{x^2+\eta a^2}/f(x),\qquad \cos t<0,
\]
since \(u+2h-k^2/u>1\), and \(1/f<2.8\). On the inner part the cost per half in \(\sigma\)-time is below \(41a\) times the Lipschitz constant by \(\operatorname{arsinh}(2)<1.45\), \(\operatorname{arcosh}(2)<1.32\).
For \(x\ge2a\), the relative density error in \(dx/x\) is at most \(5000\mu+1.1a^2/x^2\). Indeed the factor \(1-x/p_1\) is unchanged and the ratio \(p_1/q_1\) has relative error below \(700\mu\). Integrating from the outer section gives dimensionless time error at most
\[
 10^4\mu\log(40/a)+3a^2/x^2
\]
for \(x\le .2\), or replace \(3\) by \(7\) throughout by using the outer integral bound. Here and below \(\int_{2a}^{p_1} f\,dx/x\le2\log(40/a)\), \(\int_{2a}^{p_1} f\,dx/x^2<.56/a\). The physical separation is at most \(5\cdot10^5\mu+5a^2/x\). Indeed \(z\) changes by at most \(620\mu\), use the displayed formula for \(\sin t\) (the factor \(\sqrt{x^2+\eta a^2}\) differs from \(x\) by at most \(a^2/x\)), and the formula for \(\cos t\) above with \(u\) in place of \(u_*\). For the square-root contribution one can use \(1/f<1.1\) up to .2 and absorb the rest at larger \(x\) in the \(\mu\) term. Convert chordal distance to angular distance by \(\pi/2\). Multiplying the time error by \(\epsilon\le.066\) for phase, the integrated costs of density, phase and displacement together are below \(25a\) times the Lipschitz constant in \(\sigma\)-time. This gives (5) by summing both halves.

2. For the local tests take \(X=2(s-s_*),\,Y_0=(t-\pi)/d\), \(r,\psi\) physical polar coordinates and \(v=\log(C/r)\). The straight model uses the ray directions above, \(v_0=\log(C/(D_0x))\) and phase \(\pm\epsilon v_0\). For \(5.6a\le x\le .015\) put \(b_x=(a/x)^2\). The errors satisfy
\[
\begin{array}{ll}
 |v-v_0|\le .65x+.12 b_x+5a,&
 |\psi-\psi_{\rm ray}|\le .75x+.26 b_x+3a,\\
 |\sigma |d\tau/d\log x|-1|\le .40x+.54 b_x+1000\mu,&
 |\sigma |\tau|-v_0|\le .42x+.30 b_x+ a .                      \tag{6}
\end{array}
\]
The same holds at \(a=0\). For detail the log errors of the two absolute coordinates from \(D_0 x\cos\theta,D_0x\sin\theta\) are bounded respectively by
\[
 .51 x+4a,\qquad .91x+.52 b_x+a .
\]
The first follows by integrating the arctangent derivative whose logarithmic derivative has modulus at most 1. The second uses \(|(\log\cos s)_z|\le1/2,\ |\log f|\le .36 x,\ |\log(1\pm b_x)|/2\le.52 b_x\) and \(\log(\arcsin y/y)\le y^2\) for \(0\le y\le .02\). Interpolate the logarithms of the coordinates. The radius derivative weight of the second stays below .23 and the angular derivative in the log ratio is at most \(1/2\). This gives the first row. The density bound follows from \(f\), using \(|f-1|\le .36 x\) on this interval. For time, first omit \(\eta a^2\) and use the double-root formula for \(p_1,q_1\), with log error below \(.36x\) by integration from zero. The extra error is bounded by
\[
 .514 a^2\int_x^{p_1} f(y)\,dy/y^3
 \le .30 b_x ,
\]
using \(f\le1.083\) through .2 and the outer integral above. Changes of parameters are covered by \(a\) via (3).

## Main local function

Write \(P=\pi-2\theta,\ Q=2\theta\) from now on. On the angular circle let \(P_0\) equal \(P\) on \([-\theta,\theta]\), \(-P\) on the opposite arc, interpolating linearly. Let \(Q_0\) equal \(Q\) on \([\theta,\pi-\theta]\), \(-Q\) opposite and again interpolate linearly. The slopes have modulus 0 or 2. Put \(A_0=\log(C/.02)\), \(\gamma=5/2,\ B_0=L_0-\gamma\). For \(A_0<v<B_0\) use
\[
 g(l)=1-2e^{-l}+e^{-3l},\quad
 \rho(v)=g(v-A_0)\min(1,B_0-v),\qquad
 U=\rho(v)\big(P_0(\psi)\cos(\epsilon v)-i Q_0(\psi)\sin(\epsilon v)\big),
\]
and set \(U=0\) elsewhere. The ideal positive-loop moment is
\[
 M=\frac2\sigma\int_{A_0}^{B_0}\rho(v)F(v)\,dv,\qquad
 F=P\cos^2(\epsilon v)+Q\sin^2(\epsilon v).
\]
We have
\[
           |M_\pm(U)\mp M|\le.32,\qquad |T(U)-M|\le.50 .             \tag{7}
\]
Indeed \(|U|\le2.43,\ |U_v|\le2.6,\ |U_\psi|\le2\) by the taper. The support on either the straight or actual curves is in the range (6). The upper limit follows from \(|X|\le.02\), and below \(5.6a\) we have \(r\le 1.001 D_0\sqrt{x^2+a^2}<e^\gamma Q_1\) by the coordinate formulas and (4). Multiply the density error in (6) by 2.43, the phase error by \(2.43\epsilon\), and the coordinate errors by the derivative bounds. Integrate in \(dx/x\) using \(\int x\le.015\), \(\int b_x\le1/(2\cdot5.6^2)\) in this measure and \(2/\sigma\le4\). For terms in \(a\) use \(a\log(.015/(5.6a))<2\cdot10^{-8}\). This gives (7).


We need the following margins:
\[
 M\ge58,\qquad
 \frac{\omega(M-.50)^2}{D(U)+.010}\ge b+.30 .                     \tag{8}
\]
Here is a scalar verification. For \(m=P,Q\) let \(H_m=m^2(2\pi-4m/3)\), the integral of the corresponding squared angular profile. The angular derivative square integrates to \(8m\). Integrating by parts in the radial energy gives
\[
 \frac V8 D(U)=\int\rho^2 F+
 \frac18\int(\rho'^2+\epsilon^2\rho^2)
 (H_P\cos^2(\epsilon v)+H_Q\sin^2(\epsilon v)).
\]
The second term is at most
\[
 R_0=\tfrac18\left[H_P(\tfrac12+\epsilon^2(B_0-A_0))+H_Q+
 (H_P-H_Q)\epsilon^2(\gamma+1)^2+.001\right]
\]
since \(\int_0^\infty g'^2=1/2\), and the last unit has \(|\rho'|\le1\) and \(|\cos(\epsilon v)|\le\epsilon(\gamma+1)\). Also
\[
 \int(1-\rho)^2 F\le R_1=\tfrac76 P+
              \tfrac13(Q+P\epsilon^2(\gamma+1)^2)+.001,\qquad
 \int(1-\rho) F\le13P/6
\]
by \(\int_0^\infty(1-g)=5/3,\ \int_0^\infty(1-g)^2=7/6\). The small overlap in the square costs below .001 since \(B_0-A_0>13.9\).
Using the sine Taylor bounds through orders three and five gives
\[
 \int_{A_0}^{B_0}F\ge J_0=
 \frac{\pi^2}{4\epsilon}-A_0P-\gamma Q+
 \frac{P-Q}3\epsilon^2\left[A_0^3(1-\epsilon^2 A_0^2/5)-\gamma^3\right].
\]
Apply \(x^2/y\ge2x-y\) to \(x=\sigma(M-.50)/2,\ y=V(D(U)+.010)/8\). Thus (8) follows from
\[
 \frac2\sigma(J_0-13P/6)\ge58,\qquad
 \frac{45.585\omega}{2\sigma^2}\big[J_0-R_0-R_1-.65\sigma\big]\ge b+.30 ,
\]
using \(.15\sigma>.010 V/8\).

The arithmetic for these last two inequalities and (2) is [17-secondary.cpp](../experiments/17-secondary.cpp). Run from the experiments directory with a C++20 compiler supporting signed 128-bit integers:

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all 17-secondary.cpp -o /tmp/check-secondary
    /tmp/check-secondary
    2322 passed, 149 skipped, minima 49808026461669 47608894707988

The two minima are conservative lower bounds in units \(2^{-40}\), respectively on the two \(h\) intervals. Bisect boxes in \((h,t_*)\), starting with \(0\le t_*\le.62\) by 16-collars. Compute \(k,u_*\) there as in that note, then \(pq=(4/A^2-4u_* A)/u_*^2,\ p-q=4(k/u_*+t_*)\). Skip only boxes outside the ellipse. Endpoints are dyadic in the stated units, using outward rounding (an extra unit on each side for division, the integer square root corrected by exact comparisons). Use \(3.14159<\pi<3.14160\) and degree 47 arctangent or hyperbolic arctangent with one unit for the tail on \([-.58,.58]\), since \(.58^{49}/(49(1-.58^2))<2^{-40}\). The logarithm is reduced by \(2^{10}\) before applying this series.

For a physical Fourier frequency \(\xi\) with \(|\xi|\le40\),
\[
 |\widehat U_\xi|\le \frac{2\pi(.02)^2}V\,2.43
  \left[\frac2\pi\,.8\cdot.066\cdot.024+
        \frac4{3\pi}\,\frac{.8^3}6\,.016+10^{-9}\right].
\]
Indeed by central oddness only sine is needed. For the linear term use \(\int_0^\infty g(l)e^{-3l}\,dl=0\), removing the constant phase at \(A_0\); the inner cutoff costs less than \(10^{-9}\). Here \(\int l|g|e^{-3l}<.024\) by the signed integral \(1/72\) and \(g\ge-.09\), negative only up to \(l<1/2\). For the cubic error use \(\int|g|e^{-5l}<.016\) by Cauchy with weight \(e^{-5l}\). The angular averages used are those of \(|\cos\psi|,|\cos\psi|^3\). Disjoint disks of radius \(1/2\) around the Fourier lattice points give at most \(81^2\) points here. Thus
\[
                         \sqrt{D(\Pi_{40} U)}<.00070 .               \tag{9}
\]


## Two inner profiles

Use the interval \(a_1=L_0+3\le v\le b_1=2L_0-8\), of length \(K=L_0-11\). Let \(\chi\) equal one there except for linear tapers of width two to zero at both ends and extend it by zero. Let \(S\) increase linearly from zero to one on this interval with constant extensions. Set \(W=-\chi\cos\psi\). Both miss the entire index-one orbit. In fact their radii are at most \(e^{-3}Q_1\), whereas on the crossing either \(x>a/2\) or \(|\sin t|\ge.4a\) near the saddle. Their supports are disjoint from that of \(U\). They are mutually gradient-orthogonal by angular averaging. Direct integration gives
\[
 D(S)=2\pi/(VK),\qquad D(W)=\pi(K-5/3)/V .
\]
On the straight rays \(S\) gives both moments
\[
 N_S=-\frac2{\omega K}\int_{a_1}^{b_1}\sin(\epsilon v)\,dv<-43 ,
\]
by integrating by parts with the saddle value one subtracted. Indeed the average of \(\epsilon^2(v-L_0)^2\) is at most \((\pi^2/4)[(L_0-8)^2+3(L_0-8)+9]/(3L_0^2)<.56\), and use the cosine lower bound. The moments of \(W\) are opposite with positive-loop value
\[
 M_W=\frac{2\cos\theta}\sigma\int\chi(v)(-\cos(\epsilon v))\,dv
 \ge\frac{.89\pi}{2\omega}(1-13/L_0)(1-5/L_0)>15
\]
by the linear lower bound for sine. Consequently
\[
              D(W)/M_W^2<.0045,\qquad D(S)/N_S^2<.000006 .
\]
For the first use successively \(L_0\in[23.79,26],[26,30],[30,35.5]\), the left endpoint in the lower bound and the right one in the energy.

The critical moments of these profiles differ from their straight values by at most \(10^{-6}\). For \(W\) this follows at once from (6) with \(a=0\) since the radius is below \(4\cdot10^{-11}\). For \(S\), use the derivative form of the moment or compare at the same critical time, when the log radius differs from \(\sigma|\tau|\) by at most \(3x\) by (6). In the latter comparison the constant outside cancels also where the local coordinates are unused. Thus \(m(W),n(S)\) equal \(M_W,N_S\) to this accuracy and the other two entries are at most \(10^{-6}\) in modulus.

## Imposing the three main rows

Denote \(F=\sqrt{D(Y)}\). Then \(\operatorname{Lip}Y\le81 F\) by the Fourier count and Cauchy. In view of (4), (5),
\[
                   |T(Y)-m(Y)|\le1.1\cdot10^{-5}F .
\]
Set \(\alpha=-T(Y)/T(U)\), and solve the two critical equations for \(\beta,\zeta\) so that \(Z=Y+J_0^*,\ J_0^*=\alpha U+\beta W+\zeta S\) has \(m(Z)=n(Z)=0\). These equations also make \(T(Z)=0\), since both inner profiles miss index one. Using (7), (8) and the preceding estimates gives
\[
 |\alpha|\le (|m(Y)|+1.1\cdot10^{-5}F)/(M-.50),
\]
\[
 M_W|\beta|\le .83|\alpha|+10^{-6}|n(Y)|+.0000112F,\qquad
 |N_S\zeta|\le 1.001|n(Y)|+.33|\alpha|+10^{-10}F .
\]
Indeed before the inner profiles the difference row is bounded by \(.82|\alpha|+1.1\cdot10^{-5}F\) and the sum row by \(|n(Y)|+.32|\alpha|\). Inverting the two-by-two system gives the stated bounds.

Writing \(B_m=\sqrt{\omega/b}|m(Y)|,\ B_n=\sqrt{\omega/3000}|n(Y)|\), these estimates give
\[
 \sqrt{D(J_0^*)}\le
    \sqrt{(.9968 B_m)^2+(.91 B_n)^2}+8.5\cdot10^{-7}F .               \tag{10}
\]
To see (10), use the Euclidean norm of the three weighted coefficient bounds, splitting off the terms in \(F\) by triangle inequality. Without those terms the two inner energies sum to at most \(.010|\alpha|^2+.0000091|n(Y)|^2\) by the square inequality with factors \(1.5,3\) on the larger and smaller terms respectively. Now apply (8), noting \(\sqrt{45/45.30}<.9968\). The contribution of the \(F\)-part through \(\alpha\) to the first coordinate is bounded by \(\sqrt{\omega/43}\,1.1\cdot10^{-5}F\), and that to the second by \(\sqrt{.0045}(.83\cdot1.1/57.5+1.12)10^{-5}F\). The third costs less than \(10^{-9}F\), giving (10).

## Remaining actual moments

At every index \(i\ge2\), put \(\nu=Q_i/Q_2\). We use
\[
\begin{aligned}
 |I_\pm(Y)-M_\pm(Y)|&\le 5\cdot10^{-16}\nu F,\\
 |I_\pm(U)-M_\pm(U)|&\le 10^{-18}\nu^2,\\
 |I_\pm(W)-M_\pm(W)|&\le .000020\nu^2,\qquad
 |I_\pm(S)-M_\pm(S)|\le .000005\nu^2.                           \tag{11}
\end{aligned}
\]
The first follows by (4)–(5), using \(L_0>24\) from \(\sigma\ge.505\). For the others compare by the same fraction \(x/p_1\) as in (5). Below \(x_{\min}=e^8 Q_2/(1.1D_0)\) both values after saddle subtraction vanish, by (6) and its small-\(x\) observation. We have \(a/x_{\min}\le2.21e^{-8}\nu\) and \((a/x_{\min})^2<5.51\cdot10^{-7}\nu^2\). For \(U\) use instead \(e^\gamma Q_1/(1.1D_0)\), with ratio at most \(2.21 e^{-\gamma-L_0}\nu\).

Here are details on integration for these comparisons. On \(x_{\min}\le x\le .02\) the change of either log radius or angle is bounded by \(6a^2/x^2+10^6\mu/x\) by the physical displacement estimate in (5), since the distance to the saddle exceeds \(1.3x\) along the comparing segment. On the rest the functions are constant, also after subtraction. Integrate these changes together with the density and phase errors in (5). In units \((a/x_{\min})^2\), the bound for the whole loop for a profile of supremum \(B_1\) after subtraction, with derivative bounds \(B_2,B_3\) in log radius and angle respectively, is
\[
               2.3\big[1.6 B_1+6(B_2+B_3)\big]+.001(B_1+B_2+B_3)
\]
for \(W,S\). Indeed use \(\int_{x_{\min}}^{p_1} f\,dx/x^3\le.56/x_{\min}^2\) by the split at .2. The constant-in-\(x\) part of the dimensionless time error here can be taken as \(10^4\mu\log(40/x_{\min})\) by starting the comparison only at \(x_{\min}\). Even for \(U\), where \(x_{\min}<3\cdot10^{-9}\), the same bound with .03 replacing the .001 allowance for the \(\mu\) terms suffices, since \(\mu\le a^2\) and the full integral of \(f/x^2\) is \(<2/x_{\min}\) on this range. The triples are \((1,.5,1),(1,1/K,0),(2.43,2.6,2)\) for \(W,S,U\), giving (11).

On each resonant orbit at these indices choose a single turn point, \(x=0\) for a crossing or \(x=a\) for a return. Place a conical bump \((1-r'/(.03 Q_i))_+\) about that point with distance \(r'\). It has squared gradient norm \(\pi/V\) and full weighted integral of modulus at least .01 on this orbit. It does not meet any other resonance or the critical graph. To verify this, at a crossing the physical displacement from the saddle is vertical up to \(O(\mu)\), of length \(2Q_i\sin\theta\) to relative error below .001. At a return the displacement is horizontal with length \(2Q_i\cos\theta\) to the same accuracy. This follows by (3)–(4) and the sine formula in (5). The diagonal Hessian there at the saddle is \((-\sigma\tan\theta,\sigma\cot\theta)\), and third directional derivatives are bounded by 3 from the three waves. Thus the central velocity component along the turn has magnitude between \(.34 Q_i\) and \(1.50 Q_i\). Throughout the ball this component keeps its sign with magnitude above \(.28 Q_i\), and speed is below \(1.6 Q_i\). The stream changes by less than \(.05 Q_i^2\) from the center, whereas \(\mu\ge .13 Q_i^2\) by (3)–(4). The next distinct index is separated by (4); equal-index disks at the same level are on opposite sides of \(z_0\). The arc in the ball is single: in the velocity direction use a graph by nonvanishing transverse stream derivative, or use the two quartic branches near a return and the one fixed sign of \(t-\pi\) near a crossing. In particular time differs from the central time by at most .22 on this part, and on \(|\Delta\tau|\le .03/1.6\) the bump dominates \(1-1.6|\Delta\tau|/.03\). This proves the claimed integral bound.

Subtract multiples of these bumps to cancel the errors in (11), adding both half-loop errors for the annulus. The supports are disjoint between contours except possibly at the same index where the disks and crossing occupy disjoint sectors. For the disks the return centers have opposite horizontal signs. Thus the series converges in \(H^1\), and the total additional gradient norm is at most
\[
 10^{-12} F+10^{-15}|\alpha|+.0020|\beta|+.00050|\zeta|.           \tag{12}
\]
Indeed at a given index the Euclidean multiplier on the single-side error is at most \(\sqrt6\sqrt{\pi/V}/.01<65\), and \(\sum_{i\ge2}\nu<1.001\). These corrections leave the main rows unchanged. This construction uses only actual traces of the final output, so critical rows on any nonsmooth infinite sums are unnecessary.

Finally (12) is below \(.0002 B_m+.004 B_n+2\cdot10^{-9}F\) by the coefficient bounds. Adding to (10) proves the first part of (1) by Cauchy, or use the norm of \((.9968 B_m,.91 B_n)\) and the remaining square margin. For the second part apply (9) to \(\alpha U\). For the inner profiles and bumps use their support radius \(4\cdot10^{-11}\): a function supported there has projected gradient norm at most \(81\sqrt{\pi/V}\,4\cdot10^{-11}\) times its gradient norm by Cauchy on each Fourier coefficient. This proves (1).

The estimates most needing independent scrutiny are (5)–(7) and (11), the antisymmetric phase convention, and the numerical losses when the inner and outer tests are combined.
