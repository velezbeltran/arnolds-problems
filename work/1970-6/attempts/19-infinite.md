# [1970-6](../../../catalog/1970/1970-6.json) · Arbitrary critical sets in the mirror criterion

Candidate extension of [19-mirror](19-mirror.md). Suppose a smooth stationary stream on the round unit sphere is invariant under reflection in a great circle \(C\), and **all critical points lie on \(C\)**. Then the geodesic has bounded gaps between positive times conjugate to zero. No finiteness assumption on the critical set is needed. The issue is that an invariant functional in the weighted dual could conceivably see a distribution on infinitely many critical levels.

Keep \(Z,X,L,\zeta,q,\|\cdot\|_*\) from 19-mirror. As there, each regular circle is invariant under reflection, even at exceptional energies. It will suffice to prove that **any** continuous functional \(T\) on the weighted space annihilating \(LC^\infty\) and vanishing on every open annulus of regular circles vanishes on all smooth tests supported off \(Z\). Indeed apply this to the difference of an annihilator and its reflection as in 19-mirror. Odd Lipschitz functions of finite weighted norm vanishing on \(C\) are then in the closure of \(LC^\infty\) by cutting away a thin collar of \(C\) and local smooth approximation. The cutoff derivative costs \(O(1)\) pointwise by linear vanishing, with support of shrinking area. The reflected norm of the two rotation derivatives in 19-mirror is such a function. The rest of that proof is unchanged.

## Preliminary reductions

Any accumulation point of \(Z\) has \(\zeta=0\). In fact use longitude \(s\) along \(C\) and signed distance \(y\) from it. At an accumulation point all tangential derivatives of \(H_s\) vanish by the one-variable Taylor theorem. If \(\zeta\ne0\), then \(H_{yy}\ne0\). Since \(H,\zeta\) are even in \(y\), \(|H_y|\gtrsim |y|\) and \(|\zeta_y|\lesssim |y|\) locally. Thus \(q\) is bounded off the mirror. The rotation derivative \(u=H_s\) satisfies \(|\Delta u|\le C|u|\) throughout by continuity. If its Taylor series did not vanish, its first nonzero term would be harmonic in orthonormal coordinates and vanish along the tangent line with its normal derivative, impossible by polynomial coefficient comparison. Hence \(u\) is flat. The cylinder estimate in 19-mirror gives vanishing nearby and then on the entire open hemisphere since \(q\) is locally bounded there. That would make the pole of the rotation a critical point, a contradiction. Consequently for each \(\eta>0\) there are only finitely many critical points with \(|\zeta|\ge\eta\).

On a regular flow box, with coordinates stream height \(h=H\) and time \(t\), \(T\) acts as
\[
                 T(w)=b\left(h\mapsto\int w(h,t)\,dt\right)
\]
for a transverse distribution \(b\). Indeed tests of zero time integral have a compactly supported time primitive. On overlaps continued along the same trajectories the distributions agree because the time coordinates differ by an additive function of \(h\). The support of \(b\) consists only of heights at which the given orbit is not a regular circle, since every such circle has a regular open band. A nonclosed orbit accumulates at \(Z\): otherwise its closure would be a compact regular circle by local regular-level coordinates. More explicitly at any regular limit point the single local level graph contains a segment of the orbit and extends it through that point, so the orbit is closed as a subset if all limit points are regular.

In particular the support lies in \(K=H(Z)\).

In the initial box the vorticity is a smooth function of \(h\), constant along the entire orbit. On any subinterval where its absolute value exceeds \(2\eta>0\), the support is contained in the finite list of heights of critical points with \(|\zeta|\ge2\eta\), by continuity at limit points. At such an isolated transverse height the functional is a multiple of time measure by the transverse cutoff of [17-essential](17-essential.md), since the weighted norm is locally equivalent to ordinary \(H^1\). This coefficient propagates along the orbit. Take shrinking disjoint balls of radius a sufficiently small constant times the speed at points of the orbit approaching a critical point as in 19-mirror. These balls lie in \(|\zeta|>\eta\), and each can see support only at the finite list of critical heights with \(|\zeta|\ge\eta\). For all sufficiently small balls this means only the chosen height. The disjoint-bump argument applies with extra weighted squared cost \(O(|X|)\) per bump. Thus there is no support on this subinterval. We conclude
\[
                 \zeta=0\quad\text{on every orbit in support}. \tag{1}
\]
After (1), isolated transverse supports in a particular box will not be needed. We return below to the possibility of a distribution locally concentrated on finitely many heights.

