# [1970-6](../../../catalog/1970/1970-6.json) · Quantitative transfer of a symmetric margin

29 December 2026. **Candidate conditional implication.** Consider the basic equal triangular triple in the conventions of [18-phase](18-phase.md). Use the following lower bound at phase zero for \(.005\le\omega_0\le 2\cdot10^{100}\), with all regular trace zeros imposed,
\[
 \mathcal F_{0,\omega_0}(f)
 \ge 10^{-10000}\int_{K_0}\sum_{n\ne0}|f_n|^2\,d\mu_0,\qquad
 K_0=\{x,y\ge10^{-1000}\}.                                         \tag{1}
\]
Here \(x=|E+l|,\ y=x_c-x,\ l=\cos\phi,\ k=\sin\phi,\ E=H\), \(x_c\) is the value at the cell center, \(P=P(E)\) the period, \(d\mu=P|dE|/V\) on each cell and \(f_n\) are orbit coefficients on \(e^{-in\theta}\). The area-average gradient square is \(D\). The subtracted potential in \(\mathcal F\) is \(V_n=P_n/(P_n-P)\) with \(P_n=2\pi n/\omega,\ V_0=0\), and the resonance condition is \(f_n(P_n)=0\) for each regular pole. The zero-mean requirement in (1) is immaterial by subtracting a spatial constant.

I prove that (1) suffices for strict positivity on nonzero mean-zero admissible outputs at all nonzero frequencies for
\[
          0\le\phi\le\eta^{10000},\qquad \eta=10^{-20000} .           \tag{2}
\]
The small explicit interval is chosen for quantitative verification. This does not locate the actual end of the stability interval. For the symmetric input see [17-margin](17-margin.md) and [20-margin](20-margin.md) for the remaining sectors. Use [20-low](20-low.md), [20-high](20-high.md) and [20-center](20-center.md) throughout. By the first two it suffices to consider \(.005 l\le\omega\le10^{100}\). All changes of variables below are between physical tori with the same lattice. No smoothness of a trial at critical levels is assumed beyond \(H^1\).

## Where a nonpositive example must have mass

Suppose there is a nonzero \(h\) with \(\mathcal F_{\phi,\omega}(h)\le0\). In each cell remove a resonant angular coefficient on its entire inner disk if the area radius \(R\) of its pole is at most \(10^{-100}\), as in 20-center. There is at most one such pole per cell by period spacing at least \(6\cdot10^{-100}\), (1) of 20-high and \(y\le 2R^2\) there. Use the ordinary physical center speed when converting back from the normalized calculation. Call the result \(g\). It is still mean zero, and nonzero by strictness for a removed coefficient. Normalize both by \(D(g)=1\). Then
\[
 \mathcal F_{\phi,\omega}(g)+\sum R^8 D_0(v e^{in\theta})\le 10^{-94},
                                                                    \tag{3}
\]
where the sum is over removed modes, and \(D_0\) is ordinary disk energy with the same area normalization.

