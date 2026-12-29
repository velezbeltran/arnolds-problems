# [1970-6](../../../catalog/1970/1970-6.json) · First-mode brackets through a maximum of angular speed

29 December 2026. **Candidate extension.** [20-brackets](20-brackets.md) treats strictly monotone speeds on the regular annuli. This note gives a variant allowing ordinary interior maxima of speed, as in the two-tied-leaders triangular problem. It also gives a sharper local bound for the constant of [19-circle](19-circle.md). No sign for the outstanding family is inferred from a numerical approximation.

Use area-normalized norms on the basic triangular torus with \(-\Delta H=H\). Assume Morse stagnation points, a finite separatrix graph as in [18-resonance](18-resonance.md) with the stated logarithmic period estimates, and nondegenerate centers and regular annuli. Allow finitely many nondegenerate **maxima** of angular speed \(\Omega\) in the open annuli. Otherwise require strictly nonzero speed derivative. At the centers, after dividing speeds by the center speed, assume
\[
              \Omega=1-\beta r^2/2+O(r^4),\qquad \beta>1/4,
\]
in area radius. At each interior maximum choose the area and angle chart of 19-circle, with normalized expansion \(\Omega=1-b s^2+O(s^3)\), \(b>0\). Put \(c=1/b\), and assume
\[
                 c<\Gamma                                                      \tag{1}
\]
for its metric. This assumption is needed for the high-frequency assertion. For compact positive frequency intervals only, the weaker condition \(c\langle1/A\rangle<2\) suffices, where \(A\) is the inverse metric's first diagonal entry in the chart along that circle.

For each positive frequency take the admissible \(H^1\) outputs with spatial mean zero from 20-brackets, imposing **one** trace zero also at each tangential resonance. With \(D(g)=\int|\nabla g|^2\), and angle chosen increasing in time, the form is
\[
 F_\omega(g)=D(g)-\int\sum_n V_n|T_n g|^2,\qquad
 V_n=\frac{n\Omega}{n\Omega-\omega},\qquad T_n g=\langle g e^{in\theta}\rangle.
\]
I obtain:

* At fixed frequency the admissible space is the closure of smooth outputs, and the form is continuous on it. In particular a strictly negative value gives a negative compact test.
* At sufficiently high frequencies the form is bounded below by a positive multiple of \(D\).
* On each compact positive frequency interval strict positivity on all nonzero admissible outputs is equivalent to eventual success of the modified finite tests below. This claim still ranges over the frequency interval. A nonpositive limit at a tangency satisfies the trace condition even if the approaching parameters have no nearby resonance.

All three assertions are conditional on the common geometric and index inputs in the cited notes. They can be used separately from the low-frequency obstruction of [18-hex-low](18-hex-low.md).

## Improved lower bound at a regular turning point

Use the matrix \(M=\left(\begin{smallmatrix}A&B\\B&D_0\end{smallmatrix}\right)\) on the core, as in 19-circle. Then
\[
 \Gamma\ \ge\ \frac2{\displaystyle\sup_{x\in\mathbb R}
                   \left\langle\frac1{A+2Bx+D_0 x^2}\right\rangle}.            \tag{2}
\]
Indeed take the ordinary Fourier transform in the radial variable of the model form \(E_q(u)\). At each nonzero transform frequency \(\xi\), Cauchy bounds the energy density below by the squared modulus of the transform of the angular mean times \(\xi^2\) divided by the displayed average at \(x=q/\xi\). Plancherel and the sharp two-zero inequality in 19-circle give (2), since the exterior contribution to the potential is nonpositive.

