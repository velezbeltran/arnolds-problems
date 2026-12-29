# 1970-6 · Independent audit of the middle-frequency certificates

29 December 2026 UTC. Candidate source `private/overnight/16/full.tex`,
SHA-256 `a3b3627792c4ed4f4e36fe8f89296614908a3c4248d7ae20e8bbfb50f1c7b5ba`,
Appendices F–J. My verdict is **pass for the three C++ certificates
and their use in Appendix H**, with the arithmetic assumptions in J.
One avoidable rounding detail is quantified below. This is an internal
review of this part of the proof. I checked how the surrounding
estimates feed it and the coverage at each interface. I did not
independently recertify the Python bounds of G and I for this audit.
For the first disk calculation see [05-disk](05-disk.md).

## Inputs and execution

The hashes of the files I reviewed are

```
370949acf2646bb31c413c23c96c3628ba0102c8a13e5b93884f820428f06afc  16-pair.cpp
657f440d59f6f4f8e363363c8b60167cd866b19db75126e4192efe334e791b33  16-four.cpp
37e7c10f6606a5e5c2e98adf133dae18ea859b9bfc2944ed789e8079852301ac  17-seam.cpp
c1ac2ee5fb3f9b409061e5086a338adf0a763fb6bbc28f3c95315626bd58f9ed  16-pair.md
3082956f038eae40f078214c05d26b8ac8a4691d3f980a51ee55496393fc99ba  16-four.md
a1853db8e7defea67c75885d114bd25258d6138881796e7302be5ab16e4329c4  17-seam.md
```

On arm64 Apple clang 16.0.0, with the flags in J plus
`-Wall -Wextra -fsanitize=undefined,float-divide-by-zero,bounds -fno-sanitize-recover=all`,
I obtained 93 and 104 pair bands and 1583 quartet leaves with
1241573 accepted steps. The seam upper sums printed
0.00243763, 0.00066536, 0.01872756 and 0.01343724. No sanitizer
diagnostics. The assertions test stored numbers before printing.

## Arithmetic

* Every reciprocal enclosure requires a positive denominator. Addition
  and the four-product min and max use independent outward steps.
  Bit stepping adds modulo unsigned 64-bit arithmetic and negative
  finite values step in reverse bit order. Both signs of zero go to
  the least positive subnormal for the upward step. Negation gives
  the lower step. The pair's constant-expression subnormal test
  alone would not establish gradual underflow at runtime. This is
  an explicit platform hypothesis and the quartet uses volatile
  arithmetic to test it. Do not rely on fast-math builds.
* I checked array indices, initialization, integer ranges and
  aliasing. In the quartet, arrays of intervals default to [0,0]
  through the constructor, including off-diagonal entries of the
  rectangular shift matrix. The order differences divided by four
  have magnitudes at most three, below the smallest prepared harmonic
  cutoff. All trigonometric indices start at one or use an explicit
  zero-mode case. The node products fit signed int by a wide margin.
  The pair scale doubles from 1000 only through 512000. The quartet
  recursion depth is at most ten and even 30 times 1024 times the
  whole 43008-step mesh fits a signed 32-bit counter. The ordinary
  solves and midpoint slopes merely propose real trials. The entire
  accepted step is validated afterward.
* The stored bounds for $\pi/2$ straddle it. The exponential error
  before squaring is bounded by $2/(2^{20}20!)<10^{-23}$, the sine
  error by $1.6^{27}/27!<10^{-20}$. All trigonometric reductions
  have true reduced arguments in $[0,\pi/2]$. The table intervals
  have width less than $10^{-12}$, leaving ample room for rounding
  the midpoint. With at most 112 operations on a dot product the
  allowance $10^{-11}\sum|c|$ dominates both the table contribution
  and the ordinary rounding sum. The independent absolute additions
  cover subnormal errors. The AGM upper and lower bounds are on the
  limiting means and elasticities, with monotonicity of $K,E$ needed
  only to take the hull over a step. They need no convergence rate.
