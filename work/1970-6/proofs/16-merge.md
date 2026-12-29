# [1970-6](../../../catalog/1970/1970-6.json) · Perturbation of the symmetric case

29 December 2026. Independent check of [17-merge](../attempts/17-merge.md)
2dbf30dc, [18-merge](../attempts/18-merge.md) cc73f992 and
[18-angle-scale](../attempts/18-angle-scale.md) faa97b8b. I use
the preceding pulse and index arguments in [the manuscript](../paper.tex)
and the strict inequality checked in [16-strict](16-strict.md).
This is an internal mathematical review and depends on the square
estimates and their integer certificates. I found no further obstruction
to the proposed joint order, for primitive phases only.

## Delayed pulse

The first potential pitfall is analytic continuation of the delayed pair.
Only the difference on the small frequency disk is Taylor expanded.
The old factor removes all the inverse poles at large times. In the
modified part the product \(s|\omega|\le 2\alpha\) rules out all
nonzero sine or cosine poles. The cotangent pole at zero is removable
by the sine integral, including its correction term. The endpoint
amplitudes and the endpoint sine integrals coincide for \(T\ge 2S\),
even if the interval of correction overlaps the switch. Thus the
inverse difference there uses the difference of two integrals over a
segment of length at most \(2S\), vanishing beyond that segment.
Exponentially large spatial constants at \(s=L\) never enter its
graph bound.

