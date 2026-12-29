# [1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 · Partial result at the first eigenvalue

**Target.** Let \(H=\cos x+c\cos y\) on the square \(2\pi\)-torus, \(0<c\le1\), and write
\(X=\{H,\cdot\}=c\sin y\,\partial_x-\sin x\,\partial_y\).
Classify the zero directions of the spatial Misiołek form in the smooth bracket range and in its \(H^1\) closure. This concerns the first-eigenvalue question of [Le Brigant–Preston, §6, p. 16](https://arxiv.org/pdf/2304.05674v3#page=16) related to Arnold's p. 9 question. The first unresolved step toward actual conjugacy is control of the *time-dependent* index form. The calculation below cannot exclude conjugate points.

Let \(R=X C^\infty\), \(K=\ker(-\Delta-1)\). The proposed result is
\[
\begin{array}{c|cc}
 & R\cap K & \overline R^{H^1}\cap K\\\hline
0<c<1 & \mathbb R\sin y & \mathbb R\sin y\\
c=1 & \{0\} & \operatorname{span}\{\sin x,\sin y,\cos x-\cos y\}.
\end{array}
\]
Indeed, the brackets have mean zero and the form \(\int(|\nabla g|^2-g^2)\) vanishes on mean-zero \(g\) exactly for \(g\in K\), by Fourier expansion. The distinction between the two columns matters for interpreting limiting trial sequences.

## Necessary conditions

Every regular closed orbit of \(X\) has zero time integral of any smooth \(g\in\overline R^{H^1}\). To see continuity of the integral, choose smooth flow boxes covering the embedded circle and a finite partition of unity. On a transverse interval the evaluation at 0 is bounded by the one-dimensional \(H^1\) norm by the fundamental theorem of calculus. Integrate the resulting trace estimate along each arc. For \(g\in R\) the vanishing is just periodicity.

Write \(g=A\cos x+B\cos y+C\sin x+D\sin y\). The small circles around the maximum shrink to \((0,0)\), so their averages imply \(A+B=0\).
If \(0<c<1\), the levels \(|h|<1-c\) include the graph
\(x=\arccos(h-c\cos y)\) over a whole \(y\)-circle. As \(h\uparrow1-c\), time density \(dy/\sin x\) concentrates after normalization at \(y=\pi\), corresponding to \((0,\pi)\). In fact \(\sin^2 x\le 2(1-c-h)+c(y-\pi)^2\) near \(\pi\), so the total mass diverges while it stays bounded off every neighborhood of \(\pi\). Hence \(A-B=0\). On any one middle graph the integral of \(\sin x\) is \(2\pi\) and that of \(\sin y\) is zero, from \(Xx=c\sin y\) and single-valuedness of this branch of \(x\). Thus \(C=0\).

For \(c=1\) and \(g=Xf\) smooth, evaluation at the saddle \((0,\pi)\) gives \(A-B=0\). On each open separatrix segment \(df=D\,dx-C\,dy\) upon restriction to its tangent since both yield \(g\) on \(X\). The level \(H=0\) is the union of two closed diagonals \(x+y=\pi\) and \(x-y=\pi\) modulo \(2\pi\). Continuity along each whole diagonal gives periods \(2\pi(D+C)=2\pi(D-C)=0\). Hence \(C=D=0\).

## Sufficiency

For \(0<c<1\), take a smooth step \(\chi(h)\) equal to zero for \(h\) near and above \(1-c\), and one for \(h\) near and below \(c-1\). On the strip \(-\pi<x<\pi\) set
\[
 f(x,y)=\frac{x-\pi\,\operatorname{sgn}(x)\chi(H)}{c}.
\]
The sign discontinuity is immaterial near \(x=0\) since \(\chi(H)=0\) there. At \(\pm\pi\) the two formulas give the same local coordinate about the identified seam divided by \(c\). Thus \(f\) is smooth and periodic and \(Xf=\sin y\).

For \(c=1\), use \(r=(x+y)/2,\ s=(x-y)/2\) and the square tiles of [the density lemma](18-odd.md). The proof there for \(c=1\) does not need the two character phases distinct, as the middle band is empty. Both \(\sin x,\sin y\) have phases \(\rho=\sigma=\pi\), and satisfy (1) by central oddness. This puts both in the closure.

The remaining \(\cos x-\cos y=-2\sin r\sin s\) is odd under \(s\mapsto-s\) in each tile. For clarity, in the proof of the same lemma replace \(R\), the tile average there, by averaging over the full eight square symmetries. Each preserves \(H\) inside the tile and every regular oval in its interior. There are no interior separatrices. The corner cutoff is invariant under all eight symmetries. For each edge of the cut-off function the weighted integral is already zero, by oddness in the centered edge coordinate. Thus the edge correction bumps are unnecessary in this instance. The compactly supported edge primitives extend with common even normal cutoff, so the determinant-weighted average of that extension is zero, just as in the lemma. The residual has zero trace and zero square average on every tile and is annihilated by every \(H^{-1}\) functional killing the range. This gives the claimed closure result.

**Verification.** Hand argument by reviewer 18 using the preceding tile proof. No numerical assumptions. In particular a null direction of the spatial test does not make the finite-time index of the separated variation zero, because the extra time-derivative contribution in [§2, p. 6](https://arxiv.org/pdf/2304.05674v3#page=6) is strictly positive for nonconstant test streams. The shear \(c=0\) falls outside this argument.