If a reflection reverses time on each oval of the band, choose the time section on its fixed set. It pairs identical diagonal coefficients and opposite \(B\). Of \(|B\pm D_0 x|\), at least one is at least \(|B|\). Since
\[
           \frac1{A+2Bx+D_0x^2}=\frac{D_0}{1+(B+D_0 x)^2},
\]
the average in (2) is at most \(\langle D_0+1/A\rangle/2\). For physical position \(Z(E,\theta)\) in energy \(E=H\) and normalized angle, this gives the sufficient test for (1)
\[
     \oint \left(|\partial_E Z|^2+|\nabla H|^{-2}\right)\,dt <2P''(E) ,       \tag{3}
\]
where \(P\) is period in physical time. Indeed \(A=|\nabla H|^2/\Omega^2\), \(D_0=\Omega^2|\partial_E Z|^2\) and \(2b=\Omega^2 P''/P\) at the critical orbit, with unscaled speed on these right sides. The fixed-frequency weaker condition corresponds to \(\oint |\nabla H|^{-2}dt<P''\).

## Closure and estimates at a fixed frequency

In the annihilator proof of 18-resonance the only changed step is on a compact regular band. An angular coefficient at a double zero is killed by multiplication by a squared coordinate. It can have only the evaluation and its first derivative, by Taylor subtraction. But the latter is unbounded in the one-dimensional \(H^1\) norm, as seen on shrinking rescaled bumps of slope one at zero and norm tending to zero. The single trace therefore suffices. There are finitely many such additional circles, disjoint from the saddle tails, so the norm convergence of the remaining truncations is unchanged.

At a tangency the multiplier of the resonating order is negative with an inverse-square singularity. The one-dimensional Hardy inequality from the prescribed trace controls the absolute integral by the gradient and \(L^2\) norms on the band. At a center resonance the same assertion follows from the angular energy \(\int |T_ng|^2\,dr/r\). On regular bands with simple zeros and on saddle ends use the estimates in 20-brackets (3)–(4), applied also to the other side of each pole and using bounded ratios on unit intervals. This proves continuity. At fixed frequency the conclusions transfer to smooth inputs by approximation and then a temporal cutoff.

## High frequency

On sufficiently small fixed neighborhoods of the turning circles and centers, (1) and \(\beta>1/4\) give a common strictly positive relative energy margin for supported outputs by the uniform obstruction arguments in 19-circle and [19-center](19-center.md). Those estimates use only the zeros, Hardy inequalities and the gradient energy. For clarity one can apply them first to smooth input outputs localized with invariant cutoffs (these commute with transport), then use the fixed-frequency continuity above.

Away from these neighborhoods I claim that the positive potential on outputs with bounded \(H^1\) norm tends to zero as \(\omega\to\infty\), uniformly. Use period as transverse coordinate on each monotone band, extending the bands a fixed distance into the omitted neighborhoods for estimates from nearby trace zeros. Write \(P_n=2\pi n/\omega\).

First take \(P>\omega^{1/5}\). The positive collar estimates of 20-brackets (3)–(4), with width one for every pole, apply with \(\omega_+=\omega\) and envelope supported on \(P>\omega^{1/5}-1\). Every polynomial in \(\omega,P\) in the bounds is absorbed by the exponential decay in \(P\) of the gradient coefficient and of the area density in the \(L^2\) estimate. The remainder there costs at most \(1+P\).

On the remaining region split at \(|n|=\omega P/(4\pi)\). The smaller orders have positive part bounded by \(C|n|/(\omega P)\), giving \(O(1/\omega)\) by Cauchy and \(\sum n^2|T_ng|^2\le CP^2\langle|\nabla g|^2\rangle\). Larger orders with positive multiplier outside \(0<P_n-P<1/\omega\) have multiplier at most \(1+\omega P\), so together cost \(O((1+\omega^{1/5})/\omega)\) by the same angular estimate. On the remaining collars use Cauchy from the zero and the bounded ratios of the density across each collar. This bounds the integrated loss by a constant times
\[
        \frac{1+\omega^{1/5}}{\omega}
        \int\sum_n |\partial_P T_n g|^2\,d\mu
\]
over their union. Here use the fixed-angle derivative of the position directly. In the mean-zero phase gauge of 20-brackets, \(\partial_P Z=Y+qX\) has norm \(O(1+P)\), since \(|Y|\) and \(|Xq|\) are bounded by the saddle estimates and \(q\) has zero time mean. Parseval therefore gives a total \(O((1+\omega^{1/5})^3/\omega)\) bound.

