# 1970-6 · Integer angular comparisons

29 December 2026 UTC. This is a follow-up to
[the earlier middle-frequency audit](05-symmetric.md). I reviewed
the dyadic replacements against the three earlier programs and
their analytic targets in Appendix H of the same candidate.
The hashes of this review are

```
3dc6aa67cd2e772f3b18da9858e4d18a9329058872a640c751ece5d6ea7df547  attempts/20-grid.md
f916d6627b9d92cd234bdbb371529f4cd3e2cd02db32bb7285aba085e1e1f871  experiments/20-grid.h
2d4d82a06931c134ee28f2bf2f12de96a2ce3afed1adac3bd6853187de0f3b90  experiments/20-pair.cpp
2617f9479beaf0802f63872b2024b590bec3f51f55bdc2a4d3a71fa0c2720e1f  experiments/20-four.cpp
5b52ffc005d7c9a0be8fe35f1112f0b38308402c61ee226a75932afb52e678b8  experiments/20-seam.cpp
```

## Arithmetic and series

The 50-bit enclosure of $\pi/2$ is independently checked in
[05-integer](05-integer.md). Dropping six low bits and adding one
at the upper endpoint gives the stated 44-bit enclosure. I used
$u=2^{-44}$. The products use arithmetic right shift, which is a
floor also for negative values under C++20. The upper endpoint
adds one unit even on exact products. Quotients truncate toward zero
and are widened on both sides. The denominator endpoint selections
are correct in all sign cases, including intervals crossing zero.
The radical iteration starts above the root and has decreasing
iterates no lower than its floor until termination. Both the midpoint
division and the choice of exponent cutoff work on the actual grid.
An integer truncation following the floor of a nonnegative dyadic
product gives the same integer part as truncating the exact product.

I checked the expression types, in particular the mixed operators
with `int`, both nested conditionals for the quartet weights, and
the scalar trial generators. No floating arithmetic is needed.
The smaller storage type excludes the extreme negative integer,
so negation is safe. Oversize exceptions in the pair run restart
both halves with fresh initial conditions. No partial state from a
failed attempt is credited. At worst the scale is 512000, below
the 524288 whole-unit limit of the narrow type. In the quartet the
wide type is also used for storage. That does not by itself prevent
overflow in products, so the checked compiler configuration is
important. The same array bounds, initialization and counter checks
from the earlier audit apply.

The degree-19 exponential at $-z/32$ or the reduced nome argument
has error at most $2^{-20}/20!$. Outward division can put the lower
endpoint slightly below $-1/2$, but the true reduced argument remains
in range and the Taylor polynomial enclosure contains its value.
The sine remainder through the zero coefficient at degree 26 is
at most $1.6^{27}/27!$. Each is less than $u$. Quadrant reduction
keeps the exact arguments inside the clipped domain, and the top of
the sine range is included even if the enclosure straddles $\pi/2$.
The AGM now uses $e^{-z}$ directly and the unchanged two elasticity
recurrences. In the nome the complementary AGM still appears in the
denominator of the negative exponent.

