# [1970-6](../../../catalog/1970/1970-6.json) · Audit of physical harmonics on the basic triangular lattice

29 December 2026. Reviewed [20-physical.cpp](../experiments/20-physical.cpp) SHA-256 9b7c920f2ddf50a6b8853ee0ee588df12f6b17713e9dd8695f137a5184517147 with [20-physical](../attempts/20-physical.md) 6a96b074. The scope is the implementation and error estimates. I assume the frame, position formula, period monotonicity, resonance collar comparison, analytic small-frequency trace bounds and Green table including its interpolation error. I have not independently re-proved these inputs here.

## Angular transform

The phase covectors are \(1,e^{2\pi i/3}\) in complex notation. The cone of representatives \(0\le l\le k/2\) selects angles from 0 to \(\pi/6\). Its interior requires both signs of the angle. Reflecting the physical point at the first axis has the effect \(\theta\mapsto-\theta\) modulo a period, including on the triangle since shifting the center by \((0,-4\pi/\sqrt3)\) does not change either phase. Thus the corresponding sine or cosine angular rows are conjugates. A single fixed unitary transformation of each pair gives the real and imaginary columns in sample, scaled by \(\sqrt{12/\lambda}\). Rotation of a wave representative by \(\pi/3\) multiplies its character projection by \(e^{-ij\pi/3}\). On the second boundary the reflected wave uses the inverse rotation, so multiplication by \(e^{ij\pi/6}\) makes the row real. This verifies the sign of shift, including negative j. Opposite-wave pairing gives sine for odd j and cosine otherwise. Averaging over the remaining three rotations indeed preserves orders \(n=j\bmod6\) on the clockwise hexagon and \(n=-j\bmod3\) on the counterclockwise triangle. Inversion relates the two triangle copies. No slice of the low character is lost.

The radix-two butterfly uses the conjugated roots, giving unnormalized samples of \(\sum Z_n e^{-in\theta}\), followed by the positive angular exponential for the projection. In particular the negative hexagonal order \(-5\) has a negative position coefficient, whereas triangular order \(-1\) has a positive one. Each coordinate phase on the triangle adds \(2\pi/3\). The hexagonal half-grid is legitimate because the angular exponential has matching parity. Signed indices masked by \(M_\theta-1\) reduce modulo the power-of-two grid size. The signed division before the final binary shift loses at most one grid unit in magnitude, including negative numerators. It is not used as a directed bound.

One refinement of the stated position tail estimate is useful. If \(t<1\) use \(1/|n|<t/36\) on omitted coefficients and \(1/(1-e^{-dt})\le1+1/(dt)\) for spacing \(d=6,3\). If \(t\ge1\) use \(|n|\ge5,4\) respectively since \(t<15.81\). Thus the omitted sum is below \(10^{-15}\) uniformly, including the last panel where the first bound alone is loose.

The checks on the twiddles, coefficient widths and absolute sum justify the per-output error estimate by following each input through at most 17 products. The number of internal nodes is at most \(M_\theta-1\), also bounded by \(17\cdot2900\) for the extra panels by counting only paths from nonzero inputs. The resulting error bounds in physical position are below \(4.82\cdot10^{-11}\) on integration panels and \(1.22\cdot10^{-10}\) on the extra panels. I checked the angular alias estimate, the integer-power error with \(k+l\le2\sqrt\lambda\), the use of \(P<650\) after splitting conjugate pairs and the \(\sqrt{12P}\) factor for the rows. These give the stated sample allowances.

## Interpolation and integration

The 40-point cosine transform uses \(1/40\) on the constant and \(2/40\) on all other coefficients. The Chebyshev recurrence for derivatives has the term \(2T_{k-1}\) and ends with the required factor \(100/3\) for a panel of length .06. Midpoint rounding in the value recurrence propagates by the second-kind kernel with bound \(i+1\) at distance \(i\). With the stated coefficient norms I get a derivative error at most
\[
 (39^2/.03)(\sqrt{80}\,5\cdot10^{-9}+3\cdot10^{-10})
 +800(2+4\cdot39^2)40\cdot31/(.03\cdot 2^{50})
 <.00247
\]
before the much smaller abscissa, analytic interpolation and last vector rounding errors. Likewise the value bounds in the note hold with room for the final floors.

