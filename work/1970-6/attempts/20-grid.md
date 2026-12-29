# [1970-6](../../../catalog/1970/1970-6.json) · Dyadic angular tests

29 December 2026. Candidate independent arithmetic replacement for the finite comparisons in [16-pair](16-pair.md), [16-four](16-four.md) and [17-seam](17-seam.md). Use those notes for the differential inequalities, analytic integration estimates and infinite tails. The three programs retain their formulas and replace the arithmetic, coefficient tail rules and trial generators as detailed below. Reproducing the finite tests does not by itself validate the reductions to them.

## Reproduction

The [common header](../experiments/20-grid.h) and the [pair](../experiments/20-pair.cpp), [four-order](../experiments/20-four.cpp) and [seam](../experiments/20-seam.cpp) sources require C++20 with signed 128-bit integers. Run from the repository root with assertions and signed overflow checks enabled. Require successful exit for each program.

    for test in seam pair four
    do
      clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
        work/1970-6/experiments/20-$test.cpp -o /tmp/check-$test || exit 1
      /tmp/check-$test || exit 1
    done

Write \(S=2^{44}\), \(u=1/S\). Each scalar `D` is an integer times \(u\). Multiplication floors by signed right shift, division truncates towards zero and square root floors by integer Newton iteration. The closed intervals `I` use exact sums, minimum and maximum of all four endpoint products with one unit added to the upper bound, and division at positive denominators with one extra unit at each end. The signs select the denominator endpoints. Square root adds one unit at the upper end. For the pair test an oversized attempted band is refused and subdivided. This cannot turn a failed test into an acceptance without successful checks on both children.

The enclosure of \(k_0=\pi/2\) follows by rounding out the 50-bit bounds in [20-trace-integer](20-trace-integer.md). Compute \(a=e^{-z}\) directly. The exponential is evaluated by the Taylor polynomial through degree 19 on \([-1/2,0]\), widened by \(u\) and squared five times. Its reduced remainder is at most \(2^{-20}/20!<u\). The sine series through degree 25 for arguments of magnitude at most 1.6 has remainder below \(1.6^{27}/27!<u\). The quadrant reduction uses monotonicity and the bound one at the top. The arithmetic-geometric mean and elasticity enclosures then work exactly as in the original tests.

## Angular sums

For each input interval the constant series before multiplication by \((t'_0)^2\) is a sum of
\[
 32 v(1-v)^2/(1+v)^4,\qquad v=q,q^3,q^5,\ldots.
\]
Stop at the first upper bound for \(v\) of at most \(10u\). The entire omitted part is in \([0,1024u]\) since \(q<.7\) and \(320/(1-.7^2)<628\). This interval is included at all nodes, so the trigonometric approximation argument for the quotient may take the constant coefficient to be exact. For the other coefficients use the analytic truncation estimates of 16. The cutoffs \(d\) are computed by flooring \(4K_+\) or \(4.5K_+\) and adding one, also when the dyadic product with 4.5 first rounds down. The denominator clips use lower endpoints rounded down from .1599 or .152, and upper endpoints at least 1.000001. These include the truncated denominators by the perturbation estimates in those notes.

Each trigonometric enclosure has width below \(32u\) by direct check. The center chosen by integer division stays inside it. For each coefficient choose a center \(c\) in its enclosure and include the larger endpoint distance, rounded up. The extra \(64u|c|+3u\) covers using the trigonometric center and flooring one product. Summation is exact on this grid. This estimates the pointwise series before forming the quotient. Additional sine and cosine factors use the trigonometric center widened by \(32u\). The analytic quadrature errors in scaled coordinates are then covered by \(1800000u>10^{-7}\) for pairs and \(710000u>4\cdot10^{-8}\) for four orders.

For the four-order interpolation estimate in `major`, use the same finite constant series over the full radial step. Its omitted **values** suffice to bound the difference of interpolation errors without estimating derivatives of the tail. In fact
\[
 R(t'_0)^2\le\frac{k_0^4}{2E^2K^2(1-e^{-2z})^2}<42
\]
by \(E\ge\pi/4, K\ge k_0,z\ge1/8\). The scaling at the top of a step costs a further factor at most 1.01. Counting both the function and its endpoint interpolant, \(2(1.01)(42)(628)u+2(1.01)(4\cdot10^{-12})<100000u\). This last bound replaces the old additive interpolation allowance. The jet calculations enclose derivatives only of the common finite series.

In both tests the adaptive slopes are proposals. In the four-order program the small linear solve for \(Q\) is also only a proposal. All comparisons testing them use interval arithmetic, including the common choice of \(Q\) for both endpoints. The weight ratios in the diagonal dominance checks are exact dyadics. The dyadic radial steps are exact and the frequency endpoints enclose the specified rational points. Bisection passes a common enclosed midpoint to the two children. Comparisons to decimal cutoffs use dyadics rounded down for upper tests. The seam test uses the same outward arithmetic for its integral sums, with the first box upper bound rounded up.

## Checks

With Apple Clang 16 arm64, the four integral upper endpoints from the seam script, in units of \(u\), were 42883270156, 11705230426, 329458786468 and 236390405558. The pair script accepted 93 bands for \((2,-2)\) on \([.4,.74]\) and 104 bands for \((3,-1)\) on \([.52,.74]\). The quartet script accepted 1624 leaves with 1241912 steps on \([.4,.52]\). The latter uses 128-bit storage for large intermediate coefficients as well as 128-bit arithmetic. The times on one CPU were about 1, 18 and 135 seconds respectively. The original floating-point runs use different trial slopes, so their subdivision counts need not agree.
