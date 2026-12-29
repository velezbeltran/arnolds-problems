# [1970-6](../../../catalog/1970/1970-6.json) · Stationary tests from straight level curves

29 December 2026. **Candidate sufficient criterion.** Suppose a non-shear real Laplace eigenfunction \(H\) on a flat two-torus is constant on two disjoint parallel complete geodesics (possibly with different values). Then there is a negative **stationary** index test, hence conjugate times with bounded gaps via [the endpoint argument](../proofs/18-index.md). This conclusion also holds with the two geodesics replaced by the following assumption. There is a nonconstant periodic continuous piecewise-affine real function \(g\) on a finite polygon subdivision such that \(H\) is constant on each edge across which \(g\) changes gradient.

Write \(L=J\nabla H\cdot\nabla\), \(-\Delta H=\lambda H\), \(\lambda>0\). A stationary test seeks
\[
 Q(Lf)=\|\nabla Lf\|^2-\lambda\|Lf\|^2<0
\]
with smooth periodic \(f\), by the time cutoff in [Le Brigant–Preston, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6). An infinite nonclosed straight geodesic would be dense, so the two geodesics in the first assertion are closed. A continuous nonconstant function linear between their two transverse positions on the normal quotient circle gives the stated \(g\), after subdivision into polygons if needed.

Inside each face, \(h=Lg\) is a constant linear combination of derivatives of \(H\), hence satisfies \(-\Delta h=\lambda h\). It is continuous at each bend edge since the velocity is tangent and the tangential derivative of \(g\) agrees. Moreover at a vertex where two nonparallel bend edges meet the velocity vanishes, so \(h\) is globally Lipschitz.

Merge collinear edge fragments through vertices with no transverse bends, so each bend is closed or ends at zeros of the velocity. Across one bend take coordinates \((x,y)\) with \(x=0\) on the edge, \(L=-H_y\partial_x+H_x\partial_y\). Let \(b\) be the common tangential slope, \(a\ne0\) the right minus left normal slope of \(g\), and \(w=H_x(0,y)\). Then \(h=bw\) on the edge, and the left minus right normal derivative of \(h\) is \(a w'\). Integrating by parts on the faces gives the polarization
\[
 Q(h,z)=\sum_{\text{bends}} a\int w' z(0,y)\,dy .
\]
In particular \(Q(h,h)=0\) since \(\int w'w=0\) on each of the merged bends.

On any open bend, \(w\) is nonconstant. Otherwise \(H\) and its normal derivative would both be constant on an open straight segment. The Helmholtz equation determines every higher normal derivative from that data, so by analyticity \(H\) is a shear. Likewise \(ww'\) cannot be constant there. Otherwise \(w^2\) would be affine on the entire lifted line by analyticity and constant by boundedness, again impossible. Thus choose smooth \(v\) supported near an interior point of the bend, away from all other bends, so that
\[
 Q(h,Lv)=a\int w'w\, v_y(0,y)\,dy\ne0
\]
by integration by parts. This gives \(Q(h+\delta Lv)<0\) for some small real \(\delta\).

Let \(g_\epsilon\) be the periodic convolution of \(g\) with a standard smooth unit-mass mollifier at scale \(\epsilon\). Then \(L g_\epsilon\to h\) in \(H^1\). Indeed gradients of \(g_\epsilon\) are uniformly bounded and converge almost everywhere. Their second derivatives are convolutions of the jump measures, each supported on its bend with coefficient \(a\,dx\otimes dx\) in the corresponding normal frame. Each contributes \(O(1/\epsilon)\) on an \(O(\epsilon)\)-width strip. Its contraction with the velocity is \(O(1)\) because the normal velocity vanishes on the bend and is Lipschitz up to the endpoints. Thus the derivative of \(Lg_\epsilon\) is uniformly bounded and agrees with that of \(h\) away from shrinking strips. Taking \(f=g_\epsilon+\delta v\) proves the claim for small \(\epsilon\).

The criterion does not address a single nonseparating straight level circle by itself. The pressure and critical-set assumptions of other tests are not needed here.

