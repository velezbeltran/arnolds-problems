# [1983-5](../../../catalog/1983/1983-5.json) · Signed fan and transfer audit

Outside review, 29 December 2026. I read 11-wedge c0f7c7f0,
11-radial-transfer cd0edd79 and the referenced parts of paper.tex
08493705. The requested 14-radial 4af34bc4 had been superseded
before my read. I checked 84c35aaa8c17 and then the replacement
two-step argument at 8023b9908560. No substantive defect found.
This is an audit of these constructions, using the degree adjustment
and suffix arguments in the appendix as inputs.

## Fan structure and real solutions

* The adjacent sectors follow from primitive directions with determinant
  one and sum of degrees greater than d. Every included lattice point
  is on the lower surface, even if not a vertex. A terminal point in a
  positive-intercept face must be primitive, and a first point on a
  negative-intercept face must be terminal. Each unwanted coplanarity
  involving four points on distinct rays imposes a proper linear
  condition, since their ray heights vary independently in an open
  set. Repeating a ray forces intercept zero, where adjacent sectors
  already exhaust the support. Deleting zero leaves all other points
  exposed and removes the unit corner triangle of normalized area one.
* Off intercept zero, unimodular triangles after deletion have no
  radial pair. Solving the logarithmic gradient therefore prescribes
  three nonzero term ratios with nonzero sum. The monomial ratio map
  is invertible on the real torus by its integer inverse. The Hessian
  determinant in log coordinates is nonzero, for in the basis of two
  exponent differences it equals the product of the three term values
  divided by their sum. On restoring the constant the two different
  orders in t prevent cancellation.

* At the intermediate slope the off-ray slack includes a nonnegative
  sector slack and a positive factor times the transverse integer.
  Equality at the first positive slack requires a neighbor. Each
  derivative root has a real pair of angular solutions, with the
  negative transverse curvature choice retaining the radial negative
  maximum. Smooth convergence of the divided system holds on compact
  nonzero-coordinate neighborhoods. The omitted two axis sectors and
  unit corner leave normalized area $(d-1)^2$. Distinct face slopes
  and relative interiors of dual edges distinguish solution scales.
* In the polar equation the number of double roots plus intervals
  between consecutive distinct roots at zero perturbation is $n-1$,
  also when $n=1$. If $\kappa=n$, the coefficient of degree $n-1$
  is nonzero. Otherwise the indicated extra root exhausts the degree.
  For the negative root the derivative is positive, so $Ug'(U)<0$.
  The positive-root sign alternation, including the last root above
  the simple endpoint when present, gives precisely the claimed
  subtraction. For a flipped multiplicity-one ray one may just change
  the sign of its monomial coordinate. The only positive numerators
  on the basic sectors have both monomial coordinates positive, so
  unimodularity forces positive physical coordinates. The formula
  for $xF_x$ then assigns the stated side.
* At a positive-height horizontal edge each neighbor loses one
  solution, and the two nearest off-edge terms are unique. In a
  sector the determinant condition forces primitive vertical degree
  one. At odd edge height the opposite terms have even vertical
  degrees and are negative at the negative edge root. At even height
  the two opposite terms have odd vertical degrees and positive
  coefficients at the positive edge root, producing opposite numerator
  signs. The positive one lies on the side indicated by the orientation
  of the edge binomial. There is no extra edge count along the
  horizontal axis. Total polar area is $d^2-d$.

* On a nonhorizontal residual triangle with no even-even point the
  three nonzero parity classes sum to zero modulo two. Thus the product
  of the term signs is positive, forcing the exterior terms negative.
  Otherwise a positive numerator forces the even-even term to be
  central in vertical order. The two other exponent vectors are
  independent modulo two. Their terms being positive forces the
  positive orthant. The moment determining the sign of $F_x$ is the
  displacement of the interpolated point from the even-even point.
  A horizontal ray can enter at most one triangle or one edge in
  its direction. At a terminal point this is already reserved by
  the sector unless its subtraction applies. The vertical axis
  exceptions fit the linear error.
