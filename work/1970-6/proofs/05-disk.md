# Independent review of the six-coordinate disk estimate for 1970-6

29 December 2026. **Pass for the stated character and band.**
I checked [20-disk](../attempts/20-disk.md), SHA-256
e4cfad9b0383b1aac3901290d6fcc5aafae95bfb91ffa59a881b2f77f6c3ecd2,
against the [record](../../../catalog/1970/1970-6.json) and the
temporal form used in [the draft](../paper.tex). This is a review of
a restricted inequality. It does not conclude that the whole index
is nonnegative or that the steady flow lacks conjugate points.

## Hypotheses and dependencies

The result uses the square torus, exactly equal amplitudes,
\(H=\cos x+\cos y\), \(X=(\sin y,-\sin x)\), smooth complex spatial
stream \(f\), \(h=(X-i\omega)f\), and \(2/5\le\omega\le37/50\).
The tested orders of h are \(j\equiv1\bmod4\), measured in the
direction of travel on either cell. At negative frequency the orders
reverse. Reversing the orders alone at the same frequency changes the
claim. The cell phase is anchored as in 20-schur for the calculation.
The claimed cell inequality is independent of that choice. In particular
each coefficient modulus in the boundary payment is phase invariant.

I compared the starting form with [Le Brigant–Preston v3, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6).
Integration by parts uses \(\Delta H=-H\) and \(H=0\) on cell boundaries.
In the convention here, \(u_j=i(jg-\omega)f_j\). Hence the resonance
trace is automatic and the absolute integral of the signed multiplier
sum converges even at all higher resonances, by Cauchy–Schwarz on the
coefficients of h and Xf. Quarter-turn projection is a finite average
of isometries and commutes with X. No finite-mode restriction is needed.

The following SHA-256 prefixes identify the dependencies checked.

| File | Prefix | Use in this argument |
|---|---|---|
| [20-schur](../attempts/20-schur.md) | e4361e13cd9e | Angular metric and periods in §1 |
| [20-inverse](../attempts/20-inverse.md) | b0db5062d9db | Projection, Fourier variance and radial identities |
| [16-resolvent](../attempts/16-resolvent.md) | bc85e73cfc7b | Integral bounds on K and E |
| [16-diagonal](../attempts/16-diagonal.md) | 98d41d15417c | Orbit geometry, frame condition and AGM |
| [16-axis](../attempts/16-axis.md) | f0f14fd18755 | Sharp frame and large-K tail |
| [19-exterior](../attempts/19-exterior.md) | a252d4fba50f | Higher positive orders |
| [20-disk.py](../experiments/20-disk.py) | 531fb009c3b9 | Integer coefficient calculation |
| [19-exterior.py](../experiments/19-exterior.py) | 8d4abfb916e8 | Exterior rational intervals |
| [16-diagonal.py](../experiments/16-diagonal.py) | 907952dfbdaa | Imported interval and AGM routines |

I checked the indicated parts only. The earlier full-cell and high-frequency
conclusions are unnecessary for this estimate.

## Metric and elimination

