# [1970-6](../../../catalog/1970/1970-6.json) · A finite pulse at the splitting triangular graph

29 December 2026. **Candidate sharpening of [18-hex-merge](18-hex-merge.md).** I propose the upper bound
\[
        T_c\le C_\phi(1+|\log(1-c)|)
\]
in the normalization of that note, as \(c\uparrow1\), at every fixed \(0\le\phi<\pi/2\). Thus the lower bound there would match whenever the limiting index is nonnegative. This is a theoretical construction with no numerical parameters. The main checks needed are the transfer at the two nearby saddle levels, the full-turn cancellation, and the simultaneous compact support in time of the primitives.

Use the notation in [18-hex](18-hex.md), in particular
\[
 H=2\cos s\cos t+c\cos(2s+\phi),\quad
 Z=x+i\sqrt3 y,\quad L=J\nabla H\cdot\nabla,\quad P=LZ,\quad
 \kappa=\sqrt{3(1-c^2\sin^2\phi)}/2 .
\]
We use a different letter \(u\) for logarithmic depth, and \(p\) for orbit period. Call the levels \(-h=-c\cos\phi\) and \(-h-d\) principal and secondary respectively, where \(d\sim2(1-c)\cos\phi\). Put
\[
 A=\frac{\log(1/d)}{2\kappa},\qquad B=K A,\qquad z=B\omega .
\]
First choose the fixed profiles below. Then take \(K\) sufficiently large and \(c\) sufficiently close to one. The goal is an output \(H_z^*=(L+i\omega)g_z\), entire of exponential type \(O(B)\) in \(\omega\), with negative index of order \(B^{-1}\) for \(z\) in a fixed interval about 1. In the proof \(O_z(M)\) on the real axis means a bound \(C(1+|z|)^C M\), with \(C\) uniform also in large \(K\) unless stated otherwise. The constructed expressions of this size will have complex bounds with the additional factor \(\exp(C|\operatorname{Im} z|)\). It suffices for the latter bounds to have constants depending on \(K,c\) and any fixed number of spatial derivatives, with the exponential type uniform.

## Geometry and estimates on passages

Use smooth saddle coordinates \(X,Y\) with \(H-H_j=\pm XY\) at saddle \(j\), the \(X\) axis outgoing. Choose their relative scale so that their physical tangent vectors at the origin have equal lengths. Write \(\kappa_j\) for the positive linear rate, equal to \(\kappa\) on the two principal saddles and \(\kappa+O(d)\) on the secondary one. All charts and smooth estimates here are uniform by the Morse lemma with parameter, since the six critical points at \(c=1\) are nondegenerate. In the box \(|X|,|Y|\le q\) with small fixed \(q\), on a passage of energy distance \(E_j\) use
\[
 u_j=\log(1/E_j)/(2\kappa_j),\qquad
 X=\pm e^{-\kappa_j(u_j-v)},\quad
 Y=\pm e^{-\kappa_j(u_j+v)},\quad d\tau=b(X,Y)\,dv ,
\]
where \(\tau\) is flow time and \(b\) is smooth positive, \(b(0,0)=1\). Thus \(v=0\) is the turn. On an axis use depth \(u=-\log|X|/\kappa_j\) or \(-\log|Y|/\kappa_j\). The half-passage time from turn to box boundary is \(u_j+\beta+O(e^{-\gamma u_j})\) for an axis-dependent constant \(\beta\) and some uniform \(\gamma>0\). The error has the same bound through two \(u_j\) derivatives. Indeed on \(v>0\) integrate in \(u=u_j-v\) from the fixed boundary depth to \(u_j\), replacing the smaller coordinate by zero with error and derivatives bounded by \(C e^{-\kappa_j(2u_j-u)}\); integrate \(b(X,0)-1=O(|X|)\) to infinite depth. The same argument works on the other side. It applies also to time integrals of smooth functions vanishing at the saddle with no linear-in-depth term. Outside the boxes use finitely many regular tubes with smooth transit times and integrals between sections. In particular \(\int|P|\,d\tau=O(1)\) per orbit.

