# [1970-6](../../../catalog/1970/1970-6.json) · Frequency onset at the critical triangular phase

29 December 2026. **Candidate asymptotic, requiring review.** The strict sign in [18-critical](18-critical.md) has a matching second-order lower bound. I use its upper construction, [18-hex-low](18-hex-low.md), [18-phase](18-phase.md) and [18-resonance](18-resonance.md). Keep the equal triple on the basic torus, with exactly the stream and time normalization in 18-critical. Define
\[
 \phi_c=\arctan C_*,\qquad B_r=2+\frac6{\pi J},\qquad
 m(\phi)=\cos\phi\left(\frac3{2D}-2-\frac{4\tan^2\phi}{B_r}\right),\qquad
 \beta=-m'(\phi_c)=\frac{8\tan\phi_c}{B_r\cos\phi_c}.
\]
The constant used below is evaluated at \(\phi_c\) in the notation of 18-critical (3), (4), (12),
\[
 \Gamma=\mathcal C-2\Re(\lambda^*d_1)+\|Z\|^2>0.23 .               \tag{1}
\]
In particular the definition uses the full finite part, not its one-sided arithmetic bound.

Let \(\omega_-(\phi)\) be the infimum of positive temporal frequencies admitting a **smooth negative harmonic test**, with value \(+\infty\) if none. Then
\[
                 \lim_{\phi\uparrow\phi_c}
 \frac{\omega_-(\phi)}{\phi_c-\phi}=\frac{\beta}{\Gamma}.           \tag{2}
\]
More precisely for any \(0<\eta<\beta/\Gamma\), sufficiently near \(\phi_c\) from below there is strict positivity on nonzero admissible outputs for
\(0<\omega\le(\beta/\Gamma-\eta)(\phi_c-\phi)\),
and a smooth negative test at **every**
\((\beta/\Gamma+\eta)(\phi_c-\phi)\le\omega\le\omega_0(\eta)\)
for some \(\omega_0(\eta)>0\). This concerns the bottom of the negative frequency set. It gives neither the least conjugate time nor the first phase admitting any negative frequency.

## Replacing the straight radial row

Use \(a_\omega,b_\omega,I_{j,\pm},T_0,T\) and the midpoint sections of 18-critical. Let \(\widehat b_\omega\) be the same sum as \(b_\omega\) but replace the straight-edge orbit in each \(I_{j,\pm}\) by the adjacent triangular orbit of period \(4\pi/\omega\), with time zero at its corresponding transverse section. Each sign uses one triangle. The time interval is still \([-T/\omega,T/\omega]\), \(T=2\pi/3\). Choose the sections equivariantly. Rotation advances one section on that triangle, so \(e^{i\omega P/3}=\bar\zeta\), just the successive weight ratio. Hence each of the two three-term sums is a constant multiple of a genuine second resonant trace. In particular
\[
             a_\omega(h)=\widehat b_\omega(h)=0
\]
for any admissible output.

I claim, uniformly in a fixed small phase neighborhood,
\[
 \|\widehat b_\omega-b_\omega\|_{H^{-1}}=O(\omega),\qquad
 |(\widehat b_\omega-b_\omega)(p)|\lesssim\omega q\|p\|_{C^1},
 \quad q=C e^{-\kappa T/\omega}.                                \tag{3}
\]
Here \(C,\kappa\) vary with the phase. It is important to compare the two trajectories at **equal times**. Their two half-interval masses then agree exactly.

Indeed the triangular turns have scale \(q(1+O(\sqrt q))\) by the section calculation after (6) of 18-critical. They are at times \(\pm T/\omega+O(\sqrt q)\) from the relevant section, by adding the two half-delays and using the period. On the parts of a straight ray of radius \(r\ge C_1q\), with \(C_1\) a sufficiently large fixed constant, the nearby trajectory at equal time has displacement \(O(q^2/r)\). To check this compare first at equal physical radius. The differences in angle and in time density relative to \(dr/r\) are \(O(q^2/r^2)\) by the analytic ray chart. The integrated time difference from the section is of this same order, and physical speed there is \(O(r)\). On compact regular parts the displacement is \(O(q^2)\) by smooth dependence. The final parts with \(r\lesssim C_1q\) have bounded time length, lie in a ball of radius \(O(q)\), and in coordinates divided by \(q\) have uniformly regular arc parametrizations. Integrating these pointwise displacements proves the smooth estimate.