We detail some sizes. A removed order has nonpositive remaining potential. All other active positive poles have \(P_n-P_c>10^{-210}\) by the expansion in 20-center, since \(y\ge .1R^2\) for a disk edge at small radius, and \(|P'|\ge.001\). Use collars \(|P-P_n|\le10^{-350}\) for these other poles. Cauchy from the zero and integration in \(P\) bound each absolute pole integral by
\[
 P_n\,10^{-350}\cdot 10^{18}
       \int_{\rm collar}|(g_n)'|^2\,d\mu .
\]
Indeed integrate the derivative square first up to the pole and use the density ratio in 20-high. Since \(b=\min(P-P_c,1)\ge10^{-211}\) here, the estimate there for \(\sum\|P\sqrt b\,(g_n)'\|_2^2\) makes the total below \(10^{-45}\). The remaining upper envelope \(1+10^{350}P\) gives integral below \(10^{355}\) by \(\|g\|_4^2\le4,\ \|P\|_2<100\). On \(x<10^{-940}\) or \(y<10^{-940}\) alone it costs below \(10^{-80}\) by \(\int_{\rm ends}(1+P)^2d\mu<10^{-920}\), from \(P\le30+7\log(4/x)\). On the complement \(P<20000\), and the potential must pay at least \(1-10^{-94}\) in total by (3). Hence
\[
 \int_{\{x,y\ge10^{-940}\}}\sum_{n\ne0}|g_n|^2\,d\mu\ge 10^{-360},
 \qquad\sum R^8D_0(v e^{in\theta})\le10^{356}.                      \tag{4}
\]


Put back the removed orders with \(R\ge\eta^2\) only, obtaining \(h_1\). The inequality in the still-deleted disks gives \(\mathcal F(h_1)\le10^6\eta^2\), since the gradient there is that of \(g\). By (4) and the metric bound at disk centers,
\[
                 D(h_1)\le\eta^{-17}.
\]
The mass in (4) does not decrease, since each restoration is orthogonal in angular modes. Every pole with \(P_n-P_c<\eta^5\) has had its adverse part deleted.

Make \(h_1\) constant near the center of each cell. In each cell choose either \((r_1,r_2)=(\eta^{100},\eta^{130})\) or \((\eta^{150},\eta^{190})\) so that \([r_2/2,2r_1]\) contains no pole radius. This is possible since at most one such small pole occurs there.

In the ordinary area disk of radius \(r_1\) minimize
\[
             D_0(f)+\sum_n\int(V_n)_-|f_n|^2\,d\mu
\]
with the same boundary trace, subject to every deleted order remaining zero on its entire adverse disk. This last condition is a zero restriction on a subdisk or the entire disk. The minimum exists by weak lower semicontinuity, or by independent radial minimizations. The negative multiplier part has form bound \(100D_0\) here. Indeed it occurs for positive \(n\) only. When \(\omega\ge n\Omega_c\) use \(9/r^2\) by 20-center. Otherwise on the exterior side of a pole within the disk use \(9/(r^2-R^2)\) by the same derivative bound. Up to \(2R\) apply \(|f_n(r)|^2\le(r-R)\int_R^r|f_n'|^2ds\) from the zero and past \(2R\) use \(12/r^2\).

The minimizing nonconstant coefficients have absolute value at most \(|f_n(r_1)|(r/r_1)^{|n|}\). Indeed after rotating the boundary value to be real nonnegative, uniqueness and taking the absolute value give a nonnegative minimizer. The harmonic power is a supersolution by nonnegativity of the added potential and comparison at the inner zero. Equivalently test the difference against its positive part. Multiply the nonconstant coefficients by a cutoff linear from zero to one on \([r_2,2r_2]\), zero inside, one outside. By stationarity against \((1-\chi)^2 f_n\) the energy increase in the minimized form equals the integral of \(|\chi'|^2 |f_n|^2\) summed over nonconstant modes. This costs at most \(10(r_2/r_1)^2 D_0(h_1)\) on this disk by the displayed pointwise bound and the ordinary disk trace estimate \(\sum_{n\ne0}|n| |f_n(r_1)|^2\le D_0(h_1)\) with consistent angular normalizations, obtained by harmonic extension.

The physical metric differs from identity by at most \(10^3 r_1\) by 20-center. Thus the increase in gradient plus negative-multiplier cost is below \(10^6\eta^{60}D(h_1)\). For the positive multiplier part only the old integral needs an upper bound. A pole with \(P_n-P_c<\eta^5\) gives zero on its adverse side, and the other positive multipliers are at most \(100\eta^{-5}\) here by (1) of 20-high. Thus loss is at most \(10^4\eta^{95}D(h_1)\) by the area fraction and \(\|h_1\|_4^2\le4D(h_1)\). After subtracting a spatial constant denote the result by \(w\). It has all the trace zeros, is constant on \(y\le\eta^{390}\), and satisfies
\[
             D(w)\le\eta^{-18},\qquad\mathcal F(w)\le\eta .       \tag{5}
\]
It retains the mass lower bound in (4).


## A period-matching map with bounded distortion

We give details since matching angular coordinates directly, even at equal rescaled period, can have unbounded normal derivatives along an edge. Use a variable phase \(0\le\sigma\le\phi\), writing \(l,k\) now for its cosine and sine. Let \(s=H+l\) carry its sign, \(x=|s|\), \(W(s,\sigma)=lP\) on the specified branch. Put
\[
                \rho(s,\sigma)=-W_\sigma/W_s .
\]
This is the rate of change in \(s\) for fixed \(W\). Uniformly,
\[
 \begin{split}
 |\rho|+|\rho_s|&\le10^{300},\\
 |\rho+3ks/l|+x|\rho_s+3k/l|
        &\le 10^{15} x^2\log(1/x)\qquad (x<10^{-20}).
 \end{split}                                                       \tag{6}
\]
For the first bound at \(x\ge10^{-20}\), use (1) of 20-high for \(W_s\) and the same integral representations for second derivatives. Specifically use the positive beta integral on triangles and \(E\ge.1\), otherwise the two-term representation. Their inner denominators exceed \(10^{-20}\), and inner derivatives through order two are below 100, so all first and second derivatives are below \(10^{80}\).

Near zero put \(u=s/(4l^3)\). In units \(m/d\), \(m\) the number of visits per lap, \(W\) has the expression
\[
 \frac1{1-4l^2 u}\sum_{j\ge0} b_j
 \left(\frac{-27u}{(1-4l^2u)^3}\right)^j
 \big[\log(1/|u|)+3\log(1-4l^2u)-d_j\big]
\]
by 20-band. The two analytic coefficients of \(\log(1/|u|)\) and 1 are bounded by 10 on \(|u|\le.001,\ |\sigma|\le.1\) complex by geometric summation with \(b_j\le1,\ |d_j|\le4\). Their constant terms are 1 and 0. For the difference from \(\log(1/|u|)\), Cauchy bounds on the series give \(10^7 |u|\log(1/|u|)\) also after up to two logarithmic \(u\) derivatives and up to one \(\sigma\) derivative at fixed \(u\). Indeed the coefficient bound is \(10\cdot1000^j\) or \(200\cdot1000^j\) for the phase derivative, with factors at most \(4j^2\) after logarithmic derivatives for \(j\ge1\). Therefore implicit differentiation at fixed \(W\) gives (6), since \(s=4l^3 u\).

Let \(e_j\) be the three unit covectors, \(u_j=e_j\cdot z-\sigma/3,\ S=\sum\sin u_j\), and
\[
 X=\frac2{3l}\sum e_j\cos u_j,\qquad
 Y=X+\left(\rho+(k+2S/3)s/l\right)\frac{\nabla H}{|\nabla H|^2}.
\]
In fact \((\partial_\sigma+X\cdot\nabla)s=-(k+2S/3)s/l\) and \(\operatorname{div}X=-2S/(3l)\). For the first identity use \(\sum\sin u_j\cos u_j=sS+kH\) by the phase sum, and \((\partial_\sigma+X\cdot\nabla)u_j=\cos u_j/l-s/(3l)\). Thus \(Y\) matches \(W\).


Quantitatively \(Y\) extends continuously, with bounded first derivatives, through the saddle graph, and
\[
 |\operatorname{div}Y+2k/l|\le10^{30}\sqrt x
                           \qquad(x<10^{-20}).                   \tag{7}
\]
Indeed, writing \(v=|\nabla H|\), we have \(|S-3k|\le100v\). Order the three numbers \(|\cos((u_j+\sigma)/2)|\) as in 20-band. With second smallest \(a_2\) the first two angles differ from \(\pi\) by at most \(\pi a_2\), and the third is fixed by their sum. At the corresponding vertex \(S=3k\), and \(v\ge.4a_2\) there in the small-\(x\) region by the product derivative estimate of 20-high. Write the bracket in \(Y\) as \(2s(S-3k)/(3l)+J\) with \(J=\rho+3ks/l\). The derivative of the factor \(s\) in the first term contributes \(2(S-3k)/(3l)\) to the divergence, cancelling the variation of \(\operatorname{div}X\). The rest costs at most
\(10^4 x/v+|J_s|+10|J|/v^2\)
using the Hessian bound 3. This gives (7) by (6) and \(v^2\ge.04x\). The full spatial derivative of \(Y-X\) has the additional bound \(100|S-3k|\) from differentiating \(s\), which tends to zero at the vertices. The added vector vanishes on the graph with the indicated continuous derivatives along regular arcs, by (6) and the smoothness of \(H\). This proves the claimed extension.

Multiply \(Y\) by a piecewise linear cutoff in \(y\), zero through \(\eta^{450}\) and one beyond \(2\eta^{450}\). Denote the resulting vector field by \(Y_c\). On its nonzero set away from (7), \(v^2\ge10^{-42}\eta^{450}\) by (2) of 20-high. Hence by (6)
\[
 |Y_c|+\operatorname{Lip}Y_c\le\eta^{-1200},
\]
where the Lipschitz constant is spatial, uniformly in phase. Integrate in \(\sigma\) to obtain the map \(\Phi\) from phase zero to phase \(\phi\). It preserves the polygon labels and maps the graph to the graph. Its displacement and derivative change from identity are at most \(\eta^{8700}\) by (2) and Gronwall. The center values vary by at most \(2\phi\), so \(x,y\) change by at most \(\eta^{8600}\). Thus for \(y\ge\eta^{400}\) the map matches \(P_0=lP_\phi\) exactly. In the remaining center disks the composed function \(f=w\circ\Phi\) is constant and \(w\) is constant on their images.

On matched orbits use the reflection-fixed sections of 20-high and angles in positive time. Write \(\beta=\beta(\theta)\) for the image angle. Then
\[
 |\beta'-1|+|\beta-\theta|\le\eta^{8500}\sqrt{x_0} .             \tag{8}
\]
In fact \(X,Y\) respect the reflections, so the angle origins correspond. The ratio of the physical area Jacobian to its angular mean on an orbit equals \(\beta'\) by the radial measure formula, since the radial coordinate is matched independently of angle. Integrate the divergence in \(\sigma\) for that Jacobian. If \(x_0<10^{-21}\), (6) ensures \(x\) stays between \(x_0/2\) and \(2x_0\), so (7) applies after cancelling the common constant. Else the global derivative bound suffices. This proves (8) including the displacement by angular integration.


## Correcting every symmetric pole

Set \(\omega_0=\omega/l\). Use \(P,x,y\) now on the phase-zero torus. At a matched orbit put \(A(P)=\langle|f|^2\rangle_\theta^{1/2}\). The angular coefficient change has the estimate
\[
 |f_n-w_n|\le2\eta^{8500}\sqrt x(1+|n|) A(P)                     \tag{9}
\]
by changing variables in the integral, where \(w_n\) is evaluated at period \(P/l\). We correct the phase-zero resonances with \(y\ge\eta^{400}\). All remaining resonant traces are already zero on the constant disks. Write \(P_j=2\pi j/\omega_0\) for the regular resonant periods in a given cell and \(x_j\) for their \(x\) coordinates.

We record the weighted estimate
\[
                   \sum_j x_j P_j^4 A(P_j)^2\le\eta^{-600}.        \tag{10}
\]
Indeed \(m(P)=P/(V|P'|)\ge 10^{-16} x P\) by (1) of 20-high. Use disjoint period intervals of length \(a_*=\eta^{500}\) starting at the chosen resonances, so \(b\ge\eta^{402}\). Integrate the fundamental theorem on \(A^2\) over each interval. Comparing densities and using \(P_j\le P\) shows that the left side is bounded by
\[
 10^{36}\int P^3(a_*^{-1}A^2+2A B)\,d\mu,\qquad
                 B=\langle|f_P|^2\rangle_\theta^{1/2},
\]
over the intervals. Here \(\|P\sqrt b B\|_2\le10^{35}\sqrt{D(f)}\) by 20-high. Also \(\|P^2 A\|_2\le 10^{20}\|f\|_4\), since \(\|P\|_8\le10^6\) by integrating (1) of 20-high in \(x\). The map distortion and (5) give \(D(f)+\|f\|_4^2\le\eta^{-19}\). Cauchy proves (10).

For each such pole, choose a point of speed \(v\) on that orbit with \(v^2\le10^{24}x_j\). This is automatic for \(x_j\ge10^{-20}\), and otherwise use \(X=Y=q\) on the physical turn in the chart of 20-high. Take the linear tent on a physical ball of radius \(r_b=\eta^{1000}v\) about this point, one at the center and zero on the boundary. Its support stays inside the same polygon, with \(|\Delta x|\le2v r_b\) by Taylor and \(|\Delta P|\le10^{40}\eta^{1000}\) by 20-high. Thus it meets no other pole and these balls are pairwise disjoint. The level in the ball is a single graph piece by projecting to the tangent at its center, since the gradient changes by at most \(3r_b\). More explicitly the normal derivative is at least \(.99v\) on the twice enlarged square, so the graph extends over the whole projected interval there by Taylor. Its slope has modulus below .01. The elapsed time along the part in the ball is below \(4\eta^{1000}\), so rotation of the phase in the target coefficient is below .01, while on a central piece of time length \(.2\eta^{1000}\) the tent exceeds \(1/2\). Its normalized trace therefore has magnitude at least \(.05\eta^{1000}/P_j\).

Multiplying this tent by an appropriate scalar cancels the residual \(f_j\) from (9), since \(w_j=0\). Its unit squared \(H^1\) cost is below 10. Summing over cells and poles by disjointness, (9), (10) and \(j\le10^{100}P_j\) gives a corrected \(f_*\) with
\[
                  \|f_*-f\|_{H^1}\le\eta^{7000}.                 \tag{11}
\]
In fact the squared cost is bounded by \(10^{210}\eta^{17000-2000-600}\). Every fixed regular trace passes to the \(H^1\) limit. All corrections are away from \(y\le\frac12\eta^{400}\), by the stated \(\Delta x\) estimate.


## Passing the potential

Outside the disk \(y\le\eta^{400}/2\), the matching argument applies unchanged, since its cutoff is at \(2\eta^{450}\). Thus both sides have the same multipliers at matched periods. On the remaining disk and its image the potential vanishes on the functions being compared. The two radial densities under period matching differ by a relative factor at most \(\eta^{8600}\) by the Jacobian bound. For each individual order remove a collar \(|P-P_n|<\eta^{1000}\) of its phase-zero pole in evaluating the corresponding term, using the matching collar on the other side. If it intersects the comparison region, \(P_n-P_c\ge\eta^{402}\) on both sides in their own period units by (1) of 20-high and the cutoff distance from the center. In particular both poles are regular. The same absolute pole estimate as in (3), with collar width at most \(2\eta^{1000}\), \(b\ge\eta^{403}\), and \(D\le\eta^{-19}\), shows that the sum of the collar costs for the two outputs is below \(\eta^{570}\). This uses the exact zeros after (11).

Off these collars the uniform absolute multiplier bound is \(1+P\eta^{-1000}\). It therefore costs at most \(\eta^{5900}\) in the integral to remove the correction (11), by Cauchy, the fourth moment spatial inequality applied after subtracting the mean, and \(\|P\|_2<100\). The radial density variation likewise costs at most \(\eta^{7500}\). To finish comparing \(f,w\), write each multiplier as 1 plus a remainder, restoring the baseline 1 also on the individually omitted collars and taking remainder \(-1\) there. Compare the sums of the baseline by Parseval and (8), including the \(n=0\) baseline. For \(|n|>\eta^{-100}P\), the remainder has absolute value below \(\eta^{99}\) by the frequency bound. For all remaining orders its contribution to the difference of the sums is at most
\[
              100\eta^{8500}\eta^{-200}P^2(2+P\eta^{-1000}) A(P)^2
\]
pointwise by summing (9), since \(|f_n|+|w_n|\le3A\). These estimates integrate to less than \(\eta^{70}\), again by the period moments and \(\|f\|_4^2\le\eta^{-19}\).

Together with the gradient change under the map and (11), this proves
\[
                    \mathcal F_{0,\omega_0}(f_*)\le2\eta .
\]
On the other hand, the phase-\(\phi\) region in (4) pulls back into \(K_0\). At fixed orbit the nonconstant mass is the squared distance to constants, which changes by at most a relative factor \(\eta^{8400}\) by (8) before the correction. Using the radial Jacobian bound and (11), the nonconstant mass of \(f_*\) integrated over \(K_0\) is therefore at least \(10^{-361}\). Under (1) this contradicts the displayed upper bound, proving the conditional claim.

