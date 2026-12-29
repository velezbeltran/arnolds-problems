# [1970-6](../../../catalog/1970/1970-6.json) · Quantitative margins on symmetric cells

29 December 2026. **Candidate corollary of the scalar and coupled certificates.** In the symmetric triangular triple at phase zero, each comparison below, in its own stated parameter range, leaves at least
\[
 10^{-6000}\int_{10^{-1000}\le x\le x_c-10^{-1000}}
     \sum_{n\ne0}|h_n|^2\frac{dx}{\Omega},\qquad x=|H+1|,               \tag{1}
\]
with the sum and integral restricted to its orders and comparison region. Use the normalization with angular averages and radial measure as in [17-deltoid](17-deltoid.md). The harmonics carry the prescribed zeros at resonances. Where a trace cost or credit is claimed, count (1) in addition. This concerns the direct comparisons below, excluding the shifted, projected-shift and global physical-space arguments. In particular it is not a bound on all frequencies and characters simultaneously unless the missing comparisons are supplied.

## Direct scalar tests

We have \(B\le27,\ z=\Omega/\Omega_c\le1\). On the truncated set, \(\Omega\ge10^{-510}\). Indeed in [17-positive.py](../experiments/17-positive.py) notation the complementary modulus is \(\sqrt{xc}\) with \(c>10^{-3}\), the AGM is at least this, and \(A> .1\). Thus \(T=\Omega^2/B>10^{-1023}\). This alone gives the margin wherever a favorable potential is discarded and the corresponding diagonal angular energy is free.

On the adverse positive sides use the strict comparisons of 17-deltoid, [17-reduced](17-reduced.md) **first table**, [17-trio](17-trio.md) scalar saddle collars and the all-frequency triangle check [18-triangle.py](../experiments/18-triangle.py). In each case the residual after square completion is checked after multiplication by \(Bz^2\) or \(z\), and possibly division by \(\gamma\ge .29\). In the clamped quadratic tests the strict integer comparison with twice the vertex-rounding error leaves at least \(S^{-3}\), \(S=10^{36}\). In strict discriminant tests the lower bound is at least \(\min(S^{-1},1/(4JS^2))\), where \(J\) here denotes the positive lower quadratic coefficient used in real units. It is at most \(10^{10}\): in the enclosures of 17-positive the exact \(W\) is at most \(10^5\) from \(x/z\le\sqrt{x/c}/A\), \(p_0/v\le1\), and \(M\le100\) by its nonsingular bound using \(V,m/B\). Use \(J\le M\beta W\) with \(\beta\le3\). The bare constant tests pay at least \(S^{-1}\). The same strict arithmetic applies to the negative modes of [18-deltoid](18-deltoid.md) and the negative order-two piecewise comparison [18-negative2.py](../experiments/18-negative2.py), with at most the multiplier \(B\) and division by a fraction at least .34. Thus all leave much more than (1). The narrow-band marching refinement in 17-reduced is not used here.

## Interior first disk

For [17-disk](17-disk.md), on each panel after the first 25 both certified expressions are at least \(2^{-44}\). On the first 25 panels their fourth normalized derivatives are at least that much. The cancellations at zero give a lower bound \(2^{-44}z^4\) there by integration, with \(z=3-r\) in that note. The ground-state residual with measure \(dx/\Omega\) multiplies these bounds by \(P/(z r^2(1-\omega/\Omega))\). Here \(r\ge1.45,\ z\le1.55\), so \(b\ge1,\delta<.3, m<.3, p<.5\), and \(|D_0|<100\). Both geometric majorants are at most 5 since \(|dZ/c|<.5\) in that formula with \(c-|d|/2\ge.5\). Hence \(P>10^{-6}\). Now \(x_c-x=z(3+r)/2\le3z\). The other angular orders retain at least .05 per squared coefficient since \(1-5\Omega/(5\Omega+\omega)\ge.49/(7.5+.49)\), and the larger orders have strictly more.

## Three coupled orders

Use [17-trio](17-trio.md) with **one numerical change for residue 3**. Take the angular reserve \(1/80\) instead of \(1/81\) throughout for that residue. Reproduce from the experiments directory:

    sed 's/constexpr int reserveD=(12-HEX_ORDER)\*(12-HEX_ORDER);/constexpr int reserveD=80;/' 17-trio.cpp >/tmp/reserve80.cpp
    clang++ -I. -std=c++20 -O3 -DHEX_ORDER=3 -ffp-contract=off -fsanitize=undefined -fno-sanitize-recover=all /tmp/reserve80.cpp -o /tmp/reserve80
    /tmp/reserve80

I obtained 49 bands, minimum pivot 0.181079. No other code or analytic change is needed. The reserve now leaves at least .01 on \(-9\) even at frequency zero. Every omitted order in every coupled interval leaves at least .001 per squared coefficient in area measure: at the first omitted negative order for residues 1,2 use \(\omega\ge.30\), \(\Omega\le1.5\); for positive orders use the lower bounds .146 and .18 for speed in the respective comparisons and \(\omega\le.49\).

On a marching step, the final check in the function step of [17-trio.cpp](../experiments/17-trio.cpp) is cost at least total.b. The **last** operation giving total is multiplication by the exactly dyadic step length of an interval. Its upper end strictly exceeds the product of the two upper endpoints by at least \(2^{-88}\), since both inputs are multiples of \(2^{-44}\) and the upper rounding always adds a unit to the floor. Thus inequality (4) there holds with slack at least \(2^{-88}/h\) times the identity. This is per unit marching coordinate and the density \(M=\ell/\Omega<100\). The center collar can retain .1 per squared coefficient before paying .95 per absolute order in trace, since
\[
 (1-.045\cdot1.6/1.49^2)/(1+.001^2)>.95^2 .
\]
The saddle collars were treated above, with the favorable first or second order included by its angular term.

On the resonance strip of length \(h\) the computed lower endpoint \(L\) of \(R/(\Omega\ell h)\), before the order-two adjustment, loses at least \(2^{-44}\) to the last interval division, whose positive lower quotient is truncated and decreased by a unit. Thus the strip estimate can retain \(h2^{-44}\int|v'|^2\) in each derivative estimate in which \(L\) is used. For the resonant coefficient use its zero and \(\int |v|^2\le h^2\int |v'|^2\). The unretained orders and the two nonresonating retained ones in residue 1 have direct angular slack from the strict dyadic comparisons by at least \(2^{-44}\). For the retained \(-4,8\) in residue 2 one can use \(2M\) minus \(10^{-4} M\) in the Cauchy cost: indeed \(\Omega>.146\) gives \(8\Omega/(8\Omega-.49)<1.8\). Keep charging the full original two-unit cost in the matrix test. This proves (1) also on the strips. The argument does not use a quantitative bound on any terminal pivot.