At $q<.7$, once the next power is at most $10u$, the remaining
constant sum is less than $320u/.51<628u$. Each point calculation
covers it before scaling by $(t'_0)^2$. In the whole-step jet
calculation one fixed series is used throughout. Its omitted values
at the endpoints and in the interior cost at most
$2(1.01)(42)(628)u$ after scaling, since
$R(t'_0)^2\le 2/(1-e^{-1/4})^2<42$. With the nonconstant Fourier
tails this is below $54000u$, inside the $100000u$ addition. In
particular no derivative estimate for the discarded terms is needed.
The coefficient enclosures, table widths below $32u$ and one-unit
product floors are covered by the tested coefficient radius plus
$64u|c|+3u$ per term. Summation of stored products is exact.
The reciprocal denominator clips leave the required analytic
perturbation margins. The final scaled radii $1800000u$ and
$710000u$ exceed $10^{-7}$ and $4\cdot10^{-8}$ respectively.
The unchanged Chebyshev estimates in 16-pair and 16-four apply.

## Signs, reservations and coverage

* For the seam integral each positive absolute odd index is counted
  once in a fixed character. The unrestricted majorant uses
  $q^b/(1-q^2)$ and the optional exact third-order test retains the
  two factors involving $1+q^3$. The dyadic mesh ends exactly at 14.
  The first upper box rounds $10^{-6}$ upward. Comparing an upper
  endpoint to the lower enclosure of 3.02 or to nine includes every
  box needed. The four assertions round their upper targets down.
  Adding the omitted tail below $5e^{-14}$ leaves the first three
  inside .0025, .0007 and .019. The trace and area costs in the
  prior audit are unchanged.
* For the pair I compared the terms of all three symmetric entries.
  The mixed moment is positive for row minus column equal to four.
  In the sum-difference basis the first Schur reduction pairs
  $X_+$ with $Y_-$ and the second pairs $X_-$ with $Y_+$.
  The two derivative coefficients are $(d_--d_+)/2$ and
  $(d_-+d_+)/2$ before the order factors. The off-diagonal
  quadratic penalty is
  $J_{11}B(A+C)+J_{12}(AC+B^2)$ for the entries $A,B,C$.
  The initial factor .45 is enclosed by interval operations.
  The retained potential uses the upper frequency for the positive
  order and lower frequency for the negative order. The derivative
  test uses the entire interval of radial displacements from zero
  to the exact step. Subtracting the mixed error and another unit
  on the diagonal is conservative. Positivity at the endpoint
  requires both the positive scalar pivot and the positive
  determinant after the $5K_c^2/(16\delta),-1$ credits.
* For the quartet the signs of the shift are positive at absolute
  orders one and five, negative at three and seven. Its derivative
  has factor $2|j|T(1-q^{|j|})/(1+q^{|j|})$. The signed sine
  block uses $(n_i-n_j)/4$, with zero diagonal. The common trial
  matrix is copied before evaluating the two endpoint forms.
  The dual radial cost, both linear shift terms and the weight
  derivative appear with negative signs. The last coordinate has
  no density derivative and the ordinary-last entries get half.
  The derivative of the nome, the second-order jets, the freezing
  multiplier and the sign of the interpolation correction agree
  with the earlier calculation. In particular the scalar product
  `7*err.b` is now exact since seven is an integer and the
  subsequent division is outward. The row comparison weights
  eight and one eighth match congruence with final diagonal
  entry one eighth. The endpoint uses the smaller .90-energy
  credit $K_c^2/(4\delta)$, costs $1,180,3$ and budget four.
  The pivots in order 3, 7, −5 precede the alternative of a
  positive remaining physical diagonal or optimization over the
  shared scalar.
* The steps start exactly at $1/128$, switch at $1/8$ and use
  dyadic widths $1/1024,1/8192,1/4096$ for the two pairs and
  quartet. Each checks the positive gap before a derivative or
  acceptance. The strict upper tests on $\delta$ use downward
  approximations of .08 and .03. Branches of the quartet share
  the same midpoint interval and copies of the flux enclosure.
  Acceptance therefore covers the closed ranges [.40,.74],
  [.52,.74] and [.40,.52] as required. It does not require the
  same choices of bands or trial slopes as in the earlier runs.

## Execution and verdict

On arm64 with Apple Clang 16 I built each translation unit with
`-std=c++20 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all`.
All three exited successfully with no sanitizer diagnostic. Seam
returned upper units 42883270156, 11705230426, 329458786468 and
236390405558. Pair accepted 93 and 104 bands. Four reached 516 with
1624 leaves and 1241912 steps. This run corroborates the checks above.
I found no material defect in these replacements. The verdict
concerns the three specified comparisons in the earlier analytic
argument and does not independently certify the whole manuscript.