The common graph at \(c=1\) consists of six oriented edges. Call their continuations between boxes the six short edges, with a fixed transverse section inside each. Let \(J_e\) be the \(Z\)-displacements on the **limiting** edges from saddle to saddle. Every limiting polygon has total displacement zero. For a nearby regular orbit within the fixed graph neighborhood, the ordered list of its short edges is determined by which side of each critical value it lies on. Specifically the branches are as follows.

* Above the principal level there is one six-turn oval. Below the secondary level there are two three-turn ovals. These lists agree with the limiting hexagon and triangles, by continuation.
* Between the two levels there is one six-turn oval. It visits both principal saddles twice and the secondary twice. Indeed the positive and negative smoothings of the principal graph in [18-hex](18-hex.md) both give a single four-visit cycle. Of its four edges two pass directly between principal saddles, and two pass by the secondary saddle. Equivalently, the two loops of the secondary saddle in the open negative disk each go by two principal saddles, and join into a single orbit above that saddle. These counts follow also by switching the two turns at the secondary saddle in the pair of disjoint triangles.

Thus at the principal graph there are four long edges composed of one or two short edges, and at the secondary graph two long edges, each a loop composed of three short edges. Each composition is fixed on both sides sufficiently near its own saddle level. The corresponding sums of \(J_e\) are the limiting displacements in (3) of 18-hex on the principal edges, and zero on the secondary ones. This uses continuous lifts along the regular tubes and the shrinking connecting arcs at the third vertices. In particular the **sum** around any of the above orbits is zero. Periods have the half-passage expansion just proved. All fixed area moments of \(p\) are bounded by coarea and the integrable logarithms.

## Ray outputs and the turn estimate

The raw output will be \(P\), cut off at depths beyond \(2A\), plus four specified ray amplitudes \(a_i(u,z)\) in each saddle chart. The cutoff equals one up to \(2A-1\) and zero past \(2A\), with bounded derivatives. All amplitudes vanish near the fixed box boundary and above \(T'B\), \(T'<\pi/4\), and are \(O_z(1/B)\) through two depth derivatives. Use radial depth
\[
 u=-\frac{\log\sqrt{X^2+Y^2}}{\kappa_j}
\]
and interpolate between ray values in the physical angle of the **linear** tangent plane image of \((X,Y)\). Use a smooth interpolation constant near the rays, symmetric under reflection in the angle bisector exchanging the two rays and complementary in the weights. It may be arbitrarily close in angular \(H^1\) to the linear interpolation. Extend by zero near box boundaries as regards the amplitudes. These prescriptions give a smooth raw output \(H_z^0\).

Here are two useful estimates on a regular orbit. For a weighted integral use \(e^{i\omega\tau}\), with time origin at any one section or turn and total time \(O(B)\). The estimates include one derivative in the depth parameter indexing the orbit, provided the individual depths have bounded derivatives.

1. For the added amplitudes replace each half passage by its axial integral down to depth \(u_j\), with the phase referred to the same turn, using axial time from depth \(u_j\). The error is \(O_z(1/B)\). If \(u_j>3A\) and the amplitudes and their first two derivatives near the turn satisfy
\[
 |a_i|\le O_z(1/B),\qquad |a_i'|+|a_i''|\le O_z(1/B^2) ,
\]
the error over the **pair** of half passages is \(O_z(B^{-2})\). Here we use the neighborhood \(|v|\le A/2\), outside which the radial depth displacement costs only \(O_z(e^{-\gamma A}/B)\) by the global first derivative bound. This neighborhood is above depth \(2A+2\) for large \(A\), and \(c\) is taken sufficiently close to one for fixed \(K\).
2. The axial weight can use a time origin fixed on the adjacent edge rather than the turn. In the comparison using a full long edge at \(u_j>3A\), with its other saddle passages at depths \(A+O(1)\), all transit times and integrals away from the two end turns may be computed at that long edge's own critical energy with errors \(O_z(e^{-\gamma' A})\), also after differentiation. This includes cut-off \(P\).