The orbit routine uses \(s=2e^u,e^u\) respectively. In the Poisson branch the prefactor in the hexagonal speed becomes \(\sqrt3 s/(2\pi)\). The sign changes in the two logarithmic derivatives and the factor \(8/(1+z)^2\) in the triangular density match direct differentiation, with that factor accounting for both copies. Omitted theta terms and their differentiated values are bounded by the stated 1 and 30 units by the first omitted exponential (exponent beyond 36, or at least 50 after nine terms) and geometric decay. The interval inverse routine accepts only two enclosing comparisons and its maximum bracket length is below \(1.2\cdot10^{-7}\).

The cut order is \(c_*<a_*<b_*\); on the negative clamped piece, \(n\Omega/\omega\ge63/64\) gives \(b_n\le-64\). I checked monotonicity in frequency on the positive and negative rational branches and their conversion to \(F(d)\), including the extra subtraction of \(F(1)\) for every retained order. Both quadrature grids use the positive Fejér weights normalized to the interval mean. In the derivative pieces charge is constant and the code takes the panel interval ratio before multiplying by dyadic widths. Rounding every final scalar weight upwards increases the matrix loss even for negative weights. The analytic budget using the stated complex bounds is
\[
 \frac{4(1.55)^{-100}}{1-1/1.55}
 \left(90\cdot500\cdot1000\cdot80^2+.002\cdot30000^2\right)
 <3.01\cdot10^{-7}.
\]
The perturbation bound from the tested weighted row lengths adds less than .000033. The .00006 diagonal allowance has room for the tail costs.

## Integer arithmetic and final matrix checks

The signed dyadic floor uses C++20 arithmetic right shift. Products, sums of row products and the integer square root use the wide signed type. The absolute floor of a dyadic dot product here means an error of less than one grid unit. Norms are rounded up by one after integer square root. Inclusive interval division selects endpoints by numerator sign. Taylor enclosures use one extra unit after reducing the exponential argument by 64 or reducing trigonometric arguments modulo quarter-turns. The small-exponential shortcut uses \(e^{-36}<2^{-50}\). Assertions on bounds and undefined-behavior sanitization are essential for the range checks. No claim about unchecked compilation is needed.

I checked conversion from the Green data by the factor 1024. The recurrence propagation plus the initial interval diameter gives the \(k^2(d_*+3)\) allowance. Taking the maximum of the coefficient derivative sums on intersecting trace panels is sufficient because the lengths from the midpoint add, and the fixed \(5\cdot10^{-7}\) budget absorbs the transition errors and integer floors in that allowance. The subtraction of the low dual norm uses a **lower** bound for the row norm by subtracting the radius and one grid unit.

On the hyperplane of zero first coordinate the test qtrace increases the diagonal inverse before the rank update. This increases the updated inverse by the order reversal of inversion applied twice. In the rank correction the denominator and both scalar products are enclosed with the stated allowances since \(\sqrt{650}\cdot16+1<1024\) and \(\sqrt{650}\cdot4+1<256\). Negative Gram weights can be omitted from this trace test. The trace condition implies the desired positive margin. In the final witness calculation the rough product is used only in proposing a vector, and the two full products include the signed weights. The norm error from the Gram application is at most \((16(150000+13)+\sqrt{650})/2^{50}<2.14\cdot10^{-9}\). The final rank, diagonal and vector-combination errors fit within the stated allowances, even after rounding their constants down to the grid. The first component remains exactly one. The upward residual penalty and energy comparison therefore give positivity by completing the square on the hyperplane.

## Independent reproduction and verdict

Using the stated assertions and undefined-behavior sanitizer build against the original Green table, I reproduced the successful runs in parts −1, −2, 3, 2 and 1 with 453, 447, 129, 566 and 532 accepted bands respectively. No sanitizer diagnostic occurred. The numerical implementation passes this audit conditional on the external analytic inputs identified above.
