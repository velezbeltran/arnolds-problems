# [1983-5](../../../catalog/1983/1983-5.json) · Independent review of the affine tilt

I checked [00-tilt](../attempts/00-tilt.md), SHA-256 prefix `5b57b6e594`, and the trace and simple-point arguments in [12-rational](../attempts/12-rational.md). The local obstruction passes. The neighborhood is for each fixed denominator and plane profile separately, uniform over the couplings. I do not infer a uniform neighborhood as the denominator becomes singular.

## Trace and signs

Translate the plane by writing \(x=X+a\). In the notation of the reflected rank-two argument, the lower denominator constant is \(\delta+b^2\), the upper one \(\delta\), and the lower numerator is \(Q-bL\). The variable change does not affect differences between coordinate sums of equal-length lists. For each fixed nonzero \(H\), varying \(P,Q\) still varies either numerator and constant polynomial freely. Intersect the two generic conditions; complex denominator zeros are excluded separately by \(D_i=Q_i=0\) and the two free linear coefficients of \(P\). The common projective critical point on the pure \(t\)-axis costs two, since the transverse equations solve to first order at the denominator center and the remaining second-order coefficient is minus twice the positive denominator constant. No other infinite points are forced. For \(H=0\) the lift separates and has far too few maxima.

The two rational envelopes are coercive downwards by the strict angular bound. Completing the square gives the same for both lifts and the full function. The 38 disjoint maximum witnesses survive generic approximation. At least 37 component mergers are needed, exhausting the available 75 critical points, with all indices as asserted. Each lower or upper list has 13 maxima and 12 saddles by the Euler count. The off-plane points give 26 maxima. Thus the one lower maximum lost has \(H>0\), all the other lower signs being negative. The global comparison of 12-rational applies because the upper function has no critical point on \(H\le0\). In particular the lower global maximum is the exceptional one.

For fixed data the regularization by \(-\epsilon^2t^4\) removes all projective top singularities, the pure \(t\) point being checked in the chart \(t=1\). Along the complex interpolation by \(H^2\) the 27-point sums are entire after removal of finitely many bounded singularities, with growth \(O(1+|s|^{1/2})\) for interpolation parameter \(s\). This works for each coordinate separately. In the scaled equation for \(v=\epsilon t\) the escaping points satisfy
\[
 -2vD_i-4v^3+2\epsilon Q_i=0 .
\]
The derivative in \(v\) at either limit is \(4D_i(-a)\), and the displacement of the denominator from its center value is quadratic. Thus the escape sum in \(t\) tends to \(-Q_i(-a)/D_i(-a)\), giving exactly \(b H(c)/(\delta+b^2)\) in the upper-minus-lower finite sum. There is no uniformity in \(H\) needed in this regularization limit.

## An explicit simultaneous parameter range

The radial constraint in (2) follows from \(X\cdot \nabla(-q^2 d/D)=-2q^2d(3+5E+2|X|^2)/D^2\). Also \(t+2q=q(3+5E+2|X|^2)/D\), verifying the reduction for simplicity. The stated sequential limits work. Here is a separate quartic check allowing **every \(0<\delta\le1/5000,\ m\ge10000\)** for the obstruction.

Write \(A=7B,\ B^2=(1-\delta)/50\). Neither coordinate of a nonzero solution can vanish by the vector equation. Take \(z=v/u\). Pair that equation with \(X\) and take its determinant against \((u,mv)\); these are independent tests since \(q>0\). The latter gives
\[
 u=-B R,\qquad R=\frac{3(7m-1/z)}{2(m-1)} .
\]
The radial test is
\[
 T(z)=3+B^2[-5(7+z)R+2R^2(1+z^2)]=0 .
\]
Multiplication by \(z^2\) gives a quartic, positive at zero. Here are strict outward bounds for \(T\) at four positive arguments.

| \(z\) | Lower | Upper |
|---|---:|---:|
| \(3/(5m)\) | −0.041 | −0.038 |
| \(1/20\) | 0.016 | 0.021 |
| \(1/9\) | −0.0025 | −0.0014 |
| \(1/6\) | 0.007 | 0.009 |

They follow by taking endpoints \(0,1/10000\) of \(1/m\) for the ranges of \(z,R\), using \(R=8/(1-1/m)\) on the first row. In each row bound the negative and positive terms in brackets separately by those ranges, then multiply their sum by the interval for \(B^2\). Thus four distinct simple roots occur, none having \(R=0\). The transverse equation solved for \(u\) has nonzero derivative there. At the last root, \(R>10\) and \(z>1/9\), so both coordinate magnitudes exceed those of \(a\), giving \(t=-2q<-q(-a)\).

For spanning, a linear relation between \(u,v,t\) would give
\[
       \alpha+\beta z+2\gamma B R(1+m z^2)=0
\]
at all four roots. Multiplication by \(z\) gives a cubic, hence the zero polynomial. Its constant term forces \(\gamma=0\), proving independence. This verifies the needed spanning without any uniform Jacobian assertion in the parameter limits.

## Escape of the nonreal pair

Uniform radial negativity near the fixed input bounds all real upper critical points. Simplicity and the unique global limiting maximum give the split into 4 and 21. Thus the lower bound after normalizing the affine coefficient vector counts 20 origin contributions besides the four outer ones. If the right side vanished, the affine limit would vanish at zero and a spanning set, impossible. Consequently \(N\) is bounded below. For a limit depending only on \(t\), the inequality gives \(\beta q(-a)\ge19\alpha\) with positive left contribution and \(\alpha\ge0\), inconsistent with the last-root value above.

In the chart \(v=1\), differentiation is at fixed \(Z\), and Euler's identity gives \(4J-sJ_s\) for the omitted equation after the other two. At the nonreal point \(q=u^2+m=0\), \(q\) is a local coordinate. In the upper homogenization the \(Ztq\) and \(Zt^2\) terms have order at least three. The only new quadratic term is therefore \(-s^2 K_{\rm lin}^2\), with nonzero coefficient since \(i\sqrt m\) is nonreal and the two real plane coefficients are not both zero. The other block is invertible since \(\operatorname{Im} d=-2AB\sqrt m\ne0\). Eliminating \(q,t\) gives a double zero with leading coefficient \(-2K_{\rm lin}^2\), including when \(1/N\to0\). This computation uses analytic convergence in the rescaled chart and never divides by the limiting \(1/N\). For each actual approximant \(N\) is finite and nonzero. The generic top condition excludes \(s=0\); the nonreal ratio \(u/v\) excludes a real affine point. The contradiction thus also covers divergent couplings.
