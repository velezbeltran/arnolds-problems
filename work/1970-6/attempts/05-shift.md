# [1970-6](../../../catalog/1970/1970-6.json) · Shifted hexagon Green trace

Candidate auxiliary certificate, 29 December 2026. Use the signed
hexagon convention and orbit inversion of [20-rapid](20-rapid.md),
and the unit covectors and normalized area of
[05-green](05-green.md). At $|\phi|\le.20$, $.04\le\Omega\le.33$,
take $T,\chi$ from that inversion with $m=6$ and write $P(\theta)$
for the orbit. Set
$$
 W=\sup_{h\ne0,\ \int h=0}
 \frac{|\int_0^{2\pi} h(P(\theta))e^{i\theta}\,d\theta/(2\pi)|^2}
 {V^{-1}\int |\nabla h|^2\,dx\,dy},\qquad V=8\pi^2/\sqrt3 .
$$
This squared dual norm uses the full complex space. The corresponding
squared norm with $(1/3)\int h e^{i\theta}\,dt_{\rm flow}$ in the
numerator is $(2\pi/(3\Omega))^2 W$. The certificate claims
**absolute error less than $2\cdot10^{-6}$ in $W$**, so the latter
squared norm has absolute error less than $.0055$. Restricting to
the Dirichlet complement of Fourier modes subtracts their Gram sum
as in 05-green. No index sign is asserted here.

From the repository root use C++20 with assertions enabled, signed
128-bit support and ordinary 32-bit int and 64-bit int64_t.

    clang++ -std=c++20 -O3 -Wall -Wextra -Werror \
       work/1970-6/experiments/05-shift.cpp -o /tmp/shift05
    /tmp/shift05 > /tmp/shift05.tbl


Each line gives panel endpoints $L,U$, the counts $20,20$,
then 400 samples in order $i=0,\ldots,19$, and within each $i$,
$j=0,\ldots,19$. Divide all integers except the counts by $2^{40}$.
Use the tensor interpolant of degrees 19 and 39 at the exact nodes
$$
 T_i=\frac{L+U}2+\frac{U-L}2\cos\frac{(2i+1)\pi}{40},\qquad
 \chi_j=.2\cos\frac{(2j+1)\pi}{80}
$$
and extend each row of samples evenly for $j=20,\ldots,39$.
The consumer must enclose its evaluation and inversion errors.
Panels cover $19/8\le T\le22$. Indeed by 20-rapid the physical
parameters satisfy $T\ge2.4$, $|\chi|\le.2$, and for
$T\ge22$ the speed is below $.04$ since then $p<10^{-9}$
and $|g|<10^{-8}$ in its notation. Also
$\Omega T\ge(\sqrt3/2)\cos(.2)e^{-.21\cdot.082}>.82$.

## Position and angular integration

Write $\nu=\pi/3$, $t_j=(-1)^j$, and use the decreasing primitive
$R_s$ and pulse $f_s$ of 20-rapid. In the complex lattice coordinate
of 05-green, up to translation, the position on
$r\nu\le\theta<(r+1)\nu$ is
$$
 \begin{aligned}
 p(\theta)&=C_r+\sum_{j\in\mathbb Z}
 \frac{i e^{-ij\nu}}{2\pi}\operatorname{sign}(\theta-j\nu)
                  R_{t_j}(T|\theta-j\nu|),\\
 C_r&=\frac12 e^{-i(r+1/2)\nu}
       -\frac{i\chi}{\pi}\frac{(-1)^r e^{-ir\nu}}{1+e^{i\nu}},
 \end{aligned}
$$
taking the positive sign at zero.


The jumps cancel since $2R_s(0)=\pi+2s\chi$. On differentiation,
the first physical coordinate has exactly the derivatives of (3)
in 20-rapid since $-2\sin(j\nu)/\sqrt3=c_j$. The other two
are obtained by $2\nu$ shifts, determining the curve up to a
rigid lattice symmetry and translation. Opposite sectors have
identical $\chi$ offsets. Rotation by $2\nu$ and reflection
preserve the kernel and the weight. A rotation by $\nu$ relates
$\chi$ to $-\chi$, proving the even extension also for the angular
rule since $N$ is a multiple of six.

Use the Green formula, diagonal subtraction, and angular strip
argument of 05-green, with $n=1$. The speed bound now reads
$$
                    |\nabla H(P(\theta))|\ge.45e^{-T\pi/6}.
