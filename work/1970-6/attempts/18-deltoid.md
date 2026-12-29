# [1970-6](../../../catalog/1970/1970-6.json) · Negative angular orders for the symmetric triangular triple

29 December 2026. **Candidate scalar bounds.** Use the notation and diagonal estimate (1) of [17-deltoid](17-deltoid.md), at the equal triple \(\phi=0\). Write \(j=-n>0\), so the angular mode is \(e^{ij\theta}\). I obtain strict positivity on each nonzero coefficient in the following ranges. Positive frequencies are used, with zero also allowed where indicated. This is one part of the full index and does not decide its sign on its own.

| cell | order \(j\) | frequency | flux factor \(C(x)\) |
|---|---|---|---|
| triangle | 1 | \(\omega\ge.49\) | \(4/5\) |
| triangle | \(\ge2\) | \(\omega\ge0\) | \(3/2\) |
| hexagon | 1 | \(\omega\ge1.5\) | \((23600+13440x-1095x^2)/160000\) |
| hexagon | 2 | \(\omega\ge.49\) | \(3/5\) |
| hexagon | \(\ge3\) | \(\omega\ge0\) | \(11/10\) |
| hexagon | \(\ge5\) | \(\omega\ge0\) | \(5(1-2x)_+/4\) |

The last row permits restriction to the exterior \(\Omega\le\omega_*\) for every \(\omega_*\ge.49\) with no boundary penalty.

## Flux

Set \(x=|H+1|\) increasing from the saddle to the center, \(\epsilon=1\) on the hexagon and \(-1\) on a triangle. Use \(R=R_H,\ T=\Omega^2/B\) from 17-deltoid. The radial measure is \(\mu\,dx=dx/\Omega\). Write
\[
 Y=1-x\Omega_x/\Omega,\qquad G=Bx^2/R .
\]
For an angular coefficient \(v\) put \(F=-x C(x)\). Complete the radial square using \(R|v'-(F/R)v|^2\). The boundary term is \([F\mu |v|^2]\). Multiplying the remaining coefficient by \(B\), it suffices to check
\[
 j^2\Omega^2+B\left(CY+xC'-\frac{j\Omega}{j\Omega+\omega}\right)-C^2G>0 . \tag{1}
\]
At the saddle, \(F=O(x)\), and at the center a nonconstant smooth angular coefficient tends to zero. The same conclusion holds for \(H^1\) outputs by taking subsequences at each end. At the saddle use integrability of \(\mu |v|^2\). At the center use integrability of \(T\mu |v|^2\) and \(T\asymp 1/(x_c-x)\), where \(x_c\) is the center value. Thus the endpoint terms vanish in the limit and the retained strictly positive integral gives the assertion. In the last row the certificate also checks \(\Omega<.49\) for \(x\le1/2\), so the stated restricted upper endpoint always has \(F=0\). For the rows allowing all larger orders use the minimum listed \(j\) and bound the fraction by one. Otherwise use the listed minimum frequency.

## Enclosures

With the parameter \(m\) of 17-deltoid write \(z=1-m,\ a=\sqrt z,\ M=\operatorname{AGM}(1,a)\), and \(p=d\log M/d\log a\). Then
\[
 \Omega=\alpha M\frac{3-\epsilon}{6},\qquad
 p=\frac{E/K-z}{m},\qquad Y=1-L-F_*p/2,
\]
where \(L=x\alpha_x/\alpha,\ F_*=-xm_x/z\). Direct differentiation gives
\[
 \begin{array}{c|cc}
 &L&F_*\\\hline
 \text{hexagon}&3x/(2r^2)&(3-r)^2(1+r)/(2r^2(r+3))\\
 \text{triangle}&2x/((3-r)(1+r))&8r/((3-r)(3+r)).
 \end{array}
\]
Reviewer 17's simplification \(B/R=1+(r/3)(r(1+r)\partial_H\log(1/\Omega)+2)^2\) gives
\[
 G=x^2+\tfrac r3\big(\epsilon r(1+r)(Y-1)+2x\big)^2.
\]
This follows as well by substituting \(E/K=z+mp\) into 17-deltoid (1). These formulas have bounded limits at all endpoints, even where separate factors of \(R\) are singular.

Use the AGM identity and differentiated enclosure of [16-diagonal](16-diagonal.md). In particular \(p\) is the average of \(\cos^2 v\) with weight \((1-m\sin^2v)^{-1/2}\). This follows by differentiating the defining integral of \(K\) and integrating by parts. It increases with \(a\) by the monotone ratio of weights, or covariance, with limits zero and \(1/2\). The iteration begins with \(X=1,Z=a\) and their logarithmic slopes \(p_0=0,p_1=1\). Arithmetic and geometric means update the slopes to \((Xp_0+Zp_1)/(X+Z),(p_0+p_1)/2\), preserving their order. The limiting logarithmic slope lies between them at each step by homogeneity and monotonicity of the AGM. The enclosing arithmetic uses only these operations, so no enclosure of \(\pi\) is needed.

Run **python3 work/1970-6/experiments/18-deltoid.py**. This uses the fixed-point interval class from [16-diagonal.py](../experiments/16-diagonal.py), with \(10^{36}\) units per one. It bisects each radial range until every applicable inequality (1) is positive throughout each closed box. Both formulas at the flux corner \(x=1/2\) are tested on boxes meeting it. The check finished with 13 triangle and 502 hexagon boxes. The polynomials were selected by numerical optimization before exact verification. I also checked the two substitutions for \(\partial_H Q\), the decreasing-coefficient comparison for \(U\), the radical inequalities and the endpoint sharpness argument in 17-deltoid. No defect identified in that read. Independent checks are still needed on the scalar inequalities and the use of the seam conditions in a full proof.
