# [1970-6](../../../catalog/1970/1970-6.json) · A radial correction at two tied triangular maxima

29 December 2026. **Candidate extension of [18-hex](18-hex.md).** Use its case 2, coordinates, orientation \(L=-H_y\partial_x+H_x\partial_y\), area, and notation \(h,k,l,\kappa\), but assume only \(0<c<1\). This note supplies an additional mode and its cost, independently of any optimization of the joint criterion. In particular it applies at \(h=0\). It does not treat \(c=1\), where the principal graph changes.

In the two lifted polygons take real \(a_s,a_t,a_r\) and put
\[
 Z=2a_s s+2i a_t t+\tfrac4{\sqrt3}a_r\log|\cos s|,\qquad P=LZ .
\]
The radial contribution to \(P\) is \(a_r D\) where \(D=-2\sin s\sin t=\cos u-\cos v\), again in the first eigenspace. The two lifts of \(t\) are centered at 0 and \(\pi\) respectively. By integration along each orbit, the average of \(P\) vanishes and integration by parts against a primitive is valid. Equivalently one can integrate on compact bands of regular orbits and take limits by integrability of \(Z\), which is square integrable. The skew term is
\[
 \Re\int i\bar P Z=-16\pi^2 h a_s a_t
             -\frac{32\pi^2}{\sqrt3} k a_r a_t.
 \tag{1}
\]
Indeed the radial cross term is \(-4a_r a_t\int tD\). Integrating \(tD\) in the two intervals of the chosen lifts at fixed \(s\) gives \(4\pi\sin s\cos\theta(s)\), with \(\cos\theta=-h\cos s+k\sin s\). Multiply by \(4/\sqrt3\) and integrate on \((-\pi/2,\pi/2)\).

The additional cost in the coefficient of \(\omega\) in \(Q_1(P_\omega-P)\) can be made arbitrarily close to
\[
 \frac{16\pi l^2 a_r^2}{\kappa(\pi/8+1/4)}.
 \tag{2}
\]
It adds to the angular cost for \(2a_s s+2i a_t t\), without a leading cross term. As in [18-hex](18-hex.md), a strictly negative sum with (1) suffices by the harmonic index formula from [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6) and the geometric argument in [the paper](../paper.tex). For example, at \(h=0\) the angular cost for \(a_s=0,\ a_t=1\) is \(64\kappa\) by the two opposite circular patterns of (4) there. Their angular energies are orthogonal since their cross terms alternate over the four corners of each type. Thus negativity follows when \(k^2/l^2>12/(\pi^3(\pi/8+1/4))\), in particular when \(k\ge.62\).

## Radial moment and delay

