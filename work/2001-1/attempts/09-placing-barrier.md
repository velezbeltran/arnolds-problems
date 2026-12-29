# A deficit forced by linear placing · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json) · **Candidate restriction on a class of constructions.** I obtain a matching order obstruction for the positive-linear lifts in [07-placing](07-placing.md). This does not bound the deficit for unrestricted potentials. The outstanding issue is to escape the obstruction via different lifts or constructions. The argument has two independent parts. The combinatorial loss alone obstructs improvements by counting complete stars and good edges. The complex cutting argument below is intended to bound actual regular ovals as well.

Put $n=d-2$, $S=n\Delta\cap\mathbb Z^2$ for the standard triangle, and
$$
 f_t=xy\sum_{p=(u,v)\in S} c_p t^{h(p)} x^u y^v .
$$
The $c_p$ are fixed nonzero real coefficients. Suppose all lattice points occur in a strict lower triangulation. For the first argument take a linear functional $\lambda$ injective on $S$ with both coefficients positive. Assume either successive positive heights increase by a factor greater than two in this order, or $h(p)=G(\lambda(p))+L(p)$ with $G$ strictly convex and $L$ affine. Below I extend both cases to arbitrary signs of the order coefficients. All constants below are uniform in this choice, although how small $t>0$ must be may depend on the data. My proposed upper bound on the number of regular real compact Hessian components for all sufficiently small $t$ is
$$
 g+1-\Omega(d^{5/4}),\qquad g=(2n-1)(2n-2)/2.
$$
The same argument allows an arbitrarily small enough perturbation for each fixed $t$. It does not allow moving the coefficients through uncontrolled scales as $t\to0$.

## A forest of forced negative definite edges

By exchanging coordinates and scaling the order write $\lambda(u,v)=r-\alpha u$ with $r=u+v$ and $0<\alpha<1$. As in [07-placing](07-placing.md), an edge $LH$ with $\lambda(L)<\lambda(H)$ forbids a vector $e$ with
$$
 0<\lambda(e)<\lambda(H)-\lambda(L),\qquad L+e,H-e\in S.
$$
Indeed the two inner heights sum to less than $h(H)+h(L)$, contradicting a common supporting plane at the midpoint. In the growth case each inner height is below half of $h(H)$. In the convex case the two inner order values sum to the two endpoint order values, so strict convexity gives the same comparison of sums after canceling the affine terms. In particular two coordinates cannot both increase strictly along an edge: take $e=(1,0)$. Each triangle is primitive since it contains no further lattice point. The area determinant in $(u,r)$ coordinates is also one in absolute value.

First suppose $\alpha\ge d^{-1/4}$. Take all vertices $p$ with $n/3\le u\le n/2$ and $1\le n-r\le d^{1/4}/10000$. Each is interior for large $d$ and has an outgoing edge increasing $r$ because its incident triangles fill a neighborhood. For any such edge write $\Delta u=X$, $\Delta r=j>0$. Then
$$
 |X-j/\alpha|\le1 .
$$
Indeed if $X<j/\alpha-1$ the increase of $\lambda$ exceeds $\alpha$ and $e=(-1,1)$ is forbidden. The second coordinate at the far endpoint is positive since $X<j/\alpha\le\sqrt d/10000$. If $X>j/\alpha+1$, reverse the edge and use the same vector, since the first coordinate at the far endpoint is positive. Thus the displacement in original coordinates has maximum absolute entry $M\le\sqrt d/1000$ for large $d$.

For actual exponents $(i,j)=p+(1,1)$ write
$$
 V_p=\begin{pmatrix}i(i-1)&ij\\ij&j(j-1)\end{pmatrix},\qquad
 B(V,V)=2\det V,
$$
with $B$ extended bilinearly. For the edge $pq$, displacement $(a,b)$, let $I=i+a/2$, $J=j+b/2$, $Z=V_q-V_p$. Expansion gives
$$
 \det Z=-(I b-J a)^2-(2I+2J-1)ab .
$$
Here $ab\le0$, and $I,J\ge d/5$ for large $d$. Consequently $-B(Z,Z)\ge d^2M^2/25$ and $-B(V_p,V_p)\ge d^3/100$. Also $|B(Z,Z)|\le6d^2 M^2$ and $|B(V_q,V_q)-B(V_p,V_p)|\le8d^2 M$ by the diagonal formula $-2ij(i+j-1)$. Hence $|B(V_p,Z)|\le7d^2M^2$, giving
$$
 B(V_p,V_p)B(Z,Z)-B(V_p,Z)^2
 \ge d^5 M^2/2500-49d^4M^4>0.