Two elementary smoothness counts will be useful. For every \(\alpha>0\), the number of length \(s\) grid intervals meeting \(K\) is \(O_\alpha(s^{-\alpha})\). Also the number of critical points with \(|\partial_C^2H|\ge d\) is \(O_\alpha(d^{-\alpha})\), where \(\partial_C\) is arclength differentiation on \(C\). To see both statements put \(P=H|_C\). On an interval of length \(r\) with at least \(m\) distinct zeros of \(P'\), repeated Rolle and integration give \(\sup|P'|\lesssim_m r^m,\ \sup|P''|\lesssim_m r^{m-1}\), using the fixed bound on \(P^{(m+1)}\). For the first count subdivide into intervals of length \(s^{1/(m+1)}\). Each interval contributes boundedly many grid cells whether it has at least \(m\) zeros or fewer. For the second use intervals of length a sufficiently small multiple of \(d^{1/(m-1)}\). Take \(m\) large. In particular the nonzero numbers \(|\partial_C^2H|\) at critical points are summable.

## Transport at a controlled scale

Use
\[
 v=|\nabla H|,\qquad d=\|\nabla^2H\|,\qquad
 \delta=d+\sqrt v,\qquad \sigma=v^2/\delta
\]
on the regular set, using operator norm. Take a compact subinterval in an initial regular flow box, with a fixed transverse section. For \(h_0\) in the support of its distribution, and sufficiently small \(s>0\), follow its orbit from the section up to a **first** point \(x_0\) with \(\sigma=s\), choosing a time direction in which there is accumulation at \(Z\). The minimum of \(\sigma\) on this segment is \(s\). The initial lower bound on \(\sigma\) is uniform on the compact subinterval. Write \(v_0,d_0,\delta_0\) for the values at \(x_0\).

