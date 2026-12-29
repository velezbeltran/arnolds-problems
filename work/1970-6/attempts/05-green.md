# [1970-6](../../../catalog/1970/1970-6.json) · Hexagonal resonance traces by regularized Green integration

29 December 2026 UTC. **Candidate auxiliary certificate.** I give a
two-output interpolation table for the full Dirichlet dual norms of the
first two angular traces on the regular hexagon. The table does not
itself determine the sign of the index. The proposed use is to subtract
a retained Fourier Gram sum before using the trace on the omitted
frequencies. Only that subtraction and further estimates can turn this
into an index test.

## Statement and use

Use the basic torus with unit phase covectors at mutual angles
$2\pi/3$, physical area $V=8\pi^2/\sqrt3$, normalized measure,
$H=\sum\cos u_j$, and the regular hexagonal trajectories of
[17-deltoid](17-deltoid.md). For a trajectory $P(\theta)$ with
$\dot\theta=\Omega>0$ and period $2\pi$ in the angle, put
\[
 T=\frac{\pi}{2\tau}
 =\frac{3K(m)}{K(1-m)},\qquad
 W_n=\sup_{h\ne0,\ \int h=0}
 \frac{|\int_0^{2\pi} h(P(\theta))e^{in\theta}\,d\theta/(2\pi)|^2}
      {V^{-1}\int |\nabla h|^2\,dx\,dy},\quad n=1,2 .
\]
Here $\tau$ is the hexagon parameter in [20-position](20-position.md),
$m$ the deltoid parameter, and $h$ is complex in $H^1$ on the torus.
The supremum is unchanged by restriction to the rotation character of
the trace, since averaging onto that character preserves the
functional and is a Dirichlet contraction. On an orthogonal
complement of retained Fourier modes one subtracts the sum of squared
traces on those unit $L^2$ modes divided by their eigenvalues.
These statements use the full complex characters. A real subspace
can use the resulting upper bound if it has the same exclusions.

Build [05-green.cpp](../experiments/05-green.cpp) with assertions
enabled, IEEE binary64 arithmetic, round to nearest, and no fast
math, excess precision, or fused multiply-add contraction. For example
from the root, using a temporary directory,

    clang++ -std=c++20 -O3 -ffp-contract=off -Wall -Wextra -Werror \
      -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/05-green.cpp -o /tmp/green-05
    /tmp/green-05 > /tmp/green-05.txt

The default range for $T$ is $[19/8,58]$. Adding an argument extends
it to $116$. Divide **every** output integer by $2^{40}$. The first
two columns are the endpoints $L,U$ of a closed panel. The next
18 are data for $W_1$, the last 18 for $W_2$, in each case at
\[
 T_j=\frac{L+U}{2}+\frac{U-L}{2}\cos\frac{(2j+1)\pi}{36},
 \qquad j=0,\ldots,17.
\]
The degree-at-most-17 interpolant on each panel has proposed
**absolute error below $0.0001$** throughout, including the ends.
Use the exact nodes and data in this statement. A consumer needs
to enclose its own evaluation and the conversion from frequency.

## The Green formula

Write $p=(x+iy)/(4\pi/\sqrt3)$ in lattice units. The lattice is
$\Lambda=\mathbb Z i+\mathbb Z(\sqrt3/2+i/2)$ and its area is
$\sqrt3/2$. Up to an irrelevant additive constant the Green kernel
for normalized physical measure is $V/(2\pi)$ times
\[
 F(p)=-\log|p|+\frac{\pi}{\sqrt3}|p|^2+
 \sum_{j\ge1}c_j\Re(p^{6j}),\qquad
 c_j=\frac1{6j}\sum_{0\ne\lambda\in\Lambda}\lambda^{-6j},
 \qquad |p|<1 .
\]
To see this, start with the mean-zero inverse Laplacian on the
torus. The kernel after removing $V/(2\pi)$ has singularity
$-\log|p|$, Laplacian $4\pi/\sqrt3$ off the lattice, and is
invariant under conjugation and sixty-degree rotations. After
removing the quadratic, the remainder off the poles is harmonic.
Its pure third complex derivative agrees with that of the logarithm
sum over lattice translates, since the differentiated series
converges absolutely and locally uniformly off the lattice. Indeed
the difference is entire and periodic, hence constant, and odd
under inversion. Taylor expansion in the unit disk and rotation
invariance remove the remaining linear and harmonic quadratic
ambiguities. Conjugation makes all the coefficients real.

