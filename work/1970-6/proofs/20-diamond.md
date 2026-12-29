# Diamond traces and regular-orbit cancellation

[1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 UTC · Candidate sufficiency proof and independent audit

**Claim.** Let \(H_c=\cos u+c\cos v\), \(0<c\le1\), on a flat square in
\((u,v)\) with both periods \(2\pi N\), for a positive integer \(N\).
Write \(L=(H_c)_u\partial_v-(H_c)_v\partial_u\). Set
\(s=(u+v)/2,\ t=(u-v)/2\). Tile by squares of side \(\pi\) in \(s,t\)
centered at \((j\pi,k\pi)\), called diamonds in \(u,v\).
Assume a continuous complex \(g\) is smooth up to the sides of each closed
tile, and has the following properties.

1. Translation of a tile by one step along either axis multiplies \(g\)
by fixed unit complex numbers \(\rho,\sigma\), respectively, compatible
with the specified periods. If \(c<1\), assume \(\rho/\sigma\ne1\).
2. In each tile, in centered coordinates, the sum over
\((s,t),(t,s),(-s,-t),(-t,-s)\) is identically zero.

Then \(g\) belongs to the \(H^1\) closure of \(L(C^\infty)\). In particular
no additional annihilator in \(H^{-1}\) obstructs approximation despite
possible nonzero traces on the critical graph. The hypotheses apply to
the [eigenvalue-five field](../attempts/00-five.md). The first open step
for more general fields is obtaining this cancellation or replacing it
by conditions that control their traces. This proof is specific to
the indicated two-wave family.

## Why regular averages vanish

The four transformations in condition 2 are precisely the reflections
of either or both centered \(u,v\) coordinates. They preserve \(H_c\)
and unsigned flow time. The walls are \(H_1=2\cos s\cos t=0\).
For \(H_c>1-c\), one has \(H_1=H_c+(1-c)\cos v>0\), and for
\(H_c<-(1-c)\) one has \(H_1<0\). Thus each outer oval stays in one
tile. Within that tile its component is invariant under both reflections:
for a positive value \(h\) in the outer band the two arccosine branches
\(u=\pm\arccos(h-c\cos v)\) in centered coordinates meet at the two
endpoints of the allowed \(v\)-interval. The negative case follows by
shifting both coordinates by \(\pi\). Condition 2 kills these integrals.
When \(|h|<1-c\) each component is a graph over the entire \(v\)-circle
and is preserved by \(v\mapsto v+2\pi\), under which the multiplier is
\(\rho/\sigma\). This kills the middle integrals.

One cannot infer density just by cutting off near critical levels. A
nonzero trace can make the derivative of such a cutoff diverge in
\(L^2\). The following modification deals with that issue explicitly.

## Removing traces without spoiling the averages

First multiply by a smooth cutoff near every tile corner. Choose the
same radial profile about each corner, zero for distances below
\(\epsilon^2\), one above \(\epsilon\), smooth in the logarithm of the
radius between. The cost tends to zero in \(H^1\) since the cutoff
gradient has squared integral \(O(1/|\log\epsilon|)\) per corner and
the field is bounded with bounded piecewise derivatives. Tile translations
and local reflections preserve the cutoff. Denote the resulting field by
\(g_0\). For the moment keep \(\epsilon\) fixed.

For \(0<c<1\), the critical level \(h=1-c\) consists in each positive
tile of two arcs, meeting only at saddle corners. In centered coordinates
they are \(u=\pm\arccos(1-c-c\cos v)\) for \(-\pi<v<\pi\).
Along either open arc \(H_1=(1-c)(1+\cos v)>0\). Negative tiles have
exactly the corresponding two arcs at \(h=-1+c\), after the simultaneous
\(\pi\) shift. For \(c=1\), open arcs are precisely the four open sides
of each tile. In both cases endpoints are saddles, and each open arc
lies on a single smooth integral curve of \(L\). For each arc \(e\)
let \(I_e=\int_e g_0\,d\tau\), with **positive** flow time.
These are finite by the cutoff. In each tile the sum of the \(I_e\)
is zero: integrate condition 2 on one arc and use transitivity of
the four-element reflection group on the tile's arcs. For \(c<1\)
each arc occurs twice in this sum over group elements.

For any \(\delta>0\) choose smooth real profiles \(b_e\) with the
following properties:
\[
 \int_e b_e\,d\tau=1,\qquad \|b_e\|_{H^1}<\delta .
\]
Each has compact support away from the vertices and meets only its own
arc among the critical arcs. The profiles in a tile transform into
one another under the local reflections, and copies on translated tiles
are translates without phases.

Here is a construction. At a saddle the incident tangents are distinct
as rays. For \(c<1\), the branch tangents in centered coordinates have
slopes \(|du/dv|=\sqrt c<1\), whereas the walls have slope of magnitude
one. Take small cones about each incident ray strictly inside its tile.
For \(c=1\) instead straddle the edge in a cone symmetric across its line.
Place smooth nonnegative bumps at radii \(r\) to \(2r\), equal to one
on a narrower cone between \(5r/4\) and \(7r/4\), for \(r=4^{-j}\)
and large \(j\). Use the same profile depending only on scaled radius and
angle from the chosen ray at both ends and for all arcs. In particular
for a shared side both tiles prescribe the identical bump on the full
neighborhood. Since the speed is at most \(C\) times the radius near
a saddle, the time integral along that arc per scale is bounded below by
a positive constant. Each bump has bounded \(H^1\) norm by two-dimensional
scaling. Summing \(M\) disjoint scales at both ends and dividing by the
total time integral gives norm \(O(M^{-1/2})\). The normalizing integrals
agree under reflections and tile translations, since these preserve
unsigned flow time. This proves all profile properties.

Subtract \(\sum_e I_e b_e\) from \(g_0\), counting each physical edge
of the cover just once. The sum can be made arbitrarily small in \(H^1\)
for the fixed first cutoff. The resulting \(g_1\) has both symmetry
conditions, since its coefficients translate by the required phases and
sum to zero locally, and now every open arc has zero integral.
In particular its regular averages still vanish. Nothing requires a
uniform bound on the number of bump scales as \(\epsilon\to0\).

Integrate \(g_1|_e\) in oriented flow time along each arc from its
upstream end. Each resulting primitive is smooth and compactly supported
on its open arc: the downstream constant vanishes by the zero integral.
Extend these primitives smoothly into disjoint thin collars using
transverse cutoffs. Their sum \(w\) satisfies \(Lw=g_1\) on the arcs,
and it vanishes near the corners. There is no requirement of reflection
symmetry on \(w\). The difference \(g_2=g_1-Lw\) vanishes on the entire
saddle graph and still has zero integral on every regular orbit.
It is Lipschitz on the compact cover by the assumed matching and bounded
piecewise derivatives.

## Closing the argument in the energy norm

For each saddle value \(a\) cut off \(g_2\) by a smooth function of
\((H_c-a)/r\), zero within unit magnitude, one outside magnitude two.
This preserves all regular averages. Near a regular portion of the graph,
\(|\nabla H_c|/|H_c-a|\) is bounded by a constant divided by distance
to the graph. Near a saddle the same holds by factoring \(H_c-a\)
into the product of two smooth transverse coordinates, using differences
of squared half-angle sines. Thus the differentiated cutoff times \(g_2\)
is uniformly bounded by the Lipschitz estimate. The support of the
error shrinks to a set of area zero, so convergence is in \(H^1\).
At the remaining extrema a radial logarithmic cutoff in the centered
coordinates suffices if applied before subtracting \(Lw\), with collars
chosen away from those extrema. Equivalently, \(g_2\) vanishes there by
condition 2 and vanishing of \(L\), so a cutoff in the level variable
works as well, by quadratic vanishing of \(H_c-a\) at an extremum.

What remains is supported on finitely many compact regular subannuli.
Use a partition in \(H_c\) and parameterize a band by
\((h,\theta)\), transporting the level circles by
\(\nabla H_c/|\nabla H_c|^2\). Write \(L=b(h,\theta)\partial_\theta\)
where \(b\) is smooth and nonzero. The current field divided by \(b\)
lies in \(H^1\) and has zero angular integral. Smooth it in these
coordinates by convolution, periodically in angle and with compact
support inside the band in height. Its angular integral remains zero,
so the result has a smooth periodic primitive in angle supported inside
the band. Applying \(L\) to that primitive approximates the field in
\(H^1\). This step allows for seam derivative jumps in the middle band.
Adding back \(Lw\) and making each approximation error successively
small proves the claim.

If the target descends under a finite lattice covering, average the
approximating primitives over the deck translations that preserve the
Hamiltonian. This commutes with \(L\) and preserves convergence in
\(H^1\). Alternatively, avoid any lattice inclusion assumption by first
pulling the construction back to a sufficiently large physical period
square, then averaging over physical periods there. Taking real or
imaginary parts commutes with all real operations in the conclusion.

## Independent calculation for the eigenvalue-five field

For \(p=(1,2),q=(2,-1)\) the physical period multipliers for the two
generators are \(\rho^3\sigma^{-1}\) and \(\rho\sigma^3\), both one for
\(\rho=e^{4\pi i/5},\sigma=e^{2\pi i/5}\). The ratio is a nontrivial
fifth root, so take \(N=5\). The two ratios of vertical trace coefficients
are \((1+ia)/(1-ia)\) and \((1-i/a)/(-1-i/a)\), identical and equal
to \(\rho\). Interchange \(s,t\) and \(a,b\) for the horizontal ratio
\(\sigma\). The seam intersections have value zero from every incident
tile. The two real summands are skew under exchange and the two imaginary
ones odd under central inversion. This verifies the sufficiency hypotheses
for all \(0<c\le1\), including the joined saddle level.

Using the notation in [00-five.md](../attempts/00-five.md), I recalculated
the boundary integrals. On one side the integrals of
\(\cos^2 t,t\sin t\cos t,\sin t\sin(2t),S(t)\sin(2t)\) are
\(\pi/2,\pi/4,4/3,2/3\), respectively. The last follows from
\([S'\sin(2t)-2S\cos(2t)]_{-l}^{l}=4\) and the difference of
the two second derivatives. Opposite sides contribute equally.
The six entries of \(\pi^2 B\), in the order
\(UU,VV,WW,ZZ,UV,WZ\), are
\[
 3,\quad \pi k\coth(kl)+8/3,\quad 0,\quad
 \pi k\tanh(kl),\quad 0,\quad -4(a/b+b/a)/3 .
\]
The scaling to physical energy is \(5B\). With \(d=1/2\) the total
\(\pi^2 B(G,G)\) is \(11/3+(\pi\sqrt2/2)\coth(\pi\sqrt2)-8\sqrt5/3\),
strictly negative using the rational bounds in the source calculation.
The proof here uses no numerical integration or regularity assertion
about an arbitrary distribution across the critical graph.

## Independent check of the general square-torus extensions

For different parities, the common squared length is odd and both coordinates
of \(p+q,p-q\) are odd. Orthogonality factors these rows as
\(k(a,b),\delta j(-b,a)\) with \(a,b\) coprime, \(k,j\) odd and positive.
Reversing \(q\) swaps rows if needed. After centering phases this does
not swap amplitudes. A signed permutation makes \(a\ge b>0\).
A physical period acts by \(\rho^{ka}\sigma^{-\delta jb}\) or
\(\rho^{kb}\sigma^{\delta ja}\), with \(\rho,\sigma\) denoting unit
multipliers here. For \(j>1\) the exponents with arguments
\(\pi,\pi/j\) give even multiples of \(\pi\) by oddness. For \(k=j=1\)
the arguments divided by \(\pi\) in the draft give exactly
\(a-1,b+1\). The absolute second argument is strictly below the first,
since \(a^2+b^2>2a\) when \(a>b\ge1\) are odd.

I checked the [alternative density and trigonometric proof](../attempts/18-odd.md).
In its local functional argument the single-tile projections are only used
on functions supported in the tile or of zero trace. This restriction
avoids applying a global \(H^{-1}\) functional to a discontinuous tile
restriction. For \(c=1\), the common even collar extension commutes with
each reflection, and the boundary value of the determinant-weighted
projection is constant on each edge and vanishes near its endpoints.
For \(c<1\), the moving interior arcs have a strictly positive
angular separation from the walls for every fixed \(c\), enough even
though that separation collapses as \(c\uparrow1\).

I independently computed the 15 Gram entries via complex exponentials
on one square. For frequencies \(v,w\), pair the exponentials using
\((v\cdot w/2-1)\prod_{j=1}^2 I(v_j-w_j)\) with \(I(0)=\pi\) and
\(I(n)=2\sin(n\pi/2)/n\) otherwise. Real parts of the Hermitian entries
give the real symmetric Gram matrix. The [exact script](../experiments/20-diamond.py)
verifies the formulas by tensor interpolation in \(x,y,\pi\), treating
only the zero-frequency integral as the formal variable for \(\pi\).
Each entry is at most quadratic separately in these three variables.
Run it from the repository root with
\(\texttt{python3 work/1970-6/experiments/20-diamond.py}\).
The stated rational interval endpoints yield upper estimate
\(-34209426473916940057/15000000000000000000000<-0.0022\).
This computation is an independent arithmetic check of the displayed
identities. It was not used in the density proof.

In [the lead draft](../paper.tex), the repeated-factor case has the same
edge pairing with the energy normalized by \(\pi^2\). For the primitive
case, the two orientations change \(y\) and \(d_0\) together, preserving
the sign of the mixed contribution. With \(a\ge5,\ d_0=2xy\), it becomes
\(-16(1+x^2y^2)/3\). Substituting \(x<1/3,\ |y|<1/2,\ C_1<8,\ C_2<9/4\)
gives \(\pi^2 B<-5/12\). The finite group argument for choosing the arc
profiles is sound: every stabilizer image retains the allowed tile support,
and on a shared edge the image remains inside the same two incident tiles.
No global invariance under an uncentered exchange of the two characters
is needed. These checks concern existence of a stationary negative test.
They give no conjugacy verdict at the first eigenvalue.
