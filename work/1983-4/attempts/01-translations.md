# A quantitative reduction by equal translations

[1983-4](../../../catalog/1983/1983-4.json). 29 December 2026 UTC. Candidate extra result for the straight affine problem. Belëv, Parpalak and Utkin, [Задача Арнольда](https://parpalak.com/download/arnold.pdf), Theorems 1 and 2, pp. 4–6, already exclude multiple points and parallel classes of size greater than two from optimal arrangements. The following quantitative version keeps directions fixed in its first step. It does not invoke abstract moves on wiring diagrams.

Fix orientations of unit normals $n_i$ in one open half-circle in the given affine Euclidean coordinates. Take black minus white, assigning black by the sign of the product of the $n$ affine forms with these normals times a constant sign, and denote this signed excess by $S$. Write $m_v$ for finite multiplicities and $s$ for each direction multiplicity. Then

$$
 M(n)-S\ \ge\ \tfrac12\sqrt{\sum_{v:m_v\ge3}(m_v-2)^2}
 +\sum_{\rm directions} b_n(s)
$$

where $b_n(s)=\lfloor s/2\rfloor$ for odd $n$. For even $n$ use $b_n(1)=0$, $b_n(s)=(s-2)/2$ for even $s$, and $b_n(s)=(s+1)/2$ for odd $s\ge3$. The gain can be achieved by arbitrarily small straight-line perturbations. The square-root term alone uses equal absolute displacements of all lines with a choice of independent directions of displacement.

## Equal translations

Subtract $\delta\epsilon_i$ from the $i$th form, where $\delta>0$ is sufficiently small and the $\epsilon_i$ are independent uniform signs. The signed change $F$ is a sum of local changes. Indeed, choose a generic vertical sweep so all lines are nonvertical and distinct old vertices have distinct sweep coordinates. The initial $n+1$ gap signs are unchanged. A crossing of multiplicity $m$ contributes the $m-1$ new gap signs strictly between the extreme lines of its block just to the right. All other gaps continue. This follows by convexity of the regions. The crossing clusters lie in disjoint small vertical slabs, only incident lines meet within each cluster, and the signs of nonincident forms there stay fixed. Thus the change per cluster is the signed difference for its isolated incident lines, multiplied by the fixed external sign. One may choose the sweep direction generic for the finitely many offset patterns, or group simultaneous independent crossings at distinct heights.

Center a vertex at the origin and rescale by $\delta$. The incident lines become tangents $d_i\cdot x=1$, with $d_i=\epsilon_i n_i$. No three are concurrent, and no two are parallel. Their old pencil has signed excess zero. For the tangents, the region containing the origin has sign $P=(-1)^m\prod_{i=1}^m\epsilon_i$ before the external sign. Every other region is specified by a nonempty consecutive block of $d_i$ on the circle spanning an arc shorter than $\pi$, namely those with $d_i\cdot x>1$. Conversely each such block is realized. Extend its arc slightly at both ends without including other points and use the midpoint direction divided by the cosine of the half-length. A sign pattern determines one region by convexity. The start of a block is unique, including a singleton or the full set when possible, since the complementary gap has length greater than $\pi$.

Let $k_i$ count the other $d_j$ strictly within the next counterclockwise half-turn after $d_i$. Blocks starting there have lengths $1,\ldots,k_i+1$. Their signs alternate, starting with $-P$. The cluster therefore contributes, up to external sign,
$$
 P\left(1-\frac m2-\frac12\sum_i(-1)^{k_i}\right)
 =\left(1-\frac m2\right)(-1)^m\prod_i\epsilon_i
 -\frac12\sum_i(-1)^i\epsilon_i^m .
$$
Here incident indices are locally ordered $1,\ldots,m$ by the original normals counterclockwise in the chosen half-circle. Indeed, $k_i$ counts later indices of the same sign and earlier indices of opposite sign, giving $(-1)^{k_i}=(-1)^{m-i}\epsilon_i^m\prod_j\epsilon_j$. The final sum vanishes for even $m$. In particular an ordinary vertex contributes zero.

Thus $F$ is a linear combination of individual signs plus one product over each pencil of size at least three. These products are orthogonal in the uniform distribution on signs. Consequently $\mathbb E F=0$ and $V=\mathbb E F^2\ge\tfrac14\sum_{m_v\ge3}(m_v-2)^2$. Also $\mathbb E F^3=0$. No three nonconstant monomials present can multiply to a constant. Repeated factors cancel in pairs, and otherwise a pencil of at least three labels cannot be covered by two other factors, each sharing at most one of its labels. Three singleton factors alone cannot give a constant either. With $A=\max F$, we obtain
$$
 0\le\mathbb E[(A-F)(F+\sqrt V)^2]=2V(A-\sqrt V).
$$
This proves the first gain, trivially also if $V=0$.

## Directions

All finite vertices are now ordinary. Write each line as $y=m x+b$, orienting each form with positive $y$ coefficient and adjusting the overall sign accordingly. Tilt one member of a parallel class of size $s\ge2$ by replacing $m$ with $m+\eta$. The old crossing signs in the sweep persist, and the only new crossings have $x_j=(b_j-b_*)/\eta$ with the remaining class members in increasing intercept order $j=1,\ldots,s-1$. Here $b_*$ denotes the tilted intercept. The new signed contribution is
$$
 K\sum_{j=1}^{s-1}(-1)^j\operatorname{sgn}(x_j)^{n-s},
$$
with $K=\pm1$ independent of the tilt sign. Indeed each new gap sign equals minus the overall sign times the signs of all other forms there. Within the class these signs are given by the intercept order, and every external form contributes a fixed sign times $\operatorname{sgn}(x_j)$. All tilts can be taken sufficiently small and generic.

If $n-s$ is even this gives zero for odd $s$ and at least $-1$ for even $s$. If $n-s$ is odd, choose an extreme intercept when $s$ is even and the second intercept when $s$ is odd. The absolute gain is then one or two, respectively, with the sign selectable by reversing the tilt. Iterate down to size two for even $n$ and one for odd $n$, introducing only new singleton directions. Summing gives the stated $b_n(s)$.