A smooth closed regular orbit has a bounded trace functional on
$H^1$. The squared dual norm is the pairing of the weighted curve
measure with its Green potential, by the Hilbert space identity or
the Fourier series of the inverse. This equals the ordinary double
integral of the kernel with weight $\cos(n(\theta-\varphi))$ and
two normalized angular measures. Indeed the imaginary part cancels
by symmetry. One can mollify the curve first in $H^{-1}$.
The averaged logarithm at displacement $d$ is bounded by a constant
plus $|\log d|$ near zero, by scaling at $d$ below twice the
mollifier radius and direct comparison elsewhere. This is integrable
on the product since the orbit is embedded and regular.

Write $p(\theta)$ for the normalized position. Replace $F$ by
\[
 A(\theta,\varphi)=F(p(\theta)-p(\varphi))
       +\log|2\sin((\theta-\varphi)/2)|.
\]
Use any lattice translate of the difference of norm less than one,
so long as it is the translate with the lattice singularity at zero.
On the diagonal the value is $-\log|p'(\theta)|$. The correction
adds back $1/(2n)$ to the weighted mean before multiplication by
$4\pi/\sqrt3$, by the elementary Fourier series for the logarithm
obtained from $-\log(1-z)$ by radial limits.

## Coordinates stable near the corners

Put $\nu=\pi/3$. In the convention of 20-position, with angle
zero at the maximum of the first phase, that position formula gives
\[
 p'(\theta)=-\frac i{2\pi}T\sum_{j\in\mathbb Z}
   e^{-ij\nu}\operatorname{sech}(T(\theta-j\nu)).
\]
Indeed the Fourier series of the sum has only orders $1\bmod6$
in the $e^{-in\theta}$ convention and there the coefficient is
$3\operatorname{sech}(n\pi/(2T))/T$. This follows by unfolding
the six translates and using the Fourier transform
$\pi\operatorname{sech}(\pi\xi/2)$ of $\operatorname{sech}$.
The latter follows by shifting the integration contour by $i\pi$
and taking the residue at $i\pi/2$. The prefactor agrees with
$4\sin(n\pi/3)=2\sqrt3$ in physical units.

On $r\nu\le\theta<(r+1)\nu$, here using $r$ only as a sector
index, put $v_j=i e^{-ij\nu}/(2\pi)$,
$x_j=T|\theta-j\nu|$, and $g(x)=2\arctan(e^{-x})$. Then
\[
 p(\theta)=\tfrac12 e^{-i(r+1/2)\nu}+
 \sum_{j\in\mathbb Z} v_j\operatorname{sgn}(\theta-j\nu)g(x_j),
\]
taking the sign positive at zero. Differentiate inside each sector.
At the endpoints the jump from $2g(0)=\pi$ cancels the corner
step. The constant follows by equivariance under $\theta\mapsto
\theta+\nu$. In particular the vertices should be kept separately
as half-lattice points. At opposite visits to a saddle the
displacements are tiny even though the two unwrapped positions
are far apart.

Two useful bounds for the present $T$ range are
\[
 \Omega T\ge\sqrt3/2,\qquad
 v=|\nabla H(P(\theta))|\ge.75\exp(-\pi T/6).
\]
For the first, restore $r=\sqrt{2H+3}$. Then
$m=(3-r)^3(1+r)/(16r^3)$,
$T=3\operatorname{AGM}(1,\sqrt m)/\operatorname{AGM}(1,\sqrt{1-m})$
and $\Omega T=(\sqrt3/2)r^{3/2}\operatorname{AGM}(1,\sqrt m)$.
The displayed $T$ decreases with $r$ and at $r=3/2$ is less
than $19/8$ by the first arithmetic and geometric means. On
$[1,3/2]$ one has $r^6m\ge1$ by logarithmic differentiation,
so the geometric mean proves the bound. Also $\Omega\le1.5$
from 17-deltoid, or directly from its formula and $r\le3$.