* The top splits simply by one binomial per edge at distinct scales.
  Hence the derivatives have no common infinity zero and the
  projected equations have none since the top roots are simple
  and off the axes. Bézout and the simple finite solutions leave no
  further stationary or projection singularity. The real arcs cut
  by infinity give only a linear error in alternating the height
  Hessian signs.

## Simultaneous local changes and asymptotic error

The wedge residue indeed determines both coordinates integrally.
The inequalities $r_y<q_y<v_y$ and their x versions follow by
substituting the formulas and using the exclusions below 100.
On $qrv$ the horizontal interpolant on $rv$ is to the right of
$q$ by the strict determinant signs, so the bad fold is on the
correct side. The other three faces keep negative numerator. Large
convex bends at outer rays may be summed since the selected
angular interiors do not overlap. For each fixed d all exterior
slacks are strict before the tiny angular perturbation. Strict
convexity along the collinear chain and the sector triangles
then force the stated residual triangulation. No chosen sign
participates as a hidden horizontal transition term. Since heights,
coefficient perturbations and t can be chosen separately for each d,
no uniform implicit-function radius in d is needed.


The wedge odd-divisor union bound leaves at least $3/4$ in the
limit and the better of two orientations loses at most half. This
gives $9.375$ millionths before the strict reduction. For general
m, the inequalities at $(m-1)H,P,mH$ give coordinate order after
the specified strip removal, since the two coordinate errors in
the determinant formulas have magnitude one before division by P.
The limiting triangle area and the parity class density give
$1/(\pi^2 m(4m^2-1))$. For fixed P the dropped bands remove
boundedly many H, and the P range is $O(d/m)$. Summing the
perimeter errors and the reciprocal divisor contributions costs
$O(d\log^2d)$. The area tail beyond the square root is $O(d)$.
For each fixed cutoff one can absorb these errors in a fixed
strict margin. The partial fractions give exactly the sum in
11-radial-transfer.

Both extra two-step arguments check. For 8023b990 the opposite
neighbor has degree $2P-H>d-P$ and lies below $q$ in each
coordinate. It cannot be an interior flip of another clockwise
chain because its next ray is the multiplicity-two start. Changing
the sign of the radial argument at this start makes its sole
critical root negative, and the sign reversal of one angular
coefficient restores positivity of the angular square since
$s_1+s'=3p$. Both sectors have $\kappa<2$, retaining only
negative numerators. The additional area $1/280$ gives a gain
$1/(70\pi^2)$. The initial slope restrictions in 14-radial apply
to the basic fan before this explicit exception.


## Transfer

The full affine counts and binary top interlacing suffice for
one plane degree increase. The new top and ordered shifts restore
the prescribed chart and suffix tests. The selected folds and
negative maxima persist at finite points, with no need for the fan
itself to meet the original axis signs. In dimension three the
exceptional $j=1$ intersection height is a negative multiple of
the plane height. A selected fold has both first derivative and
numerator negative, so its reflected Hessian and added direction
are positive, as needed before the negative shift. The stationary
inverse charts yield one negative maximum per selected plane
maximum per branch via the negative normal square. Here P itself is
evaluated, not a projective restriction of its top. The two-sheet
and $j=2$ counts only need the unchanged inputs. Thus the surplus
in the combined count is $\chi/2$ at degree b, since
$m e^2=b^3/2+O(b^2)$.

In the terminal step these preferred projections lie on the zero set,
whereas the maxima from negative stationary values of Q lie off it.
At these latter points the Hessian multiplier $-2Q$ is positive.
Dividing the surplus by eight from degree scaling gives exactly
$\chi/16$. Higher ranks require only the terminal convolution, with
ordinary projection inputs. The altered numerator remains positive
at the original dominant pole, preserving the exponential rate. A
leading-limit coefficient follows by taking the supremum over fixed
strict reductions. This does not assert a fixed linear plane error
at the endpoint of the infinite sum.

