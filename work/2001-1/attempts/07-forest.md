# A nine-component obstruction for primitive mixed-support patchworks

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate proof of a partial upper bound, 2026-12-29 UTC.** For the degenerations specified below the projective Hessian has at most nine real connected components, including isolated points. Hence the affine curve cannot have ten compact components. The first unresolved step is to treat dominant pure powers or nonprimitive faces. This does not give a universal upper bound for quintics.

[Bertrand and Brugallé, §§2–3](https://arxiv.org/pdf/0904.4652) motivate the question about patchworked Hessians. Here the subdivision may vary, and the argument handles edge crossings, axis tangencies and certain singular truncations directly. The triangle determinant notation is that of the [explicit benchmark](07-patchwork.md).

## Hypotheses

Write \(S=3\Delta\cap\mathbb Z^2\), with \(\Delta\) the standard triangle. All mixed terms \(x^{u+1}y^{v+1}\), \((u,v)\in S\), occur with nonzero coefficients \(c_a t^{h(a)}\), with \(c_a\in\mathbb R^*\), \(t>0\) tending to zero. Their strict lower subdivision is a triangulation into primitive lattice triangles, that is, each triangle has determinant of absolute value one and the corresponding affine interpolant \(L_T\) is strictly below the height of every other vertex. Terms of degree at most one do not matter.

Pure powers \(x^k,y^k\), \(2\le k\le5\), are optional. In translated coordinates their points are \(P=(k-1,-1),(-1,k-1)\). Allow coefficients \(c_P t^{h(P)}\) satisfying
\[
 h(P)\ge L_T(P)\qquad\text{for every }T.
\]
In equality cases we assume the genericity conditions below. With strict inequalities or no pure terms there are no genericity conditions on the nonzero mixed coefficients.

## The quadratic form on the Veronese image

Use homogeneous real coordinates \([x:y:z]\), and the ten coordinates \(m_a=c_a t^{h(a)}x^uy^vz^{3-u-v}\) for \(a=(u,v)\in S\). For fixed \(t>0\), \([m]\) parametrizes a rescaled cubic Veronese surface injectively. Indeed in each of the three ordinary affine charts two ratios recover local coordinates. Twice the degree-six homogenization of the affine Hessian is
\[
                  m^T B(t)m .
\]
For mixed terms alone \(B(t)=B\) from [the benchmark](07-patchwork.md). For pure terms use the following rewriting. Every nonzero extra term from differentiating two monomials with translated points \(P,Q\) has spatial exponent \(P+Q\in 2S\), where \(2S\) denotes all lattice points in the doubled triangle, and height \(h(P)+h(Q)\). At least one of the two points is pure. Express \((P+Q)/2\) in the primitive triangle containing it. Its barycentric coordinates are nonnegative half-integers summing to one, so \(P+Q=a+b\) for two vertices of that triangle, possibly equal. The choice of the unordered pair is unique also at shared faces. The term is thus a constant times
\[
 t^{h(P)+h(Q)-h(a)-h(b)}m_am_b .
\]
The exponent is nonnegative by the plane inequalities. Equality requires that both \(P,Q\) lie at the height of every supporting plane through the midpoint. In particular \(B(0)\) exists. This rewriting holds identically on the coordinate lines as well.

Each triangle has the limiting conic \(m_T^T B(0)_T m_T=0\) in its coordinate projective plane. An edge crosses if its binary restriction has two distinct real projective zeros.

## Finite data and allowable perturbations

For the unmodified matrix, each diagonal is negative. The edge minor \(B_{aa}B_{bb}-B_{ab}^2\) vanishes just on bottom and left primitive boundary edges, and is negative precisely on the following possible primitive pairs, writing 12 for \((1,2)\), etc.
\[
 00{-}11,\quad00{-}12,\quad00{-}21,\quad01{-}12,\quad
 02{-}30,\quad03{-}20,\quad10{-}21 .
\]
All others are positive. Of 39 possible unordered primitive triples, the only singular conics are
\[
 (01,10,11),\qquad(02,11,12),\qquad (11,20,21).
\]
All their pair minors are positive. Each has rank two, is negative semidefinite and has just one real projective point with all coordinates nonzero. To reproduce the checks, enumerate triples of the ten points with determinant \(\pm1\). Singularity amounts to dependence of the three rows \((u(u+1),v(v+1),(u+1)(v+1))\), by the factorization in [the degree calculation](07-general-degree.md). The [short integer script](../experiments/07-forest.py) implements the tests. Run from the repository root with assertions enabled.

```sh
python3 work/2001-1/experiments/07-forest.py
```

For non-strict pure powers assume the following about \(B(0)\). Its diagonal entries are nonzero, each interior edge has nonzero minor, and all triples other than the three listed have nonsingular conics. These hold off a proper algebraic subset of the pure coefficients, since they hold when these coefficients vanish.

A pure \(x\)-point can touch only a plane of a triangle with a bottom edge. Indeed for every point of that triangle's interior, join it to the pure point. Wherever this segment is inside the support, the plane of the triangle is maximal among all supporting planes by affinity. The segment exits on the bottom because the pure point satisfies the other two inequalities of the simplex. Varying the interior point gives a nontrivial interval on the bottom of the triangle. The argument for \(y\) gives a left edge. None of the three singular triples has such an edge, so these are unmodified.

There is an interior edge between \(a=11\) and some top-row vertex \(v\) with coordinate sum three. Otherwise all triangles incident with \(a\) would be in the half-plane of coordinate sum at most two. The restriction to this edge is unchanged. An extra term on that restriction must be an equality for both adjacent planes. If one partner is mixed it lies in the shared edge and equals \(a\) or \(v\). For the midpoint this would force the other partner to be mixed as well. For the diagonal at \(a\), the mixed partner must belong to every triangle incident with \(a\), leaving only \(a\). For the diagonal at \(v\), the only remaining candidate is \(P=2v-a\), which is either mixed or outside the allowed pure list. Finally a pair of pure terms would need opposite axes, as two powers of the same variable cannot contribute. Both triangles would then need both bottom and left edges, which is impossible. Thus this spoke has positive minor and no real zeros.

The full triangle adjacency graph has nine vertices and nine edges, since there are nine primitive boundary segments and \((3\cdot9-9)/2=9\) internal edges. It is connected by taking generic paths inside the simplex. Its unique cycle runs around the sole interior vertex \(11\). The preceding spoke removes one edge of this cycle, so the crossing graph is a forest.

## Why the graph counts real components

Normalize the ten monomials by their largest absolute value when taking limits as \(t\downarrow0\). The nonvanishing limiting entries lie in one triangle. Indeed the product argument for the mean of their exponents in [the degree calculation](07-general-degree.md) applies with the additional homogeneous variable, because its exponent is affine on the support. No limiting Hessian zero can be a coordinate vertex by the diagonal condition.

Away from shared edges, one has ordinary smooth chart convergence. In a triangle with all entries nonzero take two ratios to a base vertex. Their integer exponent matrix is unimodular, so they determine the two affine variables uniquely on the real torus, including their signs. Every other ratio is a Laurent monomial in these coordinates times a positive power of \(t\). At a boundary edge take one ratio along the edge and one transverse. After choosing the corresponding homogeneous affine chart the transverse exponent in every omitted ratio is nonnegative, since the edge is a boundary and the triangle has height one above it. Thus the same smooth convergence holds across the boundary line even at tangencies. A nonsingular real projective conic is either empty or one circle, by diagonalizing the quadratic form. In particular away from the crossing points its compact arcs, cut transversely at ends, persist uniquely under the perturbation by the implicit function theorem and compactness. On a listed singular conic the single point has a strictly negative definite Hessian in a ratio chart. On a small convex disk this property persists in \(C^2\), and the boundary stays negative. A strictly concave function there has empty zero set, a single point or one oval, by taking rays from a positive maximum in the last case. This contributes at most one component and meets no crossings.

For completeness, consider a shared edge \(a,b\), with third vertices \(p,q\) on opposite sides. In the chart based at \(a\) put \(R=m_b/m_a, S'=m_p/m_a, W=m_q/m_a\). Since both triangles have unit lattice height over that edge,
\[
 S' W=C t^\delta R^k,\qquad
 p+q-2a=k(b-a),\quad \delta=h(p)+h(q)-2h(a)-k(h(b)-h(a))>0
\]
for some nonzero real \(C\). The strict inequality follows by evaluating the first plane at \(q\). Near each real root \(R_0\ne0\) of the binary form, all omitted monomial ratios can be written on the side of \(p\) as \(C' t^{\delta'} R^i(S')^j\), with \(j\ge0\), \(\delta'>0\), or in the corresponding form with \(W\) on the side of \(q\). Hence the normalized Hessian extends smoothly in the three independent spatial coordinates there with convergence of all derivatives. The derivative in \(R\) is nonzero at the root by simplicity. We may solve the Hessian equation uniformly for \(R=R_t(S',W)\) in a fixed small square. The change \((S',W)\mapsto (S', W/R_t(S',W)^k)\) is a local diffeomorphism uniformly for small \(t\). In these coordinates the remaining equation is the elementary hyperbola with product \(Ct^\delta\). Its two arcs each join a branch from one triangle to a branch from the other. Conversely every such solution comes from a real projective point by the unimodular ratio chart for \(a,b,p\). Compactness of the projective monomial space excludes other zeros outside these charts. The argument can use fixed small rectangles in the straightened coordinates, cutting the adjoining conic arcs transversely.

Thus the operation is to cut a circle at two points on each side of each crossed edge and reconnect the corresponding ends across the edge. In a forest, attach one new circle at a time to an already assembled subtree. If its two attachment points lie on a single existing circle, the four cut arcs make at most two circles, since every resulting circle uses an arc from each side. If they lie on two distinct circles, the two existing open arcs and the two new open arcs again give at most two circles. The total rises by at most one in either case. Isolated triangles contribute at most one. This gives at most nine components on the real projective plane. Compact affine components survive unchanged in the projective curve, since the above local description consists of finitely many circles and isolated points, and deleting points at infinity cannot turn a cut circle into a compact component.

**Verification status.** The finite tests were run with Python integers. The chart and gluing argument is a candidate proof requiring independent review. The result concerns sufficiently small positive parameters with fixed leading coefficients. It does not exclude a topology change at finite parameter or an improvement by a degeneration dropping the plane inequalities.
