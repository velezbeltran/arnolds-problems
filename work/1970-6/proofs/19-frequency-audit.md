# Independent frequency audit for [1970-6](../../../catalog/1970/1970-6.json)

29 December 2026. [Equal first-mode note](../attempts/16-symmetric.md),
SHA-256 `6068c7e802efaf22896dd8750cba000e90a625a8d9bbba59217ca15003ff7c87`.
Direct analytic checks of (1)–(8) for arbitrary superpositions of angular
harmonics of a smooth complex stream on the square torus. I use the
notation of the reviewed version. The starting index agrees with
[Le Brigant and Preston, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6).

**Verdict.** The large-frequency proof contains one false sign assertion
with a short repair. With this correction I find no blocking gap in the
two claimed frequency ranges. No effective thresholds or sign on the
intervening band follow from this review.

## Sign repair

In the first formula of (4) the modes with negative n also contribute
adversely, contrary to the sentence immediately after (4). For positive
frequency their multiplier in the subtracted sum is
\[
 0<\frac{|n|\Omega}{|n|\Omega+\omega}\le\frac{|n|\Omega}{\omega}.
\]
Thus all these terms together cost at most
\(\omega^{-1}\|Lh\|_2\|h\|_2\), which fits the stated order. The
second formula of (4), used at small frequency, already has the correct
sign for negative n.

## Uniformity at the center and the saddle

* Near the center \(K'(1)=-\pi/4\) as a derivative in a. The initial
  displacement and angular velocity are \(O(\sqrt{K-K_0})\), and the
  initial derivative in K is \(O(1/\sqrt{K-K_0})\). The physical
  velocity gradient has operator norm at most one, so propagation for
  bounded times and differentiating the time rescaling preserve these
  estimates. At small a, using only the nearest eighth of a period in
  either direction is essential. The fixed-time error is bounded by
  \(C K a e^{K/2}\), and the time-change error by
  \(C |\tau| e^{-\gamma |\tau|}\). The quarter rotations and reflections
  are K-independent, so the same bounds apply on the other arcs.
* With \(u=K-K_0\), \(v=\log u\), the mass weight m stays bounded
  above and below for \(0<u\le1\). At fixed angle,
  \[
   |\partial_v h|^2+|\partial_\theta h|^2
   \le C u |\nabla h(P)|^2 .
  \]
  Multiplication by \(dv=dK/u\) cancels u. Apply Parseval separately
  to the two derivatives of the entire field, then restrict the
  nonnegative radial integrals to mode-dependent subintervals.
  This uses no orthogonality of angular modes for the physical
  Dirichlet form. The same reasoning with the single derivative
  \(K\partial_K\) applies on the outer collars, where
  \(K_n/K\) and the ratios of m are uniformly bounded.
* For a center resonance with \(v_n\le0\), the measure times the
  multiplier is exactly \(m(K) K_n\,dv/(e^{v_n-v}-1)\). Its
  numerator is uniformly bounded even as \(v_n\to-\infty\).
  On \([v_n-R,v_n]\) use Hardy from the zero endpoint at \(v_n\)
  with constant four independent of R, then increase R to infinity.
  Cauchy–Schwarz pairs this derivative control with the unweighted
  squared coefficient integral, bounded by \(C\omega^{-2}\|\nabla h\|^2\)
  after summation because \(n>\omega\). At exact equality \(K_n=K_0\)
  the adverse interval is empty. This is a one-sided bound and needs
  no zero trace at the elliptic center.
* On the small-frequency tail, pair the collar bound (5) with the
  unweighted tail norm from (1). Off the collars pair the same tail
  norm with \(\|Kh\|_2\). This gives exponential smallness without
  assuming that the derivatives on those collars are themselves small.

## Low-frequency cancellation and traces

The translation T reverses time with the chosen angle origin. In
particular the first-eigenspace projection changes sign and its angular
coefficient magnitudes pair across the two cells with indices n and −n,
even for complex coefficients. This kills the term linear in frequency
for the pure projection. The n=0 term can be retained on both the main
region and tail. Poincaré on higher spatial modes then gives (6).

The graph on each saddle scale remains in the interior of the enlarged
annulus with a vertical evaluation interval of length comparable to the
scale. Dyadic annuli have bounded overlap. Inversion about the corner
agrees locally with central inversion on the torus, since the corner
doubles to a lattice point. Hence the odd trace costs only the sum
of the local gradient norms, bounded by the square root of K times
the global norm. Without oddness, telescoping the averages gives the
extra factor K in (8).

For the rotation \(J(x,y)=(y,-x)\), the two sine combinations have
multipliers \(-i,i\), and the cosine difference has multiplier −1.
Thus the first positive resonant moment selects the plus combination
in one cell and the minus combination in the other. In the edge integral,
\(|\sin(s\pm t)|\le2\cos t\) and \(\sin s\) is bounded below. This
justifies dominated convergence to the stated first moment. The
normalized second moment of the cosine difference tends to
\(-16i/\pi\), nonzero. These two resonant conditions apply to the
full output h, with (8) applied to the remainder, giving (7).
Together (6) and (7) absorb the quadratic frequency error for
sufficiently small positive frequency. At zero the spatial
first-eigenvalue inequality suffices.

**Recheck.** In revision `5a6996a8ffdbaf631ab184a7492f247c6d0344df122d68e60d1ddb97c4c5d8b2` the negative orders have been included exactly as required. No outstanding objection to this revision.