To assemble the estimates use a fixed smooth invariant partition of squared sum one, supported on the respective patches. If \(D(g_j)=1\) and \(\omega_j\to\infty\), pass to a weak \(H^1\), strong \(L^2\) limit \(g\). On a critical patch subtract an approximation of the localized limit by a fixed compactly supported smooth finite angular sum away from its center if present. Such approximants are dense by zero point capacity and smooth band charts. For large \(j\) they meet all trace conditions in the patch, and their potential and potential cross terms tend to zero since the bounded orders have uniformly small multipliers there. Apply the relative margin to the difference, expand the gradient pairing by weak convergence, then let the approximation error tend to zero. The limit inferior on this patch is at least the gradient energy of the localized limit plus the same positive margin times the lower limit of the excess energy. The regular pieces obey this estimate with margin one. Take subsequences on which every localized gradient energy converges. The partition error \(\int\sum|\nabla\chi|^2 |g_j|^2\) converges to that of the limit, and the potential splits exactly. Hence the global limit inferior is at least \(D(g)+\eta(1-D(g))\) for a fixed \(\eta>0\), proving the assertion.

## Marking small positive components at bounded frequency

Fix \(0<\omega_-\le\omega\le\omega_+\). Near each exceptional orbit (a center or regular turning circle), at most one angular order can have zeros arbitrarily near it along a sequence of such frequencies. At a regular turning point write \(\Omega/\Omega_*=1-bx^2\) with \(dx/ds=1\) at zero. Mark the resonant order when its roots are \(\pm R\), \(0<R\le\delta\). Delete its positive potential only on \(|x|<R\). At a center mark an order with resonant radius \(0<R\le\delta\), deleting its potential only inside that disk. Keep all zeros in the admissibility requirement.

For some \(\kappa<1\), the total deleted cost is bounded by
\[
             \kappa\int_{U_\delta}|\nabla g|^2+e(\delta)D(g),
               \qquad e(\delta)\to0 .                                \tag{4}
\]
Here \(U_\delta\) includes only neighborhoods of marked orbits, disjoint and shrinking with \(\delta\).

