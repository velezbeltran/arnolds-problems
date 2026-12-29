# [1970-6](../../../catalog/1970/1970-6.json) · Rotation symmetry with moving cells

Candidate theorem extending the two-pole rotation argument. Let a smooth nonconstant stationary Euler stream \(H\) on the round unit sphere be invariant under rotation \(R\) through \(2\pi/m\), \(m\ge2\). Use \(p=b\cdot x\) for the unit axis coordinate, \(X=J\nabla H,\ u=Xp\), and \(q=d(\Delta H)/dH\) off the stagnant set. Call a regular circle *moved* if \(R\) takes it to a different circle.

**One-family theorem.** Suppose \(H\) has isolated critical points and has finite order at each rotation pole. Suppose the moved regular orbit circles with \(q<0\) all lie in the rotations of **one connected regular orbit band** on which \(p\) has exactly two critical points on each orbit. There may also be no such moved circles. Then positive times conjugate to zero have bounded gaps.

There is no restriction on the number of other critical points, on the moved orbits with \(q\ge0\) outside that band, or on the geometry of orbits preserved by \(R\). The band in the assumption may include heights with \(q\ge0\). Having one orbit of such bands under the rotation is a sufficient condition, not a necessary one. A more general criterion below counts the necessary independent contributions from the moved orbits even when the band hypothesis fails.

For example for \(H=-(x_1^2+\epsilon^2 x_2^2)/2,\ 0<\epsilon<1\), take the half-turn about the first axis. The two bands about the first axis are preserved, and the pair about the third axis is exchanged. In the latter pair the parametrization \(x_1=\epsilon r\cos t,\ x_2=r\sin t,\ 0<r<1\) verifies the two-critical-point condition. That example is independently covered by the harmonic result.

## General criterion

Use an \(R\)-invariant connected moving component \(U\) where \(u\) is nonzero somewhere. It suffices for the count to have the following ray data in \(U\). At each pole take \(2j_\pm\) angular rays per rotation sector with signs of \(u\) alternating cyclically, each nonzero for all sufficiently small positive radii and contained there in \(U\). Rotating the chosen sector gives all the rays. Each of the integers \(j_\pm\) can be zero. Assume \(j=j_++j_->0\). There are no isolation assumptions in this criterion. The quotient by \(R\) is understood only as a topological sphere with its two marked poles.

Let \(\mathcal D\) be the set of nodal domains of \(u\) in \(U\). On each moved regular circle with \(q<0\), consider the vector
\[
                 l_D(\gamma)=\int_{\gamma\cap D}u\,dt ,
                        \qquad D\in\mathcal D,
\]
of signed changes of \(p\) along the circle, with \(dt\) positive flow time. It is absolutely summable by variation of \(p\) on the circle. Set \(\lambda=e^{2\pi i/m}\). Use any \(j\) disjoint free orbits of domains, with representatives \(D_1,\ldots,D_j\). Here a free orbit consists of \(m\) different domains. Such a selection exists by the count below.

Unless bounded gaps hold, the rows
\[
 \boxed{\quad
     \left(\ \sum_{k=0}^{m-1}\lambda^k l_{R^kD_s}(\gamma)\
                                      \right)_{s=1}^j
              \quad}                                                 \tag{1}
\]
from the indicated moved circles in \(U\) must span \(\mathbb C^j\). One can discard any family of zero height measure on the regular bands. The assertion holds for **every** choice of those free domain orbits.

Indeed a nonzero complex vector in the joint kernel gives nodal coefficients \(a_{R^kD_s}=\lambda^k a_s\), zero elsewhere. Their sum weighted by \(l_D\) vanishes also on every preserved circle by rotational invariance of \(u\) and the sum of the character. Take a real or imaginary part with coefficients not all equal. The projected nodal integral in (3) of [19-nodal](19-nodal.md) is nonnegative, a contradiction. Only the strict nodal result there is used.

## The topological count

In the quotient annulus obtained by deleting the poles, take the open connected sign domains of the descended \(u\) in the image of \(U\). A domain containing no essential loop lifts to \(m\) disjoint domains, permuted freely. Indeed path lifting starting with a chosen sheet has no ambiguity by the zero winding of every loop in the domain. Any domain with a loop of nonzero winding contains a simple essential loop, by polygonal approximation in the open domain and cutting a generic polygonal loop at its finitely many crossings. Such a loop separates the marked poles.

We count only domains represented by the finitely many rays, **without** assuming a finite nodal graph. First, if just one pole has \(2s>0\) marked rays, the number of represented domains is at least \(s+1\). Connect the rays belonging to the same domain by a finite tree in that open domain. More explicitly, choose one point on the short ray segment in each case and join points of a common domain by finitely many paths. These may be taken polygonal in local charts with finitely many crossings, pruning the resulting connected graph to a tree. Shrink the central circle further so the paths avoid its disk and extend the points toward it along their rays, stopping at the first tree contact when working from the pole. Thus one gets an embedded graph after contracting each domain tree to a vertex, with an edge for every ray from the pole to that vertex. Trees for different domains can never meet. The order at the pole is the marked cyclic order.

More generally use both poles and their represented domains in the same construction. The graph is bipartite, with poles on one side and domains on the other. Consecutive edges at each pole meet different domain vertices by alternation. Each connected component has at least three vertices and every face of that component considered separately on the sphere has boundary length at least four, counting bridges twice. Indeed a digon would require consecutive parallel edges at a pole, or a single edge traversed twice with both ends of degree one. Euler's formula gives \(e\le2v-4\) on each component. For one pole this gives the claimed \(s+1\); for two poles it gives at least \(j_++j_-\) represented domains.

