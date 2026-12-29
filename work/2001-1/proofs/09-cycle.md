# Independent trace of the degree-twelve Hessian patchwork · 2026-12-29

[2001-1(a)](../../../catalog/2001/2001-1.json) · **Independent audit of 07's candidate construction.** For
$$
 f_t=xy\sum_{a=(u,v)\in10\Delta\cap\mathbb Z^2}t^{h(a)}x^uy^v,
 \quad h(u,v)=100\max(70-9u-7v,9u+7v-72,0)+u^2+uv+v^2
$$
with $\Delta$ the standard unit triangle, the count after a sufficiently small generic quadratic perturbation at fixed sufficiently small $t>0$ is **102 regular compact ovals**. This is a check on a lower bound, not optimality. The comparison value from [Bertrand and Brugallé, Theorem 1.1](https://arxiv.org/pdf/0904.4652) is 100. The calculation does not assume a rule for the number of components contributed by a graph cycle.

Run `python3 work/2001-1/experiments/09-cycle.py` with assertions enabled. The [script](../experiments/09-cycle.py) solves for the integer plane on every primitive triple and checks the strict supporting inequalities on all other points. There are 100 such triangles, so their disjoint interiors account for the full area. Write
$$
 w(u,v)=(u(u+1),(u+1)(v+1),v(v+1)),\quad W=\sum_a m_a w(a).
$$
Here $m_a$ is the weighted homogeneous monomial as in [07's charts](../attempts/07-forest.md). The conic equation is $W_1W_3-W_2^2=0$. The matrix of twice this equation has negative diagonal. The 135 internal edges have 122 positive and 13 negative principal minors, with none zero. On the boundary the 20 segments on the coordinate axes have zero minor, while the ten at infinity are negative definite restrictions. They can have no escaping zero even as $t$ tends to zero: a normalized limiting vector there must be supported on a single such edge by the supporting-plane argument.

Each nonsingular triangle gives a projective circle, since the three rows of its linear transformation are independent. The crossing-free triangles comprise 52 such circles and 35 singular conics. Each singular case has all three minors positive and hence rank two with negative plane image. Its unique real zero has all three monomial coordinates nonzero. The other 13 triangles meet respectively one, two and three crossing edges in four, five and four cases.

**Ordering and identifying the crossings.** Parametrize each nonsingular conic by the *same* projective parameter via $W=(1,z,z^2)$ and $W=(0,0,1)$ at infinity, thereby choosing a lift with positive trace. For a crossing edge $a,b$, let $q=w(a)\times w(b)$. The cuts are the two roots of $q_1+q_2z+q_3z^2$, both finite and simple by the integer checks. The script replaces the square root of the discriminant times $10^{10}$ by its integer floor and rounds down the scaled root. The error in the scaled root is less than two units. Successive labels in each triangle differ by more than four, so the cyclic order is certified. The join across an edge must identify the same parameter since $W$ lies on its shared line at the cut.

On each side with third vertex $p$ the opposite coordinate equals
$$
 m_p=(q_1+q_2z+q_3z^2)/(w(p)\cdot q).
$$
Its sign on the two outside intervals is the sign of $q_3(w(p)\cdot q)$, and between the roots it reverses. Every crossing has strictly positive off-diagonal coefficient, so both surviving coordinates have the same sign. Positive trace makes both positive. Thus the neighboring transverse parameters have equal signs by the monomial product identity in [07's edge analysis](../attempts/07-forest.md), since all coefficients are positive. This computes the pairing at *each* cut without assumptions about chord position or the topology of the dual graph.

Joining all 52 local arcs this way gives thirteen cycles of length two, one of length four and one of length 22. Hence the crossing part contributes 15 circles. The arc count sums to 52 and every arc has degree two with multiplicities.

**Analytic checks.** The only boundary tangencies are along ordinary coordinate lines in the full projective plane. The corresponding smooth conic passes through the axis in the chart including its zero transverse coordinate. No arc is cut off by an artificial restriction to one orthant. For an internal crossing, fixing a small interval around the nonzero survivor ratio, the edge equation has a nonzero derivative there. The neighboring transverse ratios have product $t^\delta$ times a fixed integer power of that survivor ratio, $\delta>0$. In the connecting strip where both transverse ratios are small, each omitted monomial can be written using the triangle on its side as a positive power of $t$ times a bounded Laurent power of the survivor ratio and a nonnegative power of the transverse ratio. The same estimates hold for the survivor derivative after eliminating one transverse variable by the product identity. Hence the implicit equation gives one joining branch for each permitted sign at each cut. Compactness after monomial normalization excludes other pieces.

In the 35 singular charts the Hessian entry triple on the affine torus is $(xf_{xx}/y,f_{xy},yf_{yy}/x)$, up to a common nonzero chart factor. Its limit after division by one surviving monomial has independent differential into the negative plane at its zero. Projection along a positive vector therefore has a nearby zero for small $t$, persisting under sufficiently small coefficient perturbations at fixed $t$. A constant symmetric Hessian shift avoiding the image of the negative of the original Hessian map makes the entry triple nonzero there. Such shifts exist arbitrarily close to zero since the plane has image of three-dimensional measure zero under a smooth map into three-space. At each projected zero the determinant is then positive. The strict negative second derivative of the limiting quadratic in chart coordinates persists on a small disk with negative boundary. Each disk yields one regular oval, as in [07's resolution argument](../attempts/07-long-chain.md). A single small shift works for all finitely many disks, preserving the other 67 compact circles. The count is $35+52+15=102$.

## Independent quantitative check of the asymptotic construction

The [06 sign proof](../attempts/06-asymptotic.md) and [07 arc proof](../attempts/07-asymptotic.md) use a different height from the finite example. I find the leading estimate $2d^2-O(d^{3/2})$ valid. Here is a uniform choice of the height base for the sign argument. This addresses potential failures close to ties where discarding all but two monomials would be unjustified.

Set $D=d+2$, $n=d-2$, $m=1+\lceil3\sqrt d\rceil$, $s=(m,1-m)$, $w=(m+1,-m)$ and $E=\{s,w,s+w\}$. They are offsets of coordinate sums **one, one, two**. Write $a=As+Bw$, $h(a)=A^2-AB+B^2$. Take $f=xy\sum_{a=(u,v)\in n\Delta}p_a$ with $p_a=D^{-200 h(a)}x^uy^v$ and integral indices. In particular the required $\lambda$ of 06 can be taken to be $D^{200}$. Use centers $u\ge2m+1$, $v\ge2m-1$, $u+v\le n-2$, giving $\binom{n-4m}{2}$ centers when $n\ge4m+2$. All six neighbors are present, including when a neighbor is on a coordinate boundary.

Let $B_{ab}$ be the matrix in twice the Hessian determinant. On an oriented edge with offset in $E$ let $(i,j),(k,l)$ be actual exponent pairs, $r=i+j$, $r'=k+l\le2r$. Then $|il-jk|\ge(m-1)r$ and
$$
 B_{ab}=(il-jk)^2-il(i+l-1)-jk(j+k-1)\ge(9d-4d)r^2.
$$
Indeed the two deductions sum to at most $2drr'$. Both absolute diagonal entries are at most $2dr^2$. Thus $B_{aa}+2B_{ab}+B_{bb}>1$, with positive interaction stronger than either diagonal in magnitude. Globally $|B_{ab}|\le4D^4$, $B_{aa}\le-2$, and there are at most $D^2$ labels.

Use logarithms to base $D$. Let $Z=(\log_D |x|,\log_D |y|)$ and center coordinates
$$
 \xi=s\cdot Z-200(2A-B),\qquad \eta=w\cdot Z-200(2B-A).
$$
The log ratio at offset $Is+Jw$ is $I\xi+J\eta-200q$, where $q=I^2-IJ+J^2$. On the hexagon $|\xi|,|\eta|,|\xi+\eta|\le200$ the linear part is at most $200M$ for $M=\max(|I|,|J|,|I-J|)$ by evaluating at the six vertices. For $M\ge2$, completing squares gives $q\ge3M^2/4\ge M+M/2$. Even at sup-norm distance 24 from this hexagon the log ratio is then at most $-52M$. The six neighbors are exactly $M=1$. These facts prove that the hexagon is exactly the dominance region and control all nonneighbor terms.

For each edge set $b=a+e$ and use third neighbors $c,d'$ as follows in offsets from $a$:
$$
 (e,c-a,d'-a)=(s,s+w,-w),\ (w,s+w,-s),\ (s+w,s,w).
$$
Write $\ell,\mu,\nu$ for the log magnitudes of the ratios to $p_a$ at $b,c,d'$, respectively. They satisfy $\mu+\nu=\ell-200$. The strip $|\ell|\le8$, $\mu,\nu\le16$ lies within sup-norm distance 24 of the side $\ell=0$ of the hexagon. For the first offset, $\xi=200+\ell$ and $-216\le\eta\le16-\ell$. The second follows by exchange. For the third, $\xi+\eta=200+\ell$ with both coordinates at most 216, so each lies in $[-24,216]$. Clamping to the side gives the stated distances. The other three neighbor log ratios are at most $-152$ there. Keep only the larger of the two third ratios, since the smaller has log at most $-96$. If normalized by the largest absolute surviving entry, the total error in twice the determinant from discarding all other entries is bounded by $4D^8D^{-96}<1$. At the side midpoint both third ratios can be discarded.

In the positive quadrant the center is negative by domination and the whole hexagon boundary positive. Indeed a tied neighbor contributes the binary value above and the surviving third entry has relative magnitude in $[0,1]$. Its interactions with the first two are positive and outweigh its diagonal. In the unique other quadrant making the ratio at $e$ positive, both third ratios are negative by the basis modulo two. Use the strip in that quadrant. At $\ell=0$, $\mu=\nu=-100$ the determinant is positive. On the boundary $|\ell|=8$ the positive interaction of the two same-sign terms after normalization is at most $8D^{-4}$, all remaining cross terms of the retained triple being nonpositive. On $\mu=16$ or $\nu=16$ the third term dominates by a factor of at least $D^8$, giving the same bound. One diagonal contributes at most $-2$, so the entire boundary is strictly negative.

Distinct selected sides in any one quadrant have the same offset and cannot share endpoints: a triple of maximizers has all three different edge parities. In the global coordinates $(s\cdot Z,w\cdot Z)$ each such side is horizontal, vertical or of slope $-1$ with endpoints in $200\mathbb Z^2$. Parallel distinct lines of the same family are separated by at least 100 in sup norm, and collinear disjoint segments by at least 200. Thus the strips are disjoint. The positive-quadrant hexagons have disjoint interiors. Every sign region forces a compact connected component by the intermediate value theorem and its strict boundary sign. The finite signs persist under sufficiently small perturbations. Rank zero at an affine point imposes three independent conditions, while rank one with a specified kernel and vanishing determinant gradient imposes four independent conditions on the quadratic and cubic Taylor jets. The point and direction parameters have dimensions two and three respectively in these incidence counts. Avoiding the exceptional images therefore gives regular ovals simultaneously, as in 06.

This proves at least $4\binom{d-2-4m}{2}$ compact components. The affine normalization bound used in [the quartic audit](09-quartic.md) gives at most $r(r-1)/2+1$ total for a factor of degree $r$, including a conjugate pair by Bézout. These bounds are superadditive on positive integers. Hence the total and compact maxima divided by $d^2$ both tend to two. The exact deficit remains unresolved.