For the dual estimate use dyadic pieces of straight radius \(r\asymp R\ge C_1q\) and rescale by \(R\). In the straight ray's longitudinal coordinate the actual trajectory is an \(O(q^2/R^2)\) displacement with first derivative of the same order for the difference, by the flow equation and the equal-time comparison. Thus the absolute value of the weighted time integral of the difference of test values is bounded by
\[
           C_2(q/R)\|\nabla g\|_{L^2(\text{enlarged annulus})}.
\]
For the transverse displacement use the fundamental theorem of calculus on segments and Cauchy–Schwarz. For the longitudinal reparametrization on the straight line change variable in the weighted integral, subtracting an annular mean first. The densities differ by \(O(q^2/R^2)\) away from two endpoints, and the shifted endpoint intervals have lengths \(O(q^2/R^2)\); apply the rescaled trace inequality and Poincaré. This latter argument bounds the signed integral with weight \(e^{i\omega t}\), which is all that is needed. The same proof on ordinary compact segments costs \(O(q)\). In the final ball subtract its mean and apply the rescaled trace inequality on both arcs. Exact equality of time intervals permits these local subtractions. Summing the geometric factors and restoring the prefactor of order \(\omega\) proves (3).


## Two-row completion as a lower bound

Only the character \(\zeta\) can have a nonpositive sequence as \(\phi\to\phi_c\), \(\omega\to0^+\). Indeed the character projection preserves admissibility and the form splits. The trivial character and the conjugate character are excluded by the compactness proof and second strictly positive matrix of 18-hex-low, with uniform limits as in 18-phase. In the first character that argument forces the normalized first harmonic of a nonpositive sequence into the limiting one-dimensional null line. The phase-dependent underlying geometry stays uniformly nondegenerate here.

Thus if a nonpositive sequence exists, after scaling and passing to a subsequence write its outputs as
\[
 h=p+w,\qquad p=P+aR,\qquad a\to-iA_c,\qquad
 w\perp\{\text{first spatial shell}\},\qquad
 \|w\|_{H^1}=O(\sqrt\omega),
\]
where \(A_c=2\tan\phi_c/B_r\) and \(P,R\) denote the first harmonics of 18-critical. In fact (3) and the lower radial and angular costs of 18-hex-low give the exact phase-dependent leading polynomial
\[
 \mu_\phi(a)=
 -2l+2l|a|^2+4k\Im a+\frac{3l}{2D}+\frac{6l}{\pi J}|a|^2
 =m(\phi)+l B_r|a+2i\tan\phi/B_r|^2 .                           \tag{4}
\]
Its null line at \(\phi_c\) has nonzero \(P\)-coefficient, justifying the scaling. All orbit means vanish in this character.

Write \(\mathcal T=(a_\omega,\widehat b_\omega)^t\), \(Z_p=L^{-1}p\) with zero orbit means, and
\[
 d_0(p)=(L_0,2la)^t,\quad
 \lambda=\operatorname{diag}(g_a,g_b)^{-1}d_0(p),\qquad
 f_\omega=iZ_p+\mathcal T^*\lambda,\qquad U=S f_\omega .
\]
Here \(S\) is the spatial inverse of \(-\Delta-1\) above the first shell. The symbols \(\lambda\) and \(Z_p\) are evaluated at the current \(a,\phi\). With the constant terms on the right evaluated at their critical limiting values,
\[
 \begin{split}
 \mathcal T p&=d_0(p)+\omega d_1+o(\omega),\\
 \langle f_\omega,Sf_\omega\rangle
     &=\omega^{-1}\lambda^*d_0(p)+\mathcal C+o(1),\qquad
       \|U\|_2=O(1).                                             \tag{5}
 \end{split}
\]
For clarity about uniformity, the first line follows by linearity in \(a\) from the edge computations (3) in 18-critical and (3) above. The local kernel estimates (7)–(8) in 18-critical, or the independent two-cutoff calculation in [20-potential](20-potential.md), hold with uniform errors on compact nearby phases. In the latter calculation \(h\) denoting a fixed disk radius, local discarded errors are bounded by \(O(h(1+|\log h|))+o_{\omega\to0}(1)\) with common bounds from the Morse charts. On arcs outside the disks the limiting pairings are continuous by the uniform logarithmic length estimate, including at common open edges. Separated terms use paired Hölder cancellation uniformly. The bulk potentials use the \(L^2\) continuity of the shifted sawtooth and log functions. This gives the finite term at the limiting parameters by sending the radius to zero last. The straight-row potential has bounded \(L^2\) norm by the annular bounds there. Replacing that row by the actual triangular one changes \(U\) by \(O(\omega)\) in \(H^1\) by (3), and the quadratic pairing by \(O(\sqrt\omega)\), since the projected straight and angular rows have dual norm \(O(\omega^{-1/2})\) by their energies. This proves (5).

