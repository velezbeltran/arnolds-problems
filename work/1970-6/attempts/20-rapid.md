# [1970-6](../../../catalog/1970/1970-6.json) · Rapid orbit inversion from the signed harmonics

29 December 2026. **Candidate auxiliary result** for the equal triangular family in [20-signed](20-signed.md). I derive an elementary two-parameter inversion for each of the three periodic cells at
\[
          |\phi|\le .20,\qquad 0<\Omega\le .33 .
\]
Here \(\Omega\) is the angular speed of the orbit itself. Only exponentially convergent products and monotone scalar equations are needed. I use the quartic residue observation of reviewer 16. This is a coefficient formula and gives no harmonic sign by itself.

On the hexagon put \(m=6\) and on the triangle with \(\sum u_j=2\pi-\phi\) put \(m=3\). Obtain the other triangle by replacing \(\phi\) by \(-\phi\) and negating all \(u_j\). In the convention of 20-signed also shift angle by \(\pi\) after negation to keep the maximum at angle zero. In particular this sends \((a,b)\) of that note to \((-b,-a)\).


Define \(T\ge2.4,\ |\chi|\le .22\) and put
\[
 \delta=2\pi T/m,\qquad p=e^{-\delta},\qquad z=e^{2i\chi},\qquad
 a=e^{-(\pi/2-\chi)/T}.
\]
Use periodic sequences indexed from zero and these choices,
\[
\begin{array}{c|c|c|c|c}
 m& b & (c_0,\ldots,c_{m-1})& t_r & \gamma\\\hline
 6&-e^{-(\pi/2+\chi)/T}&(0,-1,-1,0,1,1)&(-1)^r&1\\
 3&e^{-(3\pi/2+\chi)/T}&(0,-1,1)&1&-1 .
\end{array}
\]
Compute
\[
 g=\sum_{r\ge1,\ s=\pm1}
      -t_r c_{1+sr}
  \log\left(\frac{1+t_r z^{\gamma s}p^r}{1-t_r p^r}\right),       \tag{1}
\]
with log zero at \(p=0\). My equations are
\[
 \boxed{\phi=\gamma\chi+3\Im g,\qquad
        \Omega=d\cos\chi\,e^{\Re g}/T,\qquad d=\sqrt3/2 .}         \tag{2}
\]
Solve the first at fixed \(T\), then the second at fixed phase. Here \(p<.082\) for \(m=6\) and \(p<.0066\) for \(m=3\).


## Periodized profiles

Write \(x=T\theta\), with \(\theta\) increasing in flow time from the maximum of \(u_1\). Use \(f_s(x)=\cos\chi/(\cosh x-s\sin\chi)\) and its decreasing primitive
\[
 R_s(x)=2\arg(1+i e^{is\chi}e^{-x}),\qquad
 R_s'=-f_s,\qquad R_s(-\infty)=\pi+2s\chi .
\]
Take the continuous argument equal to zero at \(+\infty\). Whenever a physical orbit has the indicated sign type of \(a,b\), the representation of 20-signed yields
\[
         \frac{du_1}{dx}=\sum_{j\in\mathbb Z}c_j f_{t_j}(x-j\delta).
                                                                    \tag{3}
\]
Use
\[
 \int_{\mathbb R}f_s(x)e^{i\xi x}dx=
      2\pi\frac{\sinh((\pi/2+s\chi)\xi)}{\sinh(\pi\xi)}
\]
by the first integral of [20-band](20-band.md), or a shift by \(2\pi i\) and the two enclosed simple poles. At index \(n\) for the \(2\pi T\)-periodic function, unfold (3) using \(\xi=n/T\).


When \(m=3\) this gives the factor \(-2i\sin(2\pi n/3)/T\) times the displayed hyperbolic ratio with \(s=1\). When \(m=6\) combine the ratios with \(s=1,-1\) in the same formula with relative sign \((-1)^{n+1}\). In both cases the resulting ratio or sum equals \((a^n-b^n)/(1-(ab)^n)\). This proves (3) including the zero mean.

To recover \(u_1\) start with a periodic step function having jump \(c_j(\pi+2t_j\chi)\) at \(j\delta\). Its value \(M\) on \(-\delta<x<\delta\) is set by the orbit mean. To it add for all \(j\)
\[
  -c_j\operatorname{sign}(x-j\delta)R_{t_j}(|x-j\delta|).
\]
The series converges locally uniformly off the step points. The jumps cancel, and the derivative between them is (3). At a jump use the continuous extension. Every set of translates in one congruence class has mean zero by oddness after unfolding. Thus from the phase sum,
\[
                 M=\pi-(\phi+2\gamma\chi)/3 .
\]
This last formula uses the hexagon mean \(-\phi/3\) or the chosen triangle mean \((2\pi-\phi)/3\). For example with \(m=6\) the six step values, counting from the interval just to the right of zero, are
\(M,M-\pi+2\chi,M-2\pi,M-2\pi,M-\pi+2\chi,M\).


