# [1970-6](../../../catalog/1970/1970-6.json) · Strictness on the enlarged output space

29 December 2026. Conditional on the inequalities and integer tests in
[paper.tex](../paper.tex), SHA-256 prefix 79beea5a, Appendices G–K.
This note checks their implication for the compactness hypothesis of
[18-merge](../attempts/18-merge.md) and [18-angle-scale](../attempts/18-angle-scale.md).
It does not certify the remaining steps of either limit argument.

**Statement.** At every positive temporal frequency the form in the
cell formula of Appendix G is strictly positive in sum over the two
cells for every nonzero mean-zero physical \(H^1\) output with
zero traces of the respective resonant angular coefficients on the
regular circles. No stream inverse or approximation within the range
of the transport operator is required.

At each fixed frequency the potential is absolutely integrable. Away
from collars its multiplier is at most \(1+2K\) in absolute value.
Near poles beyond \(p_0+1\) use the radial part of the frame and Hardy
on each coefficient as in Appendix H, which pays even the squared
multiplier on that coefficient. The constant is uniform there because
the mass ratio on intervals of length one is bounded, and
\(K_n/K\) is bounded in these collars. Parseval sums the resulting
derivative bounds. A pole at the center uses only the first power
of the multiplier, bounded by a constant times the angular energy
coefficient on its particular order. At every finite interior pole
the corresponding coefficient is locally one-dimensional \(H^1\);
the zero trace implies \(|u(K)|^2/|K-K_n|\to0\) by Cauchy–Schwarz.

The angular and reflection projections are finite sums of physical
isometries, some accompanied by conjugation. They preserve the
trace conditions by mapping regular orbits with equal periods
and either preserving the time direction or reversing it with
conjugation. On any compact radial annulus differentiation and
Fourier projection commute weakly. All finite angular comparisons
therefore hold for the indicated Sobolev fields. At the center
\(\int |u|^2/(K-p_0)\,dK\) is finite for each nonzero order, so a
common sequence of center endpoints works for every finite family.
At infinity use the same argument with \(m|u|^2\) as in the paper.

## Where strictness enters

* **Full scalar comparisons.** The surplus inequalities of Appendix H
are strict on open intervals where a potential is adverse.
Where the potential is favorable the gradient is enough. Order
zero has no potential, and zero radial energy allows only a
constant on each cell. Global \(H^1\) across a common open edge
equates the constants, which vanish by the mean condition. In the
order-one resonant disk at \(.74\le\omega<1\), other potentials
cost at most .241 of the remaining energy and the mixed term costs
at most \(.401/.54<.743\), leaving a positive fraction. The radial
order-one surplus is strict on the open interval. The exterior
scalar tests have nonnegative boundary terms there.
* **The first disk on the intermediate band.** Use the strict radial
comparison and the positive eliminated block, as detailed in
[20-disk §6](../attempts/20-disk.md). All endpoints use just the
conditions above. A zero interior forces every interior coefficient,
hence all regular boundary traces, to vanish. In the exterior the
scalar tests are then strict for nonzero data. The same conclusions
hold with the additional credits used over the shorter band when
the shift parameter is zero.
* **Retained pairs.** In [20-pair.cpp](../experiments/20-pair.cpp),
the diagonal surplus is strict even though the final comparisons
in the step function use weak inequalities. Each comparison
includes a downward grid unit on the available diagonal after
subtracting the maximum cross entry. The terminal matrix is
positive definite. Equality kills the retained pair throughout
the affine comparison range, including both traces by continuity.
* **Retained quartets.** At fixed terminal vector maximize in the free
parameter after the three positive pivots, or take it zero if the
unshifted terminal form is already positive definite. The resulting
bound is strictly positive for a nonzero terminal vector, since the
remaining scalar Schur complement is strictly positive in both cases.
Thus equality requires zero terminal vector. Now take the parameter
zero everywhere. In [20-four.cpp](../experiments/20-four.cpp) every
accepted step has strict weighted diagonal dominance. As for the
pair, all retained coefficients therefore vanish on the comparison
interval. The Stokes identity used before taking the parameter zero
holds for arbitrary physical \(H^1\) data by Green's identity on
the regular disk with smooth affine test.
* **Endpoints for pairs and quartets.** With zero trace at the cut
points the inner radial energy is strictly positive unless the retained
modes vanish inside, since the upper potential 1.6 is smaller than
\(.9\cdot.246/z\) there. On the outer resonance collar the potential
for the principal retained positive order costs at most \(13\delta\)
or \(16\delta\) times the squared unweighted derivative integral in
initial density units. This is strictly below the available coefficient
\(.90(1-\delta)K_c^2/2.4\). On the far side the potential is favorable.
For the negative order the strict constant flux comparison in the
paper suffices. Orders 7 and \(-5\) in the quartet use only .60
of the .90 coefficient for the scalar comparisons and have zero
boundary loss. The omitted orders satisfy the strict scalar comparisons.
* **Second and odd sectors at low frequencies.** The global reflection
projections in Appendix J act on \(H^1\). The estimates along each
fixed smooth regular orbit hold by continuity of the trace there.
In the second sector the Hilbert–Schmidt bound .70 plus the remaining
tail and collar charges is strictly below one in each reflection
space. In the odd sector the small-frequency comparison likewise
spends strictly less than the spectral gap of the residual.
In both cases equality forces a multiple of the exceptional base
function alone, which has nonzero resonant trace unless that multiple
is zero. On the compact odd band the compressed Gram comparison is
strict and the omitted diagonal has a strictly positive lower bound.

This gives strict positivity for each nonzero mean-zero \(H^1\)
output satisfying the resonant trace conditions at fixed nonzero
frequency. It gives no uniform coercivity as the frequency changes,
particularly near the shrinking first disk at \(\omega=1\).
