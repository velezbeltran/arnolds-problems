# 1970-6 · Outside review of the integer trace comparison

29 December 2026 UTC. The files examined were

```
1da1ca6d48541533ee8f46ab4a02e74dcf73a9cd09728bc395a1fc2038e8ee7f  experiments/20-trace-integer.cpp
2de7c13a6ea180ae7bcf9bc4e3ee9be7a673d8060595e23c524b520a1af7d70f  attempts/20-trace-integer.md
d08206f64d10478c667e180f39a886ccbec8101fb3b6d8af39d5c636fc06bb9e  attempts/20-trace.md
```

## Analytic target and ranges

I started with the pole removal and derivative allowances from
18-tail and 19-low-gradient, as stipulated in the integer note.
This audit does not independently reprove or execute those two
separate inputs. The physical basis has omitted eigenvalues at least
800. Subtracting .15 of the remainder energy and then .006 and .016
on the two axes leaves the base corrections .144 and .284.
The scalar square uses $Y=110$, including for negative multipliers.
With $k\le16$ the high-mode mass coefficient is at least
$(.85-111/800)/(1+256/1600)>.61$. The damped subtraction uses
the low rows of both blocks with factors $2J/(2J+k^2)$ in the
squared norm. The high component must cancel the low trace by
the resonance condition. Using a positive upper bound for the
high dual norm squared avoids a division by a potentially zero
exact residual.