By linearity construct the contribution for \(a_r=1\). Set \(T=\pi/4,\ \xi=(\omega/\kappa)\log(1/r)\) in the two saddle disks, with \(r\) physical distance. Take a real smooth profile \(A\), constant \(A_0=2l\) near zero and constant \(A_*\) near \(T\), with
\[
 \int_0^T\cos\xi\, A'(\xi)\,d\xi=-A_0 .
 \tag{3}
\]
Each saddle has \(D=\sigma A_0,\ \sigma=\pm1\), with the two signs opposite. Add \(\sigma(A(\xi)-A_0)\) to \(D\), retaining the final constant down to the center. Cut the remainder \(D-\sigma A_0\) smoothly to zero inside \(2\rho\), retaining it beyond \(3\rho\), with \(\rho=e^{-\kappa T'/\omega}\) for \(T'<T\) strictly beyond all profile derivative supports. This last alteration costs \(O(\rho)\) in \(H^1\). The added radial gradient costs \(4\pi\omega\int|A'|^2/\kappa\) summed over both saddles. By Cauchy and smooth compact approximation of \(A'\) proportional to \(\cos\xi\), renormalized for (3), its infimum is (2). The angular profiles have radial energy \(O(\omega^3)\) and their angular gradients pair to zero with this radial modification.

Use the time and ray expansions of the exact realization in [18-hex](18-hex.md), with \(E=H+h,\ |E|\le2\eta,\ \eta=c_0\rho^2\). Each principal open edge goes from sign \(\sigma\) to \(-\sigma\). Take time zero at a fixed interior section. Write \(u_e,v_e\) for the limiting constants on the outgoing and incoming parts of the critical edge, respectively, in
\[
 \tau_{\rm out}=-\xi/\omega+u_e+O(r+|E|/r^2),\qquad
 \tau_{\rm in}=\xi/\omega+v_e+O(r+|E|/r^2).
\]
At either endpoint use the constant local inverse \(g=\sigma_{\rm local} A_* /(i\omega)\). Accordingly the required vanishing moment is the weighted integral of the modified output over the edge minus the endpoint difference of \(e^{i\omega\tau}g\). Split the output into a step profile, equal to \(\sigma A(\xi)\) on the outgoing half and \(-\sigma A(\xi)\) on the incoming half, and a remainder. Extend \(A\) as \(A_0\) outside the disks up to the section at zero.

Integrate the step profile by parts against the exponential. The endpoint terms cancel exactly, including their full \(E\) dependence. The resulting moment is
\[
 \frac{\sigma}{i\omega}
 (2A_0+e^{i\omega u_e} I_-+e^{i\omega v_e} I_+)+o(\omega),
 \qquad I_\pm=\int_0^T e^{\pm i\xi} A'(\xi)\,d\xi .
\]
Here \(2A_0\) comes from the jump at zero, and the ray approximation errors on the derivative supports are exponentially small. The bracket has zero constant term by (3). The remainder is \(O(r)\) on the rays, hence replacing its exponential by one costs \(O(\omega)\). Its unweighted integral is \(\sigma A_0(u_e+v_e)+O(\rho)\). To see this, first set \(E=0\). The integral of \(D\) between equal radii is \(O(\rho)\). On the two curved arcs use its primitive \(4\log|\cos s|/\sqrt3\), with identical absolute slopes of \(s\) against physical radius at the two ends. On the vertical arcs \(s=\pi/2\) use \(-4\log|\cos t-k|/\sqrt3\), again with equal absolute linear factors at both ends. The unweighted constant step has integral \(-\sigma A_0(u_e+v_e)+O(\rho)\). Changing \(E\) in the remainder costs \(O(|E|/\rho)\) by the \(O(r^{-2})\) angular and relative time-density derivative loss multiplied by \(O(r)\), and the cutoff costs \(O(\rho)\).

Combining terms leaves
\[
 i\sigma(v_e-u_e)\int_0^T\sin\xi\,A'(\xi)\,d\xi+O(\omega).
 \tag{4}
\]
The delay \(v_e-u_e\) is common to the two curved edges, by reflection in \(t\) and reversal of time. It is also common to the two vertical edges. Indeed the absolute transit times at \(s=\pi/2\) use \(2|dt|/(\sqrt3|\cos t-k|)\). A primitive before absolute values is
\[
 \frac1\kappa\log\left|\frac{d+\tan(t/2)}{d-\tan(t/2)}\right|,
 \qquad d=\sqrt{(1-k)/(1+k)}.
\]
The limits at the two sides of each logarithmic pole have the same regular part and the expression is continuous through \(\pi\). Thus equal angular cutoffs give the same asymptotic time along either arc.

Cancel (4) by adding \(\omega C_\sigma(\xi)\) common to all rays at each saddle. The two moment equations have left sides \(\int(e^{-i\xi}C_\sigma+e^{i\xi}C_{-\sigma})\,d\xi\), one for each outgoing sign. They are solvable by taking both functions proportional to the same positive smooth bump inside \((0,T')\), since its cosine and sine integrals are both positive. The cost in squared gradient is \(O(\omega^3)\).

## Realization on the torus

After these changes the residual moments are \(O(\omega)\) with \(E\) derivative \(O(\omega/\rho^2)\). Indeed the integrated-by-parts step derivative costs \(O(r_{\min}^{-2})\) where \(r_{\min}/\rho\) is exponentially large on the support of \(A'\), since the phase derivative supplies the factor \(\omega\). The remainder costs \(O(1/\rho)\) as above, and the extra common pulses obey the same bounds as the angular pulses. The scaled outgoing bumps at \(4\rho<r<5\rho\) from [18-hex](18-hex.md) now give exact endpoint agreement with cost \(O(\omega^2)\). Integration from the prescribed initial constant extends smoothly by the corresponding constant at both ends. In the corrected strip \(g=O(1/\omega)\), sufficient since the area is exponentially small.

For all \(0<c<1\) only a fixed small neighborhood \(|E|<2e_0\) of the principal graph needs periodic inversion away from those strips. The factorization and transverse intersections give one four-visit circuit on each side and the period estimate of [18-hex](18-hex.md), independently of any critical levels deeper inside. On unmodified orbits the zero-mean cancellation gives \(g=O(P_{\rm orb})\), square integrable uniformly by the logarithmic period estimate and coarea, with pointwise limit \(Z-\Pi Z\). Modified orbits have exponentially small total area and \(g=O(1/\omega)\) as in that note. Blend the inverse with \(Z\) using a smooth invariant partition on \(e_0<|E|<2e_0\), using just \(Z\) farther inside both polygons. This only adds a fixed smooth multiple of \(i\omega Z\) to the output, hence \(O(\omega^2)\) to its squared error away from the saddle profiles. The change of limiting primitive by an invariant pairs to zero with \(P\). Thus (1) applies without any Morse assumption on the other levels.

The main checks requested are the finite delay in (4), the vertical primitive, and the relative normalization of (1) and (2).

## Longer radial profile and the two first resonances

The cost (2) can be improved by replacing \(\pi/8+1/4\) with \(\pi/4\). In particular in (5) of [18-hex](18-hex.md) one can take
\[
 R=64 l^2/\kappa
\]
with all other entries unchanged. This extension uses the separate-resonance approach developed jointly with reviewer 18, whose [18-hex-low](18-hex-low.md) treats the different three-saddle graph when \(c=1\). Here \(0<c<1\).

Retain all angular profiles and the small common pulses supported strictly inside \((0,\pi/4)\), but now take \(A'\) compactly supported in \((0,\pi/2)\) with (3) integrated up to \(\pi/2\). The new denominator is \(\int_0^{\pi/2}\cos^2\xi\,d\xi\). Choose \(T'\) strictly between \(\pi/4\) and \(\pi/2\), beyond all supports. Use the same \(\rho,\eta\) and the same construction through (4) and the exact strip bumps. These steps do not use a period bound. The solution by direct integration is therefore available on \(|E|\le5\eta/4\), including all the higher resonances inside that strip.

On either polygon take \(e=|E|\) near the principal graph. The period \(P_{\rm orb}=P(e)\) satisfies
\[
 P(e)=(4/\kappa)\log(1/e)+O(1),\qquad eP'(e)\longrightarrow-4/\kappa .
\]
Indeed in Morse coordinates with \(e=xy\) in a positive quadrant, write the area density as \(b(x,y)\), \(b(0,0)=1/\kappa\) by the linear flow. The transit integral splits into
\(\int_{\sqrt e}^d [b(x,e/x)+b(e/x,x)]\,dx/x\)
in a fixed box. Differentiating in \(\log e\) gives \(-1/\kappa+o(1)\) per visit, and regular portions have bounded derivatives. Thus for \(\eta\le e\le 2e_0\) each polygon has just one resonance for small \(\omega\), at
\[
 \omega P(e_1)=2\pi,\qquad e_1=\exp(-\pi\kappa/(2\omega)+O(1)).
\]
The notation \(e_1\) refers separately to the two polygons. At the inner end \(\omega P(\eta)\to 8T'\) is strictly between \(2\pi\) and \(4\pi\).

Choose on each critical edge the time origin for which the two delays \(u_e,v_e\) of the earlier construction are negatives of each other, and continue the section smoothly to nearby levels. Section times for opposite edges are separated by \(P/2+O(e^{1/4})\). To prove this, the two passages at a given saddle are paired by central inversion in the quadratic approximation. At \(C\sqrt e\le r\le d\) for large fixed \(C\) and small fixed \(d\), the positive time densities against \(|dr|/r\) differ by \(O(r)\) between the paired rays, by smooth dependence on \((r,E/r^2)\) and equality at \(r=0\). From the sections down to \(e^{1/4}\) the actual times differ from the critical times by \(O(\sqrt e)\) by integrating \(O(e/r^2)\) against \(|dr|/r\) and including regular sections. The paired critical times at this radius agree to \(O(e^{1/4})\) by equality of the delays proved above. Below that radius the density differences integrate to \(O(e^{1/4})\), with the inner turns at \(r\le C\sqrt e\) contributing \(O_C(\sqrt e)\) to the difference. For the latter, dilation by \(\sqrt e\) gives a smooth perturbation of the regular unit hyperbola, transverse at the endpoint circles, with opposite arcs matching after inversion up to \(O_C(\sqrt e)\) in smooth time parametrizations. Thus opposite section-to-section spacings agree within \(O(e^{1/4})\), which suffices for the half-period comparison. This argument works in either polygon, since each has four sides and the paired edges have the same direction of travel between the two saddles.

At \(e=e_1\) the full-period integral of the prescribed output against \(e^{i\omega\tau}\) is \(O(\omega)\) for both polygons. Here are the contributions.

* Each translation displacement is canceled separately by its angular and common pulses as in (3) of 18-hex and its conjugate-pattern version. The pulses are exponentially far in radius ratio above \(\sqrt{e_1}\), so the phase error is \(O(\omega)\) and the density error exponentially small on their supports. For the translation itself, vanishing to first order permits replacement by its unweighted critical integral up to \(O(\omega+\sqrt{e_1})\), using \(\int_0^d|\log r|\,dr<\infty\) and the relative error \(O(e_1/r^2)\) on the rays. The turns contribute \(O_C(\sqrt{e_1})\).
* For \(D\) split off its endpoint constants up to the chosen sections, now including the radial modifications as part of the constant profile on each circle of fixed radius. The remaining linearly vanishing parts have the same limiting unweighted integral on opposite edges by the calculation preceding (4), with equal sums of delays. They therefore cancel to \(O(\omega)\) by the preceding estimates and the opposite section phases. There are no strip bumps on these orbits.
* The constant steps cancel in opposite passages up to exponentially small errors. Indeed each step has size \(O(1)\), duration \(O(1/\omega)\), and the paired durations up to the inner turns agree within \(O_C(e_1^{1/4})\) while section phases differ in sign up to \(O(\omega e_1^{1/4})\). The additional radial modifications are bounded and supported in \(r\le\exp(-a/\omega)\) for some \(a>0\). On that range the integrated density differences are exponentially small and time differences relative to the paired sections are exponentially small by the same comparisons. On the inner turns the radial profiles have bounded derivative in \(\log r\), hence agree after the rescaled pairing up to \(O_C(\sqrt{e_1})\). The common small pulses of (4) also cancel by pairing, or by directly comparing phases and densities on their exponential supports.

On each polygon now insert a smooth nonnegative bump near just one turn on the scale \(\sqrt{e_1}\). A fixed sufficiently small ball centered on the limiting unit hyperbola in the scaled coordinates keeps the support in \(e_1/2<e<3e_1/2\) on that polygon alone. Its weighted time integral on the resonant orbit is bounded below in modulus by positive time mass and \(O(\omega)\) phase variation. Subtract a multiple of size \(O(\omega)\) to annul the full-period moment exactly. The two supports are disjoint, and squared gradient cost is \(O(\omega^2)\) by scaling. All cross terms with the earlier corrections are \(o(\omega)\) by Cauchy.

For completeness, the periodic solution from a fixed section is obtained by dividing the full-period integral by \(e^{i\omega P}-1\). At \(e_1\) this extends smoothly by a simple zero of the denominator. On \(|\log(e/e_1)|\le1\) its modulus is bounded by \(O(\omega^{-2})\): the denominator has modulus at least \(c_1\omega|\log(e/e_1)|\), and the numerator has derivative \(O(1/\omega)\) in \(\log e\). Indeed along the rays differentiation at fixed \(r\) changes angle and time density by \(O(e/r^2)\), with bounded endpoint terms at \(C\sqrt e\). Scaled turns and their densities have bounded logarithmic derivatives by the same smooth hyperbola parametrization. Hence accumulated time derivatives stay bounded and the outputs have bounded derivatives in angle and \(\log r\), including the new bump. Integrating these bounds over a period gives the claimed estimate. Outside the log interval the divisor is at least a constant times \(\omega\) by monotonicity near the graph, the fixed gap at the strip boundary, and the positive lower period bound. The same polynomial bound follows there and propagates along the orbits. On the overlap with the exact strip construction the solutions agree by uniqueness.

Finally choose \(a_0>0\) so small that \(e\ge\exp(-a_0/\omega)\) implies both that no corrections meet the orbit and that \(\omega P\le\pi\) in the fixed principal collar. On this part use the earlier zero-mean \(O(P)\) estimate. The remaining collar has exponentially small area by coarea and the logarithmic period bound, paying for the uniform polynomial bounds. The same invariant blending farther inside the polygons proves the claimed improvement of (2) without conditions on the other critical points.
