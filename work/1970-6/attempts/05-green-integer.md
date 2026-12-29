# [1970-6](../../../catalog/1970/1970-6.json) · Integer arithmetic for the hexagonal trace

29 December 2026 UTC. **Candidate alternate certificate.** This
[program](../experiments/05-green-integer.cpp) uses the statement,
derivation, constants, and panel format of [05-green](05-green.md)
through its lattice constants section. The same two node tables with
the same uniform error allowance $10^{-4}$ are available using only
integer operations. Last digits may change. The later index test
should use the table it actually read.

From the repository root use C++20, 32-bit `int`, 64-bit `int64_t`,
signed `__int128` and enabled assertions. For example,

    clang++ -std=c++20 -O3 -Wall -Wextra -Werror \
      work/1970-6/experiments/05-green-integer.cpp -o /tmp/ig05
    /tmp/ig05 > /tmp/ig05.txt

The optional argument extends the standard range through $116$.
Use e.g. `/tmp/ig05 extended`. A sanitizer check can add
`-fsanitize=undefined -fno-sanitize-recover=all` before compiling.

## Dyadic operations

Let $Q=2^{60}$. The type `F` represents $m 2^e$ exactly, with
$Q\le |m|<2Q$ except for zero. Its constructor normalizes by exact
left shifts or by dropping low bits of the magnitude. All nonzero
results check $|e|<1000$. Two exponents, a shift and the corresponding
integer adjustments fit easily in int. Shift counts are nonnegative
and smaller than the respective word sizes by construction or guard.
C++20 arithmetic right shift rounds towards minus infinity. Left
shifts have the C++20 modular semantics and their mathematical
values here are in range.

* Addition of equal exponents is performed before normalizing. At
  gap one it uses the smaller exponent with numerator below $6Q$
  in magnitude. With larger gap the smaller operand has magnitude
  at most half that of the larger one. Removing its low bits, or
  dropping the whole operand when the gap is at least 62, loses
  less than a unit in the larger exponent.
* For multiplication and division the intermediate product or
  scaled numerator has magnitude below $4Q^2$, and the resulting
  integer before normalization has magnitude at most $4Q$.
  The right shift or division error is below one there and the
  unrounded nonzero quotient has magnitude at least $Q$ in those
  units.
* Including normalization gives relative error below $4/Q$ per
  nonzero result and exact zeros for exact cancellation. Subtraction
  therefore gives a correct comparison of two stored numbers.
  Conversion to integer truncates toward zero with checked ranges.
  Cast to unsigned is used only on nonnegative results. The
  endpoint products, indices and final dyadic scaling obey the
  integer bounds in the original note. In particular replacing the
  factors involving $D$ by the corresponding dyadics is exact.
  The three elementary constants have absolute errors below
  $3\cdot10^{-18}$, by the same elementary series or squaring.
  The seven lattice coefficients before conversion to fixed point
  differ from the previous printed decimals by less than $3/Q$.

Consequently all monomial estimates in the arithmetic audit in
[05-green](05-green.md) for `cs`, `ex`, `at`, the orbit sums, the
panel center checks, and the diagonal and sine logarithms apply
with the same error budgets. Each elementary operation uses less
than the previous unit roundoff. The factor $2^{-n}$ in `ex` is
exact. The exponent guard in `lg` gives $-266\le k\le20$ including
the mantissa adjustment. In `series`, computing the six sectors
together uses $i+rn$ and $j+r$ in place of $i,j$, with $n=N/6$.
Their difference index remains $i-jn$. Derivatives are omitted
only for unused arguments. All center tests are unchanged up to
the stronger arithmetic. The selected lattice translate for an
interpolated sample need not be the one used at its panel center,
because the true Green kernel is periodic.

## Fixed point for off-diagonal values

The faster inner loop computes a term from the kernel with no
dyadic exponent normalization except the one in `singular`.
For small inputs `fx` incurs at most one unit in its output scale,
even when a tiny negative is set to zero. A product `mul` divides
the exact signed 128-bit product by $Q$ with downward rounding.
In what follows coordinates and kernel values are expressed after
removing the fixed scale unless units are given explicitly.

At each endpoint of a chord let $s=-60-e$ where $e$ is the stored
exponent of the approximation to $e^{-h}$. Then $0\le s<90$ and
$2^{-s}\le\widehat{e^{-h}}<2^{1-s}$. Store the position relative to
the half-lattice vertex both unscaled and multiplied by $2^s$, in
units of $1/Q$. The scaled components are checked to have magnitude
below one. The unscaled components have magnitude at most one.

The short translation loops subtract lattice vectors until the
first component has magnitude at most $q=\lfloor Q\sqrt3/4\rfloor/Q$
up to the evaluation error of the constant, and the second at most
$1/2$. The initial integer labels have magnitudes at most 2 and 4.
The first loop pair takes at most three steps total since
$2+2q<7q$. Thus throughout the first pair the first index has
magnitude at most 8, the second at most 10, and even $2+8q<6$.
The second pair starts within $2+10/4$ and terminates within a
half unit. This proves signed range safety throughout, since the
available magnitude is eight. Each step merely changes the
chosen lattice translate. Fixed point and the constant approximation
cost less than $100/Q$ in Euclidean norm beyond the orbit errors.

