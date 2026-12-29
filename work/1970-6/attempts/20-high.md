# [1970-6](../../../catalog/1970/1970-6.json) · A common upper frequency

29 December 2026. **Candidate explicit estimate.** In the setting and notation of [18-hex-period](18-hex-period.md), for the equal triangular triple on its basic torus and \(0\le\phi\le10^{-22}\), the subtracted potential has upper bound \((10^{90}/\omega)D(h)\) on mean-zero admissible outputs for \(\omega\ge1\), with normalized area throughout. In particular \(\omega\ge10^{100}\) is harmless. Only positive frequencies need consideration by conjugation. This quantifies that note's high-frequency argument. Some coarse geometric bounds are recorded also for transfer at bounded frequencies.

## Geometric constants

Use \(x=|E+l|,\ y=x_c-x,\ P=P(E),\ p=P-P_c,\ b=\min(p,1)\), with \(E=H,\ l=\cos\phi\), and subscripts \(c\) denoting the polygon center. We use
\[
 \begin{gathered}
 4<P\le 30+7\log(4/x),\qquad .49<x_c\le4,\\
 3/x\le |P'|\le10/x\quad(x\le10^{-4}),\qquad
 .001\le |P'|\le10^{12}\quad(x\ge10^{-4}).                     \tag{1}
 \end{gathered}
\]
The period bound follows from [20-low](20-low.md), with the coefficient 7 exceeding \(2\pi\cdot1.11(1+10^{-40})\). For the lower bound use the center speed and monotonicity. At small \(x\) use the logarithmic series in [20-band](20-band.md). To detail the differentiation, \(|v-1|<.00011,\ |z|\le7x,\ |z'|\le7,\ |d_j|\le4,\ 0<b_j\le1\) there. With \(U=\log(4v^3/x)\), the series differs from \(U\) by at most \(8x(U+4)\), its derivative from \(U'\) by at most \(9(U+4)+9\) by geometric summation. Thus the derivative after multiplication by \(1/v\) and then by \(x\) differs from \(-1\) by less than .03, enough for (1).


For \(x\ge10^{-4}\) on triangles and on the positive-energy hexagon use (2) of 18-hex-period. The denominator \(D_t=(1-t)|E|^3+27t x/4\) has \(x\)-derivative between \(27t/4\) and 27. As \(D_t\le27\), averaging \(4\pi D'_t/(3D_t^{4/3})\) with the beta weight there of mean \(2/3\) proves the lower bound. The upper bound follows at \(|E|\ge.1\) from \(D_t>10^{-4}\). On the hexagon with \(E\le0\), formula (3) there uses kernels \((27x/4-tE^3)^{-a}\) for \(a=1/3,2/3\) with an extra factor \(-E\) on the second. Their inner denominators are between \(6\cdot10^{-4}\) and 8 with derivatives between 3 and 7. Thus \(|P'|\ge P/8\). The two positive constants in the representation are below \(10^3\) by evaluating at \(x=1/2\) using (1)'s period bound. This gives the upper estimate including at \(0<E<.1\) by differentiation of the same formula.

