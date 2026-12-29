# Independent proof review of [2001-1](../../../catalog/2001/2001-1.json)

29 December 2026. Reviewed [paper.tex](../paper.tex), SHA-256
`7ec1bfe7e951b533d8ec6e8d20ccc12e82bdde50b6a95aa5510b46e04892daa3`,
from a frozen copy before consulting other attempts or audits. This is an
internal mathematical review with an independent exact arithmetic check.

**Verdict.** I found no fatal or major gap in the stated partial results.
In particular, the bound of nine applies to **regular ovals** for every
split real top form with removable quartic. Its density argument would
fail for arbitrary compact singular components. The printed question
(pp. 137–138, comment pp. 621–622, scan 152–153 and 635–636) asks about
compact and total components, arrangements and other graphs. It is much
wider. The first remaining quintic step is a tenth regular oval outside
the covered classes or an upper bound there.

## Split forms and directional cubics

* Translation subtracts a chosen directional derivative of the quintic at
  degree four. One can perturb the translated polynomial in the slice
  with quartic zero. Distinct real factors approximate repeated real
  factors there. The annular persistence argument needs only a finite
  list of regular ovals, even when the leading determinant loses degree.
* A horizontal factor at infinity drops the dehomogenized degree by
  exactly one. After differentiation twice, the two finite simple roots
  then join the single retained root at infinity. With no such factor
  there are three finite simple roots. Strict negativity of the original
  leading determinant at any given direction follows by choosing the
  chart pole away from that direction and all five factors.
* For the gradient of the directional cubic, invertible real changes of
  variables act on both domain and target. The complex square model thus
  yields precisely two opposite nonzero real preimages for a nonzero
  target, with negative Jacobian. The forbidden coincidence directions
  lie in the zeros of a nonzero binary polynomial after the stated
  generic cubic choice. Adding a scalar Hessian shifts the critical values
  uniformly for unit directions. Local labeling suffices even if the two
  saddles exchange around the circle. The exceptional shifts are finite.
  An arbitrarily small subsequent matrix translation avoids rank zero
  while retaining these open conditions.
* In harmonic coordinates the homogeneous kernel of the first two linear
  constraints on a symmetric matrix is the scalar line. Contracting a
  nonzero real linear form squared against the identity gives a strictly
  positive number. Hence the determinant of the solution, as a polynomial
  in the squared constant term, has a nonzero quadratic coefficient.
  Testing one fixed direction suffices to make the octic-numerator
  eliminant nontrivial by a further arbitrarily small perturbation.
  Extraneous solutions from squaring can only increase the upper bound.
  Coincident zero values have already been excluded, so counting at most
  sixteen projective directions counts all real critical zeros.
* A potential failure of the two-sheet argument is monodromy of the
  null directions, but the Euler count needs only a covering over the
  indefinite stratum. One may triangulate relative to the determinant
  circles, counting open cells twice off the circles and once on them.
  At rank one the angular derivative vanishes and the spatial derivative
  cannot, since the incidence hypersurface has nonzero differential.
  No rank defect occurs at infinity. Each directional cubic has no local
  minimum or maximum, so a strict common sign on an inner parallel curve
  propagates throughout its disk for each fixed direction separately.
  This excludes nesting. Cutting the other projection at a regular
  fiber of circles works on nonorientable surfaces also. Each saddle
  subtracts one from Euler characteristic, giving exactly twice the
  number of ovals minus two as the saddle count.

## Angular discriminants and singular centers

* On the fixed annulus the limit radial polynomial divided by radius
  squared has degree two in squared radius. A collision of three roots,
  including at either endpoint, contradicts its multiplicity bound.
  At a double radius the second derivative is strictly negative.
  Evaluating at the nearby unique critical radius preserves the first
  nonzero angular derivative of the limiting critical value locally.
  This counts multiple admissible directions correctly by Rolle, without
  requiring simple angular zeros. Only the negative definite cubic case
  needs the rational-field proof ruling out an identically zero octic.
  There the irreducible quadratic has odd valuation and cannot be a square.