For the speed project $p'$ on its nearest summand direction. Write
$h=\min_j x_j\le\pi T/6$, $q=e^{-T\nu}<.084$. The immediate
neighbors have positive projection. The remaining terms relative
to $\operatorname{sech} h$ have total absolute size at most
$2q(1+q)/(1-q)<.20$, by comparing the two geometric tails at
distances $kT\nu\pm h$, $k\ge2$. Multiply by
$(4\pi/\sqrt3)\Omega$ to obtain the claimed lower bound.

## Angular error without a small-distance denominator

Only **one** angle at a time needs complexification. I obtain a
strip of half-width $\rho=.2\Omega$ even at near encounters on
the torus. Keep the other point real. In physical coordinates
the complex flow from a real point $X$ has velocity $J\nabla H$
of initial norm $v\le2$, by maximizing the signed sum of the
three unit covectors over coefficients in $[-1,1]$. The real
Hessian has norm at most $3/2$ since the sum of the covector
squares is $(3/2)I$. On a complex ball of radius $.55$ the norm
is at most $(3/2)\cosh(.55)<1.8$ by the same factorization.
Hence in time $i\sigma$, $|\sigma|\le.2$, the displacement is
at most $v(e^{1.8|\sigma|}-1)/1.8<.55$. The same estimate on
radial paths gives analytic continuation, by the local holomorphic
ODE and the strict ball bound.

Project its two coordinates to either $X_1+iX_2$ or $X_1-iX_2$,
identifying the latter with the reflected plane. In the original
real plane this gives a displacement
\[
 \pm\sigma\nabla H(X)+E,\qquad |E|\le.30|\sigma|v,
\]
since the projection norm is $\sqrt2$ and the exponential bound
for the remainder omits the linear term. The new real point has
Hamiltonian difference from $X$ at least
$(.70-.75\cdot.2\cdot1.3^2)|\sigma|v^2>.44|\sigma|v^2$
by Taylor. Its distance from **any** real same-level point is
at least $.25|\sigma|v$. Otherwise the gradient on the connecting
segment is bounded by $(1+1.5\cdot.2\cdot1.55)v$, contradicting
the last inequality by integration.

At the base real angle reduce the difference modulo the lattice
to norm at most $\sqrt7/4$ by rounding first its horizontal
coordinate in steps $\sqrt3/2$ and then its vertical one in
unit steps. Each complexified coordinate of the difference
(the continuation of $p$ or $\bar p$) has modulus below $.74$
throughout the vertical continuation. Indeed the extra
displacement in lattice units is at most $.52/(4\pi/\sqrt3)$.
Both are nonzero off the real axis by the level estimate. The
real diagonal zeros cancel on dividing each by
$2\sin((\theta-\varphi)/2)$. Thus the symmetrized logarithm
and lattice series give an analytic continuation of $A$ throughout
this strip. Local choices glue by the real identity and analytic
continuation along each vertical segment, and are periodic.

On the edges, each coordinate divided by the sine factor has
modulus between $.05v/((4\pi/\sqrt3)2.1)$ and $.74/(.2\Omega)$.
Together with the speed bound and $T\le116$, the absolute logarithm
of this modulus is below 67. In the analytic continuation the
quadratic is the product of the two coordinates times $\pi/\sqrt3$
and the harmonic terms use the half sum of their powers. Using
$|c_j|\le1.2/j$ as checked below, this gives $|\Re A|\le72$.

For a real periodic analytic function with such a real-part bound,
the $k$-th Fourier coefficient is bounded by
$72/\cosh(k\rho)$, since taking the real part on the strip edge
multiplies the coefficient by $\cosh(k\rho)$. Multiplication by
the angular cosine shifts by $\pm n$ and averages. Summing the
aliases and applying the one-variable rule successively in the
two angles, the total error including normalization is at most
\[
 \frac{8(4\pi/\sqrt3)72\cosh(n\rho)}{e^{N\rho}-1}<.000038
\]
for $N\ge108T$. The program uses a multiple of twelve. Simultaneous
rotation and reflection reduce the first index to $0,\ldots,N/12$
with endpoint half weights, the second still sampling the whole
circle. The same symmetries preserve the lattice, kernel and
difference cosine.

## Interpolation on a panel

