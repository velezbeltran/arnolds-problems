# [1970-6](../../../catalog/1970/1970-6.json) · Stability under a phase change

29 December 2026. **Conditional proof.** Use the basic triangular torus, unit covectors \(e_j\) at angles \(2\pi(j-1)/3\), and
\[
 H_\phi(z)=\sum_{j=1}^3\cos(e_j\cdot z-\phi/3),\qquad
 0\le\phi<\pi/2 .
\]
Write \(\Omega\) for positive angular speed on each of the three polygons as in [18-hex-period](18-hex-period.md). In flow angle the coefficient of order \(n\) multiplies \(e^{-in\theta}\). At frequency \(\omega>0\), on mean-zero complex \(H^1\) outputs whose coefficients vanish on every regular resonance \(n\Omega=\omega\), define
\[
 \mathcal F_{\phi,\omega}(h)=
 \int|\nabla h|^2\,dA-\int \sum_n V_n |h_n|^2\,dA,\qquad
 V_n=\frac{n\Omega}{n\Omega-\omega}.
\]
The summed integrand is constant on each orbit. At the center no separate trace is imposed.

**Claim.** Among phases \(\tan\phi<C_*\) of [18-hex-low](18-hex-low.md), strict positivity of this form for every nonzero admissible output at every positive frequency is relatively open. In particular, assuming the symmetric triple estimates give this strong conclusion, equal triples in a whole interval \(0\le\phi<\varepsilon\) admit no conjugate times. The last implication uses [18-index](../proofs/18-index.md) without the square-specific harmonic accounting. The harmonic-field and material arguments there require only a flat torus and \(-\Delta H=H\).

A direct compactness argument has a difficulty at \(\phi=0\). The hexagon center almost saturates the first angular inequality on shrinking resonant disks. The proof below removes the corresponding component before normalizing the output.

## Uniform end estimates

Suppose \(\phi_i\to\phi_0\) in this phase range. The small and large frequency exclusions of 18-hex-low and 18-hex-period hold uniformly along the sequence. Here are details about the dependence on parameters.

* The three distinct centers and three distinct saddles keep a positive mutual separation. The saddle expansion (1) in 18-hex-low has \(\kappa=\sqrt3\cos(\phi)/2\), bounded away from zero. The ray charts and the rescaled turn charts have uniform bounds by the smooth implicit function theorem with parameter and nondegeneracy. In choosing the edge sections with opposite delays summing to zero, the delays are continuous after subtracting their common logarithms, by the uniform integrable remainder in the ray expansion. Shifting along a regular edge by bounded times keeps its section a definite distance from both saddles. Thus the phase errors and the \(H^1\) bounds giving (2) of that note are uniform.
* In the low-frequency contradiction every needed restriction to a resonant oval is a trace on a **regular** curve. Vanishing of the resonant coefficient replaces the use of a smooth input. The Fourier projection to a rotation character preserves these zeros as rotation preserves each orbit. The saddle mean and angular-energy arguments use only \(H^1\), the one-dimensional trace and annular Poincaré. In the varying polygons center and vertex coordinates converge. One may write the first spatial harmonics in the phase-dependent bases of that note, with bounded coefficients by independence at \(\phi_0\). All limiting trace constraints there are unchanged, with constants evaluated at \(\phi_0\). Indeed the rescaled time intervals have the same limits, the angular evaluation functionals converge in the stated dual norm and opposite-ray cancellations hold for each \(\phi_i\) with uniform remainders. Orbit averages and the skew pairing on these bounded harmonics converge by smooth dependence on compact regular regions and the uniform logarithmic period bound elsewhere. Thus the positive definite final two matrices at \(\phi_0\) exclude a nonpositive sequence with \(\omega_i\to0\).
* At large frequencies, estimates (4)–(5) in 18-hex-period are uniform. The center charts are smooth in the parameter, including when the two triangular center energies coincide, since each chart stays in its own cell. The period derivative is nonzero there and throughout the compact intermediate regions at the limiting phase. The saddle estimates are uniform as above. The resulting Hardy and Parseval argument uses only regular resonant zeros. It excludes nonpositive tests for \(\omega_i\to\infty\).

## Uniform removal at a center