* A nonenclosing oval admits a real angular lift. At a ray meeting it
  transversely there must be another crossing, and a tangent already
  costs multiplicity two. Thus the oval cannot meet an inner-circle
  endpoint ray or any positive interval in the four-crossing case.
  When all eight roots are admissible, the two arcs entering a negative
  interval cannot pass the chosen two-crossing ray. Their first turns
  are distinct, even if the arcs belong to one component. This uses
  positivity of the radial derivative at the endpoints. The argument
  obtaining that sign from the absence of inadmissible roots is valid
  on each side of the indefinite sector.
* For the double factor the extremal heights give simple zeros of the
  one-variable maximum by regularity. A positive quartic coefficient
  requires two extra exterior zeros if two central ovals occur. For
  negative coefficient the two paths from vertical to an admissible
  direction force distinct inadmissible roots. With zero coefficient
  I obtain the weighted initial form
  `-4(x-cy^3)^2-12c^2 y^6` and octic initial term
  `-192c^2 x^2` at the vertical, permitting at most three central
  and six outer ovals.
* For a cube, repeated nonreal projective roots of the quartic would
  already consume four degrees in addition to the forced real root.
  At a real multiple root of order m the nonzero sextic term separates
  the slopes on scale |s|^(2/m). The squared differences contribute
  an extra 2(m−1), including for a triple tangent. The local
  discriminant therefore has order 12+2(4−k). The connectedness proof
  uses separated factors on the whole disk, including branch values.
  Their bounded symmetric coefficients extend across isolated branch
  values by removability. The limit resultant has an isolated zero at
  the center, impossible for the zero-free approximations. The quotient
  has a boundary component in addition to any fixed interior circles
  since the original boundary is nonempty and disjoint from them.
  I obtain m+r ≤ 9−k+r/2 for m circles and r arcs. An external oval
  surrounding the origin when r>0 would cross the ray through an arc
  endpoint beyond that endpoint, contradicting radial uniqueness.
  When r=0 the spare allowance suffices. No smoothing argument here
  preserves singular components in general.

## Examples, infinity and patchworking

* Independently implemented the displayed interval test in Python with
  rational coefficient lists and Fraction arithmetic. For the two
  parameters in order the discriminant leading coefficients are
  −168507/2000 and 4341627/250000. Each listed interval has one sign
  variation for the transformed discriminant and zero for the three
  auxiliary polynomials. Gaps and tails have zero after the prescribed
  split. The positive-root counts are 2,0,2,1,2,0,0,0 and
  0,2,1,2,0,0,0,2. The sign of V is negative only at rows 7–8 and
  6–7 respectively. Factoring as −(t−w)²(t−s) gives U=(w−s)² and
  V=2wU. Hence all positive folds close the upper sheets, while the
  axis events insert or delete the lowest. This independently recovers
  the two asserted topologies. I checked the subdivision criterion
  logically but did not reproduce its separate cell census.
* The quartic normalization at infinity and differentiated ratio give
  the claimed critical point bound. Five distinct real roots would force
  six counting multiplicity, so the rescaling uses strictly positive u.
  The affine arc bound needs projective smoothness as stated.
* Checked the three supporting planes by completing the square. Checked
  the determinant and edge identities by exact integer evaluation on
  1 through 9 in both variables, sufficient by degree at most eight in
  each. The zero minors lie on boundary edges with one incident triangle.
  In chart B a vanishing second entry still leaves the nonzero third to
  first ratio. Chart C avoids both axes. Thus limiting support fixes a
  unique chart even at tangency. The mean-height product identity uses
  nonnegative integer exponents on both sides after clearing denominators,
  and remains valid on either axis. No assumption on coefficient signs
  or cancellation of monomials is required.

The historical bounds agree with [Ortiz-Rodríguez and Sottile, pp. 1–2](https://arxiv.org/pdf/math/0504040),
[Bertrand and Brugallé, Theorem 1.1 and Lemmas 3.1–3.2](https://arxiv.org/pdf/0904.4652)
and [Gómez-Gutiérrez and Ortiz-Rodríguez, p. 1](https://arxiv.org/pdf/2503.12219v3).
The last reference reports lack of a known eleven-component example.
It does not give an upper bound of nine or settle the ten-component case.