Fix the angular rule at its panel size and set $T=t(1+z)$,
where $t=(L+U)/2$. All tests of Taylor coefficients are at this
center. For any sample use $x_j,h$ there. The position minus its
half-lattice vertex, multiplied by $e^{h_0z}$ for $0\le h_0\le h$,
has norm below 1.65 on $|z|\le.55$ for either complex coordinate.
Indeed for $X=x(1+z)$ with $x\ge0$,
\[
 |g(X)|,|\operatorname{sech}X|\le3.4 e^{-\Re X}.
\]
For $x<1$ the denominator $1+u^2 e^{-2X}$ has real part at
least one for $0\le u\le1$. Otherwise its modulus is at least
$1-e^{-.9}$. Apply this also to the integral
$g(X)=2e^{-X}\int_0^1(1+u^2e^{-2X})^{-1}\,du$.
Summing the two tails gives the stronger position bound
\[
 e^{-h_0}\frac{3.4}{2\pi}\frac{2}{1-e^{-.45t\nu}}
 <1.65 e^{-h_0}.
\]
The angular derivative divided by the fixed $t$ has the same
bound times 1.55 because of its factor $1+z$.

At each off-diagonal pair choose the translate used by the program
at the center. For a chord with the two translated vertices equal
take $h_0$ to be the lesser $h$, otherwise zero. In the latter case
the difference of translated vertices is below 2.1 in norm, by the
folded chord bound $.665$ and the real displacement estimate
$2/(\pi(1-e^{-t\nu}))$ at each end. Thus the chord times
$e^{h_0z}$ is bounded on the larger disk by $6e^{-h_0}$. On the
diagonal instead use $p'/t$ and its single $h$. Cauchy's estimate
bounds the Taylor remainder beyond degree two for $|z|\le.04$ by
\[
 6e^{-h_0}(.04/.55)^3/(1-.04/.55)<.0025 e^{-h_0}.
\]
The program stores the ordinary Taylor coefficients of degrees
zero through two as `p,p1,p2` and `d,d1,d2`. For a position
summand the scalar factors are $g(x),-x\operatorname{sech}x$,
$x^2\tanh x\operatorname{sech}x/2$. For the derivative they are
$\operatorname{sech}x$ times $1,1-u,u^2-x^2/2-u$ with
$u=x\tanh x$.

For unscaled coefficients $a,b,c$, `verify` bounds the changes
using $b+h_0a$ and $c+h_0b+h_0^2a/2$. The one-norm of a vector
bounds the modulus of either complex coordinate. With the
roundoff allowances below, the initial modulus exceeds
$.003e^{-h_0}$ and the change of the scaled expression is less
than $.71$ times the initial modulus. The unscaled chord stays
below $.85$ by the separate change test with $h_0=0$.
Consequently neither logarithm encounters a zero on $|z|\le.04$.
Their arguments in modulus are bounded below by
$.29\cdot.003 e^{-1.04h_0}$ before the sine division, with
$h_0\le116\pi/6$. The diagonal includes the fixed factor $t$
and the nonconstant sine factors are between $4/N$ and 2 in
absolute value. Thus the absolute real part of the discrete
mean after normalization and correction is below 700, including
the quadratic and lattice series.

The Bernstein ellipse of parameter 3.7 for the panel lies in
this disk, since $(U-L)/(U+L)\le1/51$ and
$(3.7+1/3.7)/102<.04$. Applying the real-part Fourier estimate to
the cosine parametrization of the panel gives Chebyshev
coefficients bounded by $4\cdot700\cdot3.7^{-k}$ for $k>0$.
Interpolation at the 18 first-kind nodes leaves the lower
degrees intact and aliases each higher cosine to a signed lower
one or zero, by the node formula. Thus the interpolation error
for the discrete mean is at most
$8\cdot700\cdot3.7^{-17}/2.7<.0000005$.
Perturbing every node datum by at most $e$ costs less than
$6e$ on the interval. Indeed the discrete orthonormal basis
$1,\sqrt2\cos(k\theta)$ for orders 1 through 17 has evaluation
vector norm at most $\sqrt{35}$, and the root mean square of the
errors is at most $e$.

## Lattice constants

