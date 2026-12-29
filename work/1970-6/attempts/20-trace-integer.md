# [1970-6](../../../catalog/1970/1970-6.json) · Integer verification of the odd compact band

29 December 2026. Candidate proof for independent review. This verifies the retained-space inequality of [20-trace](20-trace.md) for every \(3.9269\le R\le24\), subject to its analytic inputs. In that note use “Low frequencies in physical space” through “Costs and strictness”, plus the analytic interpolation and quadrature estimates in “Independent variable and quadrature”. Keep the tail and derivative arguments in [18-tail](18-tail.md) and [19-low-gradient](19-low-gradient.md) and their integer tests. The following computation replaces both the floating matrix calculation and the numerical damped integral, including their arithmetic assumptions.

Run [20-trace-integer.cpp](../experiments/20-trace-integer.cpp) from the repository root with C++20, signed 128-bit integers, assertions and undefined-behavior checks enabled.

    clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
      work/1970-6/experiments/20-trace-integer.cpp -o /tmp/trace-integer
    /tmp/trace-integer

No input files, floating operations, or external numerical libraries are used. Require normal exit after the final success line. The endpoints in the source are integers divided by 10000 and every split shares the exact endpoint. The consecutive groups ending at \(4.25,5,6,8,10,12,16,20,24\) have \(65,75,40,40,20,16,25,19,14\) leaves respectively, 314 in total. This verifies only the finite comparison.

A checked run with Apple Clang 16.0.0 on arm64 returned status zero in 124 seconds on one CPU. The sample, two block projection and cosine transform error bounds in grid units were 76881, 67041, 24714 and 22675. The source SHA-256 was `1da1ca6d48541533ee8f46ab4a02e74dcf73a9cd09728bc395a1fc2038e8ee7f`.

## Arithmetic

In the source \(S=2^{50}\). An interval is the closed interval between two signed integers divided by \(S\). Integer divisions round outwards, signed right shift rounds down in C++20, and the integer Newton iteration for the square root starts above the root and stops at its floor. The initial enclosure for \(p=\pi/2\) follows by taking 16 terms and the first omitted term in each alternating series for \(8\arctan(1/5)-2\arctan(1/239)\), giving
\[
 1768559438007110 < S p < 1768559438007111.
\]
All transcendental truncations widen by one unit of \(1/S\) before propagation.

* For the exponential, \(e^{-36}<1/S\). Otherwise divide by 64 and use the degree-17 Taylor polynomial with remainder at most \(2(.58)^{18}/18!\), then square six times.
* Subtract any chosen integral multiple of \(p\) with reduced argument bounded by one, checked in the source. Sine through degree 21 and cosine through degree 20 have remainders at most \(1/22!\).
* The arctangent through degree 51 at magnitude below .51 has error at most \(.51^{53}/53\). The arcsine through degree 37 at magnitude below \(1/3\) has tail bounded by \(3^{-39}/(1-1/9)\).
* For the theta constants in `radial`, \(t=\exp u>.093\) and the omitted terms starting at index 17 sum in absolute value to at most \(2e^{-.186\cdot289}/(1-e^{-.186\cdot35})\).

The program checks narrowing bounds, domains and signs at the point of use. Signed overflow is also checked by the build above. The intentional unsigned modular sum in the Gram calculation is justified below.

## Wedge and switches

For a band \([r,s]\) set \(N=20,\ Y=110,\ C=f(3.55/r)\). Use \(x_i=\sqrt{J_i}(h_L)_i\) and express all observation rows in these scaled coordinates. The diagonal before losses is \(.85+(c_i-1-C)/J_i\), where the two base entries have \(c_i=.144,.284\) respectively, all others zero. The mass coefficient \(b=(.85-111/800)/(1+k^2/1600)\) exceeds one half.