For the first estimate the actual radial depth differs from \(u_j-|v|\) by \(O(e^{-2\kappa_j |v|})\), and angular interpolation between rays occurs only for bounded \(|v|\). Errors from replacing the density and times by axial values are \(O_z((1+u_j)^2 e^{-\gamma u_j}/B)\) by the half-passage proof, since the integration length in a box is \(O(1+u_j)\). At a deep turn freeze both amplitudes at \(u_j\) and the phase at the turn on the bounded interpolation region. The step discrepancy integrates to zero there, since changing \(v\) to \(-v\) exchanges the physical tangent directions by reflection and changes the sign of the discrepancy. The cost of unfreezing is \(O_z(B^{-2})\), including the integrable radial depth error. Differentiating at fixed \(v\) on the turn portion gives the same estimates, because the angular weights do not depend on depth. On the rest one may differentiate at fixed axial depth, with moving endpoint terms bounded by the same exponential errors. For the second estimate the energy perturbation at intervening saddles is \(O(e^{-2\kappa_j u_j}/d)\) in their depth, including a derivative. Use the passage formulas, smooth regular tubes and bounded depth derivatives, allowing polynomial losses in \(B\) and decreasing the exponential rate. The errors on terminal halves away from the turn use the estimates of part 1. For cut-off \(P\) the omitted axial tails are zero and the turn errors exponentially small.

## Common factors for the period zeros

Write \(S(t)=\sin(t)/t\) with the removable value. On the outer range of depths up to \(A\) the model factor is
\[
 F_0(u)=S(6\omega u)^2 S(3\omega u)^2 .
\]
For a split level \(j\) (principal or secondary) put \(E_j=e^{-2\kappa_j u}\) at depth \(u\). For \(u\ge A+C_0\) with a fixed sufficiently large \(C_0\), both sides lie within \(d/4\) of that level. Use the following factors \(F_j(u)\), evaluated with the **actual periods** there.
\[
 \begin{array}{ll}
 \text{principal}&S(\omega p_{\rm above}/2)S(\omega p_{\rm below}/2)
                              S(3\omega A)^2,\\
 \text{secondary}&S(\omega p_{\rm above}/2)^2
                 S(\omega p_{\rm below,1}/2)S(\omega p_{\rm below,2}/2).
 \end{array}
\]
In the principal case the two periods are \(8u+4A+O(1)\). In the secondary case the upper period is \(4u+8A+O(1)\) and the two lower ones \(2u+4A+O(1)\). These follow from the turn counts and \(d\cdot A=o(1)\). In particular these factors match \(F_0(A)\) up to \(O_z(1/B)\) at \(A+C_0\). Their first depth derivatives are \(O_z(1/B)\) and their second and third derivatives are \(O_z(B^{-2})\) at \(u\ge 2A\). The latter follows by the exponential remainder in the period expansions, with successive derivatives at the remote saddle of size \(O(e^{-2\kappa_j u}/d)\). The same half-passage proof works through any fixed derivative order. Only the limits as \(c\uparrow1\) for fixed \(K\) are used.

## Prescribing the axial integrals

On each outgoing ray of a short edge \(e\) at depths between a fixed \(u_0\) well inside the box and \(A\), use amplitude
\[
                    e^{i\omega u} J_e F_0'(u).
\]
Use zero on the incoming rays. Smoothly cut off the prescriptions over a fixed width at both ends. The weighted integral on a short edge truncated at both ends at depth \(u\le A\), in the axial model with time zero at its section, thus has displacement plus added amplitude equal to \(J_e F_0(u)+O_z(1/B)\). Here time at the outgoing ray is \(-u+O(1)\), the axial density is \(1+O(e^{-\gamma u})\), and \(F_0(u_0)=1+O_z(B^{-2})\). The displacement in this statement means the number \(J_e\), not the integral of truncated \(P\). We justify using the latter on a whole orbit below.