## A residue

Let \(w=x-\delta\). At the event \(j=1\) the local lift is \(M-(\pi+2t_1\chi)+R_{t_1}(w)\) plus the tails from the other events. Continue its exponential using
\[
 e^{i R_s(w)}=(1+i e^{is\chi}e^{-w})/(1-i e^{-is\chi}e^{-w}).
\]
This has a pole at \(w=i(\pi/2-s\chi)\), with residue \(2\cos\chi\,e^{is\chi}\). The other factors converge normally and are nonzero there, by the positive horizontal distances. Their product is \(e^g\). In detail the factor for the future event \(1+r\) is the \(c_{1+r}\) power of \(e^{iR_{t_{1+r}}(r\delta-w)}\); the one for the past event \(1-r\) uses \(e^{iR_{t_{1-r}}(r\delta+w)}\) with exponent \(-c_{1-r}\). Substitution gives (1). Thus the residue of \(e^{iu_1}\) in \(x\) is
\[
                  2\cos\chi\exp\{ i(\gamma\chi-\phi)/3+g\}.
\]
On the other hand it is \(2T\Omega/d\) by the quartic in [16-nome](16-nome.md), or its leading coefficient and continuity. In its convention the pole has exponentiated angular position \(b\zeta^{-1}\) on the hexagon and \(a\zeta\) on the specified triangle. Equating modulus and argument gives (2), with the branch determined by continuity from \(\phi=0,\chi=0\).


## Inverting the equations

Put \(D=p\partial_p\). On the hexagon separate
\(g_1=\log((1+p)/(1-zp))\).
For each \(r\ge2\) there are at most two nonzero factors, and at \(r=2\) only one. Hence
\[
 |g-g_1|,\ |\partial_\chi(g-g_1)|\le .21p,\qquad
 |D(g-g_1)|\le .44p.
\]
Indeed the last bound follows by
\(4p^2/(1-p^2)+4p^3(3-2p)/((1-p)^2(1-p^3))\), and for the first two omit the multipliers \(r\) from the geometric sum. Also
\[
 \Im\partial_\chi g_1=2\Re(zp/(1-zp))\ge1.64p,\quad
 \Re Dg_1\ge1.74p,\quad |\Im Dg_1|\le .51p .
\]
Use \(\cos(2\chi)\ge.904,\ |\sin(2\chi)|<.427\) and \(p\le.082\). Thus \(\chi+3\Im g\) is strictly increasing with derivative at least one, and vanishes at zero. At fixed phase the solution has \(|D\chi|\le2.85p\). Consequently
\[
 D\log(\cos\chi\,e^{\Re g})\big|_{\phi}
 \ge1.30p-(\tan(.22)+2p/(1-p)+.21p)\cdot2.85p>0 .
\]
In particular the speed in (2) decreases with \(T\). At \(T=2.4\) it is above .33 since \(\Re g_1\ge0\).


On the triangle use \(p\le .0066\) and
\[
 |g|,\ |\partial_\chi g|,\ |Dg|\le4p/(1-p)^3<.027.
\]
Thus \(-\chi+3\Im g\) decreases, with derivative at most \(-.919\). It vanishes at zero and its endpoint absolute values exceed .20. The solution has \(|D\chi|<.089\). In the logarithmic derivative of the speed in \(T\), the term besides \(-1\) has modulus at most
\[
 \delta\left(\frac{4p}{(1-p)^3}+
      (\tan(.22)+.027)\frac{12p}{.919(1-p)^3}\right)<.26 ,
\]
since \(\delta p\) decreases in this range. At \(T=2.4\) speed is again above .33. In both cases the speed tends to zero as \(T\to\infty\).

Finally these solutions are realized by the actual orbits. All the specified orbits exist because the center angular speeds exceed .33 and the period increases to infinity on each polygon, by [18-hex-period](18-hex-period.md). On the phase-zero line \(a=-b\) on the hexagon and \(b=a^3\), \(a>0\) on the chosen triangle. This follows also from the symmetric positions of [20-position](20-position.md) with the angle at maximum of \(u_1\). Thus \(\chi=0\), and as \(\Omega\) decreases to zero the symmetric formulas give \(T\to\infty\). By continuity it cannot cross 2.4 through \(\Omega=.33\) because (2) at that boundary has larger speed.


Keep \(\Omega\) fixed and vary phase from zero. The signed pair is continuous by 20-signed, and on this branch \(0<|ab|<1\) parametrizes \(T\) by \(-\log|ab|=\pi/T\) or \(2\pi/T\). The sign convention persists up to any exit from the stated rectangle in \((T,\chi)\). There is no exit through \(T=2.4\) by the speed estimates, or through \(|\chi|=.22\) by strict monotonicity with endpoint values beyond the allowed phases. There is no exit to infinity since the speeds converge uniformly to zero there. Thus the physical orbits remain on this branch and the two scalar inversions recover them uniquely.