The radial area density \(P/(V|P'|)\) in \(dP\) therefore has ratio below \(10^{18}\) on any interval of length one. Indeed in the small-\(x\) part compare the \(x\)'s by integrating \(|d\log x/dP|\le1/3\), and on the rest use (1), also splitting a crossing at \(10^{-4}\). Write \(v=|\nabla H|\). We have
\[
 v^2\ge.04x\quad(x\le10^{-4}),\qquad v^2\ge .18 x^2 y
                      \quad\text{throughout each cell}.           \tag{2}
\]
The first follows by ordering the three cosine factors as in 20-band, with the smallest factor now at most \((10^{-4}/4)^{1/3}\). For the second, on each polygon
\(f=-\log(x/x_c)\)
has Hessian at least \(3/8\) times the identity from the product of three absolute cosines at half phases. Strong convexity gives \(|\nabla f|^2\ge(3/4) f\) by using the tangent quadratic lower bound at the point of interest and minimizing it. Apply \(f\ge y/x_c\).

Parametrize a cell by \(Z(P,\theta)\) with \(\theta=2\pi t/P\), time from a reflection-fixed section. On each regular orbit the section can be chosen at the fixed point near the midpoint of one specified edge, and continued along the fixed axis to the center. Indeed reflections permuting the phases preserve each polygon, and strict convexity of the levels gives a single intersection on the chosen radial half-line. Consecutive such sections through edge midpoints are exactly \(P/m\) apart with \(m=6\) or 3. Rotation cycles the three sections of each type and reflection reverses time. In particular \(Z_P\) has zero tangential component at all sections.


We claim
\[
 P\sqrt b\,|Z_P|\le10^{35},\qquad v/\sqrt b\le10^6 .              \tag{3}
\]
For the speed use \(v\le3,\ v^2\le6y\) by the Hessian upper bound and Taylor descent toward the critical value, and \(p\ge.001 y\) by (1). For Taylor descent one can also stay on the center ray near the center, using \(v\le3|Z-Z_c|\) and \(|Z-Z_c|^2\le(16/3)\log(x_c/x)\) from strong convexity, sufficient for the stated constant.

Put \(Y=\nabla H/v^2,\ U=J_{\rm rot}\nabla H,\ Z_P=Y/P'+\eta U\). Differentiation in physical time at fixed \(P\) gives
\[
 \eta_t=1/P-\operatorname{div}Y/P',
\]
by \(DU\,Y-DY\,U=-(\operatorname{div}Y)U\), which follows by differentiating \(Y\cdot\nabla H=1\) in the two coordinates. The scalar \(\eta\) vanishes at each section, and \(|\operatorname{div}Y|\le6/v^2\) since its numerator is a difference of two directional Hessians. For \(x\ge10^{-20}, y\ge10^{-8}\) use \(v^2\ge 4\cdot10^{-22}\) by (2), \(P<400\), and (1). This gives (3) by direct integration. For \(y<10^{-8}\), \(P<50,\ v^2>.03 y,\ b\le10^{12} y\), so the same integration using \(v\le 20\sqrt y\) gives (3).

Suppose \(x<10^{-20}\) and put \(q^2=x/(d^2 l)\). Between a section and the fixed chart cut at coordinate \(10^{-4}\), the speed is at least \(10^{-6}\) by the outer graph bound of 20-band-kernel. The transit time is below 100 by the critical radius formula and the time error \(10^{18}q^2\). Thus \(|\eta|\le100/P+10^{15}x\) there. Inside the turn, follow from the same cut to chart coordinate \(r=q\) on the incoming or outgoing branch, using the corresponding section. We have \(r/100\le v\le100r\), elapsed time below \(100+3\log(1/r)\) and time element at most \(3|dr|/r\) by \(XY=q^2\) and the chart derivative bounds. Consequently
\[
 |\eta|\le (100+3\log(1/r))/P+10^{15}x+10^6 x/r^2 .
\]
Multiplication by \(Pv\) gives (3), since \(r\ge q\ge\sqrt x,\ P\sqrt x<1\), and the normal term costs at most \(100Px/r\). The two branches use the preceding and following sections respectively, legitimate since both have \(\eta=0\).

## Summing the orders

With angular coefficients \(h_n(P)\), radial area \(d\mu\), (3) gives
\[
 \sum_n\|P\sqrt b\, h_n'\|_{L^2(d\mu)}^2\le10^{70}D(h),\qquad
 \sum_n\|n h_n/(P\sqrt b)\|_{L^2(d\mu)}^2\le10^{12}D(h).
\]
Here angular origin is allowed separately in each polygon. Also \(\|P h\|_2\le100\sqrt{D(h)}\) by [20-low](20-low.md) and the spatial fourth moment inequality. For \(n<0\) multiply the second estimate in norm by \(2\pi\|h\|_2/\omega\); this bounds the corresponding potential by Cauchy. For \(n>0\) discard nonpositive contributions and write \(P_n=2\pi n/\omega\). On \(P_n-P\ge1\) use the same argument with \( (1+P)|h|\), since \(P_n/(P_n-P)\le 1+P\).

For \(0<P_n-P<1\), write \(d_n=P_n-P_c\). When \(P_n-P\ge d_n/2\) the multiplier times \(b\) is below 20 by \(P_c<10\) and \(b\le d_n\). Hence this region costs at most \(20(2\pi/\omega)^2 10^{12}D(h)\). Otherwise \(P,b\) are within a factor two of their values at the pole. Use the Hardy inequality from the trace zero as in 18-hex-period, with norm constant \(2\cdot10^9\) from the density ratio. The cost is bounded by
\[
 \frac{10^{12}}\omega
 \sum_n\|P\sqrt b\,h_n'\|_2\|n h_n/(P\sqrt b)\|_2
\]
by Cauchy and \(P/n\le2\pi/\omega\). Summation proves the claimed upper bound.