If no represented domain contains an essential loop, this proves the required free count directly. Otherwise pick one simple essential loop in each represented domain that contains one. These finitely many disjoint loops are linearly ordered from pole to pole. For each pole with rays only the **nearest** of those loops can belong to a represented domain from that pole: the nearest loop separates short segments of its rays from the other loops. All other represented domains from that pole therefore lift freely. The one-pole bound leaves at least \(j_\pm\) free orbits on each side. No freely lifting domain can be represented on both sides since it would have to meet a chosen separating loop. Adding proves the count.

## Applying it to the one-family hypothesis

In the theorem the moving set is connected as the complement of finitely many points, and the poles are critical by symmetry. If \(u\equiv0\), the nonconstant zonal result applies. Otherwise each pole supplies at least one pair in the count. Indeed, as in [19-mirror](19-mirror.md), a nonradial leading Taylor polynomial of the stream in a polar stereographic chart gives both signs by angular differentiation. For a radial leading term of degree \(d\) one has \(v\gtrsim r^{d-1}\) and \(|q|\lesssim r^{-2}\). Since \(\Delta u=qu\), the cylinder estimate of 19-mirror rules out a flat angular derivative at that pole by unique continuation. Its first nonzero homogeneous term is again an angular derivative with both signs in each sector. In particular \(j\ge2\). At a nondegenerate pole the leading term of \(u\) is harmonic, so degree \(d_u\) gives \(j_\pm=d_u/m\).

On a connected regular band with precisely two critical points of \(p\) per orbit, the two nonzero parts of \(u\) on each orbit are a connected positive arc and a connected negative arc. Their domains \(D_+,D_-\) are constant throughout the band. Indeed nonzero points continue locally with their sign across nearby circles, and the arcs remain connected, giving local constancy and hence constancy. Thus the vector of changes is a scalar multiple of \(\mathbf e_{D_+}-\mathbf e_{D_-}\), by zero total change. Rotating multiplies the row (1) by a phase. All the required rows together span at most one dimension, contradicting \(j\ge2\). This proves the theorem.

More generally a band meeting only \(k\) nodal domains contributes at most \(k-1\) dimensions together with all of its rotations, since total change vanishes. A finite collection of bands with sum of these upper bounds less than \(j\) gives the same conclusion. The count by itself does not control an arbitrary number of moved orbit families.

## Flat poles and an alternative end condition

The one-family theorem also holds with no finite-order assumption at either pole if, at each pole, there are both positive and negative nodal domains of \(u\) accumulating at that pole, meaning at least one **fixed** domain of each sign there. This assumes the nonzonal case. The hypotheses at the two poles can be different, since finite order implies this condition.

Indeed work again on the quotient punctured sphere. If there is no sign domain containing an essential loop, any two domains of opposite signs lift freely. If some sign domain contains such a loop, at each end at most one domain accumulating there can contain an essential loop, since two disjoint essential loops separate one another from that end in their nesting order. Hence a freely lifting domain accumulates at each end. They are different since a freely lifting domain cannot cross the chosen loop. This proves the free count of two without rays.

A sufficient analytic hypothesis at an isolated pole, even if flat, is
\[
                    q_- \in L^s_{\rm loc}\text{ including the pole}
                   \quad\text{for some }s>1 .                        \tag{2}
\]
Another sufficient hypothesis at a flat pole is the pointwise bound, with \(r\) a centered stereographic radius and \(\sigma^2|dx|^2\) the spherical metric in that chart,
\[
              \sigma^2 q_-\ \le\
                \frac{1}{4r^2\log^2(r_0/r)}
                      \qquad (0<r<r_1<r_0).                          \tag{3}
\]
Only the negative part is controlled. These assertions are separate alternatives.

To see this, \(u\) is nonzero in every neighborhood in the nonzonal case by unique continuation in the connected moving set. Circles of fixed polar radius with a nonzero point of \(u\) contain both signs by angular differentiation. Under either hypothesis no nodal domain can be contained wholly in a sufficiently small punctured disk. Otherwise the cut \(u_D=\mathbf1_Du\), extended by zero, would satisfy
\(\int |du_D|^2\le\int q_-u_D^2\)
by the same global integration by parts as in 19-nodal. Under (2), Hölder and the two-dimensional Sobolev inequality on a fixed coordinate neighborhood absorb the right side strictly since the local \(L^s\) norm tends to zero. Use the zero-boundary Poincaré inequality on the fixed neighborhood. Under (3) use conformal invariance of the gradient integral and \(t=\log(r_0/r)\). The radial integral already satisfies the strict Hardy inequality
\[
          \int |\partial_t u_D|^2\,dt\,d\theta>
                    \tfrac14\int |u_D|^2 t^{-2}\,dt\,d\theta ,
\]
by integrating \(|\partial_t u_D-u_D/(2t)|^2\), with equality impossible for a nonzero function vanishing near \(t=0\). The extension vanishes exponentially at infinity by Lipschitz continuity and vanishing at the pole, so the boundary term there is zero.

Finally only finitely many nodal domains can meet a fixed compact annular collar in the punctured disk. Locally at a zero away from the pole the finite-order leading harmonic of \(u\) gives finitely many sectors by the implicit function theorem in polar coordinates after division by its order. Finite order there follows from the half-integer cylinder estimate since \(q\) is locally bounded. A finite cover suffices. As all domains sufficiently near the end must cross such a fixed collar by the preceding exclusion, one fixed domain of each sign accumulates there. This proves the alternatives. No control of the positive part of the slope near the pole was used.

*29 December 2026.*