For a long edge \(j,e\), fix its time zero at the first short-edge section. Define
\[
 D_e=\sum_{f\ \mathrm{in}\ e} e^{i\omega t_f}J_f
\]
where \(t_f\) are times of its constituent sections on that critical long edge. They are \(O(A)\). Consequently \(D_e=J_e^{\rm long}+O_z(1/K)\) where \(J_e^{\rm long}\) is the limiting total displacement. On depths above \(A+C_0\) prescribe the target weighted integral on the critical long edge between endpoints at depth \(u\) as
\[
                 M_e(u)=D_e F_j(u)\,q_e(u/B).                    \tag{1}
\]
The smooth scalar \(q_e\) equals one near zero and zero on a neighborhood of \([T',\infty)\). Choose it as follows.

Take the limiting principal amplitudes \(U_e(\xi),V_e(\xi)\) on the outgoing and incoming rays in (3)–(4) of 18-hex. They are smooth, compactly supported in \(0<\xi<T'<\pi/4\), with strict angular energy slack, and
\[
 R_e(\xi)=J_e^{\rm long}+
       \int_0^\xi(e^{-ir}U_e(r)+e^{ir}V_e(r))\,dr
\]
vanishes near and above \(T'\). All four principal displacements are nonzero at fixed phase. For \(0\le\xi\le T'\) use
\[
 q_e(\xi)=\frac{R_e(\xi)}
                  {J_e^{\rm long} S(4\xi)^2}
\]
except for smoothing to one on \(0\le\xi\le\epsilon\) by a cutoff through \(2\epsilon\). The original deviation from one is \(O(\xi^2)\) there so the change is \(O(\epsilon)\) in \(C^1\). For secondary loops just take fixed smooth taper functions as above and \(V_e=0\).

To realize (1), on the two critical rays let \(\tau_\pm(u)\) be times relative to the chosen section, \(+\) denoting outgoing, and \(b_\pm=|\tau_\pm'|\). They equal \(\mp u+O(A)\) for the times and \(1+O(e^{-\gamma u})\) for the densities. Set the incoming amplitude to \(V_e(u/B)/B\), and the outgoing one to
\[
       \frac{e^{-i\omega\tau_+(u)}}{b_+(u)}
       \left(M_e'(u)-e^{i\omega\tau_-(u)} b_-(u)V_e(u/B)/B\right).
                                                               \tag{2}
\]
Cut on over a fixed width above \(A+C_0\). Since the additional rays of this long edge inside remote saddle boxes reach only depth \(A+O(1)\), these changes there are absent for \(C_0\) large. Multiplying by the actual axial weights proves the derivative prescription for the added output above the cutoff. These amplitudes are \(O_z(1/B)\) through two depth derivatives and the derivatives improve to \(O_z(B^{-2})\) at \(u>2A+2\), beyond the calibration bump below. These statements follow from the derivative bounds for \(F_j\), with smooth fixed profiles. In the limit at \(z=1\), on \(3A<u<T'B\), their values multiplied by \(B\) differ from \(U_e,V_e\) by at most \(O(\epsilon+1/K)+o(1)\) on principal rays and are \(O(1/K)\) on secondary rays. Indeed \(F_j(B\xi)\) in the principal case converges in \(C^1\) there to \(S(4\xi)^2\) up to \(O(1/K)\), and the endpoint weights to \(e^{\mp i\xi}\) up to that accuracy. For \(z\) near 1 one adds \(O(|z-1|)\).

Here is the exact calibration of (1). Up to depth \(2A+1\) the difference between the actual critical integral including cut-off \(P\) and the target at \(2A+1\) is \(O_z(1/B)\). In detail, each short edge between turns contributes \(J_f\) from \(P\) up to that error when referred to its own section. Linear vanishing bounds its first absolute time moment on each of its two halves independently of their lengths. Its unweighted displacement error is exponentially small by the turning locations, smooth dependence of the physical saddles and the cutoff. The added outer amplitudes give \(J_f(F_0(A)-1)\) up to \(O_z(1/B)\) by the first turn estimate. All end depths at the remote turns equal \(A+O(1)\). Thus at the onset of (2) the integral equals \(D_e F_0(A)+O_z(1/B)\). Continuing (2) then gives the claimed difference, since \(q_e=1\) at these depths and \(F_j(A+C_0)=F_0(A)+O_z(1/B)\). The terminal rays of cut-off \(P\) past \(A\) have exponentially small mass. Correct this difference exactly by an outgoing bump in \(2A+1<u<2A+2\), with unit-integral smooth shape multiplied by \(e^{-i\omega\tau_+}/b_+\) and the required coefficient. This does not affect any other critical integral. Thus (1) is exact at every \(u\ge2A+2\), since the residual has zero derivative there. No division by a frequency-dependent number is needed.

## Terminal correction on regular circles

On a regular circle of period \(p\) let \(I=\int_0^p e^{i\omega\tau}H_z^0\,d\tau\), using a turn as origin. The target \(I^*\) below always contains the factor \(S(\omega p/2)\). In a band of maximum depth up to \(C_2B\), with \(C_2\) fixed, we claim
\[
 |I-I^*|+|\partial_u(I-I^*)|\ \le\
 \begin{cases}
 O_z(1/B),&u\le 3A,\\
 O_z(B^{-2}),&u>3A .
 \end{cases}                                                    \tag{3}
\]
Here \(u\) is the depth at a chosen closest level, and in regions of comparable energy distances the depth parameters have bounded relative derivatives. An initial or final turn in the integral needs a qualification below.

* In the outer regime, where both level distances are at least a constant times \(d\), first take the hexagonal or triangular list on the outside of the two levels. If the closest depth \(u\) is smaller than \(A\), all depths are \(u+O(1)\), with bounded derivatives. Use
\[
 I^*=\sum_e e^{i\omega t_e^*}J_e\,F_0(u)
\]
with actual section times \(t_e^*\) from the chosen origin, **replacing one** \(S(6\omega u)\) for the hexagon or \(S(3\omega u)\) for a triangle by \(S(\omega p/2)\). This changes the target and its derivative by \(O_z(1/B)\) since \(p=12u+O(1)\) or \(6u+O(1)\), with bounded derivative. The added amplitudes meet the first line of (3) by the short-edge formula and the turn estimate. For the \(P\) term the weighted minus section-weighted error on each edge is \(O_z(1/B)\), including a depth derivative by the same linear vanishing and exponential density estimates as in calibration. More explicitly on each half the section-relative time is \(O(1+\text{axial depth})\) with bounded depth-parameter derivative, while the absolute integrand before weighting and its derivative decay exponentially in axial depth. The unweighted displacement errors per edge are \(O(e^{-\gamma u}+d)\) through one derivative. Their sum is **exactly zero**, since the orbit is contractible and the list of \(J_e\)'s sums to zero. Subtract one from the section exponentials to obtain \(O_z((1+u)(e^{-\gamma u}+d)/B)\).
* Where all depths are \(A+O(1)\), use the actual list of short edges and the same rule with \(F_0(A)\), including on the six-turn oval between the levels. All the previous estimates hold with \(A\) in place of \(u\). The smoothed start of the split profiles integrated over bounded depth costs \(O_z(1/B)\).

* At depth \(u>A+C_0\) next to a split level \(j\), use
\[
             I^*=\sum_e e^{i\omega t_e^*}M_e(u)
\]
with actual times of the long-edge reference sections. This contains the required factor by construction. For \(u\le3A\) the calibration estimates apply with an \(O_z(1/B)\) error. To spell this out, the remote depths are \(A+O(1)\), with bounded derivatives, and times of constituent sections measured from the long-edge section differ by \(O(1)\) from the critical values, also with bounded derivatives. In the terminal boxes the axial times up to depth \(u\) from that section likewise differ by \(O(1)\) with bounded derivatives by the half-passage estimate. Such differences cost \(O_z(1/B)\) in the phases and their derivatives. The first turn estimate applies to the added amplitudes, whose absolute integrated mass per edge is \(O_z(1)\). Changes from calibration and the fixed-width cutoffs are at most \(O_z(1/B)\). The \(P\) errors are as in calibration, now including derivatives. For \(u>3A\) use the exact calibration and both deep-turn estimates instead. This gives the second line of (3) on summing around the orbit, subject to the following correction at its starting turn.

Use a turn of the closest level as the starting point. The two half-turn errors from the step interpolation there have relative weight \(e^{i\omega p}\), so they need not cancel at the last precision in (3). Let \(D\) be the actual minus axial error of the last half-turn in the added amplitudes, integrating over that half box with phase measured from the final turn at time \(p\). Add \((e^{i\omega p}-1)D\) to the target in the split case. Then both errors enter \(I-I^*\) with the same reference phase, as required. This change retains the factor \(S(\omega p/2)\), is \(O_z(1/B)\) with one derivative, and does not require a quotient. The small error due to shifting the axial time reference in part 2 of the turn estimate is exponentially small for the deep case, where cancellation is needed.

To set the integral equal to the target, subtract \((I-I^*)e^{-i\omega\tau}\chi(v)/b(X,Y)\) on a fixed outgoing interval \(1<v<2\) at the selected starting turn, with a smooth bump of integral one. Take the graph neighborhood small enough that this interval always fits. Derivatives in \(u,v\) obey (3). Physical area on this bounded \(v\) interval is comparable to \(e^{-2\kappa_j u}\,du\,dv\), and physical gradients cost at most \(C e^{\kappa_j u}\) times the coordinate derivatives. Thus the squared \(H^1\) cost is
\[
                    O_z(A/B^2+B^{-3}).                          \tag{4}
\]
Use smooth partitions of unity depending only on energy over the fixed-width overlaps of the regimes above, with bounded depth derivatives. Even for different choices of starting point, the corrected moments vanish at all nonzero period resonances, since moving the starting point there changes the moment by a nonzero factor. On the overlap with fixed regular orbits away from the graph take the alternative output \(P S(\omega p/2)\), including near centers. Choose this overlap at a sufficiently small fixed energy distance so the turns are in the boxes, but the amplitudes have not started there by choice of \(u_0\). The cost there and on the remaining regular region is \(O_z(B^{-4})\) by smoothness of period through the centers.

## Ending the construction and recovering the input

For depths still greater, use the following final cutoff in place of the regular-circle formula. Choose \(C_2>2T'+4\). Around each saddle at its own split level take a radius in chart coordinates \(\rho=e^{-\kappa_j(C_2 B-2)}\). At \(|H-H_j|<c_0\rho^2\), for a fixed small \(c_0\), the raw output vanishes at each end of the corresponding long edges for a full neighborhood of this radius. Between these ends its weighted integral, based at the edge section, vanishes exactly at the critical energy by calibration and (1). It is \(O_z(e^{-\gamma' B})\) on the strip, with the same bound after one derivative in \((H-H_j)/\rho^2\). Indeed the terminal ray supports stop by depth \(T'B\), where the smaller coordinate at fixed larger coordinate \(x\) is bounded by \(c_0\rho^2/x\), and the angle and depth errors and derivatives are \(O(\rho^2/x^2)\). The other saddle passages have depth derivative \(O(\rho^2/d)\) in this scaled parameter. Integrate using the passage formulas with polynomial losses in \(B\). Subtract each integral using an outgoing bump at \(4\rho<|X|<5\rho\) normalized in time and weighted by \(e^{-i\omega\tau}\) as before. The normalization uses only the positive smooth time density. With a cutoff in the scaled energy the squared spatial cost is exponentially small by dilation, since these bumps have support \(O(\rho)\) in both coordinates. The constants in the depth ranges can be adjusted by a fixed amount so this formula overlaps the preceding one. Interpolate by energy in a unit-width depth overlap. On the inner side solve by integrating from zero at the outgoing end, with integrating factor \(e^{i\omega\tau}\). Each corrected integral vanishes, so the solution vanishes near the other end as well and extends by zero inside. This construction works smoothly across the critical graph by the regular tubes outside the saddle cores.

Call the combined output \(H_z^*\). On the other regions take the periodic inverse. More explicitly for a prescribed moment \(I^*\) the value of the primitive at the selected starting point is \(I^*/(e^{i\omega p}-1)\). Multiply both primitive and output **everywhere** by \(z\) to remove the possible zero-frequency pole. Since \(e^{i\omega p}-1=i\omega p\, e^{i\omega p/2}S(\omega p/2)\), cancellation is explicit. For different starting sections or overlaps simply combine the corresponding primitives by the same energy weights. Alternatively evaluate the moment based at any point by translating the starting position and adding a multiple of \(e^{i\omega p}-1\) from a partial integral. At the regular centers the moment based at the point itself has the common factor by the formula \(P S(\omega p/2)\). Thus \(z g_z\), solving
\[
                   (L+i\omega)(z g_z)=zH_z^* ,
\]
is smooth in space and entire in \(z\). For each fixed \(c\) all expressions for this multiplied primitive are finite combinations of differentiations, products and finite integrations of polynomials, time shifts and sinc factors, over bounded times \(O(B)\) with a fixed number of factors. Here each sinc is a normalized interval transform, also at zero interval length by the formula as an average of exponentials. Thus multiplication by the frequency transform of any smooth pulse supported on a time interval of length \(O(B)\) gives an actual smooth compact time test of length \(O(B)\) by convolution and differentiation. No derivative bound on the primitive uniform in \(c\) is required.

## Sign and localization in time

The squared gradient cost of the added raw amplitudes at depths up to \(3A\) is \(O_z(A/B^2)\) by polar integration. On deeper rays the interpolation has the energy (4) of 18-hex with \(\omega\) there replaced by \(1/B\), ray functions equal to \(B a_i\), and depth variable \(u/B\). In fact the tangent-plane angular metric differs from the physical one by an exponentially small relative error on these supports. The radial depth differs from the one defined by physical radius by a bounded function with bounded angular derivative, harmless since the depth derivatives of all deep amplitudes are \(O_z(B^{-2})\). Radial derivative costs there are \(O_z(B^{-3})\) in squared norm. The cutoff of \(P\) costs exponentially little. By (2), (4), and the strict profile slack, for \(z\) real near 1 we get
\[
 Q_1(H_z^*-P)<\frac{16\pi^2 h-\delta}{B}
\]
for some \(\delta>0\), choosing the interpolation and \(\epsilon\) first, then \(K\) large, the interval small, and \(c\) close to one. Use the triangle inequality for corrections in (4), since \(A/B=1/K\).

For the skew term, \(\|z g_z\|_2\le O_z(1)\) on the real axis. Indeed the integrated absolute output on each orbit or corrected critical arc is \(O_z(1)\), by the ray bounds and the bounded integral of \(|P|\). Explicit cancellation in the starting formula gives \(|z g_z|\le O_z(1+B/p)\) in the periodic formula, since \(I^*\) after removing the stated sinc factor is polynomially bounded. The inner arc formula gives \(O_z(1)\). Where \(p>\sqrt B\) these estimates suffice by the uniform period moments of all orders. For \(p\le\sqrt B\) and \(|\omega|p\ge1\) use \(B/p\le|z|\). On the rest the outer and regular constructions give \(\sup_{\rm orbit}|H_z^*-P|=O_z(1/B)\). The denominator in the periodic formula has size at least a constant times \(|\omega|p\), and for the \(P\) integral we may subtract one from the exponential since its orbit mean vanishes. This gives the required bound, also at zero by continuity.

For real \(z\) near 1 we can therefore use
\[
  \int\overline P g_z=-\int\overline Z(H_z^*-i\omega g_z)
    =-\int\overline Z P+o(1)=\int\overline P (Z-\Pi Z)+o(1)
\]
by integration on each periodic orbit, since \(Z\) is uniformly bounded in the chosen lifts. No convergence of the orbit means of the primitive is necessary.

By (2) of 18-hex the harmonic index at \(z\) near one is at most \(-\delta'/B\), after multiplication of input and output by \(z\) and shrinking the interval. On the entire real axis its absolute value is at most \(O_z(1/B)\). Indeed \(Q_1(P,\cdot)=0\), and the squared gradient and \(L^2\) costs of the raw changes and corrections were \(O_z(1/B)\).

Multiply by \(\widehat\chi(R(z-1))\) for a nonzero compact smooth time bump \(\chi\) and sufficiently large **fixed** \(R\). The negative interval dominates the integral by rapid decay and the uniform polynomial bound. Applying temporal Plancherel and choosing one real component gives a negative test of length \(O(B)\). Subtracting spatial constants from a stream does not change the index. This proves the proposed upper estimate subject to the checks at the start.