The chart overlap has time length \(O(B)\), permitting the choice
of \(S\) before \(L\). The change of charts reverses \(H\) and
preserves the vector field, and both uncorrected targets coincide.
The apparent logarithmic loss in \(K\) costs only \(CB\) because
\(\int \sin v\,ds\le\pi/\sqrt c\) on the starting quadrant by
the horizontal velocity, and the later contribution is bounded by
integrating \((B+\xi)e^{-\xi}\). The derivative estimates at large
\(\xi\) use \(F_E=O(1)\) even at the terminal point at fixed
\(\xi\), since \(R,Y=O(e^{-\xi})\) there. The exponential factor
from the initial energy derivative is suppressed by \(|\nabla E|\)
in the late chart. In variables \(E,\xi\) the area element is
comparable to \(dE\,d\xi\), with \(|E|\le e^{-2\xi}\). Thus the
squared cost from \(D'_1\) is bounded by a polynomial in
\(1+|\omega|L\) times \(CB^2(L^{-5}+S^{-1}L^{-4})\).
The rotation end correction is larger. Its support near a crossing
of radius \(r_*\) has transverse width \(O(r_*)\), hence the derivative
cost there integrates \(dr_*/r_*\) only over logarithmic length
\(O(L)\). This gives \(CB^2L^{-3}\) as claimed.

The first sine projection on the fixed small cap annulus stays
uniformly positive by sign in one quadrant and continuity including
\(c=1\). The real-frequency large-period tail costs
\(O(|\omega|^3)\) by the third period moment. The sign therefore
survives the delayed cutoff and approximation. Cauchy's estimate
costs \(\exp(CB)\) times at most \(\max(1,|\omega|/r)^k\) on
the real line after allowing the factor \(k+1\). A higher power
of the sinc factor absorbs this, while at each fixed scaled frequency
the argument is \(O(B^{-1})\), so the accumulated loss tends to zero.
Time support costs \(O(B^2)\) and the upper bound follows. Changing
the angle poses no problem because spatial reflection with time reversal
changes precisely the sign of the mixed derivative term.

## Merging contours and compactness

In differentiating the coefficients at fixed angle, the tangential
term \(QX\) is essential. At the section \(v=0\) the energy derivative
is normal. On the rest of the orbit the estimates on
\(\partial_tQ\) follow by differentiating the angular equation.
Each dyadic saddle annulus costs bounded time on finitely many
monotone arcs. Summing the inverse squared speed over annuli gives
\(O(1/d)\) when the nearest energy difference has order \(d\).
This proves the \(Q\) estimate and the derivative bound (4).
For a simple pole on such a band, the single singular factor
\(1/|h_*-h_{*,n}|\) costs at most a constant times \(d\) times
the squared derivative integral by the zero trace. A double pole
requires ordinary Hardy with no such extra gain, paid by the
explicit \(b^2\) numerator. Combined with the area estimate through
\(L^4\), both give exponential decay in the period threshold.

For increasing frequency, only the roots with
\(a=|h_{*,n}|/b<\omega^{-1/2}\) in the middle require more care.
The period variation there is \(O(1/\omega)\), hence there are
boundedly many such orders. The estimates on \(F\) and \(bF'\)
follow by time integration by parts and Cauchy–Schwarz against
the squared speed, with \(\int |X|^2dt\le C\) from bounded arc
length. If \(a\omega\) diverges the simple-pole bound suffices.
If bounded, the tangential term in \(bF'\) on regular arcs has
size \(O_\rho(\sqrt\omega)\) pointwise in energy. To see this,
integrate the derivative onto the oscillatory weight. The trace
against the undifferentiated weight is \(O_\rho(1/\sqrt\omega)\)
by averaging a distance \(1/\omega\) in a transverse flow box.
No transverse derivative of the weight is required, since only
the input is translated. Integrating its squared cost over width
\(2ab\) gives \(O_\rho(b)\). Near saddles the squared speed integral
instead supplies \(O(\rho^2)\). These two alternatives cover all
subsequences.

For small frequencies the first-order self term on the first
eigenspace cancels by translation reversing the flow. The resonant
moments on translated cells recover both signs for complex data.
On the indicated fixed subarc the time from the start is comparable
to \(\min(T,N)\), while the remaining time is comparable to \(T\).
The odd trace estimate thus gives cost at least
\(c_0\omega\min(1,N\omega)^2\) times the odd first-mode mass.
For the even mode the extra factor \(\omega^{-1}\) from integration
by parts pays the extra factor \(O(T)\) from the unrestricted trace
estimate. The \(H\) component already has a positive order-zero
penalty.

On compact positive bands, after removing the one order in each
shrinking resonant disk, the favorable tail can be dropped and the
adverse tail is uniformly small. Local passage follows by one-dimensional
compactness and the zero trace estimate across each moving regular
pole. A vanishing weak limit therefore costs the whole normalized
gradient. Any nonzero limit costs strictly positive energy by
[16-strict](16-strict.md). This is where strictness on the larger
space is necessary.

## The moving boundary

I recomputed \(g=1-I/4+I^2/64+O(I^3)\) at \(c=1\) from
\(P/(2\pi)=1+k^2/2+5k^4/16+O(k^6)\) and \(dH/dI=-g\).
In particular the radial surplus has coefficient \(1/16\).
The angular energy prevents a fixed fraction of the radial
potential concentrating at \(I=0\), so the integrated surplus
controls \(I_*\) times the disk norm. Orders at least two have
a fixed gain. For the first order, scaling \(y\) by \(\sigma\)
makes the leading comparison independent of \(\sigma\). Near
zero the potential uses \(O(\epsilon)\) angular energy, and near
the outer trace \(O(\epsilon)\) radial energy. This proves the
compactness used in the distance-to-kernel estimate. A sufficiently
small fraction of that estimate retains the first-order surplus.
The angle correction on a single order vanishes for the square by
quarter-turn symmetry. Perturbing the normalized coefficients
at fixed angle and speed coordinate costs \(O(b)\), and the
remaining mixed term loses \(O((\sigma+b+|\alpha|)^2)\) by
square completion.

The filter has simple zeros at zero and the negative first
frequency. The fixed radial operator maps the ground state to
\(-y\mathbf1_{0<y<\sigma}\). Its jump gives the leading
\(1/\xi\) Fourier term. The derivative of \(yw(y)\) has total
variation \(O(\sqrt\sigma)\) including the saturation corner, so
the remainder estimate is uniform. Opposite signs of \(\xi\) discard
disjoint translates of the same window, and the small-\(\sigma\)
mass estimate uses only temporal support and the squared \(L^2\)
approximation error. This yields the inverse fourth power. For
joint perturbations, absorbing \(T^2N^{-4}=o(1)\) leaves squared
loss \(O(\alpha^2+N^{-4})\), and the same argument contradicts
\(T=o(\min(N^2,|\alpha|^{-4}))\). The endpoint-zero Jacobi
argument in the manuscript supplies precisely the tests needed
here. Consequently the two matching orders extend to the
largest gap as well as the first time, with the same dependence
on the scale factors.