In the basis $i,i e^{-i\pi/3}$ the shell
$k=\max(|a|,|b|,|a+b|)$ has $6k$ points of norm at least
$k\sqrt3/2$. Shell one has norm one. Thus for all $j\ge1$,
\[
 |c_j|\le\frac1j\left(1+(4/3)^3\sum_{k\ge2}k^{-5}\right)<1.2/j,
\]
by summing the first term and bounding the rest by the integral
from two. The tail in any $c_j$ past shell 64 is bounded by
$(4/3)^3/(4\cdot64^4)<3.6\cdot10^{-8}$. The following Python
code reproduces `cc` by multiplication in the basis
$1,e^{i\pi/3}$. Each division loses less than $10^{-16}$,
over fewer than 13000 points.

    def prod(z, w):
        a, b = z
        c, d = w
        return a*c-b*d, a*d+b*c+b*d

    s = [0]*8
    for a in range(-64,65):
        for b in range(-64,65):
            if (a,b)==(0,0) or abs(a+b)>64:
                continue
            z = (1,0)
            for _ in range(6):
                z = prod(z,(a,b))
            h = (1,0)
            K = (a*a+a*b+b*b)**6
            for j in range(1,8):
                h = prod(h,z)
                s[j] += (-1)**j*10**16*(2*h[0]+h[1])//(12*j*K**j)
    print([v/10**16 for v in s])

At sampled real chords $|p|<.665$ the error from these constants
and omission of orders $j\ge8$ combined is below $10^{-8}$
by the geometric series with ratio $.665^6$.

## Arithmetic audit for the proposed certificate

Use the specified binary64 operations and standard binary64 bit
layout. No transcendental library calls are used. Below, the unit
roundoff is bounded by $1.12\cdot10^{-16}$. The constants for $\pi$,
$\sqrt3$ and $\log2$ have absolute errors under $5\cdot10^{-16}$,
for example by the Machin arctangent formula, squaring and the
series $2\operatorname{atanh}(1/3)$. Products of $k$ rounding
factors for $k\le 20000$ have relative error below
$1.13k\cdot10^{-16}$. In bounding an evaluated polynomial one
may apply this to each monomial separately and sum absolute
errors. Tiny subnormal errors, if any, may be bounded absolutely
by $10^{-300}$ per operation with no effect at the stated margins.

* Panel endpoints and midpoints are exact dyadics. The cosine
  polynomial in `cs` has argument at most $1.571$ after folding,
  with reduction and input error under $10^{-14}$ for the stated
  multiples of $\pi$. Its degree-26 truncation error is less
  than $1.571^{28}/28!$. Its absolute monomial sum is below
  2.6 and there are fewer than 60 rounding factors per monomial.
  Thus the cosine error is below $4\cdot10^{-14}$. The additive
  perturbation to the calculation of a node has relative size
  below $2\cdot10^{-15}$ in $T$ since its cosine multiplies the
  panel half-width. The center calculation is exact. In particular
  all retained $x$ and $h$ in `series` have absolute errors below
  $4\cdot10^{-13}$, since they are at most 113 and the integer
  angle differences are formed before scaling.
* For `ex`, the chosen integer is used consistently in the
  binary power and residual. Its residual argument is below
  $.694$ in modulus and has rounding error less than $1.2\cdot10^{-13}$
  before accounting for the input error. The Taylor error is below
  $2(.694)^{19}/19!$ and the absolute term sum below 2. Including
  the input gives relative error below $7\cdot10^{-13}$ for
  $e^{-x}$ and $e^{-h}$. In `at` the reduced argument is at most
  $.421$ in modulus, and the alternating error below
  $.421^{45}/45$. Its size relative to a small input is controlled
  by retaining the leading factor. With the addition formula near
  one, either selection at the switch works. Fewer than 80 factors
  multiply an individual term, and the reduced absolute monomial
  sum is bounded by the argument magnitude divided by
  $1-.421^2$. The result for $2\arctan(e^{-x})$ has absolute error
  below $2\cdot10^{-12}e^{-x}$ including the input by Lipschitz
  continuity of arctangent. Direct substitution in
  $2a/(1+a^2),(1-a^2)/(1+a^2)$ gives absolute errors below
  $4\cdot10^{-12}e^{-x}$ and $4\cdot10^{-12}$ for the two
  hyperbolic functions, respectively.