$$
The restriction to the two edge coordinates is negative definite.

Now suppose $\alpha<d^{-1/4}$. Take all vertices $p$ with $n/3\le r\le n/2$ and $1\le u\le d^{1/4}/10$. At each such vertex the unit edge decreasing $u$ at fixed $r$ must be present. Indeed every neighbor with $\Delta r=j>0$ has first displacement $X\ge ju$. Otherwise the increase $j-\alpha X$ is greater than $0.9j$. For $j=1$ this contradicts the forbidden vector $(-1,1)$, since $X<u$ ensures positive second coordinate at the upper neighbor. For $j\ge2$ take either positive coordinate unit vector whose coordinate at the upper neighbor is positive. Its order increment is at most one and both shifted points belong to $S$. A neighbor with $\Delta r=-k<0$ has first displacement $Y\ge-u$. Thus $kX+jY\ge0$. These two neighbors cannot enclose the ray decreasing $u$ at fixed $r$ in the interior of their cone. A full star therefore has an edge on the ray itself, necessarily a unit step. Its minor is positive: for actual exponents $(i+1,j),(i,j+1)$ it equals $4ij(i+j)^2(i+j+1)$, so the edge restriction is negative definite.

Choose one indicated outgoing edge per selected vertex. There are $b=\Omega(d^{5/4})$ such edges uniformly, all internal. In the first case they strictly increase $r$, in the second they strictly decrease $u$. With at most one outgoing edge per vertex they form an undirected forest, each component with one sink, hence touching the boundary in at most one vertex. Deleting the corresponding adjacencies from the triangular dual graph leaves it connected: one can detour around each tree inside the triangle, or remove leaf edges successively using a path around the interior leaf's star. This already shows that the full-star and crossing-edge counts in the placing method cannot have an error $o(d^{5/4})$.

## Complex cuts and the actual count

Here are details of the proposed strengthening to a bound independent of how the real arcs are counted. Work in the complex projective plane. Homogenize $p$'s weighted monomial to $m_p=c_pt^{h(p)}x^uy^vz^{n-u-v}$. The homogenized Hessian is
$$
 H_t=\det\left(\sum_p m_p V_p\right).
$$
For each small $t$ one may perturb this degree-$2n$ polynomial to a smooth complex projective curve with real coefficients, preserving any specified finite set of regular compact affine ovals. Use an arbitrarily small perturbation, not necessarily preserving the Hessian form. All local arguments below use finitely many compact torus charts and annuli at each fixed $t$ and survive sufficiently small such perturbations. The complex smooth curve is connected of genus $g$ by Bézout and the plane genus formula.

**No double-line conics.** The three-coordinate conic on any lower triangle has rank at least two. Any two different rows $V_p,V_q$ are independent: dividing by $ij$ recovers the ratios $(i-1)/j,(j-1)/i$, whose product is less than one and which determine $i,j$. If the row span is a plane tangent to the determinant cone, all three rows satisfy
$$
 (A i+B j)^2=A^2i+B^2j
$$
for a common real nonzero vector $(A,B)$. Indeed the radical is generated by a real rank-one matrix and the tangent plane annihilates its kernel vector as a quadratic form. If one coefficient is zero the exponents lie on one line. If both have the same strict sign the equality is impossible. Otherwise take $A>0>B$ and put $L=Ai+Bj$. Then
$$
 i=L(L-B)/(A(A-B)),\qquad j=L(L-A)/(B(B-A)).
$$
Positivity forces either $L>A$ or $L<B$. Two of the three values lie on the same ray, making their two coordinates strictly ordered together. This contradicts the edge restriction above. Thus rank one does not occur. In the rank-two case the row span is a nondegenerate plane. All three pair minors are nonzero and the singular point of the conic has all coordinates nonzero.

**Joining inside a triangle.** Away from the coordinate lines use ratios of the three triangle monomials as coordinates. Unimodularity gives an invertible monomial map on the complex torus. After division by the square of the base monomial, every omitted term tends to zero on compact subsets with derivatives, by the strict height gap. A smooth complex conic minus finitely many points is path connected. Compact paths in its smooth locus persist in the nearby curve with movable endpoints in small coordinate neighborhoods, by the implicit function theorem. For a rank-two conic the two distinct complex lines meet at the torus node. Their nearby branches are also connected locally. For example, in coordinates with limiting equation $z_1^2-z_2^2=0$, project to a small disk in $z_2$ using a slightly larger cutoff in $z_1$. Rouché gives two roots in the cutoff counting multiplicity, and their quadratic discriminant has two zeros counted with multiplicity in the disk by comparison with $4z_2^2$. The quadratic coefficients vary holomorphically by the contour power-sum formula. Both sheets can be joined by following any path to such a zero. Thus in every triangle one can join all the finite list of torus endpoints required below, even when its real conic is empty away from a solitary point.

