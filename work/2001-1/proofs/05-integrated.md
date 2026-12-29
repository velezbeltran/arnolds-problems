# Independent review of the integrated 2001-1 draft

29 December 2026. Reviewed [paper.tex](../paper.tex) with SHA-256
`dbe99c1d9adf4a6c32d2bc58ccb7a9fecc5056f2b9f730d3d47d366a5fc1c559`.
Verdict **pass for the stated partial results** after an adversarial read.
This is internal review only. I have no proof of an optimal quintic
count, general arrangement classification or priority.

I checked [the record](../../../catalog/2001/2001-1.json) against the
English scan at PDF 152–153 and 635–636, printed 137–138 and 621–622.
The distinction between all components, compact components and regular
ovals matters, especially for singular curves. The domain conventions
for algebraic functions are explicit in the draft.

One small wording issue at the first quintic example can be resolved by
saying “lowest nonnegative sheet” at an axis event. At x=1 and either
k, the other two roots of the cubic in t are real and strictly negative
(B=−31/10, C=−20). The passage already restricts attention to t≥0, and
the ordered positive sheets and counts are unaffected.

## Exact computations

I reran the example commands in Sections 2 and 8 and the two stand-alone
checks for twelve components and quartic folds from
[experiments](../experiments), Python 3.15.3 with assertions enabled.
These are hashes of the files used.

```
bc088309c1841b210f9d3dd380e82846a05ca23dae561387d92cc0c4143c2d15  08-certificate.py
b28ad57a4105f327daa60922911367c1db75e153e4b3ccb84238f27162a919b0  09-certify.py
56a30e37bafa7d6e41fd60908e43eaf650349ca8060eb1532673a5558106a0bf  09-twelve.py
3603ecfef7170a81c1e77452334cf8ecf1395788a9001531d85e82fe7b6dc900  09-quartic.py
59b19286a88a094038782f5d1c9adbf16568dd4ddb81627f6459223833aaf5cc  00-bands.py
```

* Both modes of 08-certificate passed. For a separate check I evaluated
  the discriminant of the t cubic from the differentiated factors at
  x=0 through 12 and interpolated using forward differences and binomial
  polynomials. I repeated this at 0 through 6 for U, V, 3V−2CU. I used
  rational binomial expansion on the fixed intervals in the text,
  including both tails and the extra gap cut at −3/10. The sixteen
  isolators each gave one variation for D, all gaps zero and every
  auxiliary test zero variations. In order the positive root counts
  were 20212000 and 02120002. The signs of V were ++++++−− and
  +++++−−+. The q isolators each had one root. At a positive fold
  the third sheet lies below the colliding pair, so three pairs of
  folds and three axis arcs yield nine ovals in the first case.
  In the second there are two such pairs, three axis arcs and two
  single folds opening to infinity, hence seven ovals and four
  unbounded components.
* The Bernstein subdivision in 09-certify with the specified 11 by 9
  half-widths returned 1211 splits, 636 empty cells and 580 arcs, nine
  closed components and zero ends at infinity. For the Ortiz-Rodríguez
  and Sottile quartic it returned 116 splits, 49 empty cells and 72 arcs,
  two ovals and four unbounded components. Each count satisfies the
  binary-tree leaf check with five initial cells.
* I checked the linear substitution and coefficient grouping for the
  twelve-component example, reran 09-twelve and checked the fold and
  axis pairing, including the two separate final axis arcs. I obtain
  eight compact and four unbounded components. This check uses the
  supplied interval arithmetic, unlike the independent interpolation
  above.
* The six discriminant variation words from 09-quartic were 0101, 011011,
  0111111, 01010, 0110110, 0111111. The sign of aW puts the repeated
  root above the simple one. A single sheet survives all folds.
  Splitting the double mark on its smooth projective circle increases
  the unbounded count by one. Deleting its sole mark gives another
  compact component. The four elementary examples fill the remaining
  cases.