$$
Indeed project on the nearest pulse direction. With $h$ the least
$T|\theta-j\nu|$, the leading pulse contributes at least
$.81 e^{-h}$, both neighbors have positive projection, and
the total absolute remaining contribution is below $.27e^{-h}$
by summing $2.5e^{-x}$ at distances $kT\nu\pm h$, $k\ge2$,
using $e^{-T\nu}<.082$. Multiply by $2\Omega T/\sqrt3$.
The Hamiltonian bounds in the angular strip proof use only unit
covectors and their second moments, unaffected by constant phase
shifts. The same half-width $\rho=.2\Omega$ applies. On its
edges the two sine-divided distances still have moduli between
$.05|\nabla H|/((4\pi/\sqrt3)2.1)$ and $.74/\rho$. Thus $34$
bounds the absolute real part of the regularized kernel including
the nonsingular series.


With $150T\le N\le3312$ as checked, the angular error in $W$ is
at most $8(4\pi/\sqrt3)34\cosh(\rho)/(e^{N\rho}-1)<5\cdot10^{-8}$.
For the first of the two angle indices keep $0,\ldots,N/6$
with endpoints half-weight. The second keeps the full circle.
The generic parameter rectangle need not correspond everywhere
to physical orbits. Only the target point uses this angular
error. Parameter interpolation applies to the discrete sum
defined by the profile itself.

## Two-variable interpolation

For each panel fix $t=(L+U)/2$ and the program's angular rule.
Set $T=t(1+z)$ and consider $|z|\le.04$, $|\chi|\le.25$.
For any pair of samples choose the lattice translate at $t,0$
used in the function named certify. It reduces the real
difference to a vector of norm at most $.664$. Write $a$ for
this translated chord at variable parameters. On the diagonal
use $a=p'(\theta)/t$. For each angle let $h=\min_j x_j$ with
$x_j=t|\theta-j\nu|$. Use the smaller of the two $h$ as $h_0$
if the translated half-lattice vertices coincide at $\chi=0$,
zero otherwise. In the first case their offsets also coincide.
On the diagonal use the single $h$.

### Weighted Taylor test

Expand $a$ and $e^{h_0 z}a$ through weight ten, counting
$z$ with weight two and $\chi$ with weight one. The omitted
terms in either complex coordinate (the physical coordinate
or its reflection, both analytically continued) have modulus
below $.00016e^{-h_0}$ for the scaled expression and $.00016$
for the unscaled one.


Indeed dilate $(z,\chi)$ to $(\lambda^2z,\lambda\chi)$ for
$|\lambda|\le3.25$. In the resulting expression
$X=x(1+\lambda^2z)$ has $|\Im X|\le\Re X$.
Thus $|\cosh X|\ge1$ by the squared modulus and also
$|\cosh X|\ge e^{\Re X}/3$ by using $\sinh(\Re X)$ for
$\Re X>\log3$. As $|\lambda\chi|\le.8125$,
$$
             |f_s(X)|,\ |R_s(X)|\le43 e^{-\Re X}
$$
by the bounds for cosine and sine and integration along the
positive horizontal ray for the primitive. This integral gives
a holomorphic determination throughout. The displacement series
after scaling is bounded by
$$
 e^{-h_0}\frac{43}{2\pi}\frac{2}{1-e^{-.5775t\nu}}
 <18.1e^{-h_0}.
$$
For the diagonal allow a further factor 1.423. When $h_0=0$
the difference of translated base vertices is below 2.1
as in 05-green, and each offset has modulus at most
$.8125/(\pi\sqrt3)$. Hence $44e^{-h_0}$ suffices in all
scaled cases, with 44 for the unscaled cases. Cauchy's
estimate gives the claim by $44\cdot3.25^{-11}/(1-1/3.25)$.

The test uses variables $z=.04u$, $\chi=.25v$. For the pulse
with sign $+$ let $A=e^{-x(1+z)}$, $D_0=1+A^2-2A\sin\chi$.
The code uses formal power series division for
$$
 f_+=2A\cos\chi/D_0,\qquad
 \partial_\chi R_+=(2A^2-2A\sin\chi)/D_0,\qquad
 \partial_z R_+=-xf_+ .
$$


The diagonal uses $(1+z)f_+$, and the minus pulse negates odd
columns in $v$. The test sums absolute values over both real
components of all nonconstant scaled coefficients after multiplying
by the exponential. It includes $.00035 e^{-h_0}$ for remainder
and rounding. As detailed below, the checks imply
$$
 |a(0,0)|>.003 e^{-h_0},\qquad
 |e^{h_0 z}a(z,\chi)-a(0,0)|<.98|a(0,0)|
$$
for each analytic coordinate. Off the diagonal the unscaled
movement is less than $.311$, giving modulus below $.975$.
Thus the logs have no zeros and the Green series converges on the
whole polydisk. Real lattice choices in evaluating a sample need
not be those used in the test because the true Green kernel is
periodic. Using $h_0\le22\pi/6$, the lower bound
$.02\cdot.003e^{-1.04h_0}$, the sine denominator between $4/N$
and 2 off diagonal, and the diagonal multiplier $t$, bounds the
absolute real part of the continued discrete mean by 400 after
normalization and correction. Here use $|c_j|\le1.2/j$ from
05-green and $\sum .975^{6j}/j<2$.