We give a local estimate in a sequence of disks of area radius \(R_i\to0\) about a center. Suppose \(n\ge1\) is fixed, \(\omega_i\) tends to \(n\) times the limiting center speed and \(n\Omega_i(R_i)=\omega_i\). Use area coordinates \((r,\theta)\) centered there, with angle oriented for the moment counterclockwise. Change the sign of the Hamiltonian and conjugate the local function if necessary to make the center a maximum, so the coefficient in question multiplies \(e^{in\theta}\). Normalize speed and frequency by the center speed, so \(\Omega(0)=1\). Suppress the sequence index. Write \(h=v(r)e^{in\theta}+g\), where \(g\) has zero coefficient at \(n\). On the disk I claim
\[
 \int |\nabla h|^2\,dA-\int V_n|v|^2\,dA
 \ \ge\ \tfrac14\int|\nabla g|^2\,dA,                         \tag{1}
\]
strictly if \(v\ne0\). Here and below \(R\) is small, and \(v(R)=0\).

The coordinates are those of [19-center](19-center.md), in particular its section on the first nonradial term. The area radius is \(r\) with physical area \(r\,dr\,d\theta\). Choose \(\theta\) by the angular primitive with mean zero there. Write \(z=z(r,\theta)\) for physical complex position relative to the center.

At each center the three phases agree, say with value \(b\), where \(\cos b\ne0\). After the above normalization the Hamiltonian is
\[
 \tfrac23\sum_j\big(\cos(e_j\cdot z)-a\sin(e_j\cdot z)\big),
 \qquad a=\tan b .
\]
The cubic is a nonzero third harmonic times \(a\). At \(a=0\) the first nonradial term is a nonzero sixth harmonic by the cosine power formula and sixfold symmetry. These statements concern normalized streams and are independent of the center. The parameter \(a\) stays bounded.

In the polar derivative frame write \(A=\langle |z_\theta|^2\rangle/r^2,\ G=\langle |z_r|^2\rangle\) for the averaged metric diagonal. Put \(e=a^2r^2+r^8\). Uniformly,
\[
 M=\operatorname{Id}+O(\sqrt e),\qquad
 A=1+c_1 a^2 r^2+c_4 r^8+O(re),\quad
 G=1+O(e),\qquad c_1,c_4>0 .                                    \tag{2}
\]
The \(A\) remainder satisfies the same bound after applying \(r\partial_r\) up to twice. In detail the expansion in 19-center first at \(a=0\), then in the difference from \(a=0\), yields
\[
 z=r e^{i\theta}+d_1 a r^2 e^{-2i\theta}+d_4 r^5 e^{-5i\theta}
        +O(|a|r^3+r^6)
\]
with \(d_1d_4\ne0\). The implicit level construction and angular primitive are smooth with parameters on the closed polar cylinder. Thus the difference error after removing the exact degree-two term has a factor \(a\), with the same error for scaled radial and ordinary angular derivatives to any fixed order.
Use \(r^2=\sum_m m|z_m|^2\) in the convention \(z=\sum_m z_me^{im\theta}\) to eliminate the leading coefficient from \(A-1\), leaving weights \(m(m-1)/r^2\). The two displayed corrections have different orders \(m\), so their product is absent. This proves (2) for \(A\). The determinant-one identity gives the estimate for \(G\) after averaging. Finally the averaged Laplacian gives
\[
 -3(A\Omega)'-r(A\Omega)''=r\Omega,\qquad
 \Omega=1-(1/8+c_1a^2)r^2+O(r^3) .
\]