* One nuance is `7*err.b/d.R` and the analogous T entry in the
  quartet. The first multiplication uses ordinary binary64. The
  required derivative factor is at most
  $(1-.61\cdot1.011)^{-2}<6.807$, while even rounding seven times
  the stored upper endpoint down leaves a factor above 6.99. The
  endpoint includes a $10^{-10}$ allowance and is below .001, so
  there is no risk of underflow or overflow here. Writing `I(7)`
  would also work. I found no unsupported use of the exact factor
  seven. Similarly, an upward representable decimal threshold in a
  strict upper test still leaves the preceding binary value below
  the intended decimal. Constants in proposed slope corrections need
  no outward rounding.

## Metric and angular moments

I checked the transformation $R_z=R/E^2$, the density
$m=aK/(2p_0^2)$, $m'/m=E/K-1$, and the determinant of the position
Gram matrix $4a^2/g^2$. In the proof of the frame the endpoint
$\delta=1/c_*$ uses monotonicity of $\Phi$ for nonnegative
$\Phi(Z)$, and for negative values one needs the extra factor
$1+Mx$ in $2Y_*-1$. The rationalized expression at $\delta=1$
has derivative
$-(Q_1^2+1)Q_1/P_1^2-2Q_1+2P_1/\sqrt{1+Q_1^2-P_1^2}<0$
at fixed $Q_1$. This supplies the comparison up to the symmetry
axes by continuity.

In the angular Fourier series the signed odd-index telescoping
sum for separation $4l$ is $4l$. Two independent derivatives of
the secant product give the radial moment. For the mixed moment,
put $t=t_*$, $a_l=16l\operatorname{csch}(4lt)$. The divergence
identity gives the sine moment of $P_z\cdot P_\theta$ as
$t'(a_{l,t}+a_l g_t/g)/(4l)$, where $t'=-g^2/A$ and
$g_t/g=EA/(Kg^2)$. This agrees with the sign in both programs.
Taking the coefficient of $i h_\theta$ gives a positive sine
moment at row minus column order, hence the antisymmetric
radial-angular block of the pair. In sum and difference coordinates
it is $(0,-b;b,0)$. Completing these two squares recovers the
implemented signs and the order of $U_+,U_-$.

* For the pair and quartet the geometric remainders with the
  respective majorants in the notes are below $7.4\cdot10^{-11}$
  and $2.4\cdot10^{-12}$. Specifically multiply
  $v((d+1)/(1-v)+v/(1-v)^2)$ by $4\cdot10^5 e^{-4\pi^2}$
  or $10^6 e^{-4.5\pi^2}$ using $v=e^{-\pi^2/10}$ or
  $e^{-\pi^2/12}$ and $d=41$ or $55$. The constant tail before
  scaling is at most $32\cdot10^{-17}/(1-.664^2)$ up to rounding
  of the stopping threshold. The denominator clips allow the
  perturbation from truncation with exact determinant retained.
  The two Chebyshev ratios are below .43 and .44. The polynomial
  moments have degree at most $24d+3$ strictly below the number of
  equally spaced nodes. Reflection halves the samples also for
  mixed entries, since the odd moment weight multiplies an odd
  function. The error budgets in both notes cover the integral
  and the discrete average.