The norm square check in `regularTerm` gives $|p|<.664$ allowing
rounding, and all products there stay in range. In particular
the cubic components have magnitude below $.30$ by the complex
cube identity with less than $50/Q$ rounding, and the two sixth
power components have magnitude below $.087$ with below $200/Q$
rounding. In the Horner recursion both components stay below two
by induction using $|c_j|<1$ and $2\cdot2\cdot.087<1$.
The existing error budget $2\cdot10^{-9}$ for this polynomial
continues to suffice. Indeed the input error is less than
$2.1\cdot10^{-11}$, each fixed point stage error at given sixth
power is below $10^{-14}$, and the geometric bound in the
original note applies.

For `singular`, use the unscaled components and $s=0$ when
either translated integer label is nonzero. Otherwise take
the smaller endpoint scale exponent $s$ and subtract the two
endpoint displacements in this common scale. Limiting a right
shift to 62 leaves the shifted integer unchanged, since a
magnitude below $Q$ shifts to 0 or $-1$. Components have magnitude
strictly below two. Hence both squares and their sum are below
eight and fit. The position error in these scaled units is below
$4.1\cdot10^{-11}$ by the previous orbit estimates and
$2^s\max e^{-h}<2.001$ in the common-label case.

Write $r$ for the integer squared norm. Its check gives
$r/Q>10^{-6}$. Rounding of the two squares loses below $2/Q$.
The relative error in the norm is therefore below
$4.2\cdot10^{-8}$. Normalizing $r/Q$ by the shift
$k=\operatorname{clz}(r)-3$ first lands in $[1,2)$ to within
$1/Q$ with $-2\le k\le20$. Optional halving ensures the
mantissa lies in $[.75,1.5]$, with $k$ decreased by one.
For mantissa $x$ and $a=(x-1)/(x+1)$ we evaluate
\[
 \frac{2s+k}{2}\log2 - a\sum_{j=0}^{5}\frac{a^{2j}}{2j+1}
\]
in units of $2^{-56}$. The product for division in $a$ fits in
128 bits. The Horner recursion stays below two in magnitude,
since $|a|\le.201$ including rounding. It has fixed point
rounding error below $100/Q$ by the geometric bound, allowing
$5/Q$ error in $a$ and $5/Q$ in its square. The final product
with the logarithm constant fits in 128 bits with $|2s+k|<200$.
The right shift by five includes the half factor and change of
scale. Including the series tail
$.201^{13}/(13(1-.201^2))$, the error in the negative log of
the chord length is below $4.4\cdot10^{-8}$.

In units of $2^{-56}$ the signed range has magnitude 128. The
last logarithm has magnitude below 71 by the bounds on $k,s,a$.
The regular term has magnitude below two. The sine logarithm
has magnitude below nine by the angle grid bound. The single
and double cosine factors in units of $1/Q$ have magnitude below
$1+3\cdot10^{-13}$ after removing the scale. This keeps each
summand and all intermediate sums forming one summand in range.
The fixed point conversions and products here contribute below
$10^{-13}$ per term. Combining the logarithmic errors above with
the original sine-logarithm bound $4.1\cdot10^{-7}$, the
polynomial error and the cosine errors leaves the same allowance
of $5\cdot10^{-7}$ per weighted term.

The accumulators use signed 128-bit sums. Even $12600$ summands
of magnitude below $2^{63}$ give magnitude below $2^{77}$. The
right shift by 18 converts them to units of $2^{-38}$ at a cost
below $4\cdot10^{-12}$ per entire inner sum. The guard before
the conversion ensures the resulting integers fit signed 64 bits.
The diagonal is added in dyadic arithmetic, and the outer weighted
sum, normalization, Fourier correction, and dyadic output give the
same per-node error bound $4\cdot10^{-6}$ as before. Together
with the original angular and interpolation errors this proves the
claimed allowance on the panels checked.

## Reproduction

For [05-green-integer.cpp](../experiments/05-green-integer.cpp)
SHA-256 `3519b56031e1e16bc07e4aabb0f13ab3682a0f431e685c6b0e46d08bce4038a0`
the default 82 panels passed on Apple Clang 16, both as above and
with the sanitizer flags. The two runs took about 59 and 72
seconds respectively and gave SHA-256
`64faede4353e935acc8c3522ff0591bb706621f2c3842441a28b7c5a896a5b7a`.
All panel endpoints agreed with the binary64 table. Of 2,952 node
values, 118 differed by one printed unit and the others agreed.
This comparison is a check on implementation. The numerical error
bounds above are independent of such agreement.

The extended sanitizer run completed in 259 seconds, yielding
100 panels and SHA-256
`4b0e5efe97da2633385f0f6e8b770f8c56b0fce7df597fad82c74f9bd768eb98`.
Its first 82 lines matched the default integer output byte for
byte. Compared to the extended binary64 table all endpoints agreed,
3,243 node values agreed, 320 differed by one unit, and 37 differed
by two.