To bound the damped integral \(W\) use \(a=\operatorname{sech}^2 U\) and \(\sin z=\operatorname{sech}\xi=\sigma\), \(0\le\xi\le U\). The function `edge` brackets \(U\) by checking both endpoints against the whole input interval for \(R\), since \(K(a)=p/\operatorname{AGM}(1,a)\) increases with \(U\). Each arithmetic and geometric iterate brackets the AGM. Put \(x'=U-\xi\), \(Y'=a/\sigma\), \(y=\arcsin Y'\). The orbit time from the diagonal is at least \(x'\) by the substitution \(dz=-\sigma\,d\xi\), so \(\sin(2\theta)\le\cos(2px'/R)\). The argument on the right lies in \([0,p]\). In the integral with factor \(2(p/R)^2\) pulled out, the integrand in \(d\xi\) is at most
\[
 \frac{1-g+\cos(2px'/R)\left(e^{-2k(z-y)}-e^{-2k(z+y)}\right)}
 {k\sigma(1-Y'^2)(1+g)},\qquad g=e^{-4kz}.
\]
The difference multiplying the cosine is nonnegative. Evaluate the cosine at the smallest \(x'\) on each box, with interval parameters, and take its upper endpoint. For \(z=2\arctan v\) with \(v=e^{-\xi}>1/2\) one may use \(p-2\arctan((1-v)/(1+v))\). The code sums interval upper bounds on 2048 equal subintervals of \([0,U]\), subdividing the input band as well and taking the maximum over its pieces.

In `inverseK`, bisection is only a proposal. Each bracket is checked at both ends using monotonicity in \(u\), and has width below \(10^{-8}\). For the three first-order switches at \(.95s,s,40r/39\) use the lower \(u\) endpoints and for the third-order switch at 4 use the upper one. Thus the first three move towards larger \(K\), the fourth towards smaller \(K\), with relative displacement below \(2\cdot10^{-8}\) by \(-1\le K_u/K<0\). This gives the envelopes and analytic margins of [20-trace](20-trace.md). In particular \(s/r<1.016\) is checked and \(K/(K-r)>39.99\) up to the displaced last first-order switch on the outer side. The program splits the rational panels at these exact dyadic cuts and classifies each piece by its interior midpoint.

## Sample enclosures and compression

Use the same 124 panels in \(u\), degree-39 interpolation, and 84-point Fejér integration as in [20-trace](20-trace.md). There \(\sum_i1/J_i<16\) is checked here in `make_rows`. For the angular average the code takes the first quadrant of the \(4n\)-point midpoint rule, \(nt\ge129\). For either coordinate the odd terms after the last retained order have total absolute value below \(4e^{-42}/(1-e^{-.188})<10^{-16}\), included by widening the positions. The angular alias error is below \(10^{-18}\) in scaled row norm. The checks bound the Euclidean norm of the interval diameters in each full sampled row by \(1/(3\cdot10^7)\).

Let \(U\) now denote the block matrix of size \(184\times800\) proposed by greedy orthogonalization in `basis`. Each block includes the base axis and the remaining rows vanish on that axis. Every entry of \(UU^t-I\) is below \(10^{-10}+1/S\) in absolute value, by the exact dot checks. Hence \(U\) has full row rank and \(\|U\|<1+10^{-8}\). For each sampled midpoint the proposed compressed row multiplied back by its block has residual norm below \(10^{-8}\), checked separately per block. Together the sample errors are below \(5\cdot10^{-8}\) per full row. This verification is independent of the orthogonalization method.

For a panel let \(F_j\) be the stored compressed coefficients. The sum of the norms of their interval errors is checked below \(10^{-8}\). Interpolating the sample errors costs at most a factor \(\sqrt{80}\) by discrete cosine orthogonality. The analytic interpolation error is below \(10^{-14}\). At a requested argument in a normalized panel clip its enclosure to \([-1,1]\), which still contains the exact point by construction. If the resulting diameter is \(d\), evaluating the Chebyshev term of degree \(j\) at the dyadic midpoint by the rounded recurrence has error at most \(j^2(d+1/S)\). Indeed \(\|T'_j\|_\infty=j^2\) and a recurrence perturbation propagated by \(i\) steps costs at most \(i+1\) by the second-kind sine quotient. The source checks
\[
 \sum_j j^2(d+1/S)\|F_j\|<10^{-7}.
\]
The final dot floors cost at most \(\sqrt{184}/S\). Thus every queried compressed row \(v\) has \(\|v\|<2\) by direct test, and \(vU\) differs from the exact scaled row by less than \(10^{-6}\). The same bound holds for the negative order by changing sign in the first block.

## Moving trace and signed Gram matrix

At the resonance write \(l\) for the true scaled row, \(a_0\) for the compressed row at the midpoint of the entire enclosed \(u\)-interval. The routine `trace` bounds \(\|l-a_0U\|\) by \(e\). On every intersected normalized subinterval it compares \(a_0\) with both endpoint rows and adds
\[
 \frac{\text{length}^2}{8}\sum_j\|F_j\|(j^4-j^2)/3
\]
for the chord error of the stored polynomial. This follows from the second derivative bound in [20-trace](20-trace.md). The extra \(3\cdot10^{-6}\) covers the endpoint evaluation errors, interpolation errors and the factor \(\|U\|\) on the tested deviation of less than .025. If \(W_+\) is the wedge upper bound, use
\[
 V_+=W_+-\left(\max\left(0,\left\|a_0U\operatorname{diag}\sqrt{J_i/(J_i+k^2/2)}\right\|-e\right)\right)^2.
\]
The norm is enclosed by `dualNorm`, using its lower endpoint. For \(\tau=3e/4\) take \(d_*\) to be the upper endpoint of \(V_+/b+\tau\). Since \(V_+>.01\) by test, the trace improvement dominates
\[
 |a_0Ux|^2/d_*-(4e/3)\|x\|^2
\]
by the scalar square inequality. Pay this loss and .002 for the integral from the diagonal.

For each quadrature term the code takes the upper endpoint of its entire signed scalar weight, including length, density, Fejér weight and \(f(d_n)-C\). This gives an upper matrix bound even for negative weights, since the corresponding outer product is positive semidefinite. Apply this replacement first, with the true rows. For the two signs of each order let these endpoints be \(a,b'\). The checks in `Gram` give
\[
 \sum(|a|+|b'|)<12,\qquad
 \sum(|a|+|b'|)\|v\|^2<7.
\]
The first bound gives a cost below \(12\cdot5\cdot10^{-6}\) in operator norm to replace the true rows by \(vU\). The second controls every compressed matrix entry in magnitude by 7.

Within the compressed matrix the diagonal blocks use \(a+b'\), the mixed block \(a-b'\). For speed, round the left row down on grid \(2^{-25}\) and the weighted right row down on grid \(2^{-35}\). Their norm errors are below \(4.1\cdot10^{-7}\) and \(4\cdot10^{-10}\), respectively, by multiplying grid steps by \(\sqrt{184}\). Each block's summed Frobenius error is at most
\[
 12\cdot2\cdot4.1\cdot10^{-7}
 +21504(2+4.1\cdot10^{-7})\,4\cdot10^{-10}<3\cdot10^{-5},
\]
since there are at most \(2(124+4)84=21504\) pairs. Each product of the two signed 32-bit operands fits signed 64 bits. Addition modulo \(2^{64}\) recovers the exact rounded sum because its magnitude is below \(8\cdot2^{60}=2^{63}\) by the preceding entry and error bounds. Conversion to signed in C++20 gives that unique representative. Floor to the original grid and reflect the upper triangle. Eight times the per-block error plus \(184/S\) more than covers reflection and flooring. Even after multiplication by \(\|U\|^2\), adding the row error and the analytic integration error below \(10^{-9}\), the cost is below .002.

## Positivity without inversion

Lower each remaining diagonal coefficient to a dyadic endpoint. Let \(G\) be the compressed Gram matrix just obtained with the two resulting base coefficients subtracted on their axes. For each nonbase block let \(D\) denote its remaining diagonal, tested above \(1/3\), and \(U_0\) the corresponding compression. The minimum of \(x^tDx\) at fixed \(z=U_0x\) is \(z^t M^{-1}z\) for \(M=U_0D^{-1}U_0^t\), by projection in the rescaled coordinates.

The source constructs \(P\) above \(M\) in positive semidefinite order by flooring every summand of each entry and adding \(92\cdot400/S\) to every diagonal, enough for diagonal dominance of the difference. Thus \(P^{-1}\le M^{-1}\). Combine these blocks and extend \(P\) by the identity on the two base axes. Congruence by this invertible matrix reduces the sufficient comparison to
\[
 P_{\rm rest}-PGP+(Pa_0^t)(Pa_0^t)^t/d_*>0,
\]
where \(P_{\rm rest}\) zeros out the base axes. The first matrix multiplication floors each entry once. Since \(|P_{ij}|\le5\), after the second multiplication the error per entry is at most \((1+5\cdot184)/S\). The interval rank term has width below \(10^{-8}\) in each entry by test. The diagonal subtraction of \(\lfloor S/5000\rfloor/S\) more than covers 184 times the combined entry error, including both signs of off-diagonal errors.

Finally `positive` requires each pivot positive and replaces the exact Schur complement by a lower bound. It rounds each subtracted quotient upwards on the original grid and subtracts another \(184/S\) on the diagonal. The difference is again positive semidefinite by diagonal dominance. Success through all pivots proves strict positivity. A nonzero vector lost entirely in compression still pays the strictly positive nonbase diagonal. With no retained part, strictness follows from \(b>0\) as in [20-trace](20-trace.md).
