# Audit of the shear, particle and realization appendices

I read lines 6517–7252 of the staging source at SHA-256
`54a12b2061f9beefa1969fd2434b2225843f4f3b65a4ff29b9d29d6e1033af33`.
No substantive defect found. I take as inputs the article's material
index implications, necessary speed condition, and cited stream-index
identity. This review does not certify the earlier frequency calculations.

## M

The free resolvent applied to the first site is $-2\rho^j$.
The Neumann series on bounded sequences is uniform near zero because
the perturbation on the right is summable, and the actual resolvent
vector is bounded for each nonreal parameter. This gives the stated
coordinate densities and excludes singular mass there. The pointwise
estimate uses a cubic error integrated against $1/|\lambda|$ up to
$j^{-1/3}$ and a dyadic tail with ratio $2^{-3/2}$. In the lower estimate
the triangular average of the real multiplier is exactly
$2(T\lambda-\sin T\lambda)/(T^2\lambda^3)$.
The order of choices of spectral window, truncation and data band
is consistent. Outside the window the spectral theorem controls the
entire vector, so no decay of individual far spectral coefficients
is required.

For $r=1-s\in(0,1]$, the transformed half-line input norm is equivalent
to the weight $j^{-r}$ on $z$. The clipped commutator bound is uniform
because both shifts have norm at most one and each entry difference
has size at most one. Interpolating the integrated vector gives the dual
weight bound $T^{1/2+r}$. On the complement the frequency commutator
cost $|k|t$ is absorbed by the base weight $\sqrt{k^2+n^2}$.
The adjoint evolves with opposite time and satisfies the same bound.
Interpolation to exponent $-r$ suffices because reconstructing velocity
requires only weight $-1$. The crude material integral then costs
$T^{2+r}$, exactly the target. The lower bound on the odd band has
tail $O(T^r)$ versus main size $T^{1/2+r}$, and its normalized dual
data have $H^1$ norm $O(T^r)$. The trace estimate gains a half power on
the remainder. For the exceptional contribution, the band about $U=0$
has measure comparable to $T^{-1}$ and $|U'|$ bounded below. There is
no cancellation with the conjugate horizontal frequency in squared norm.
The topology at $s=0$ and both thresholds $1,3/2$ work as stated.

## N

In the moving frame $A$ has rows $(a,\kappa-\zeta),(\kappa,-a)$.
Differentiating the dyad in $S$ adds $\zeta\kappa(NN^*-TT^*)$
and the square difference adds $\zeta\kappa I$. Thus the square
completion and trace agree, including the curvature sign. At stagnant
density points $\nabla^2P=-A^2=0$. Tapering the terminal constant
requires only an upper speed bound. In the long particle tests
the derivative of the parallel frame vanishes and the cutoff errors
after averaging are $O(1/L)$. One wording suggestion is to say explicitly
that for nonconstant pressure on a flat surface **some duration has
negative tests on a set of labels of positive measure**. The current
nested negative and almost-everywhere quantifiers could be misread
as a statement for every duration or almost every individual orbit.

The annulus perturbation has determinant one and preserves the vorticity
two-form. Its support has strict sign margin. The sublevel computation
uses the positively oriented tangent $J\nabla H/|\nabla H|$ and gives
the integrated curvature weight $b-H+|X|^2/2=b-P$. Regular proper
sublevels have boundary on every component, so positive Euler
characteristic forces a disk.

The rotational Hessian of pressure loses precisely $\phi\phi''\Omega^2$
against the curvature term. The radial order zero square contributes
$-4q^2/\phi$ and integration by parts supplies $\phi''\Omega^2$.
For a nonzero order the mixed term is $-2qw(|f|^2)'$ after dividing by
$m^2$, leaving $2q'w$. The seam convention, pole cutoffs, and removal
of a phase at a zero of $w$ all agree. The least phase cost in conformal
length bounds all larger orders by comparison on the modulus. Folding
across repeated rows uses the Euclidean norm of the vector of values,
which has the required weak derivative bound even at simultaneous zeros.
The inverse angular covers converge to the formal zero-order test.
Differentiating $z^4F^2$ gives exactly the integrand claimed.

## O

The lift of each level is a line by the global product trivialization
and simple connectivity. The lifted invariant measure disintegrates
as the transverse measure times time since translation acts on the
whole time line. The variable time offsets in deck transformations
leave Lebesgue time invariant. Nonzero transverse cohomology supplies
the initial form, and the averaged metric has the correct area and
metric dual. In the periodic case the primitive period normalization
forces connected fibers. On a regular vorticity collar, divergence
freedom extends motion on a circle from motion at a point. The two
critical-point tests have the correct relative signs and scaling.
In particular in the degenerate case $\Omega'=O(\rho^2)$ on the
shrinking support and the leading derivative cost is quadratic in $c$.

In area coordinates the transformation $g=wf$ contributes
$(C\Omega')'/w$ after integration by parts. Adding the other term gives
$(C\Omega)''/w$, consistent with $-\zeta'/w$. The formula extends
directly at roots before division. The two regular-value support
intervals can be enlarged with disjoint compact closures in regular
values, so derivative control near a root is uniform and works row by
row. A root repeated every period also controls in-range mass uniformly
in the number of periods. For the exterior constant trial the integral
of $(p(\Omega))''/w$ is the negatively weighted moment specified in
the proof. This gives both bounds on $\lambda$ with constants
independent of $A$. Absolute-value folding rules out a lower threshold
for repeated periodic rows.

For the two rational twists the smallest nonzero phase magnitude
is at least $\pi/N$. The gap absorbs $c_0/N^2$ with one sufficiently
small fixed $c_0$. The sign threshold is $3N/2$ and $A\asymp N^2$,
hence $L\asymp N^{-2}$. For prescribed cover degree the two-period
enlargement has angular indices $j/d$ and phase $2\pi j/k$ after
$d$ rows, giving gap at least $(2\pi/(Sdk))^2$ when nontrivial.
When trivial the first order is at least $k/d>1+1/(2k)$.
The actual flux remains positive. The degree-$k$ transverse cover
admits the negative periodic order one. Connectedness of the parameter
interval suffices for arbitrarily close opposite outcomes, regardless
of what happens at threshold.