For \(n\ge2\), \(V_n\le(8+o(1))/(R^2-r^2)\) by the last expansion with differentiated remainder. With \(v(R)=0\) the radial energy
\(\int (|v'|^2+n^2|v|^2/r^2)r\,dr\)
controls \(\int |v|^2 r\,dr/(R^2-r^2)\) with factor \(4(n+1)\), by completing the square with \(r^n(R^2-r^2)\). This strictly exceeds 8. Orthogonality for the identity metric and \(M=\operatorname{Id}+o(1)\) prove (1).

For \(n=1\) use (2) and Young's inequality to keep \(\tfrac14\) of the \(g\) energy and bound the remaining form, divided by \(2\pi\), below by
\[
 \int_0^R\left[(A-Le)|(|v|)'|^2+(G-Le)|v|^2/r^2-V_1|v|^2\right]r\,dr
\]
for a sufficiently large fixed \(L\). Indeed the mixed terms with \(g\) come only from the metric error. For the first mode alone the averaged mixed entry is \(O(\sqrt e)\) and couples only to the derivative of the phase of \(v\), as in 19-center.

Test the last scalar differential expression against \(w=r(\Omega-\Omega(R))>0\). Before the \(Le\) subtractions the result is exactly
\[
 (G-A-rA')\frac{\Omega-\Omega(R)}r+
 \Omega(3A'+rA'')+rA'\Omega' .
\]
The subtractions cost \(O_L(R^2e/r)\) since \(|w|/r+|w'|+r|w''|=O(R^2)\) and \(r|e'|\le8e\). The central term is at least \(ce/r\) for some \(c>0\) by (2), uniformly even as \(a\to0\). The remaining terms are \(O(R^2e/r)\). Thus the scalar comparison is strict. In both cases of \(n\), the boundary terms vanish at the simple outer zero by local \(H^1\) and at the origin along a subsequence by \(\int |v|^2 dr/r<\infty\). This proves (1) without a uniform positive fraction of the first-mode gradient.

## Passing to a finite frequency

Assume a sequence of nonzero nonpositive examples with \(\omega_i\to\omega_0>0\). In each cell at most one order \(n\ge1\) has \(n\Omega_{c,0}=\omega_0\). Pass to a subsequence so that at each such center there is either an interior resonance approaching it or no interior resonance for that order. In the former case remove precisely that coefficient on the disk of (1), extending it by zero. The subtraction preserves \(H^1\) by zero trace, preserves mean zero, and leaves the regular zero conditions intact. Denote the union of removed disks by \(U_i\) and the modified output by \(g_i\). It is nonzero by strictness in (1), and we normalize it to \(\|\nabla g_i\|_2=1\). The comparison gives
\[
 0\ge\int_{U_i^c}|\nabla g_i|^2+\tfrac14\int_{U_i}|\nabla g_i|^2
       -\int\sum_n V_{n,i}|g_{n,i}|^2 .                          \tag{3}
\]

Take a weak \(H^1\), strong \(L^2\) limit \(g\). On compact regular bands the orbit charts vary smoothly. Pullback preserves strong \(L^2\) convergence there by smooth approximation and uniform Jacobian bounds. Each fixed coefficient has uniformly bounded local one-dimensional \(H^1\) norm and converges uniformly on smaller bands. Thus \(g\) retains all regular zeros. The potential integrals on these bands converge, using truncations whose boundaries are not resonances. Only finitely many orders can be singular. For one such order the integral within distance \(\epsilon\) of a moving pole is \(O(\epsilon)\), by Cauchy from its zero and the nonvanishing period derivative. The other multipliers are uniformly bounded and converge uniformly over all remaining orders on the band.

The contribution near the saddle graph is uniformly small in absolute value. Use the tail argument following (2) in 18-hex-low, now for \(P>P_*\) with \(P_*\) large. Off the unit neighborhoods of the corresponding \(P_n\), use \(1+P\) against \(|g_i|^2\). In those neighborhoods the estimate there with \(n/P\) bounded applies on **both** sides of each pole. It gives a summable exponential tail uniform in \(i\), since the spacings \(2\pi/\omega_i\) are bounded below. At the centers, all multipliers except the one possibly resonant there are uniformly bounded on sufficiently small disks, so their contributions tend uniformly to zero by the \(L^4\) bound. The exceptional coefficient has nonpositive contribution to the potential since its adverse part has been removed or is absent. At the limit the corresponding absolute contribution is integrable by the angular energy since the singularity is \(O(r^{-2})\). This also verifies convergence of the defining series in absolute integral, using the same local bounds for any one admissible \(H^1\) output.

Consequently the upper limit of the last integral in (3) is at most the full potential integral on \(g\). The gradient terms give at least \(\tfrac14+\tfrac34\|\nabla g\|_2^2\) by lower semicontinuity away from the centers. It follows that
\[
 0\ge\mathcal F_{\phi_0,\omega_0}(g)+\tfrac14(1-\|\nabla g\|_2^2).
\]
This is impossible whether or not \(g\) vanishes, proving the claim.

## Consequence for a first transition

Subject to the stated strict hypothesis at zero phase, let \(\phi_*\) be the infimum of phases admitting a negative smooth temporal test. Then \(0<\phi_*\le\arctan C_*\) by this stability result and 18-hex-low. There are no conjugate times up to and including \(\phi_*\), since a negative test persists under a small change of phase and the nonnegative-index argument applies. If the upper bound is strict, a nonzero admissible \(H^1\) output with nonpositive form must occur at some positive frequency at \(\phi_*\), by the openness just proved. This does not identify a critical phase or assert monotonicity. Independent review of the uniform estimates and the global symmetric strict hypothesis is still needed.