Bernstein ellipse parameters 3.7 and 2 for the two intervals
fit the polydisk since $(U-L)/(U+L)\le1/51$. By the real-part
Fourier and aliasing estimates in 05-green, and interpolating in
$T$ after $\chi$, the tensor error on exact samples is below
$$
 8\cdot400\big(3.7^{-19}/2.7+\sqrt{39}\,2^{-39}\big)
 <6\cdot10^{-8}.
$$
The first-kind norm bounds are $\sqrt{39}$ and $\sqrt{79}$ by
orthogonality as in that note. Thus an absolute node error of
$3\cdot10^{-8}$ suffices for the overall claim.


## Arithmetic details

The dyadic type F, the constants, conversions and fixed-point
multiplication are those of [05-green-integer](05-green-integer.md).
In particular each F operation has relative error below
$4\cdot10^{-18}$ and the basic constants have absolute errors
below $3\cdot10^{-18}$. The comparisons of stored numbers are
exact. Exponents have checked bounds. Indices in the angle and
coefficient loops are below $10^6$ in absolute value including
angle differences, and the panel endpoints multiplied by 104 fit
in 64 bits. The sizes in the fixed-point inner loop obey the
same bounds as in 05-green-integer: the unscaled displacement
now includes the linear offset, whose modulus is below .04,
but still has each component below one by the geometric tails
($R_s(x)\le2.5e^{-x}$ at the real nodes). The scaled displacements
are checked componentwise as before. When the folded integer
vertex labels agree, the sector indices agree modulo three, so
the linear offsets cancel identically. This follows directly
from the three distinct half-lattice classes in the two arrays
of integers. Consequently their omission in the scaled subtraction
is exact.

### Scalar and node errors

The cosine arguments before folding have error less than
$2\cdot10^{-16}$ for the rational multiples of $\pi$ in the
rules. The polynomial has degree 26 with truncation below
$1.58^{28}/28!$, absolute monomial sum below 2.6, and fewer
than 60 rounding factors per monomial. Including folding,
the absolute error is below $10^{-15}$. Thus the parameter
error in $T$ is relative below $5\cdot10^{-17}$ by the small
relative panel half-width. In $\chi$ it is absolute below
$3\cdot10^{-16}$, and its computed cosine and sine have
absolute errors below $2\cdot10^{-15}$. All retained x values
and h values have absolute errors below $7\cdot10^{-15}$,
using integer differences before multiplying by the angular
step.


In ex the residual error beyond x is at most $10^{-15}$ by
the bound on log two and the product by an integer below 114.
The residual is below .694 in absolute value. The Taylor tail
is below $2(.694)^{19}/19!$ and the absolute term sum below
two. This gives relative error below $1.2\cdot10^{-14}$ including
the input. In at the reduced argument is at most .421 in modulus
(including the upper end $1/(1-.2)$ before reduction). The
alternating remainder is bounded by $|x|^{45}/45$ in that
argument. Fewer than 80 factors per monomial suffice, with
absolute term sum below $|x|/(1-.421^2)$.

For series use $A=e^{-x}$ real. The arguments of the arctangent
are $A\cos\chi/(1\mp A\sin\chi)$, with denominator at least .8.
The pulse denominator is at least .96, with error below
$3.5\cdot10^{-14}$. Direct substitution and the Lipschitz
bound one on arctangent give absolute errors below
$1.6\cdot10^{-13}A$ in both scalar profiles. The sum of
$e^{-x}$ is at most $2e^{-h}/(1-.084)$. The omitted series
has $x-h>32$ (also for the indices outside the two loop ends)
and its two geometric tails sum to less than $3\cdot10^{-14}e^{-h}$.
Including direction constants and accumulation, the stored
relative-to-vertex position and angular derivative divided by
$T$ have Euclidean error below $2\cdot10^{-13}e^{-h}$.
The separate linear offset costs at most $10^{-15}$ unscaled.
Thus the squared-distance input to singular, interpreted as
a norm before squaring, has absolute error below $10^{-12}$
even in scaled units, using $2^s e^{-h}<2.001$ at the
chosen common scale.


### Inner loop

As in 05-green-integer, the checked squared norm exceeds
$10^{-6}$ after conversion to the common scale. The two squares
cost less than $2/2^{60}$, so the error of minus half its
logarithm is below $1.1\cdot10^{-9}$. Here both log routines
retain odd powers through 15 in the normalized argument of
absolute value below .201, with tail at most
$2(.201)^{17}/(17(1-.201^2))$. The same shift and integer
range proof works, including the checked exponent in lg.
The sine log off diagonal has error below $4\cdot10^{-10}$
since $1-\cos(2\pi/N)>1.79\cdot10^{-6}$ by the quartic
Taylor bound. The diagonal log error is below $10^{-10}$
using the derivative norm check.

