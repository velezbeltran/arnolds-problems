# [1970-6](../../../catalog/1970/1970-6.json) · Review of the twisted quotient argument

29 December 2026. [19-rotation](../attempts/19-rotation.md),
SHA-256 prefix 744de7bd, reviewed against the compact-surface
mechanical index and fixed-initial-point argument of
[the manuscript](../paper.tex). I found no blocking defect,
including in the claimed optimal order and least covering degree.
This is a hand check of the proposed proof.

## Independent index calculation

Put \(q=\Omega\phi'\) and \(R=\partial_t-\Omega\partial_\theta\).
For frame components \(a,b\), the material derivative has components
\(Ra+qb,Rb-qa\). The two entries of the Hessian of pressure plus
the base curvature operator are \(q^2+2\phi\phi'\Omega\Omega'\)
and \(q^2\): in the first entry the term from \(\phi''\) cancels
the Gaussian curvature. Subtracting the potential and integrating
the first mixed term by parts leaves, in measure \(\phi dr\),
\[
 |Ra|^2+|Rb|^2-4q\operatorname{Re}(\bar a Rb)
 -2\phi\phi'\Omega\Omega'|a|^2.
\]
For \(a=F(t)/\phi\) completing the tangential square costs
\(-4q^2/\phi\) per unit \(|F|^2\), while integrating
\(-2\phi'\Omega\Omega'\) gives the remaining \(\phi''\Omega^2\).
If \(B<0\) the dilation of \(F\) with zero time integral permits
both endpoints for \(b\). The positive derivative scales as inverse
duration, the negative term as duration.

At frequency \(m\alpha\), \(R=-imw\). Taking \(a=-imf/\phi,\ b=f'\)
and dividing by \(m^2\) gives mixed term
\(-2qw(|f|^2)'\). Integration cancels the \(\Omega'\) term precisely,
leaving \(2q'w\). Seam terms vanish by equal moduli. Near a pole the
order is fixed, and \(|f|=O(\phi)\) allows the cutoff. A negative
mode persists under a slowly varying time envelope. Conversely the
form is diagonal under temporal and angular transforms, including
on all covers where the angular orders need not be integral. The
comparison by changing phase in conformal time loses just
\(\operatorname{dist}(j\Theta,2\pi\mathbb Z)^2/L^2\) in the mass
coefficient, yielding (2) because a minimizing \(j\) is itself no
larger than the proposed cutoff. At an internal zero of \(w\),
cutting off a bounded profile across a width \(\eta\) loses
\(O(\eta)\) in the derivative term. Thus a phase change is free
in that limit, including when \(w\) has a multiple zero.

## Sharp example

The identical evenness of \(\phi,\Omega\) makes the pressure period
zero. Since \(\int\dot p\dot U=\pi/2\), the leading coefficient of
\(\ell B/\delta^2\) after cancellation is \(\pi\varepsilon\).
In \(g=(U-s)f\), differentiation and integration by parts replace
the differentiated \(U\) terms by \((\phi\dot U)^{\cdot}/(U-s)\).
The numerator after including \(2(\dot P\Omega)^{\cdot}\) is
\(\varepsilon h+O(\delta)\) with a uniform error since the three
profiles have bounded derivatives independent of the scale.

Interior frequencies use the product of distances to the two roots
of the cosine difference, even when they coincide. Hardy from a
zero on each half interval has no positive terminal contribution,
so its constant is independent of the position and multiplicity of
the roots. At exterior frequencies only the adverse part of the
potential needs bounding. The nonzero signs near the endpoints
survive the \(O(\varepsilon^2)\) perturbation. This proves the uniform
lower bound \(-C\varepsilon\), while no finite upper bound is needed.
For \(s=5/4\), averaging \(h/(s-U)\) gives
\[
 \tfrac43\big(-\tfrac12+4(\tfrac14-\tfrac1{16})\big)=\tfrac13.
\]
Thus the periodic quotient supremum \(A\asymp\varepsilon\) is
positive, and depends on neither \(\ell\) nor the twist. No
attainment is needed since only strict negativity counts.

For \(\varepsilon=c/N^2\), the nontrivial phases have derivative
energy at least \(1/(4N^2)\) times mass, beating \(C\varepsilon\)
with small absolute \(c\). For the resonant phases, the first
eligible orders are \(N\) and \(2N\), with \(m^2\ell^2=4A/9\) and
\(16A/9\). Thus precisely the former admits a negative mode among
these two thresholds. The conformal length is comparable to
\(\sqrt A/N\asymp N^{-2}\). This supplies the claimed sharp order
in the sense of a sequence of twisted metrics and flows, without
a claim of a sharp universal numerical constant.

## Smallest cover

All lattices of index \(d\) in the base lattice contain its
multiple by \(d\). The common test cover thus has degree \(d^2\)
over the base and degree \(d\) over any given index-\(d\) cover.
A negative test lifts and keeps its sign, so absence there suffices.
This avoids assuming a particular basis of the index-\(d\) subgroup.

On the common cover \(m=p/d>0\) and the phase across the \(d\)
rows is \(e^{ip\Theta}\). A nontrivial phase has gap at least
\(1/(dk)^2\), strictly larger than \(k^{-4}\) for \(d<k\).
Hence the choice \(\varepsilon=c/k^4\) works uniformly. A trivial
phase forces \(k\mid p\), hence
\(m\ge k/(k-1)>1+1/(2k)\). The periodic \(d\)-row Rayleigh
bound is no larger than the single-row one. The row vector of
translates has periodic Euclidean norm, and its weak derivative
is bounded pointwise by the norm of the vector derivative.
This preserves both mass and potential after summation and
can only lower the derivative energy. Thus \(m^2\ell^2>A\)
excludes the remaining possibility of a negative test. The
\(k\)-row transverse cover admits the one-row periodic negative
mode at \(m=1\), since \(k\Theta=2\pi\) and \(\ell^2<A\).
The same folding argument with the modulus works for any phase
on common covers in the last formal \(m=0\) criterion. Conversely
the negative periodic profile is recovered by the \(1/d\) angular
order with a vanishing compensating phase on the enlarged circle.
The actual flux coefficient \(B\) must still be tested separately.