**Across an edge.** For an interior edge $a,b$ with opposite vertices $p,q$, take $R=m_b/m_a$, $U=m_p/m_a$, $W=m_q/m_a$. The monomial identity is
$$
 UW=C t^\eta R^k,\qquad C\in\mathbb R^*,\quad\eta>0,
$$
for an integer $k$, by unit heights on opposite sides and the strict supporting inequality. In a small closed disk around a root of the edge quadratic in $R$ (always finite nonzero), restrict $U$ to the annulus
$$
 t^\eta/\delta\le |U|\le\delta
$$
for fixed small $\delta>0$. Then $|W|\le C'\delta$. Each omitted monomial ratio is a bounded Laurent power of $R$ times a nonnegative power of either $U$ or $W$, times a strictly positive power of $t$, using the triangle on its own side of the edge. Hence the normalized equation as a function of $R$ is uniformly close to the edge quadratic for small $\delta$ and then small $t$, including after a sufficiently tiny further perturbation at fixed $t$. Rouché gives as many roots in the disk as the multiplicity of the edge root. Along a radial interval in $U$ one can follow a continuous root, including at collisions in the double-root case by the quadratic formula for the two inside roots. At the two ends the limiting ratios are $U=\delta$ on one triangle and $W=C\delta R^k$ on the other. These are compact torus points of the respective conics for fixed $\delta$, smooth because no conic node lies on an edge and $\delta$ can be taken small. The interior paths above can therefore be joined over every uncut edge. The argument needs only one joining path at a double root. It does not assume transversality of such a seam.

For a selected edge the two roots are simple nonreal conjugates by negative definiteness. In each root disk the unique root defines a graph over the whole annulus. Cut along the two conjugate circles $|U|=t^{\eta/2}$ in these graphs. They have no real points. Each side of each circle still joins its own triangle by a radial path. These cuts are mutually disjoint and all the preceding connections avoid the other cuts. Indeed in the limit the normalized monomial coordinates on a cut have support exactly its edge. A compact torus path in a triangle has three nonzero limiting entries, and a path in an edge chart retains at least its own two edge entries. This separates the finitely many charts from all unrelated cuts by compactness. Perturbation sizes may always be decreased with $t$ to preserve the same limits.

**Topological conclusion.** All sides of all cuts belong to a single connected piece after cutting, by connectedness of the remaining dual graph and the preceding paths. No component without a boundary circle could appear since the original smooth complex curve was connected. Cap all boundary circles by disks, extending conjugation by pairing the disks at conjugate cuts. This is possible with an orientation-reversing involution and adds no real points. Cutting $2b$ circles and capping the $4b$ resulting boundaries decreases the genus by $2b$. The real locus is unchanged. Harnack's topological inequality on this capped surface gives at most $g-2b+1$ real circles: the quotient by the involution has Euler characteristic $1-(g-2b)$ and one boundary per real circle, so capping in the quotient gives the inequality. This proves the claimed deficit for every collection of preserved regular compact ovals.

The next argument removes the ordering assumption from the topological step. It leaves the combinatorial problem of forcing enough noncrossing edges without knowing the order.

## Local obstruction for arbitrary primitive mixed triangulations

Here is a second argument. It extends the obstruction beyond positive orders and avoids the global connectivity check for double-root seams. Keep fixed nonzero mixed coefficients and a strict full lower triangulation. No ordering condition is used in this subsection. Let $b_0$ count **interior** vertices incident with at least one edge with positive two-by-two principal minor. (The two diagonal entries are negative, so such a restriction is negative definite.) Then the number of regular compact ovals for small $t$, also allowing sufficiently small perturbations at each fixed $t$, satisfies
$$
 \#\mathrm{ovals}\le g+1-b_0+O_\eta(d^{1+\eta})\qquad(\eta>0).
$$
In particular a deficit only linear in $d$ would require almost every vertex, to within $O_\eta(d^{1+\eta})$, to have no such incident edge.

**Exceptional vertices.** Mark as exceptional only interior vertices touching an internal edge with zero principal minor. The existence of a zero principal minor on an edge through $p$ forces $ij(i+j-1)$ to be a perfect square for its actual exponents. Indeed the two rows are rational and independent. Their span is a tangent plane with a rational radical vector, by solving the two rational linear equations for orthogonality in that span. Its matrix is rank one with rational kernel, giving a rational zero of the binary form with matrix $V_p$. Its discriminant is $4ij(i+j-1)$.