The wedge substitution gives $dz=-\sigma\,d\xi$,
$\sin^2z-a^2=\sigma^2(1-Y'^2)$ and flow-time speed
$1/\sqrt{1-Y'^2}$ in $\xi$. Thus the time since leaving the
diagonal is at least $U-\xi$. On this half of the quarter orbit,
$0\le 2p(U-\xi)/R\le p$, and the cosine is decreasing. The
expression in `wedge` uses the smallest admissible distance on
each of 2048 boxes. Its multiplier is nonnegative because $y\le z$.
The exponential expression is obtained by multiplying numerator
and denominator by $2e^{-2kz}$. The AGM is evaluated at
$\operatorname{sech}^2 U$, with the two bracket inequalities
checked on the whole parameter interval. The subdivisions of that
interval share endpoints. This verifies an upper sum without a
monotonicity assumption on the whole integral.

The theta substitution yields density
$(t/p)B^2(A^4-B^4)$ for $A=\vartheta_3,B=\vartheta_4$. The
truncation endpoints in $u$ cover $1.571\le K\le26$. Outside,
the dropped corrections are nonpositive since the first central
multiplier is at most $1.571/(r-1.571)\le3.55/r$. On the three
first-order switches the lower $u$ endpoint moves the cutoff to
larger $K$. The opposite displacement at four is safe since
$4/(3r-4)\le3.55/r$. For each band I rechecked by rational
arithmetic $s/r<1.016$, $.95(s/r)(1+2\cdot10^{-8})<.966$ and
$(40/39)(1+2\cdot10^{-8})<3999/3899$. The latter justifies
the negative plateau of $-39.99$. The transformed rational weights
use $111K/110$ in each denominator, with $r$ for the adverse
positive orders and $s$ for negative ones. The extra factor of three
multiplies the frequency endpoint only. Every switch is checked off
the enclosed panel boundaries, and pieces containing switches are
split with width above ten grid units, enough for midpoint
classification. Zero-width endpoints have zero measure.

## Fixed-point and quadrature checks

* With $S=2^{50}$ I bracketed each arctangent in the Machin formula
  at 16 alternating terms and the subsequent term using exact
  fractions. The resulting endpoints lie strictly inside the stated
  bounds for $Sp$. The Taylor remainder estimates for exponential,
  trigonometric functions, arctangent and arcsine multiplied by $S$
  are respectively below .000020, .0000011, .00674 and .000313.
  The positive Taylor sum through degree 49 at 36 exceeds $S$.
  The theta tail at .093 is below one grid unit as well. The sine
  reduction uses $j$ only as an exact integer and verifies the
  reduced argument afterward.
* The Newton start doubles to an upper bound on the root, and
  each downward step stays at least its floor. At termination the
  iterate cannot be strictly larger than the real root. Division
  by a positive integer uses mathematical floor and ceiling, while
  fixed-point shifts use the signed C++20 floor rule. I checked the
  sign-dependent denominator choices at both endpoints, the
  nonnegative clipping of squares and the division assertions.
* The angular midpoint arguments are $p(2l+1)/(2n)$.
  The odd harmonics of the shifted coordinate alternate sign.
  The two sign choices of the traced order differ in the first
  block alone. The exceptional $j=0$ cosine basis normalization
  is $2/\sqrt{2J}$ as implemented. Direct rational summation
  gives $\sum 1/J<6.07$ across both blocks. The sample position
  tail is bounded by $4e^{-42}/(1-e^{-.188})$ and is covered
  by the one-unit widening. Since $nt\ge129$, the angular
  alias estimate from the complex strip is below
  $16e^{80(.44)+.54(13.5)-.72(129)}/(1-e^{-.72(129)})<3\cdot10^{-21}$.
* In the parameter-three ellipse $|\Im u|<.027$. For
  $w=j e^u$ the identity
  $|\cosh w|^2=\cosh^2(\Re w)-\sin^2(\Im w)$ gives the quoted
  lower bound. Summing over odd indices gives the derivative bound
  2.1. The norm bound 800 leaves interpolation error below
  $1600/3^{39}<4\cdot10^{-16}$. The parameter-two ellipse around
  a split panel is within .015 of its real segment. The relative
  variation bound .016 on $K$ follows by integrating the majorant
  from the real theta series and $|K_u|\le K$ on real inputs.
  Even $.966(1.016)(111/110)<.991$ and
  $(40/39)(.984)(111/110)>1.017$ keep the two rational branches
  away from their poles. The theta bound on this ellipse gives
  density modulus below $14\cdot18\cdot2(18)^2/p<2\cdot10^5$.
  The normalized Fejér weights integrate the cosine polynomial
  exactly by summing the even moments. Using all four signed
  terms and length 4.96, the analytic error is below
  $4.96\cdot4\cdot800^2\cdot151\cdot200000\cdot4/2^{83}
  <1.6\cdot10^{-10}$.

## Compression, rounding and matrix order

The orthogonality error is blockwise, so 92 times the entry error
bounds the spectral defect of $UU^t$. This proves full rank and
$\|U\|<1+10^{-8}$. The two projection residual norms combine
in quadrature. Including sample diameters gives
$1/(3\cdot10^7)+\sqrt2/10^8<5\cdot10^{-8}$.
The cosine operator and evaluation factors give $\sqrt{80}$
for sample errors. A perturbation at one step of the Chebyshev
recurrence propagates with at most the second-kind polynomial
bound $i+1$ over $i$ steps. Summing the floors and adding the
argument error by $|T'_j|\le j^2$ gives the implemented
$j^2(1/S+d)$ bound. The transform, evaluation and final dot errors
then easily fit the $10^{-6}$ reconstructed row tolerance.

The moving interval uses a single midpoint row even across panel
boundaries. I checked the panel indices using mathematical floor for
negative values, inclusion of both endpoints of every overlap and
the chord error based on $(j^4-j^2)/3$. The midpoint row is fixed
data. The added $3\cdot10^{-6}$ covers deviations of the evaluated
endpoint rows from the stored polynomials and of the reconstructed
polynomials from the true row, including the small norm excess of
$U$. The lower endpoint of the weighted dual norm minus the total
error is clipped at zero before squaring. The upper interval bound
for $V_+/b+3e/4$ is in the denominator, and $4e/3$ is paid on
both exceptional axes and all other coordinates.

Every signed scalar weight is bounded from above before changing
the row in its positive semidefinite outer product. The two signs
combine by addition on diagonal blocks and subtraction on the
off-diagonal block. The energy and mass sums are checked with
outward ceilings. Each rounded left entry fits a signed 32-bit
integer by $\|x\|<2$. Weighted right entries are checked before
narrowing. The products are taken with signed 64-bit operands.
The per-block Frobenius error from the two rounded operands is below
$12\cdot2\cdot4.1\cdot10^{-7}
+21504(2+4.1\cdot10^{-7})4\cdot10^{-10}<2.71\cdot10^{-5}$.
Thus the signed sum before flooring has magnitude below
$(7+.00003)2^{60}<2^{63}$. Only unsigned accumulation is modular,
and conversion to the signed representative is defined in C++20.
The bound after reflection, flooring, row changes and analytic
integration is below .002 in physical scaled coordinates.

Each projected nonbase block has 399 terms per entry rounded down
and 36800 units added to its diagonal. Diagonal dominance puts this
matrix above the exact projection. Inversion reverses that order.
Both base axes are disjoint from the projected nonbase rows and use
unit entries in the congruence, with their full remaining diagonal
subtracted from the Gram matrix. The two products then have combined
entry error at most $921/S$, the rank term at most $10^{-8}$.
Even 184 times this sum fits the diagonal deduction
$\lfloor S/5000\rfloor/S$. In the pivot loop only the upper
triangle is used. The extra 184 units per diagonal dominate the
individual quotient rounding errors by row sums after each Schur
step. This proves strict positivity, including vectors projected to
zero by the positive remaining nonbase diagonal.

## Execution

I compiled the unmodified source using Apple clang 16.0.0 for arm64,
the command in the note with `-Wall -Wextra` added. An additional
syntax pass with `-Wconversion -Wshorten-64-to-32 -Wno-sign-conversion`
was clean. I checked array indices, including $k\le3(2n-1)<8n$
in the angle table, initialization of accumulators, and the use of
wide products before division. No undefined-behavior diagnostic
occurred. The assertion and sanitizer requirements matter for the
unchecked signed additions and dot accumulations.

The run took 124 seconds on one CPU. Errors in units of $1/S$
were 76881, 67041, 24714 and 22675. The counts were
65, 75, 40, 40, 20, 16, 25, 19, 14, totaling 314. My independent
integer reconstruction from the step schedule gave these same counts
before any bisections. Every initial interval therefore passed
directly. The endpoint chain starts at 39269 and ends at 240000 in
units of $1/10000$, with no missed intervals or cuts.

I also ran an instrumented private copy on the bands
[3.9269,3.9319], [5,5.025], [7.8,7.85], [20,20.3], [23.9,24].
For every upper-triangle entry I recomputed the two-precision
products in a single loop using signed 128-bit accumulators. At
every band the complete sums matched the signed representatives of
the modular accumulators exactly. A second accumulator used the
original grid for the left operand and the weighted right operand
floored at 50 bits, instead of 25 and 35. After shifting both rounded
sums to the original grid, the square root of twice the upper-triangle
sum of squared differences was at most 1138320832 units, or below
$1.02\cdot10^{-6}$. This latter check samples the numerical
allowance. The analytical estimate above covers all bands.

**Pass** for the retained-space integer comparison with the
specified analytic inputs, C++20 signed 128-bit implementation,
assertions and sanitizer checks. No correction needed. The result
concerns this comparison only.
