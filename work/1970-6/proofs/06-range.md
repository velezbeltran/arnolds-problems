# Periodic coefficient on analytic spheres

29 December 2026. **Pass** on [00-weyl](../attempts/00-weyl.md), hash fe9a077a7a5e, given [19-weyl](../attempts/19-weyl.md), checked in [06-weyl](06-weyl.md).

* The angular change has Jacobian reciprocal squared stretch. The two time factors and vorticity derivative cancel it with the stated powers. The inverse tensor in the remaining integral acts on the initial vorticity covector, producing the final covector norm by transport. Reversal of time and base point preserves the trace in dimension two, so the two terms are equal. The constant is \(4/(192\pi)\) before the trace denominator.
* At the poles write \(D=R^{5/2}f(s)\). Then \((A-R)/R^2=u f\), \(B/R=v(5R'f/2+Rf')\), and \(R/A=(1+Ru f)^{-1}\) is analytic. These remove all coordinate denominators in the difference tensor. Its pole values vanish. The prescribed vorticity and exact pressure hold globally by continuity. The mean of \(A\) is \(R\), giving the integral \(32\pi/3\) and upper endpoint \(1/18\).
* In the angle average the difference is \(2RD'\sin q(\cos p+e\cos q)\), as claimed. The two logarithms come from independent neighborhoods of \(\sin q=0\) and \(\cos(ms)=0\). The bounded derivative error is harmless, as \(1+|u+v|\) and \(1+|u|\) are comparable for bounded \(v\). The cap mass and latency of partial periods meet the upper bound. The lower bound on central whole periods and interpolation in amplitude prove the full range, even for a preassigned small relative speed error. No monotonicity in amplitude is needed.

## Proposed refinement for independent verification

For fixed \(0<a<1/2\), the example appears to satisfy the exact equivalent
\[
 \lim_{m\to\infty}\frac{m C}{(\log m)^2}
             =\frac{(1-a^2)^{3/2}}{6\pi^2 a}.
\]

Indeed symmetrize the weight \(A_1\) into \((A_1+A_2)/2\) in the ordered pair of angles. With \(b,e,p,q\) as in 00-weyl set
\[
 u=\cos p,\qquad c=-e\cos q,\quad r=1-cu,\quad
 L=r^2-e^2(1-u^2)\sin^2 q,\quad B=b|\sin q|.
\]
Then \(C=(1/24)\int_{-1}^1 R\,J(b,e)\,ds\), where \(J\) is the normalized angle average of \(rL/(r^2+B^2(u-c)^2)\). This prefactor uses \(2\pi\) for longitude and \(4\) for the gradient norm multiplier. Average first in \(u\) with density \(1/(\pi\sqrt{1-u^2})\). For \(B\ge1\) the result is
\[
 \frac{(1-e^2)\sqrt{1-c^2}}{B}
      +O\big(B^{-2}\log(2B)\big).
\]
To see this, freeze \(r,L\) and the density at \(u=c\) on \(|u-c|\le1/4\). The error integrand is bounded by \(C_0|u-c|/(1+B^2(u-c)^2)\) since \(r\ge1/2\), uniformly even in \(q\). The original tails and extension of the frozen kernel to the line cost \(O(B^{-2})\). Integrating on the line gives the stated term since \(L(c)=(1-c^2)(1-e^2)\). In \(q\), the small-\(B\) region and integral of the error cost \(O(1/b)\) for \(b\ge2\). Replacing \(\sqrt{1-c^2}\) by \(\sqrt{1-e^2}\) also costs \(O(1/b)\) by their \(O(\sin^2 q)\) difference. Thus uniformly
\[
 J(b,e)=\frac2\pi(1-e^2)^{3/2}
                \frac{\log(2+b)}{1+b}+O((1+b)^{-1}).
\]

Fix \(0<\delta<1\) and first restrict to \(|s|\le1-\delta\). There \(e=a\sin(ms)+O_\delta(1/m)\), \(b=am R x+O(1)\) with \(x=|\cos(ms)|\). Consequently
\[
 R J(b,e)=
 \frac{2(1-a^2)^{3/2}}{\pi a}\frac{\log(2+mx)}{1+mx}
 +O_{\delta,a}\left(\frac{1+x^2\log(2+mx)}{1+mx}\right).
\]
In fact the two logarithms differ by a bounded amount, the change in the reciprocal denominator after including \(R\) costs \(O_{\delta,a}((1+mx)^{-2})\), and the error in the factor with \(e\) is \(O_\delta(x^2+1/m)\). The integrated error is \(O_{\delta,a}(\log m/m)\). In the main term replace by the period average, with endpoint cost \(O(1/m)\). That average is
\[
 \frac2\pi\int_0^1 \frac{\log(2+mx)}{1+mx}
                 \frac{dx}{\sqrt{1-x^2}}
 \sim\frac{(\log m)^2}{\pi m},
\]
since dropping the square-root weight costs \(O(\log m/m)\).
By the uniform upper bound of 00-weyl, the discarded caps contribute at most \(O_a(\delta(\log m)^2/m+(\log m)/m)\), including partial periods. Letting \(\delta\) decrease to zero now gives the equivalent.
