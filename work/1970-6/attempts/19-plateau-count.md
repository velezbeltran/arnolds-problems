# [1970-6](../../../catalog/1970/1970-6.json) · Local periodic contributions

29 December 2026. Candidate extension of [19-weyl](19-weyl.md). Suppose the steady particle motion is periodic of common period \(P\) on an invariant open set \(U\), with no assumption on the rest of the closed surface. Then the liminf of \(N(T)/T^2\) is at least the right side of (1) there integrated over \(U\) only. The bounds add over any countable family of disjoint such sets, allowing different periods. Thus an open annulus of common period on which vorticity is nonconstant gives at least quadratic growth with multiplicity.

Indeed take a smooth real compactly supported cutoff \(\chi\) in \(U\). On divergence-free fields put
\[
                  B=J\nabla\chi_{\rm mult}\Delta^{-1}\operatorname{curl},
\]
where \(\chi_{\rm mult}\) means multiplication by \(\chi\), so \(Bv=J\nabla(\chi\Delta^{-1}\operatorname{curl}v)\). This order-zero operator has symbol \(\chi\) on the transverse line and outputs supported in \(U\). Insert \(By\) in the material index (2) of that note and add \(\epsilon\int\|y'\|^2\) with \(\epsilon>0\). The resulting form has negative index bounded above by \(N(T)\) by (4), since \(B\) is injective on any strictly negative space of this modified form. The new kinetic operator \(B^*G(t)B+\epsilon I\) is periodic, coercive and elliptic of order zero. This follows from \(\phi_P=\mathrm{id}\) on the open set and from localization of both inputs in the kinetic pairing. The new skew operator \(B^*KB\) has order \(-1\).

The averaging and spatial proof in 19-weyl now applies verbatim, with angular integrand
\[
 |d\zeta(e)|^2
 \left(\frac1P\int_0^P
         \frac{\chi^2}{\epsilon+\chi^2|D\phi_t(x)e|^2}\,dt\right)^2 .
\]
Let \(\epsilon\) decrease to zero and exhaust the open set by cutoffs. Monotone convergence for fixed cutoff and Fatou for the exhaustion suffice. For finitely many disjoint open sets take the direct sum of the negative spaces mapped by their respective \(B\)'s. The unmodified index has no cross terms because in its original spatial pairing the fields have disjoint supports. Passing through finite subsums gives the countable assertion. This is only a lower bound and does not identify every contribution outside isochronous regions.