* The run of 00-bands is illustrative only. The asymptotic proof
  requires no finite-range extrapolation.

## Checks on the constructions

For the exact patchwork I verified the supporting planes by completing
squares, with the separate restriction v=0 on translations of A.
I independently tested the **signed** three determinants of M and the
three distinct edge formulas on the integer grid 1≤i,j≤10. This proves
the identities by two successive univariate interpolations, as the
degrees in each variable are at most eight. A reproducible test uses
rows (i(i−1),j(j−1),ij), forms the dot product with the first two
entries interchanged and last multiplied by −2, and subtracts the
square of the mixed product from the product of the two self products.
The ordered M determinants all agree with the positive displayed values.

For B the second ratio stays away from zero. For C both ratios do, so
the inverse first coordinate is the square of the second ratio divided
by the first. Contact with either axis only occurs on a boundary edge
of zero minor, with no vanishing removed factor. Such an edge has only
one incident triangle. The normalized product argument remains valid
on the axes because the cleared integer exponents agree exactly and
the 00 entry prevents a zero normalizer. This checks both disjointness
of enlarged chart disks and exhaustion of all zeros.

For the asymptotic theorem the flip comparison needs the strict height
factor above two. The replacement vector (−1,1) works when a boundary
endpoint prevents (1,0), since the other endpoint is deep. In the bad
edge estimate, bounding the first two negative terms together by
2R²(2m+M) and the last two by R²(2m+M) yields the stated quadratic
inequality. The conjugate norm bound gives the required strict gap
1/N. The margin m−1−M>2N+1 holds eventually uniformly since
M≤16√m and m>200K. The total degree expenditure is at most
10+144√d/K<200K. Thus only the induced planar graph on the boundary
strip can have bad edges. The count loses O(dK) triangles and regions.

The negative individual determinants give concavity in the third
weight at a tie. Modulo two, a primitive triangle has three different
nonzero side vectors. In each quadrant other than the positive one exactly one
side has equal endpoint signs. This prevents two selected dual
segments from meeting, including at a common endpoint. Compactness
makes the sign tests uniform on the finitely many boundaries at fixed
degree. The four rank-one jet constraints are independent at fixed
point and direction. Thus perturbation to regularity is legitimate.
Interior edges plus interior vertices total 2n²−3n+1 before losses.

## Upper bounds and exceptional cases

* In the normalization count, missed real points cost at least one
  unit of genus defect each. A conjugate splitting contributes at most
  the Bézout product. Seven quartic components require one circle
  carrying four transverse marks and all defects spent at isolated
  affine points. No three such points can be collinear. The independent
  Hessian interpolation works at rank zero as well as rank one.
* For the quartic conic surface I checked the leading normal forms,
  trace, determinant and saddle signs. Four unnested ovals force
  Euler characteristic −6 because the alternative +8 exceeds the
  sextic budget. The endpoint adjugate squares and the comparison
  with ρ follow after using h(α)=0. The two saddle lines meet infinity
  in opposite closed negative intervals. Even when a line direction
  is an endpoint, their product has opposite signs on the two open
  positive arcs. Those arcs belong to one definite disk, which neither
  line can meet. This excludes seven. In the (3,3) case the missing
  fourth mark must be tangency multiplicity. The added polynomial
  L³−L⁴/2 has zero second derivative at both 0 and 1 and can vary
  the tangency independently, giving the forbidden four marks.
* For centrally odd quintics I checked positivity of the double radius,
  multiplicity control by the angular critical value and the two
  extra turns in a saturated negative interval. For the double linear
  factor with B₀=0 the degree-six critical height has leading term
  −12c²y⁶ and the octic loses at least two admissible roots. For a
  cube, each cluster of size m adds 2(m−1) to discriminant order 12.
  The resultant argument prevents a disconnected smoothing. In the
  quotient one boundary remains in addition to each real circle.
  With r≤4 and k≥2 this yields m+r≤9. Exterior radial uniqueness
  excludes an extra surrounding circle when an arc has an endpoint.
