# [1970-6](../../../catalog/1970/1970-6.json) · Endpoint and density audit

29 December 2026. I checked [18-critical](../attempts/18-critical.md), SHA-256 prefix 63bc2d8a, its [integer evaluation](../experiments/18-critical.py) 2f92a93d, and [18-resonance](../attempts/18-resonance.md) 7d49a5dc. **Pass** conditional on the polygon, period, admissible-space continuity and temporal-index results invoked there. This does not settle monotonicity or locate the first critical phase. My separate [Green comparison](../attempts/20-potential.md) derives the local subtractions by keeping both variables on finite collars.

## Signs and singular pairings

At the midpoint of the \(+\) edge of circle 1 the hexagonal time origin gives phase 1. Moving one edge changes its sign label and gives phase \(e^{i\pi/3}=-\bar\zeta\) to exponential accuracy. Rotation sends this section to the fourth subsequent section on the same orbit. Thus the two complex rows and the output see the claimed character. At a vertex with incoming and outgoing section labels \(j+1,j-1\), the respective phases in the straight-edge row become \(\bar\zeta e^{iT}=\zeta e^{-iT}=1\) after removing \(\bar e_j\). This gives \(1/3\) per vertex and no mixed local Green subtraction, including when the two scales have exponentially different radii. The mixed pairing at a vertex uses the centrally even part of the angular potential. In the annular estimates an \(O(\omega\sqrt q)\) phase mismatch summed with one logarithm costs at most \(O(\omega\sqrt q(1+|\log q|)^2)\), consistent with any smaller Hölder power than \(1/2\).

For the first-order input terms the two \(P\) integrals differ by \(-2\pi i e_j/d\); on summing rather than differencing they give \(-4i\phi e_j/d\). The cosine difference in \(R\) integrates against \(e^{i\omega t}\) to \(+i\omega(2\pi\phi)/(d\kappa)+O(\omega^2)\), by parts with the displayed logarithm. This gives both signs in (3). The endpoint terms in the averaged row have no linear term from the smoothed transition since the cosine is odd in midpoint time.

I checked the homogeneous Gaussian argument in (12) by direct expansion. The coefficient of angular order \(m>0\) is \(e^{-y}y^{m/2}\sum y^j\Gamma(j+1+m/2)/(j!\Gamma(j+m+1))\). The negative order gives the same radial factor. Its finite part agrees with the Mellin transform calculation in 20-potential. With \(S\) zero on the first shell and \(\lambda_b=-ib\), no first harmonics are charged in \(Q\), and the completing-square cross term from the rows is \(+2\Re(\lambda^*d_1)\). The bulk term is \(-\|Z\|^2\) since \(iL^{-1}\) is self-adjoint on the off-mean modes.

## Matching the remaining traces

The constant modification on a fixed multiple of \(\rho_T\) has gradient norm \(O(\omega^2)\). In that disk the first angular layer lies at scale \(\rho_0\gg\rho_T\), so the gradient estimate there follows from the summable distant-arc derivatives. The straight-edge layer has bounded scaled gradient norm times \(\omega\), including its endpoints by square integrability of logarithms of distance. The extra common \(\omega\) factor comes from the trial \(p-\omega U_\omega\). For (9) the comparison through radii below \(\rho_0\) really needs opposite pairing of the straight-edge potential. The estimate obtained by summing absolute changes along only one ray would lose the needed order. The odd-part estimate in the draft suffices. The three bump responses after dividing by \(\omega\) give an invertible limit by their support relative to \(T_0\). In particular a radial perturbation at \(s>T_0\) affects the averaged edge row and misses the first turn.

For (11), the character gives \(h_{\rm end}=\zeta h_{\rm start}\) and \(e^{2iT}\zeta=1\). Consequently the midpoint jump, divided by \(i\omega\), is precisely the truncated step integral on that edge. The other resonant scales are at most a fixed multiple of the constant cutoff radius, with the largest two orders \(n=4\) on the hexagon and \(n=2\) on each triangle. Comparable scales in different polygons occupy different quadrants. After subtracting endpoint values, summation in the inner region costs at most
\[
 C\omega^2(q_n/\rho_T)^{2\gamma}
 \sum_{k\ge0}(1+k)^2 2^{-2\gamma k}.
\]
The outer region has an additional exponentially small factor in \(1/\omega\), enough for (11). Scaled bump supports can be chosen away from all other turns, and projection to the character preserves the full complex resonant integral by the cyclic time shift. The total gradient error is summable as stated. No use of pointwise evaluation for general \(H^1\) limits is needed.


## Lattice and tail

In (13) the phase on circle \(j\) has \(v\)-frequency \(m_{j+1}-m_{j-1}\). The two cotangent poles evaluate the wave at \(z_{j-1},z_{j+1}\) in that order, with the common sign from \(i^2=-1\). Taking the adjoint conjugates the two values. The sawtooth and logarithm in \(iZ\) give the stated axis combination \((-1)^n(-1/n+iA/|n|)\) before the common \(2e_j/3\). After factoring out the common sign, multiplication by \((\tan^2\phi-1+2i\tan\phi)l^2\) advances an index by one on the vertex terms. The script covers all six orderings and all six signed axes via cyclic rotations. The integer rerun gave \(36454281513802112995431596686529755674\) with denominator \(10^{36}\).

The tail geometric bound works also on the \(i+j\) phase via either variable. The sum of the three absolute cross coefficients including their conjugates is at most twice the diagonal by Cauchy. Opposite chambers cancel the angular-radial cross when summing diagonal terms. The displayed numerical lower estimate gives about \(-2.20539597\), above \(-2.21\). One may widen this margin. For the shape \(f=1-t+t^2\), writing \(I=\int_0^1 dt/f=\pi/(3d)\), the weighted mean of \(-\log f\) is at least
\[
 (I-1+1/60)/I
\]
by using \(-\log f\ge(1-f)+(1-f)^2/2\) and \(1/f\ge1\) on the last term. The span Riemann error may also use \(4/3\) in place of \(3\) by right endpoints on the increasing part and left endpoints on the decreasing part, losing at most one interval across the maximum.

## Density

In [18-resonance](../attempts/18-resonance.md) the rescaled partition proof of (2) uses the nonzero \(\omega\) exactly to control slowly varying local means. In particular the partition need only be finite on \(Lv_0\) and \(v-v_0\) for each smoothed test, which holds even if the original test is nonzero at a saddle. The trace of the difference between the two energy graphs costs \(O(\rho_\nu/r_j)\) by transverse Cauchy–Schwarz, and the time error along a fixed ray is smaller. This validates local convergence of the difference series and the common edge coefficient in (4). The coefficient sequence is square summable by the scale-local trace norms, so the common subsequence with \(J\sum |B_{e,J}|^2\to0\) exists by harmonic divergence. The outer annuli contribute at most that quantity times a fixed constant plus a vanishing difference-series tail. On the inner annuli the directly subtracted groups overlap only for a bounded number of scales. The annihilators therefore converge in the whole \(H^{-1}\) norm. This last step matters because the individual resonances accumulate on the separatrix and mere identification on regular bands would leave a possible edge remainder.