At a regular maximum the weight is at most \(c/(R^2-x^2)\). For \(v=T_n g\) use \(2\int_{-R}^R |v|^2/(R^2-x^2)\le\int_{-R}^R|v'|^2\). In the new chart with metric coefficients \(A_x,B_x,D_x\), complete the square using \(g_x+(B_x/A_x)g_\theta\). The projected correction term, by angular integration by parts, is bounded by a fixed multiple of \(\langle |g|^2\rangle^{1/2}\) because \(n\) is bounded. Thus for any small fixed \(\epsilon>0\),
\[
 |v'|^2\le(1+\epsilon)\langle 1/A_x\rangle\langle|\nabla g|^2\rangle+
                    C_\epsilon\langle|g|^2\rangle .
\]
The density differs by a factor \(1+O(R)\) from the center of the band. Since \(c\langle1/A\rangle<2\), (4) follows with \(|x|\le\delta\), by Hölder and the \(L^4\) estimate of 20-brackets for the last term.

At a center use a radial cutoff equal to one up to \(\delta\), vanishing beyond \(\exp(-\sqrt{|\log\delta|})\), linear in \(\log |\log r|\) in between. Its derivative squared times \(|g|^2\) costs at most \(C D(g)/(\log|\log\delta|)^2\). Indeed in \(y=|\log r|\) the required bound on \(\int |g|^2dy/y^2\) follows by half-line Hardy after inserting a fixed inner cutoff in \(y\), controlled in the remaining fixed annulus by the spatial \(H^1\) norm. The gain uses spatial mean zero. Apply the exact frozen-metric angular projection of 19-center (2) to this cutoff output on the area plane. By (3) there for \(p=1\), the deleted cost is at most
\[
 \frac{2/\beta+o(1)}{4(|n|+1)}\ D_{M_0}(\chi g).
\]
Since \(\beta>1/4\), the frozen metric approximation on the shrinking disk, Young's inequality and the cutoff error prove (4) with that larger disk.

## Finite test and its convergence

In 20-brackets use \(a=1-\kappa\mathbf1_{U_\delta}\), and replace the reserved gradient coefficient \(1/8\) by \(\tau=(1-\kappa)/2\). The potential is the one just modified by marking. Let \(B_N\) be its clip as in that note. With no marks at exact tangency, retain the negative pole in the clipped expression. Include in the finite list of traces **every** regular root of orders \(1\) to \(N\), including both simple roots or the single tangent root. All are continuous functionals and their distinct circles give a positive definite tail Gram matrix as there.

At fixed small \(\delta\) the one-sided clipping error is \(o_N(1)D(g)\) uniformly on admissible outputs. Indeed the only positive poles within the marked neighborhoods have been suppressed, and the negative lower clip can only increase the potential. In fixed smaller neighborhoods of all centers and turning circles the remaining positive parts are bounded by a constant depending on \(\delta\), since roots outside the marking threshold have a uniform gap there. Elsewhere split into monotone period charts and use the collar bounds (3)–(4) of 20-brackets with chart-dependent constants. In detail, on each compact regular remainder the pole distance in period for a positive upper clip is \(O(N^{-2})\), with bounded orders, uniformly positive area density and bounded transverse derivative coefficients. The collar loss is \(O(N^{-2})D(g)\) by Cauchy from the zero on a slightly enlarged chart. On each saddle tail the original envelope bound applies unchanged. One can include the fixed regular-band constants in that bound by taking larger suprema in (3) there. These estimates use only scalar geometry data and yield an error bound \(e_{N,\delta}\to0\).

Use test (5) there with the indicated weight and reserve replacements, \(M=N^4\), and total subtracted error
\[
                    e'=e(\delta)+e_{N,\delta}+2N^2/M <\tau .
\]
The proof by compression and lifting is unchanged, so success implies strict positivity. For the converse suppose failure occurs along \(\delta\downarrow0\) and arbitrarily large \(N\) for each such \(\delta\). First fix \(\delta\) and take normalized violating lifts as in 20-brackets. On monotone regular bands and saddle tails its proof of (6) applies. In the fixed smaller critical neighborhoods positive parts are bounded, so pass to the limit by strong \(L^2\) convergence and almost-everywhere convergence of the multipliers, taking constant mark choices along subsequences. Fatou applies to the negative parts. A missing trace at a limiting double pole is automatic: bounded negative cost in the limit forces \(\int|T_ng|^2/x^2<\infty\), so the continuous radial coefficient vanishes at zero. If a mark collapses at tangency, the deleted potential has shrinking support and this Fatou argument still applies. In this case one can keep the gradient weight charged on its fixed \(U_\delta\).

Writing \(F_{\rm mark}\) for the weighted gradient minus the marked potential at this limit, the result of the first passage is an admissible \(g_\delta\) with
\[
 D(g_\delta)\le1,\qquad
 0\ge\tau(1-D(g_\delta))+F_{\rm mark}(g_\delta)-e(\delta).
\]
Now take the second weak limit along the shrinking thresholds and converging frequencies. Any previously unmarked positive component tending to a center or turning circle can be marked now using (4) at its own shrinking size with the same \(\kappa\). It is disjoint from all preexisting charges there because only one order approaches each exceptional orbit. This further lower bound costs \(o(1)\). The only potentially divergent poles at those critical locations now have no positive part. Thus the same limit argument, including the double-pole trace inference, applies through all regions. The gradient weight is at least \(2\tau\) and tends to one off shrinking sets. Lower semicontinuity on their complement gives
\[
                  0\ge \tau(1-D(g_*))+F_{\omega_*}(g_*).
\]
The limit is nonzero and violates strict positivity, as required. This use of two successive limits avoids claiming a uniform regular-band collar constant as a double root forms.

This note does not check (1) on the entire triangular parameter region, perform a complete finite bracket run, or treat a degenerate critical point.