* For split quintics I checked the directional saddle normal form,
  genericity by constant shifts and translation in the matrix space,
  and invertibility of the trace-completed critical system. The
  Cramer minors have degree eight. At most sixteen directions are
  available, and nonexistence of directional extrema excludes nesting.
  In the nearby family the projected negative pieces must instead
  be counted separately. Their absolute Euler characteristics sum
  to 2(m−1) even with depth-two nesting. The octic at infinity divides
  the discriminant by simple-root approximation. In the identically
  singular case the common critical branch is constant by finiteness
  or by the two complex-coordinate limits. The nonzero quadratic
  term excludes imaginary common points. After translation and
  rescaling, the complementary cubic space excludes the sole remaining
  possibility of an identically zero critical numerator. Six plus
  two continuing directions are insufficient. Compactness only gives
  the weighted uniform bound on compact strictly split families.
* For algebraic graphs I checked the double-point interpolation,
  irreducibility via the hyperplane at infinity, and the chain-rule
  determinant. The polar upper bound allows equations singular on
  the graph. The segment argument reaches a regular-equation witness
  before first exit, by taking the last zero before that exit. At an
  internal end with F_z=0 both gradients in the cross product vanish,
  paying for two arc ends on that branch. Cylinder cuts need only
  pay for one side by transversality. Both level signs together give
  de(d+e). For the subclasses, cancellation leaves only finitely many
  common real numerator and denominator zeros. Continuity permits
  deletion only of isolated points. The positive-radicand construction
  works with each fixed odd index, with no uniform small parameter
  required across degrees.

## Source checks and scope