* In the quartet, the jet for $E''$ uses
  $J'=a^2(E-2J)/A-2J/A$ with $J=E'$, and the nome quadratic
  coefficient is $q(2(t')^2-t'')$. The step majorant uses one
  uniform truncation for interpolation. Its allowance covers both
  the omitted true value and the omitted endpoint combination, so
  no derivative bound on the infinite tail is required. The factor
  $h^2/4$ uses half the second derivative. For the mixed entry
  the symmetric off-diagonal matrix has norm equal to its absolute
  entry. The freezing multiplier is $(1-p)/(1-p(1+\epsilon))$.
  Monotonicity and convexity apply before compression. The matrices
  built at the endpoints need only majorize the desired interpolated
  inverse in matrix order. Both endpoint terms use the same stored
  $Q$ in the dual quadratic expression, after which entrywise hulls
  safely enclose the convex combination of the resulting lower forms.

## Differential inequalities and endpoints

* The potential of a positive retained order is largest at the
  upper frequency while below the pole. For a negative order the
  lower frequency gives the largest potential. The first retained
  positive pole is checked strictly beyond the full mesh step before
  either accepting a cutoff or estimating a derivative. Endpoints
  of the frequency intervals are enclosed by integer division.
  Pair subdivisions have common rational endpoints and quartet
  subdivisions use the same midpoint enclosure in both children.
  In the quartet the initial enclosure of $S$ is passed by value,
  preserving the preceding certificate on both subintervals.
  The radial mesh starts at exactly $1/128$ and changes method at
  exactly $1/8$. At termination $S$ belongs to the left mesh
  endpoint and the full next box encloses it for the checks on
  $K_c$ and the worst possible $\delta$.
* In the pair, the three computed right sides are the two diagonal
  and one upper triangular entries after completing the derivative
  square. An accepted slope subtracts at least the absolute mixed
  residual from both diagonal lower bounds. In the quartet the
  implemented rectangular matrix includes the factor $N$ in $NB$.
  Differentiating $\sqrt m Y$ contributes half the logarithmic
  derivative in each ordinary coordinate and zero in the last.
  Minimizing in $u'-CY$ gives both terms linear in $C$, counted
  twice in the last diagonal as required. The weighted dominance
  test corresponds to congruence with diagonal entries
  $1,1,1,1,1/8$. Any slope change forces another full evaluation
  before accepting. There is no accumulated numerical ODE error.
* At the center the coefficients
  $\sqrt{.996(.246-1.6/128)}$ and
  $\sqrt{.9(.996)(.9(.246)-1.6/128)}$ exceed .45 and .42.
  The entire pair of endpoints at resonance uses $E\ge\pi/4$.
  The pair's least remaining factor relative to $K_c^2$ exceeds
  $.92/2.4-13(.08)/16>.3125$, and for the quartet it exceeds
  $.9(.97)/2.4-16(.03)/81>.25$. For order $-1$ the outer
  square costs at most .90 and for $-5$ at most
  $.60(.39)5/(\pi/4)<3$ in the stated units. For order seven
  the second polynomial in 19-reduced gives
  $\lambda\le.5+8.668/(9-\pi/2)<2$. Thus even the crude
  $.6(12)^2/(\pi/4)$ is below 180. The pair determinant test
  and the three successive positive quartet pivots use the correct
  indices. If $c>0$, zero shift suffices. Otherwise $b<4$ permits
  maximization over the same free complex scalar used for both
  cells, after eliminating the other three endpoint coordinates.
* The shift has probability density $m$, with the factor $1/(2\pi)$
  on action credits. Clockwise orientation gives
  $-i\,d\overline F$ in Green's formula. The trace allowance is
  below 1.683. On the first seam panel the bound on the nome by
  $A/(16g^2)$ cancels the apparent singular factor $1/A$ with
  four powers left over. Above 14 the entire cost is bounded by
  $112 e^{-14}(1/12+1/\pi^2)/(2p_0^2)<5e^{-14}$.
  The conditions on the upper endpoint include every step that
  meets the restricted interval in positive length. The first three
  stored tests plus the tail meet their claimed bounds. Summing
  all six payments gives 3.7528, below four. The fourth seam sum
  is not needed.
* The ranges for residue two and the paired odd classes cover
  [.40,.74] including .52. The low-frequency hypotheses include
  $\pi/.4>7.85$ and $(\pi/2)/.4>3.9269$. The two low odd
  comparisons agree at $R=24$ in their domain of application.
  The scalar ranges in G include .74, the zero order has vanishing
  potential, and F handles zero temporal frequency separately.
  No positive-measure endpoint gap is required anywhere in H.
  The endpoint Jacobi argument in F only needs nonnegativity.

## Independent stress run

I ran private modified copies with two successive representable
steps at every outward rounding operation. I replaced each ordinary
Fourier sum by direct interval accumulation with trigonometric radii
$1.1\cdot10^{-12}$, retaining all the original additive error
allowances as well. I used interval multiplication by seven,
increased the two quadrature radii to $1.01\cdot10^{-7}$ and
$4.01\cdot10^{-8}$, and tightened the cutoff tests to .079999
and .029999, with $K_c>9.000001$ in the quartet. Both pair runs
again passed at 93 and 104 leaves. The quartet required 1241586
accepted steps across the same 1583 leaves. The seam bounds
printed identically to eight places. This checks robustness to
wider arithmetic and a different summation method, using the same
source formulas. The verification makes no claim of portability
to arbitrary floating-point compiler settings.
