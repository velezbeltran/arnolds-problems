# [1970-6](../../../catalog/1970/1970-6.json) · Principal disk, orders −1 and 2

29 December 2026. **Candidate boundary comparison.** Use the principal polygon, orientation and phase of [17-disk90](17-disk90.md). Here we consider the sector \(n=-1\bmod3\) and the inner region \(X\le1.5\) of [18-high](18-high.md), so
\[
 Y=4d^3(1-e^{-3/2}),\qquad y=Yt^2,\quad0\le t\le1.
\]
Let \(.80\le\omega\le.90\) and use the transformed potentials \(1+1.255(V_n-1)\) of [18-mid](18-mid.md), with that choice of transformation coefficient. The corresponding form \(\mathcal A\), gradient minus transformed potential in \(dA/(2\pi)\), satisfies
\[
 \mathcal A(h)>b_-|h_{-1}(1)|^2+b_+|h_2(1)|^2
\]
for each nonzero \(H^1\) output. No trace conditions are imposed. Use linear interpolation between successive rows of
\[
\begin{array}{c|rr}
 \omega& b_-& b_+\\\hline
 .80&.235&-1.805\\
 .85&.197&-2.390\\
 .90&.163&-3.065
\end{array}
\]
since \(\Omega>.60\) throughout the disk as checked below, and \(n\Omega/(n\Omega-\omega)\) is convex in this frequency range for all these orders. The sign of the second coefficient is material.

## Reduction to two boundary coordinates

Use the metric on \((t\partial_t,\partial_\theta)\) with measure \((dt/t)d\theta/(2\pi)\), as in [17-geometry](17-geometry.md). Put \(x=t^2\), \(g=.392+.28(1-x)\). The certificate supplies a matrix \(\widetilde G\) with angular shifts \(3j,\ |j|\le6\) satisfying
\[
 G\ge\widetilde G\ge(g+.030)I.
\]
Use \(\widetilde G\) for the gradient and retain the exact potential \(x W_n\), where
\[
 W_n=\frac{2Y}{\Omega}\left(1+\frac{1.255\omega}{n\Omega-\omega}\right).
\]
Call the resulting lower form \(K\). Write \(D\) for the identity gradient form in the same frame. On the subspace with traces at \(-1,2\) both zero,
\[
 K\ge .030 D.                                                          \tag{1}
\]

To verify (1), use the gradient coefficient \(g\), mode by mode. For \(m=|n|=1,2\) complete the square against the logarithmic derivative of \(t^m(1-x)\). The required inequalities, after multiplication by \((1-x)/x\), are
\[
 4g(m+1)+.56(m(1-x)-2x)>(1-x)W_n.
\]
For other orders use logarithmic derivative \(mF/t,\ F=(1-x)(1+.6x)\). It vanishes on the boundary. After division by \(x\) the checks become
\[
 g\big[m^2(1+F)(.4+.6x)+2m(.4+1.2x)\big]+.56mF>W_n.
\]
The code tests \(-1,2,-4,5\) at the adverse endpoints \(.80\) for negative and \(.90\) for positive orders. For positive higher orders the inequality improves, and for \(n\le-7\) the left side exceeds \(17\), while \(W_n\le 2Y/.6<11\). Indeed \(0\le F\le1\). The integrations extend by radial energy density from data vanishing near zero and, in the first two modes, near one.

For the two traces take trial columns \(U\) with identity boundary values at these orders, and auxiliary flux columns \(Z\) vanishing at the outer boundary on all other orders. The trial and flux are continuous piecewise quadratic in \(t\) and vanish at zero. The retained orders are \(k=3j-1,\ |j|\le3\). Define two rows \(A_n,B_n\) for each test order \(n\) by
\[
 \binom{A_n}{B_n}=
 \sum_k
 \begin{pmatrix}a&c\\-nc&nb\end{pmatrix}
 \binom{U'_k}{kU_k/t}
 -\binom0{t W_n U_n},
\]
where \(a,ic,b\) are the upper triangular entries of the Fourier coefficient of \(\widetilde G\) at \(n-k\) in the convention of 17-disk90. The test derivatives pairing with these rows are \(v'_n,v_n/t\), with weight \(t\,dt\).