I compared the statements of Theorem 1.1 in the
[preprint](https://arxiv.org/pdf/0904.4652) and
[journal article](https://www.numdam.org/item/10.1016/j.crma.2010.01.028.pdf).
Their exponents use d−2 and d−4 respectively. I checked the
[quintic remark](https://arxiv.org/pdf/2503.12219v3) on page 1,
[Figure 2(b) and the preceding polynomial](https://arxiv.org/pdf/math/0504040),
[Kenyon and Okounkov, §4.1](https://arxiv.org/pdf/math/0311062),
[Poonen, pp. 3–4](https://math.mit.edu/~poonen/papers/cubics.pdf),
and Stacks tags [0BY4](https://stacks.math.columbia.edu/tag/0BY4),
[0BYA](https://stacks.math.columbia.edu/tag/0BYA) and
[0C42](https://stacks.math.columbia.edu/tag/0C42). These checks concern
specific uses in the draft. They do not establish novelty or the
present status of the general question.

## Second integrated review, 29 December 2026 UTC

Reviewed `c26b7b6d8e0372098976262044683f93eb6965641af8d61df18464dcccbcade3`.
**Pass for the revised partial results.** I compared the entire source
against the hash above, including the abstract, scope, references and
verification notes. The unchanged proofs and example scripts retain the
checks above. The five recorded script hashes match. The switch to
$N_0$ in the pigeonhole argument is consistent, the perturbation is now
explicitly in full coefficient space, and the local sheet wording has
been corrected. I found no remaining dependency on the former plane
curve construction. This internal review concerns validity, without
an assessment of priority or of the unresolved exact maxima.

### Odd quintics and mixtures

* A compact connected component away from zero has a compact connected
  image on the oriented circle. A positive root on a nonzero radial
  polynomial at a proper endpoint must be double, even if that
  polynomial drops degree, since a simple one continues to both sides.
  An identically zero polynomial on a ray would connect to the origin.
  At a double root the leading coefficient is nonzero, so simple
  discriminant vanishing joins the two nearby real branches on one
  side. This also explains why a singleton consumes multiplicity two.
  A full-image component would need that very same double root. The
  octic budget counts oriented directions twice, giving eight proper
  compact components plus at most the central one.
* I differentiated the two homogeneous coefficient lists directly:
  the contributions at slope $t$ of index $j$ are the coefficients
  times $((k-j)(k-j-1)t^j,j(k-j)t^{j-1},j(j-1)t^{j-2})$, dropping
  terms with zero prefactor. The determinant and mixed bracket at
  integers $-4$ through $4$ gave the claimed $A,B,4AC-B^2$ identities
  (degrees at most eight). The checks at $-1,0,1/4,2$ gave $P$ values
  $-710928,89141,-20988053/256,-1240509$. For $t>2$ the two pairs
  $5343t^2-7993t$ and $495t^4-366t^3$ are positive. On $(0,1/4)$ even
  the constant exceeds the sum of absolute negative terms. At infinity
  both $A$ and $P$ have nonzero top coefficients. Hence the strict sign
  of $C$ includes the vertical direction.
* For the two modular matrices I computed the brackets at integers
  $0$ through $9$ and interpolated using falling factorials, dividing
  each difference by its order before reduction modulo seven. Degree
  at most nine suffices. Long division modulo $P$ in characteristic
  seven reproduced both matrices entry for entry. Permutation expansion
  gives determinants one and two. The row evaluations are invertible
  over the reals as $P$ has four distinct roots. The nonzero scalings
  at the four positive radii preserve rank and the two parities separate
  differences from sums.
* The central maximum has negative definite second derivative. For
  zero quadratic perturbation, changing terms of degrees four and
  five keeps the origin critical with the same value and Hessian.
  With nonzero quadratic perturbation its value alone ensures a positive
  maximum in its disk. All nine disks can be chosen before varying the
  parameters. The implicit function theorem gives a joint neighborhood
  in the eight heights and the quadratic parameter. Compact negativity
  on the complement in the projective plane excludes extra components.

### Elementary plane curves and lifting

The sign exponent after the quadrant choice is $rs+r+s$ modulo two.
The nonneighbor exponent gap on the enlarged log collar is at least
$3\ell^2/4-0.1-1.155\ell$, already $0.59$ at $\ell=2$. This dominates
the active neighbor derivative scale $t^{0.055}$. Nonpositive
neighbor dot products give terms of order at most $t^{0.9}$ before
logarithmic factors. Distinct same-quadrant centers have even
differences, so neither can dominate together with the other. The
compact log disks stay away from both axes for each fixed small $t$.

At a red corner the offset $(1,1)$ has exponent $3-2(1.1)=0.8$
and negative sign. The other offsets of norm parameter two have
either smaller $r+s$ or quadratic value at least four. For larger
offsets the preceding gap suffices. The tangent test at the positive
corner is therefore positive to first order even upon passing to the
actual tangent, since the limiting Hessian vanishes. At the opposite
corner the limiting Hessian is negative definite. Permutations of the
relative exponent triple preserve sign, length and the mod-three test
and yield alternating corner types. These are genuine changes of the
side entered by the tangent since the charts map lines to lines and
the central sign is positive. The margin two includes all leading
offsets in every chart.

For the other two colors the relative red congruence changes at most
by reversal under permutations. Differentiation gives the stated
factorization using $m+n=a+b$ and $cm+en=ca+eb+(c-e)^2$. The three
exceptional nonneighbors have quadratic value three and the same
color as the center. The other offsets at distance two with quadratic
value three have sum of positive parts at most one, and those of
value four have sum at most two. This gives the claimed error bound.
If $a\ge1/8$ the terms $t^{1.1}ac,t^{1.1}be$ are controlled directly
by $ca+eb$, while $t^{1.1}ab$ is smaller by at least a constant times
the gain $t^{0.15}$ using the geometric mean. The two reciprocal
terms use respectively $1.9>1.1$ and $2u-v\ge0.8$. If $c$ or $e$
is large then $ce=t^{1.9}$ prevents cancellation. Thus all errors
are little-oh uniformly for fixed degree. The ordinary-flex
perturbation is made after these strict tests. The four contact
conditions are independent for degree at least three. Finitely many
flex flags exclude only finitely many hyperplanes of infinity choices
by Euler's identity. The line of $d$ intersections can independently
avoid the flexes and both lines avoid the selected closed disks.

For each sufficiently large degree, first fix both curves and charts.
The simple intersections over zero extend to $d$ graphs on one strip
with nonvanishing curvature. Next choose the horizontal contraction of
$R$ so its selected ovals lie inside that strip and its roots over the
selected $P$ disks are simple and real. The latter disks have positive
distance from the axis. The integral in $T_z$ has even degree and a
uniform lower bound after scaling, so $A$ can be fixed before $B$.
At each flex and root crossing $e^tD^2P n$ is nonzero by the negative
determinant and zero tangent entry. Thus $B$ excludes finitely many
values and can be chosen nonnegative. Only then is $\epsilon$ taken
small. For $m=d-1$ the homogenizing derivative at the pure $z$ point
is nonzero, and for $m=d$ the critical values argument uses the
transversality of the $P$ infinity line. A complex factorization
would make a singular point on that plane. The resultant argument
then gives minimal degree even for a graph specified only over the reals.

The cross entry of the restricted Hessian divided by $\epsilon$ has
limit $T_z e^tD^2P n-e_x T_{xz}$. Its lower diagonal divided by
$-\epsilon$ tends to $Q$. The stated determinant follows. At each
corner the two parameters have independent differentials, preserved
under the change $U\mapsto U/W^2$ for small $\epsilon$. Opposite
positive quadrants have separate joins and adjacent rectangles cannot
both claim a side. The strip circles and the other lifted circles are
separated already at the limit. Projection is one-to-one and smooth
with smooth inverse for positive $\epsilon$. With $b=d+O(1)$ the
three leading contributions sum to $1/2+1/3+1/2=4/3$.

### Upper bound with singular equations

The compact-chain construction works for arbitrary finite selections,
even without assuming finitely many components. Segments can be
chosen with endpoints strictly inside the original disk, so one
smaller radius retains all of them. The last zero before exit exists
by the zero-free boundary. The nonzero resultant at the target of each
segment makes its exceptional parameters finite. This supplies all
small levels of one fixed sign per representative without needing
regularity of the equation at the original zero. Sard is applied on
the smooth equation locus, followed by one radius avoiding a countable
union of null sets. The bordered identity follows directly in the
graph tangent basis.

At a witness the level is smooth and locally the selected graph
coincides with the implicit sheet. On the normalization any limit over
the closed disk remains on the graph by compactness. A nonsingular
cylinder cut pays for one end by transversality. At an exceptional end
$F_z=0$ both gradients vanish since the graph is differentiable and
the bordered determinant contains two gradient factors in every term.
Their cross product thus vanishes to order at least two on that
branch, also when both arc ends coincide. The generic linear form
cannot be constant on an open real arc of a retained complex curve.
Neither the cylinder nor the polar vanishes identically there. Local
perturbation in $\delta$ separates the required points, avoiding the
finite exceptional fibers of normalization near those branches.

The parameter derivative rows are independent in the last two
equations since $F_z\ne0$. The first gradient is nonzero and
annihilates both derivative columns, forcing full rank at every
geometric generic solution. The added inverse variable only localizes
the system. The spatial degrees used for the transverse Bézout bound
are $d,e,d+e$ with $e=4d-4$. Clearing finitely many membership
identities and multiplication rules establishes spanning over a
localization, and independence follows by extension to the fraction
field. This also covers the empty generic fiber by clearing a
certificate for one. The multiplication determinant records every
specialized point by dual evaluation. Removing common powers first in
$\delta$ and then in $u$ gives the same projective limit from both
signs after finitely many level exclusions. Uniqueness of factorization
and compactness retain multiplicities in each assigned closed set.
The disjoint closures therefore justify the single factor of one half
in the upper bound, including for coincident ends and mixed signs.