For every smooth \(\beta\) supported in \(|h-h_0|<c s\) with \(c>0\) fixed sufficiently small, one has
\[
 |b(\beta)|\lesssim \delta_0
   \left(\|\beta\|_\infty+s\|\beta'\|_\infty\right)
   \|T\|_{B_0}, \tag{2}
\]
where the last factor is the dual norm on tests supported in the ball of radius \(c_0 v_0/\delta_0\) about \(x_0\), with \(c_0\) a small fixed constant.

Here are details ensuring the width is transported without an accumulated time loss. At each point \(x\) of the segment take a ball of radius \(c_0 v/\delta\). On this ball the Hessian is bounded by \(C\delta\) since \(v/\delta\le\delta\), using smoothness. The gradient stays close to its central value relative to \(v\) for small \(c_0\). Normal flow by \(\nabla H/v^2\) from \(x\) is therefore defined up to height change \(cs\), remains in the ball, and gives a transverse section. This holds because \(cs\le c v^2/\delta\). The segment swept by these transverse motions is a regular strip with height interval fixed for its whole length: the transverse flow maps are local diffeomorphisms taking level arcs to level arcs. More explicitly, the segment is an embedded compact arc since its orbit is nonperiodic. For each height the normal flow is injective by uniqueness, and different heights are disjoint. Thus every section in this strip gives the same \(b\) on the common interval by the flow-box overlap rule and a finite chain along the segment. The chosen initial normal section agrees with the original transversal by that rule after reducing \(s\) uniformly in the initial compact box. No extension of an Euler-time map on a fixed-width neighborhood for the entire travel duration is claimed.

At the final point rescale length by \(v_0/\delta_0\), height difference by \(s=v_0^2/\delta_0\), and time by \(1/\delta_0\). In a fixed small ball the normalized gradient and speed are bounded above and below and have uniformly bounded first derivatives. The normalized normal flow and ordinary flow give a product chart of fixed size with both first derivative bounds and inverse bounds. This follows from the variational equation over fixed short times, or from transversal coordinates and the area Jacobian. Decrease \(c\) so this chart contains the entire height interval at short times. Use a bump in scaled time of integral one times \(\delta_0\beta(h)\); its ordinary time integral is \(\beta\). Its gradient norm is bounded by the right side of (2) before the dual norm, by two-dimensional scaling. The extra weight costs a bounded multiple of its squared amplitude since \(|q|\lesssim1/v_0\) and \((v_0/\delta_0)^2\le v_0\). This proves (2).

## Summing the local costs

Use a partition of unity on the height axis on grid scale a small fixed multiple of \(s\), with bounded overlap and derivative \(O(1/s)\). For a smooth test \(g\) in the initial compact subinterval, each piece meeting the support can be centered at an \(h_0\) there and estimated by (2), with the parenthesis bounded by \(C(\|g\|_\infty+s\|g'\|_\infty)\). There are \(O_\alpha(s^{-\alpha})\) active pieces for every \(\alpha>0\) by the first count. The terms with \(\delta_0\le s^{1/10}\) have total cost tending to zero.

For \(\delta_0>s^{1/10}\), the Hessian at \(x_0\) is trace-free by (1). Moreover \(v_0=\sqrt{s\delta_0}\), so
\[
 \frac{v_0}{\delta_0^2}\le s^{7/20}.
\]
Thus \(d_0\sim\delta_0\) and both absolute eigenvalues of the Hessian are \(d_0\). There is a genuine nondegenerate critical point \(p\) at distance \(O(v_0/d_0)\). In normal coordinates the gradient map has inverse linearization of norm \(1/d_0\) at the center; subtracting this inverse times the gradient from the identity is a contraction on the closed ball of radius \(2v_0/d_0\), mapping it into itself by the uniform second derivative bound and \(v_0/d_0^2=o(1)\). The Hessian at \(p\) in parallel coordinates changes by \(o(d_0)\). Since \(p\in C\), reflection makes the tangent to \(C\) a principal axis there, so \(|\partial_C^2 H(p)|\asymp\delta_0\). Taylor expansion also gives
\[
                  |H(p)-h_0|\lesssim v_0^2/d_0\lesssim s .
\]
Only a bounded number of grid pieces can be assigned to the same \(p\). Thus the sum of these \(\delta_0\) is bounded independently of \(s\) by the second count. This argument controls near-misses of nondegenerate saddles even when infinitely many of them accumulate.

Bounding every local norm by the global one and sending \(s\to0\) proves \(|b(g)|\le C\|T\|\|g\|_\infty\). Hence \(b\) is a locally finite measure. More precisely the same bounds, with each piece estimated using the supremum of \(|g|\) on its own support, give
\[
             |b(g)|\le C\|T\|
             \sum_{p\in Z,\ \partial_C^2 H(p)\ne0}
                      |\partial_C^2 H(p)|\,|g(H(p))|
\]
by dominated convergence and the uniform bound on multiplicities. Thus \(b\) is purely atomic.

Finally fix any atom at \(h_0\). Apply (2) directly with bumps equal to one at \(h_0\), bounded in amplitude and with derivative \(O(1/s)\), so the pairings tend to its mass. The local dual norms on the right tend to zero along a subsequence: the radii are at most \(c_0\sqrt{v_0}\to0\), and the balls have speed comparable to \(v_0\), permitting a disjoint subsequence. For disjoint balls the sum of squared local dual norms is bounded by the squared global norm by testing finite sums with disjoint supports. As \(\delta_0\) stays bounded this contradicts nonzero mass. Thus \(b=0\) in all initial boxes, as asserted.

The role of reflection in the count is to put all near-miss critical points on a single fixed smooth curve and identify one of the two large eigenvalues with its tangential second derivative. The local transport argument itself only uses a smooth stream and the weight bound. This argument is a candidate proof pending independent review.

*29 December 2026.*