For the lattice coefficients apply the Python calculation
in 05-green through shell 128 with indices 1 through 10,
replacing the integer multiplier by $2^{64}$ and shifting
the sums right by four bits to get the table ca.
The floor losses in the sum are below $4\cdot10^{-15}$
in coefficient units, with shell tail below
$(4/3)^3/(4\cdot128^4)<2.21\cdot10^{-9}$.
At the actual node arguments, $|p|^6<.086$ by the squared
norm check in regularTerm. Thus the full coefficient error,
including orders above ten, costs below $2.3\cdot10^{-10}$.
The ten-stage Horner calculation has the same bounded
components and fixed-point errors as the seven-stage one
in 05-green-integer. The displacement error before scaling
is below $10^{-12}$ and the real regular part has gradient
norm below 6 on this disk, by summing the differentiated
series. Hence the total regular error is below $3\cdot10^{-10}$.


The off-diagonal summands before angular weighting have modulus
below 40 by the same bounds and $s\le18$ from $h\le22\pi/6$.
The signed 128-bit row sum has magnitude below
$3312\cdot41\cdot2^{56}$ and is checked against $2^{80}$
before conversion. The cosine error, fixed-point products,
truncation by 16 bits per row and F accumulation together
cost below $10^{-11}$ in the mean before normalization.
Indeed there are fewer than 560 terms in the F sum, with
partial sums bounded by the number of terms times $41N$.
Thus including the final normalization $4\pi/\sqrt3$
and rounding to $2^{-40}$ the node error is below
$3\cdot10^{-8}$.

### Rounding the Taylor test

Use the coefficient one-norm on the truncated algebra with
weights already included. This is submultiplicative. Write
$\eta=e^{-.96x}$. The arrays for $A,A^2$ have norms at most
$\eta,\eta^2$, and the sine and cosine norms are below .253
and 1.032. The denominator has nonconstant norm at most
$$
 e^{-1.92x}-e^{-2x}+.506e^{-.96x}<.53
$$
by bounding the difference by $.08xe^{-1.92x}$. The constant
is at least one. Thus the inverse norm is below 2.2 and the
pulse and $\chi$-derivative arrays before multiplying by
$1+z$ have norms below $6\eta$.


The four elementary arrays have absolute norm errors below
$5\cdot10^{-14}$ times their displayed majorants, by the
scalar bounds and fewer than 50 further arithmetic factors.
Thus the denominator and numerators have errors below
$10^{-12}\eta$ by multiplication. In the formal division each
coefficient equation uses fewer than 100 arithmetic steps.
For a computed quotient of norm $Y$, the residual in the
exact equation has norm at most
$$
 10^{-12}\eta(1+Y)+10^{-15}(3\eta+3Y),
$$
by expanding the computed convolutions and the last division
against the stored constant. Multiplying by the exact inverse
bounds $Y$ by $7\eta$ and the absolute error by
$3\cdot10^{-11}\eta$. The integration for the primitive costs
at most a further factor four in this error by $.04x<3.1$.
The primitive constant and the final derivative multiplier are
covered by the same bound $2\cdot10^{-10}\eta$.

After summation over the directions the absolute coefficient
norm error per position or derivative is below $10^{-8}e^{-h}$.
Indeed $\sum\eta\le2e^{-.96h}/(1-e^{-.96t\nu})<4e^{-h}$.
Terms omitted by the index or argument cutoffs in germs have
$x>69$, with total error below $10^{-18}e^{-h}$ using the
same geometric sum with the additional bound $10(1+x)$ on
the primitive factor. Include the offset as an absolute
error below $10^{-15}$, still covered since $h<12$.
The exponential used for scaling has coefficient norm
below 1.62 and its coefficients have error below $10^{-12}$
in norm. At most 36 terms, each with at most six products
per component in the scaling, are summed in the final tests.


Consequently all Taylor norm and movement errors including
the scaled constant are below $10^{-5}e^{-h_0}$ (use 1
instead of this exponential for the unscaled test). In
particular when the scaled test uses $h_0>0$, the vertex
offsets cancel and each individual displacement has coefficient
norm below $100e^{-h_0}$ by the preceding majorants. The
gap between .00016 and .00035 in the tail allowance suffices.
The squared tests for the constant term use nonnegative
squares, and the norm margin between $\sqrt{.94}$ and .98
at initial norm at least $.003e^{-h_0}$ covers these same
errors. This completes the error accounting conditional on
the finite run.