* The sum of $e^{-x_j}$ is at most $2e^{-h}/(1-e^{-t\nu})$
  at the center and the analogous bound holds at each node.
  Omitted terms have either $x_j>111.9$ or $x_j-h>75$ by the
  index limits. After multiplying by $e^h$ their aggregate cost
  even with factors $1+x_j^2$ is less than $10^{-15}$ by the
  two geometric tails ($h<61$). Hence the absolute errors in
  `p,d` are below $6\cdot10^{-12}e^{-h}$ in Euclidean norm.
  For the first two nonconstant coefficients, direct substitution
  with $x\le113$ gives the looser common bound
  $10^{-6}e^{-h}$, allowing absolute error
  $3\cdot10^{-11}(1+x^2)e^{-x}$ per scalar factor before the
  $1/(2\pi)$ multiplier. Here one can expand $u^2$ using
  $|\tanh x|\le1$, so cancellation in the second coefficient
  requires no relative bound. The sharper first-coefficient
  bound $10^{-8}e^{-h}$ follows in the same way with $1+x$.
  There are at most 66 summands.
* The rounding to a lattice translate in `chord` need not choose
  the same integer as exact nearest rounding. Treat the returned
  integers as exact choices. The remaining vertex coordinates
  vanish exactly when `same` holds. Thus chord error is below
  $2\cdot10^{-11}e^{-h_0}$, including the chart translation.
  In the center tests the errors just obtained, $h_0<61$, and the
  two Taylor product formulas bound the error in the weighted
  change estimate by $10^{-6}e^{-h_0}$. In particular the
  difference between the Cauchy allowance $.0025$ and the
  programmed $.0026$ absorbs it. Squared comparisons use sums
  of nonnegative squares and the initial computed norm exceeds
  $.00316e^{-h_0}$. This justifies the relaxed center inequalities
  used above, without requiring a strict comparison between
  exactly rounded versions of close quantities.
* In the real data calculations, the computed off-diagonal norm
  exceeds $.001 e^{-h_0}$, so its relative error is below
  $2.1\cdot10^{-8}$. The diagonal speed uses the analogous
  explicit guard in the code. The polynomial in `regularTerm`
  has numerical error below $2\cdot10^{-9}$ in addition to its
  analytical truncation and coefficient errors. For example,
  the cubic and sixth-power formulas on $|p|<.665$ contribute
  less than $10^{-10}$ error in the sixth power by
  $6(.665)^5$ times the input error plus $10^{-13}$ for the
  short products. The Horner multipliers have norm below $.087$,
  the intermediate values have norm below two, and the per-step
  floating rounding error is below $10^{-14}$. Summing the
  geometric majorant gives the stated allowance.
* In `lg` the exact binary exponent split leaves a mantissa in
  $[.75,1.5]$. With $|a|\le.2$, the odd series remainder is
  below $2(.2)^{13}/(13(1-.2^2))$. The bit exponent is under
  267 in absolute value on the asserted range and the rounding
  error below $10^{-12}$, so total absolute error at fixed input
  is below $2\cdot10^{-10}$. The sine logarithm based on
  $2(1-\cos)$ uses $1-\cos(2\pi/N)\ge8/N^2$ and $N\le12600$.
  Hence even using the full cosine error above contributes less
  than $4.1\cdot10^{-7}$ to this half logarithm. Combined with
  the norm and polynomial estimates, each weighted term has
  absolute error below $5\cdot10^{-7}$. The double angle cosine
  costs at most $2\cdot10^{-13}$ times a kernel bounded by 100
  in absolute value. Summing with at most $N+N/12+10$ rounding
  factors per term, normalizing and rounding to the printed
  dyadic grid gives node error below $4\cdot10^{-6}$.
* All integer angle indices fit signed 32 bits, as does $N^2$.
  The unsigned endpoint products are bounded by
  $104\cdot116\cdot 2^{40}$, and the guarded output conversion
  lies in range. The positive normal binary64 guards on `lg`
  precede bit extraction. Power-of-two construction in `ex`
  has a strictly positive normal exponent field.

The three absolute errors are thus bounded by $.000038$ for the
angular integral, $.0000005$ for polynomial interpolation and
$6\cdot.000004$ for data perturbation. Their sum is below the
advertised allowance. I ran the extended checker with Apple Clang
16, C++20, the flags above and undefined-behavior sanitization.
It produced 100 panels without diagnostics. SHA-256 for the first
82 default panels was
`d96c025f612237f125ae874f9d2380d7f9acada593fa392fae6a365d5fccbef5`.
For all 100 panels it was
`0d906e7105688ffb84bdff1a23d0ed1f4b66458da9486f7555a5c234f5900f4d`.
The proof uses the numerical allowances, not agreement of the
last printed bits on every compiler.