There are only $O_\eta(d^{1+\eta})$ such vertices. For fixed $r=i+j$, put $k^2=ij(r-1)$ and write $r-1=Dv^2$ with $D$ squarefree. Then
$$
 X=(r-1)(2i-r),\qquad Y=2vk,\qquad X^2+DY^2=N=r^2(r-1)^2.
$$
Distinct $i$ give distinct solutions. Divide by the gcd, leaving a primitive solution of norm $N'$ dividing $N$. Its $Y$ coordinate is invertible modulo $N'$ by primitivity, so $X/Y$ solves $z^2=-D\pmod{N'}$. For $N'=1$ the number of solutions is bounded directly. Otherwise the number of residues is at most $4\tau(N')$. Indeed at odd primes not dividing $D$ each of at most two simple roots has a unique lift. At primes dividing $D$ there is just the zero root modulo the prime and no lift to its square by squarefreeness. At powers of two with $D$ odd, two odd roots have difference times sum divisible by the full power, and one factor has valuation one for powers at least eight. This gives at most four roots. For a fixed residue, any two solution vectors have determinant divisible by $N'$ but of magnitude at most $N'/\sqrt D$ by applying the Euclidean area bound after scaling the second coordinate. Thus they are parallel or, only for $D=1$, perpendicular, allowing at most four vectors. Summing over gcd choices gives $O(\tau(N)^2)$ solutions. The elementary bound $\tau(N)=O_\epsilon(N^\epsilon)$ follows by bounding $a+1$ by $p^{a\epsilon}$ for large primes and allowing a fixed factor for each of the finitely many smaller ones. Since $N\le d^4$, summing over $r$ gives the claim.

**Local bypass.** Use the graph of negative definite edges and identify all boundary and exceptional vertices with a single root, discarding loops. Let $b$ be its rank, the size of a maximal forest. Each of the $b_0$ vertices other than the exceptional ones is still incident to an edge. A forest spanning a component on $k\ge2$ vertices has $k-1\ge k/2$ edges, so $2b\ge b_0-O_\eta(d^{1+\eta})$.

Choose a maximal forest in this graph and cut two conjugate circles per chosen edge as above. In a tree with edges choose a nonroot leaf $p$. Its incident triangle conics all have rank at least two since the edge restrictions through $p$ have nonzero determinant. Every remaining incident edge has two simple complex roots. Hence the triangle paths and edge paths above connect all sides of the two cuts at $p$ by going round its cyclic star with the chosen adjacency deleted. No second cut edge is incident with $p$, and cuts on the opposite edges do not obstruct these paths by the support separation already proved. Undoing the two cuts at this leaf therefore does not decrease the number of components. Delete its forest edge, then repeat at a remaining nonroot leaf until all cuts are undone. The result is the original connected surface. Capping the fully cut surface consequently gives the stronger bound $g+1-2b$, hence the displayed bound, with no assumption on singular conics outside the selected stars.

## Placing with coefficients of opposite signs

The midpoint obstruction is unchanged if the orientation of the linear order is reversed: both interior values are still strictly between the two endpoints. Thus both-negative orders are already covered. For opposite signs, exchange coordinates and reverse the ordering if necessary to write $\lambda=\beta r-u$ with $1/2<\beta<1$. Equality at $1/2$ would violate injectivity. On the interior vertices
$$
 n/16\le u\le n/12,\qquad 1\le n-r\le\sqrt d/10000
$$
again choose an incident edge increasing $r$ by $j>0$, with first displacement $X$. As before, $|X-\beta j|\le1$ by the blocker $(-1,1)$. Indeed if $X<\beta j-1$ the far endpoint has positive second coordinate, and if $X>\beta j+1$ it has positive first coordinate. Thus $0\le X\le j$ and for $j\ge2$ we have $X\ge j/4$ (use integrality for $j=2,3$). Write $a=X,b=j-X$ for the offsets. In midpoint exponent notation from the first proof,
$$
 |I b-J a|=|(u+1)j-(r+2)X|\ge d j/25
$$
for large $d$, checking $j=1$ separately at $X=0,1$. Now $ab\ge0$ makes $-B(Z,Z)\ge 2d^2M^2/625$, while $-B(V_p,V_p)\ge d^3/100$. The same bilinear error bound and $M\le\sqrt d/10000$ prove negative definiteness. This supplies $b_0=\Omega(d^{3/2})$, so opposite-sign orders have an even larger forced deficit. A zero linear coefficient would violate injectivity. Consequently **no injective linear placing order under either height condition and the full triangulation assumption can improve the order $d^{5/4}$** in this class. The conclusion concerns the eventual small-$t$ regime and regular compact components.