I compared the nome, period and cosine expansion with
[DLMF 20.9](https://dlmf.nist.gov/20.9) and
[DLMF 22.11.2](https://dlmf.nist.gov/22.11#E2). Taking the Wronskian
of the two period solutions gives \(dt/dr=g^2/(r(1-r^2))\).
Together with \(r'=-g/2\) this gives \(d/dI=-\partial_t/(2z)\).
The shifted signed-odd telescoping sum of the tanh differences has
\(2j\) terms at each end, for total \(4j\). Differentiation in both
arguments gives the stated \(C_j\). Taking the cosine moment in the
divergence formula for \(\Delta I\) gives
\(2z\overline{B_0\sin4j\phi}=((A_j)_t+LA_j/T)/(4j)\).
This checks the sign and scaling of \(B_j^*\). In the order-eight
convolutions the middle product has opposite signs for the cosine
square and sine square. The mixed sine product retains the positive
middle term. The loops for the constant, fourth and eighth moments
include every term of degree below 2200, even when both angular
indices exceed the three retained orders.

For discarded orders the multiplier divided by \(j^2\) is at most
\(1/49\) for negative j and \(1/72\) for positive j. For the retained
companions the upper bounds are \(5/(45+6T)\) and \(1/20\).
The inverse correction is the outer product of \((-iB_0,M)\)
with its adjoint divided by \(49-M\). Replacing that denominator by
\(49-M_*\) is in the correct positive-semidefinite order.
Maximizing the dual expression over six coefficients is a lower
bound, so components left outside the projection do not need an
independent orthogonality assertion in the physical metric.

The total derivative adds exactly \(2\operatorname{Re}x^*B y\)
and the off-diagonal entries of N. Its sign at the first resonance
pays \(1/5,3/25\) in the two orders. I checked the two successive
inertia steps. The determinant lemma gives the first ratio by
multiplying \(\det N_{-3}\) by the determinant of the first diagonal
block of \(C+N^{-1}\). The second full ratio is positive as well.
Each update has negative index one, so a positive determinant cannot
hide a pair of new negative eigenvalues. The resulting minimizer
satisfies \(p_y=-Ny-B^tx\), yielding the **minus** sign in the lower
block of \(\mathcal L\). The two off-diagonal entries of the companion
inverses are \(15,-125/3\). Both the radial-angular sine sign and
\(J\ell'=-135(T-U)^2\) agree with the code. Expanding each bordered
determinant with the last diagonal entry zero introduces the required
minus sign. The last-row offset used for a border cancels in the
cofactor parity, as it must.

## Radial signs, cone comparison and tails

Differentiating the comparison function independently gives the
residual \(R+(g-\omega)S\) times its positive exponential. The two
tested signs suffice by affinity because \(0<g-\omega\le g-2/5\).
I obtain the common factor \(20z^3T^3X_*Y^2P^2\) on
\(R+(g-2/5)S\) in \(H_*\). The simple zero of \(g-\omega\)
is canceled by the trace of \(u_1\). At the center \(E=O(q)\),
\(Z/Y=O(1)\), and \(g'\) stays bounded since \(z\sim16q\).
All nonzero angular orders vanish there. The compact-subinterval
square argument therefore leaves no endpoint charge beyond the
explicit companion payment.

I reran python3 work/1970-6/experiments/20-disk.py with assertions.
The leading orders and numbers of passes were respectively
\((0,4,6,7,16,23)\) and \((1,2,3,2,3,30)\).
In a separate run at length 44 I compared **every** packed product
with direct integer convolution and recovered the same leading orders
and positive signs. In general the product digit bound leaves enough
room for the propagated unit carry on either side. The signs on the
low digits are independent of any discarded final high carry.

For a pass with input b and output c, the coefficients of
\(b-(1-7q/2)c\) are nonnegative by the floor operation and the tested
last digit. The constant is unchanged across passes. Since
\((1+2q+2q^4)^2>5/2\) at \(q=57/200\), one has
\(1-7q/2>1/400\) on the disk. The lower bound after rescaling back
is thus at least \(400^{-30}\).

I checked the absolute analytic bounds. At radius \(3/4\) the two
majorants \(32\sum n^2 r^n,32\sum n^4r^n\) are 2688 and 389760.
The stated majorant on the positive A moments is \(6768/49<140\).
Cauchy loss by 0.02 costs at most 100 for the t derivative, including
for a sum of absolute moments by integrating on one common circle.
The factors D and p enter the cleared matrices without division.
Using the row weights in the draft gives determinant bounds
\(720\cdot10^{126}\) and \(5040\cdot10^{142}\).
These yield the displayed \(10^{165}\) bound for the four radial
entries after clearing denominators. A further radius loss to 0.70
leaves each tested expression below \(10^{650}\). I checked the
final geometric tail comparison by integer cross multiplication.

## Exterior comparison

I checked the sharp pointwise frame from the normal and tangential
pieces of the orbit map. In 16-axis the comparison with \(b_0\) uses
that \(F\) increases in b, so a negative difference could never return
to zero at \(a=1\). The endpoint reduction in \(\delta\) uses a
decreasing concave function of \(\delta^2X\). At fixed Q the final
inequality decreases with P since the positive derivative term
\(2P/\sqrt{1+Q^2-P^2}\) is at most \(2Q\).
No inner boundary condition is used by that metric estimate.

The differentiated AGM step in 16-diagonal.py brackets the logarithmic
derivative between the two iterates, and the fixed-point interval
operations round outwards. I checked the derivative of the Chebyshev
recurrence, the split cases on boxes touching joins, and the
interpolation over L in 19-exterior. At L equal to a join the previous
interval gives the appropriate upper bound on the right limit by
the downward jump. The tail beyond K=15 uses the new sharp R and
\(-1+2.9/K\le B/R\le-1+3.1/K\), which follow from the exponential
bound on a and the period derivative. I reran
python3 work/1970-6/experiments/19-exterior.py and got 11269 passed
boxes. This costs at most \(0.105|u_5(I_1)|^2\).

For negative orders, expanding the square gives exactly the lower
endpoint loss \(2mB/K_0\) and the upper endpoint vanishes. The
\(l\ge7\) estimates after division by \(l/7\) are weakest at seven.
For \(l=3\) the first four binomial terms give \(E>0.908\) on
\(r\le0.38\). I verified the exponential comparisons with rational
Taylor bounds and the pi interval by the alternating Machin series.
Independent forward-difference interpolation at 0 through 5 gives
the integer floors of the two shifted quintic coefficient lists
\((9152,11209,109063,53232,8234,396)\) and
\((117032,616757,1049534,588457,19419,9152)\).
Thus the negative third order costs less than \(1/5\) times its
squared boundary trace. Summation over all orders is justified by
the frame bound and absolute multiplier convergence noted above.
