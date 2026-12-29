# [1970-6](../../../catalog/1970/1970-6.json) · Completing the symmetric margin

29 December 2026. **Candidate quantitative corollary of the symmetric certificates.** This supplies (1) of [20-transfer](20-transfer.md), assuming the phase-zero comparison certificates cited below including [17-margin](17-margin.md) with its reserve change for residue three. All mass integrals here count only nonconstant angular orders on \(K_0=\{x,y\ge10^{-1000}\}\), where \(x=|H+1|\), \(y=x_c-x\). The very small factor \(10^{-10000}\) suffices. Use the same area normalization on both sides in each comparison. For the cell comparisons this means measure \(dx/\Omega\) and angular averages. Converting both sides to total area mean preserves the inequality.

## Physical comparisons

On the ranges of [20-physical](20-physical.md), the proof gives a lower bound \(10^{-40} D(h)\) on each character. Indeed write the low coordinates as \(z\) and the high energy as \(D_H\). Its matrix \(A\) has norm below 17000 and restriction to the first-coordinate-zero subspace at least \(m_*>.039\). Its test vector \(x\) has first coordinate one, norm at most eight and
\[
 x^* A x-\|\Pi A x\|^2/m_*\ge10^{-8}
\]
where \(\Pi\) projects to that subspace. This last allowance uses the actual scores in the reproduction table. For an integer check take the minimum fourth field across the five logs among lines beginning with **score** having fourth field positive and fifth field less than \(2^{50}\), exactly the successful tests. I get 2260407991, larger than \(10^{-6}\cdot2^{50}\). This also covers any last-unit rounding of the two allowances. The score can be rechecked after the stated reproduction commands by

    awk '$1=="score" && $4>0 && $5<1125899906842624 {
        if(!m || m>$4)m=$4
    } END { print m }' "$tmp"/log-*

For \(z=a x+w,\ w\in\operatorname{ran}\Pi\), completing the square gives at least
\[
 10^{-8}|a|^2+m_*\|w+a\Pi Ax/m_*\|^2\ \ge\ 10^{-30}\|z\|^2 .
\]
Indeed \(8+8\cdot17000/m_*<4\cdot10^6\). Before using the resonant trace the same proof gives at least \(.2 D_H-10^5\|z\|^2\), since \(B=1-\eta-(1+Y)/N^2>.2\) and dropping the rank comparison costs at most \(\|a_R^{\rm approx}\|^2/d\le16000\) by the tested row and denominator bounds. Taking weight \(10^{-37}\) on this last estimate yields the asserted bound. Ordinary Poincaré now suffices.

## Shifted comparisons

Use [18-shift](18-shift.md), including its final correction, and [18-projected](18-projected.md). Denote the total form in the shifted character by \(F\) and the chosen scalar by \(\beta\). In all their bands, even charging the corrected cap terms, the gain minus the total cost leaves at least \(.01|\beta|^2\). All the following residuals are counted in addition to that amount.

In the hexagonal first order the scalar square on \(w=v-\beta f\) leaves
\[
                  \int A|w-\beta H_0/A|^2\,d\mu .
\]
On the middle intervals the acceptance tests in [18-shift.py](../experiments/18-shift.py) give \(A\ge10^{-36},\ |H_0|^2\le A/80\). On the two end intervals \(BA\ge10^{-36},\ B\le27,\ |H_0|\le4\) since \(d=0\) there in the flux notation. Hence \(A\ge10^{-38},\ |H_0/A|\le10^{40}\). Since \(|f|\le4\) and the total radial mass is below eight, the full mass of this order is at most \(10^{86} F\) by the triangle inequality.

For any shifted higher-order comparison with coefficients \(t>p\), completing the square retains
\[
             (t-p)\int D_j\big(v-t\beta f/(t-p)\big)\,d\mu
\]
on the shifted region. This applies also with \(t=1\) in 18-shift. In particular when an unshifted scalar comparison is used on the whole triangle, the same \(p\) is subtracted from the cap energy and the displayed square remains on the shifted exterior. Any boundary charge on the negative second order is already included in the cap budget. We have \(t-p\ge.1\), and \(D_j\) controls mass on \(K_0\) with factor at least \(10^{-1023}\) by 17-margin. The unshifted expansion of \(\bar Z\) on the polygons has total squared mass below \(10^4\) by bounded position (each cell lies within 10 of its center). Thus summing these orders costs below \(10^{1030} F\) in mass. The first positive triangular order in the exterior has favorable potential and keeps the shifted diagonal gradient, giving the same estimate there.


On the triangular caps of 18-shift keep \(10^{-8} D_j(v)\) on each order other than one by decreasing its trace payment. Indeed this replaces each of the fractions \(.4,.455,.15\) by that fraction minus \(10^{-8}\). After the boundary charge the smallest remaining coefficient per unit of \(|j|\) exceeds .04, so the upper costs for traces increase by less than a factor \(1+10^{-6}\), preserving the .01 surplus above. These cap masses are therefore at most \(10^{1031} F\). For order one in those caps the .90 comparison of [17-deltoid](17-deltoid.md) uses only the adverse side, leaving .10 of its diagonal gradient.

Finally on the triangular caps of 18-projected use the residual
\[
                   \int D |v-\beta b/D|^2\,d\mu .
\]
Here \(D\) and \(b\) have the local meanings there. The strict lower interval test on \(r^2D\) in [18-tricap.py](../experiments/18-tricap.py) gives \(D\ge10^{-36}\). Moreover \(\int |b|^2/D\,d\mu\le.156+\int J\,d\mu<100\), since the enhanced projected coefficients applied to the single order of \(\bar Z\) cost at most the physical gradient of \(\bar Z\) on the cap. This is exactly the projection comparison with the other orders' nonnegative contributions dropped. Consequently the mass of this order is also below \(10^{1031}F\) on nonzero tests, and the same estimates hold with \(\beta=0\) in an unshifted triangle using that comparison. These arguments use only positivity of the unshifted estimates for the higher orders, including the narrow bands in [17-reduced](17-reduced.md). No quantitative bound on their narrow-band residuals is needed.

## Assembly

The following is the choice of comparisons at each sixfold character for \(\omega\ge.005\), using either adjacent proof at a shared endpoint when both are available.

* Residue 1 uses 20-physical through .32, [17-trio](17-trio.md) on the hexagon through .49, then [17-disk](17-disk.md) in the first disk when present and 17-deltoid and [18-deltoid](18-deltoid.md) on the exterior. For \(\omega\ge1.5\) order one on the hexagon has favorable sign throughout. After .32 the triangles use [18-projected](18-projected.md)'s other triangle characters and direct scalar comparisons, including the negative first order down to .32.
* Residue 2 uses 20-physical through .33, 17-trio on the hexagon and the unshifted triangular comparison of 18-projected through .49, then direct scalar comparisons.
* Residue \(-1\) uses 20-physical through .33, then 18-projected through .49 and 18-shift thereafter.
* Residue \(-2\) uses 20-physical through .33, then direct scalar comparisons, including the negative second hexagonal order of 18-projected.
* Residue 3 uses 17-trio on the hexagon through .49 and direct scalar comparisons elsewhere. Residue zero uses the direct scalar comparisons throughout. Order zero has no potential and does not enter the claimed mass.

Here the direct scalar estimates include 17-reduced, its first table, and the full-frequency triangle rows of 18-projected. Apply the margins of 17-margin in every comparison except the physical and shifted ones treated above. The character decomposition is orthogonal for the global energy and multiplier and for the restricted nonconstant mass, since the restriction is invariant under the rotation, with the two triangles interchanged. This gives the bound (1) of 20-transfer.