With \(Q(w)=D(w)-\|w\|_2^2\) the full output form satisfies
\[
 F(h)=Q(w)+\omega\langle p,iZ_p\rangle
 +2\omega\Re\langle iZ_p,w\rangle
 +\omega\langle w,iL^{-1}w\rangle
 -\omega^2\|Z_p\|_2^2+o(\omega^2).                               \tag{6}
\]
This uses only the \(H^1\) bounds and admissibility of \(h\). On periods at most \(\pi/\omega\), Taylor's formula in each nonzero order has remainder bounded by a constant times \(\omega^3 P_{\rm orb}^3\), integrable against \(|h|^2\) uniformly by Hölder. The tails of this expansion are exponentially small by the absolute pole estimate of 18-hex-low on both sides, using the full \(h\) there. Also \(\|L^{-1}w\|_2=O(\sqrt\omega)\) by the period moments and Sobolev embedding. This gives (6) without assuming a bound on \(w/\omega\) in any norm.

Since \(\mathcal T w=-\mathcal T p\), completion of the square in (6) yields
\[
 F(h)=Q(w+\omega U)+\omega\mu_\phi(a)
        +\omega\langle w,iL^{-1}w\rangle-\omega^2\Gamma+o(\omega^2).
                                                                    \tag{7}
\]
Indeed the completion contributes \(2\omega\Re(\lambda^*\mathcal T p)-\omega^2\langle f_\omega,Sf_\omega\rangle\), leaving the leading increment \(\lambda^*d_0(p)\) in (4). The second term of the completion uses exactly the normalization in (5). No other resonances need to be relaxed or estimated by a formal inverse of a singular operator.


For a nonpositive sequence approaching from below, \(\mu_\phi(a)\ge0\) and the skew term including its prefactor is \(O(\omega^2)\). Thus \(Q(w+\omega U)=O(\omega^2)\). The spectral gap and (5) imply \(\|w\|_2=O(\omega)\). Consequently the skew term is actually \(O(\omega^{5/2})\) by \(\|L^{-1}w\|_2=O(\sqrt\omega)\). We have proved the matching lower inequality on such sequences,
\[
               F(h)\ge\omega m(\phi)-\omega^2\Gamma+o(\omega^2).   \tag{8}
\]
This contradicts nonpositivity if \(\omega\le(\beta/\Gamma-\eta)(\phi_c-\phi)\), since \(m(\phi)/(\phi_c-\phi)\to\beta\).

## Upper direction

Use \(a=-2i\tan\phi/B_r\) and the prescribed outputs of 18-critical. The construction of (4) there through (11) gives \(h=p+w\) satisfying all the zeros and
\[
                  \|w+\omega U\|_{H^1}=o(\omega).
\]
Indeed its initial potential uses the straight row instead of the true triangular row, a difference costing \(O(\omega^2)\) after multiplication by \(\omega\). The constraints on \(p-\omega U_{\rm straight}\) are \(O(\omega)\) by (5) and the individual leading row pairings, with \(d_0(p)\) varying with \(\phi\). The three profile corrections, constant cutoff and rescaled turn bumps are uniform along the sequence. The support intervals in the scaled coordinate are fixed, the small matrix of limiting responses stays invertible, and the turn scale ratios keep the same exponential bounds since \(\kappa\) stays bounded below. In particular the identity cancelling the leading **energy** at \(\phi_c\) is not used for the corrections. Only the matching of the leading row values is needed there.

Here \(w\) can have a first-shell component of norm \(o(\omega)\), harmless in (7) since the first-shell coefficients of \(f_\omega\) are bounded and the completion multiplies their pairing by \(\omega\). Equation (6) holds without the first-shell orthogonality since \(p\) is in the kernel of \(Q\). We obtain
\[
                   F(h)=\omega m(\phi)-\omega^2\Gamma+o(\omega^2).
\]
This is strictly negative along every sequence \(\phi\uparrow\phi_c,\ \omega\downarrow0\) with \(\omega\ge(\beta/\Gamma+\eta)(\phi_c-\phi)\). Otherwise the remainder would have to cancel a fixed negative multiple of \(\omega^2\). Hence the stated neighborhood and positive upper cutoff exist, and 18-resonance transfers the sign to smooth tests there. Together with (8) this proves (2).

Finally for each sufficiently nearby phase below \(\phi_c\) the infimum in (2) is a positive frequency with a nonzero admissible null vector. Negativity is open in frequency for a fixed smooth input, so the infimum cannot admit a negative test. Strict positivity of the constrained output problem is open locally in positive frequency by the finite-frequency compactness argument of 18-phase, including the possibility of a pole moving into a center. Thus strict positivity fails at the infimum, and density excludes a strictly negative output there. This conclusion alone gives no smooth periodic input attaining the null value.

