# [1970-6](../../../catalog/1970/1970-6.json) · Outside audit of the finite-enstrophy criterion

29 December 2026 UTC. **Pass on the inspected version.** I checked
[16-partials](../attempts/16-partials.md), SHA-256
`2e7b32e67285f2a2df442ae6f6242eedeecf998844d2f30cf503aea083798716`.
I compared the cited estimates with
[16-fixed](../attempts/16-fixed.md) `d6bc62e45821`,
[16-shear-jacobi](../attempts/16-shear-jacobi.md) `e96f1377ba0c`
and [16-ballistic](../attempts/16-ballistic.md) `a37dedb152b0`.
This verdict concerns real material displacement on the stated
square torus with continuous extension to $H^1$.

* The imaginary part of the outgoing solution is homogeneous even at
  the source. For the barrier,
  $2(\lambda(1+V_n)-1)d_n^2\ge2(\sqrt{15/16}-1/16)>1$ in the short
  interval. The old estimate works outside it with factor four.
  Flux squares the gain in the diagonal density. Compact exhaustion
  after the truncation limit is valid since endpoint atoms were excluded.
  The first $O(1/\kappa)$ terms of the weighted density sum cost
  $O(\kappa)$ each even for large $k$. The remaining tail costs
  $O(\kappa^{-1}\sum_{j>1/\kappa}j^{-2})=O(1)$.
* Plancherel gives exactly the stated $1/k$ scaling.
  The complementary velocity is divergence free after the split,
  hence the trace on the two monotone branches of $U$ is bounded
  by the stated scaled vertical Sobolev estimate. Strong convergence
  follows by applying this bounded map to the weighted velocity,
  converging in space-time by domination. The direct unweighted
  displacement divided by $T$ tends to zero by Cauchy-Schwarz.
  For the exceptional term the conjugate mode and two branches
  give $2/\pi$ before time Plancherel. The atom at zero is harmless
  on the compact frequency interval or when divided by frequency
  on its complement. The derivative of the cutoff contributes
  $O(T^{-1}\|f\|_{L^2(0,T)})=O(1)$.
* The half-line resolvent has $R_{j1}=-2\rho^j$. Integrating the
  derivative with transform $e^{izt}$ gives exactly the sign in
  (3). After cancellation of $z$ the free kernel has a uniform
  mixed-sum bound by splitting indices at $n$ into ordinary Fourier
  sums and using Plancherel in angle. The weights $V_n$ are
  summable and $q_n$ uniformly bounded. There is no hidden atom
  in the difference. For finite data the two step singularities
  agree, including the principal value substitution since the
  map is odd locally with derivative one at zero. The uniform
  growth bounds give tempered convergence for approximation.
* Differentiating the Jacobian square root gives the half derivative
  of $b_a$ after including the derivative term. The frequency cutoff
  is constant across the perturbation, so introduces no commutator.
  With the indicated Fourier convention the time factor is
  $i(t-u/2)$. Translation of $h_a$ costs $O(|u|)$ in $L^2$ even
  though the function need not be in that space. In the remaining
  term both moments cancel, the affine pieces yield no remainder,
  and $T^{1/2}\delta^{-3/2}=1$ controls the corner contribution.
  Skewness is used on a compactly supported smooth product only.
* The partial-sum equivalence is Parseval for the power series.
  Monotonic divergence of the weighted integral suffices for the
  asymptotic equivalent. Positivity of the limiting slope also
  follows from convexity of the norm of the material Jacobi field
  for smooth data (acceleration orthogonal to tangent fields),
  passed through fixed-time approximation. The examples have
  summable Sobolev tail for $2s+2p-4<-1$, and at $p=-1/2$ the
  squared weighted integral grows like $\log T$.

I found no substantive gap in these steps.
