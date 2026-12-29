# Reduced fractions for the negative first hexagonal character

In the setting of [17-deltoid](17-deltoid.md), the scalar cost for each indicated positive order on its full cell is paid by a fraction \(\gamma\) of that order's diagonal energy. Thus the integral with measure \(dH/\Omega\) of
\[
 \gamma(R|v_H|^2+n^2T|v|^2)-\frac{n\Omega}{n\Omega-\omega}|v|^2
\]
is nonnegative, with the same zero trace at each interior resonance as in that note. In particular one may increase the listed fractions.

Use precisely the flux comparison (3) there, including its \(b_0\), with \(s=u-1\) and
\[
 1000 C_0 = P+Q_0s+D_0s^2+D_1(s-a/100)_+^2.
\]

| Cell | Order | Frequency | \(\gamma\) | \(P\) | \(Q_0\) | \(D_0\) | \(a\) | \(D_1\) |
|---|---:|---|---:|---:|---:|---:|---:|---:|
| hexagon | ≥4 | all positive | 1 | 1480 | 340 | 31 | 600 | 69 |
| hexagon | 5 | [.33,.40] | .65 | 1717 | 604 | 9 | 588 | 96 |
| hexagon | 5 | [.40,.49] | .70 | 1743 | 611 | 14 | 586 | 71 |
| hexagon | ≥11 | all positive | .50 | 4100 | 430 | 100 | 0 | 0 |
| triangle | 4 | [.33,.40] | .38 | 4977 | 34 | 1583 | 288 | 483 |
| triangle | 4 | [.40,.49] | .42 | 4925 | 456 | 1602 | 183 | 1805 |
| triangle | ≥7 | (0,.34] | .29 | 5900 | 3400 | 1750 | 0 | 0 |
| triangle | ≥7 | all positive | .36 | 5900 | 3400 | 1750 | 0 | 0 |

The exact interval calculation is unchanged except for the allowed range of \(\xi=Bzt\) on the adverse side \(n\Omega>\omega\). For \(l\le\omega\le h\) skip the test if \(n\Omega_c z\le l\) everywhere on the box. Otherwise use
\[
 \xi\ge \frac{l Bz}{n\Omega_c z-l},\qquad
 \xi\le \frac{h Bz}{n\Omega_c z-h}
 \quad\text{(upper bound only if the denominator is strictly positive).}
\]
Take each denominator at its appropriate interval endpoint. Minimize the lower quadratic by clamping its vertex rounded down in integer units to this enlarged interval, with the same rounding allowance as before. In the all-frequency rows check every \(\xi\ge0\), which also gives the order extension by monotonicity of the angular cost. For the triangle row with \(\gamma=.29\) reduce order \(n\ge7\) to order seven at frequency \(7\omega/n\), preserving the multiplier and resonance while lowering the angular cost. Running **python3 work/1970-6/experiments/17-reduced.py** gave 804 triangle and 1940 hexagon boxes. The [script](../experiments/17-reduced.py) imports the original interval data enclosures without changes.

## Narrow-band refinement

The same comparison holds with the following smaller fractions for the bottom two bands.

| Order | [.32,.33] | [.33,.34] |
|---|---:|---:|
| hexagon 5 | .565 | .575 |
| triangle 4 | .295 | .300 |

Keep \(b_0\) of [17-deltoid](17-deltoid.md), replacing \(C_0\) by a continuous piecewise-affine function of \(x=|H+1|\). The check [17-march.py](../experiments/17-march.py) uses 9355 intervals in the hexagon and 13637 in the triangle. Run **python3 work/1970-6/experiments/17-march.py**. The endpoints are integer multiples of \(1/S=10^{-36}\). Starting from the center, with current right endpoint \(X/S\), take left endpoint \(Y/S\) with \(Y=\lfloor639X/640\rfloor\). If the lower quadratic coefficient \(J\) is not strictly positive on the box replace \(Y\) by \(\lfloor(X+Y)/2\rfloor\) until it is. There is no need to continue once \(n\Omega\) is below the lower frequency bound throughout a box by monotonicity towards the saddle. The precomputed sequence stops below .310.

For any constant trial value \(v\) of \(C_0\), score returns a lower bound \(F(v)\) on \(D+G\xi+J\xi^2\) with \(C_1=z^2v\), omitting the derivative term and with the same vertex algorithm and frequency restrictions as above. This lower bound is expressed in integer units with denominator \(S\). The actual expression for fixed radius and frequency is concave in \(v\) by the negative square in \(D\). Thus along the affine segment from \(v\) to \(v+\delta\) it suffices to impose
\[
 B z^2 \frac{x S \delta}{X-Y}\le \min(F(v),F(v+\delta))
\]
throughout the interval. Indeed the derivative contribution to the expression is \(B z^2 x\,\partial_x C_0\), giving precisely the displayed cost after moving it to the other side. The code takes the upper endpoint of \(B z^2\) and \(xS=X\) if the right side is positive, and lower endpoint and \(xS=Y\) if nonpositive. It rounds the resulting upper limit for \(\delta\) downwards and checks the proposed value before advancing, reducing the candidate on failure. On the first six intervals use \(C_0=1\) throughout, checked at zero increment. This proves the flux inequality on the adverse side. The trace argument is unchanged by the finitely many joints.

