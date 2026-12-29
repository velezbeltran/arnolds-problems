# [1970-6](../../../catalog/1970/1970-6.json) · Review of physical harmonic margins

29 December 2026 UTC. **Conditional pass.** I checked
[20-physical](../attempts/20-physical.md) at SHA-256
`6a96b0744f5627c97b6352a0dbf1ff472733e62abde4f0863e3085048121294e`
and its revised area budget at `c7c174f94877`. I compared the
test logic with [20-physical.cpp](../experiments/20-physical.cpp)
at `9b7c920f2ddf`. I assume the stated orbit, radial and Green
bounds of its dependencies and the successful finite checks in
all five parts. I did not run or audit every operation of that
large program. The following checks concern the analytic interfaces
and the signed inequalities.

* The two period comparisons give the claimed $z,r$ and frequencies,
  and the density includes both triangles using
  $|dr/dz|=4/(1+z)^2$. Rotation of the wavevector contributes
  $e^{-ij\pi/3}$, so at the boundary its reflected coefficient
  is $e^{ij\pi/3}$ times the original, agreeing with the half-phase
  correction. The positive triangle is translated by phase
  $2\pi/3$ on both primitive covectors. Opposite visits are related
  by inversion, so the two triangle norms agree.
* The retained sets and the sign of $b_n$ give the indicated baseline.
  For $n<0$ the upper value is at the left frequency endpoint.
  For $n>0$ it is at the right endpoint on each branch separately.
  On the negative clipped part $n\Omega/\omega\ge63/64$ and
  $b_n\le-64$. Completing the square gives (3) even at negative
  values. A zero choice on the collar still subtracts $F(1)$
  from the baseline in (6).
* On the positive side of an active collar the length in $y$
  is at most $.025R$. The products with the logarithmic slope
  bounds are below $.802,.782$ respectively. The exponential
  series at $.81$ is below 1.246, so the .08 bound holds.
  The possible overlap in radial position between different
  orders causes no extra cost by the diagonal frame. When the
  pole is below the active cutoff, the larger region charged for
  the low derivative stays inside the enlarged end strip.
* The original loose areas alone do not imply the claimed
  $3\cdot10^{-6}$ low-mode cost. For example the mass estimate
  $298\cdot108\cdot10^{-10}$ already exceeds this number.
  On my check the enlarged exponents are above 28.154 and 27.408.
  The center cost is below
  $\sqrt3(39+32)e^{-31.58}/(4\pi)<2\cdot10^{-13}$.
  Thus the revised area bound $7.3\cdot10^{-11}$ works, and the
  low cost is below $2.54\cdot10^{-6}$. For the high part the
  largest mass cost using even the old ordinary area is below
  $.00056$. The radial factors $.039,.08\cdot8/7,.08\cdot3/2$
  then fit each respective allowance. The most adverse $B$
  is $1-.125-161/256>0$.
* For the analytic row estimates I checked the two progression sums,
  angular strip, ellipse radii and the theta derivative bounds.
  In the second theta majorant the first term takes its maximum
  near $2/.999$ and the later terms are decreasing from $\pi/2$.
  The log frequency second derivative bound is below 11, including
  the triangle correction. In particular
  $.993(50/49)-1-1/90>.002$ for the difficult positive branch.
  On the negative branch the upper ratio is at most
  $1.007(63/64+10^{-6})<.992$. No ellipse crosses the relevant
  rational denominator zeros.
* The degree 39 analytic aliasing estimates give value and
  derivative errors below $9\cdot10^{-16},5\cdot10^{-11}$.
  For the exact integrands the 100-node Fejér error budget gives
  \[
    \frac{4(1.55)^{-100}}{1-1/1.55}
     (90\cdot1000\cdot500\cdot80^2+.002\cdot30000^2)
       <3.01\cdot10^{-7}.
  \]
  I checked the stated FFT tree allowances, interpolation and
  differentiation error aggregation. For example the derivative
  amplification of the sample errors is bounded by
  $\sqrt{80}(39^2/.03)5\cdot10^{-9}<.00227$.
  The second-kind recurrence bound on derivative floors adds less
  than .00018. The combined signed Gram row replacement cost is
  below .000033. With the tail and quadrature terms this fits
  within .00006.
* Using each upper scalar weight with the true row before perturbing
  the row has the required semidefinite sign even for negative
  terms. On a trace piece the norm loss parameter $e$ gives the
  stated rank denominator by scalar Cauchy. The same inequality
  with the padding parameter permits a common lower rank update.
  Restricting the diagonal to the subspace omitting the first
  coordinate then discarding the negative weights is safe.
  Rounding the diagonal inverse upward increases the inverse after
  the positive rank update by order reversal twice. This checks
  the direction used by `qtrace`. The 1024 and 256 unit allowances
  exceed the intervening vector-floor and dot errors.
* The common subspace bound gives the sufficient condition in
  `gap` by completing the square, also over complex scalars.
  The floor in $m_*$ is in the safe direction since the tested
  margin itself is the dyadic value. I get matrix norm below
  $16000+12\cdot16+.002\cdot256+2<17000$ on a piece.
  The stated vector and scalar allowances cover recombining the
  two products and rounding the trial vector. No convergence of
  the iteration that selects the trial is used.

These checks do not address other characters, frequencies or
lattices.
