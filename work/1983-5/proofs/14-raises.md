# [1983-5](../../../catalog/1983/1983-5.json) · Limits of repeated degree increases

29 December 2026. A proposed obstruction specific to the translated construction of [15-terminal](15-terminal.md), with the projection construction of [11-arbitrary](11-arbitrary.md) and degree induction of [14-rate](14-rate.md). It concerns the leading coefficient when a positive fraction of the final degree is obtained through repeated anisotropic increases. It imposes no upper bound on unrestricted polynomials.

Write $A=1/(1-D)$, $h=t^2/8$, $T=(1+h)A$. Assume that every new homogeneous input is obtained by homogenizing an ordinary terminal polynomial of one lower dimension after successive sufficiently large translations, with those lower-dimensional inputs themselves using the usual bounded number of degree increases. We may reverse the coordinate order at any stage. Start at degree $L$ in dimension $n\ge3$ and increase to $U$. Conditional on all the required directional tests, the number of **additional** maxima is at most
$$
 \frac{B_n}{n}(U^n-L^n)+O_n(U^{n-1}),\qquad
 B_n=[t^{n-1}](E+E^2/2),\quad E=T-1+D-h.
$$
Here $B_n/n<T_n$, e.g. $B_3/3=1/3<17/48$. Thus this operation on the standard terminal construction costs a strict leading-order loss when $L/U$ stays bounded away from one.

## Counting all extrema in the standard inputs

Counts below in rank $r$ refer to coefficients in units of degree to the power $r$, with error $O_r(1/d)$ at degree $d$ (constants can depend on bounded ambient dimension). The projection construction has *exactly* the stated leading signed fractions of definite points. Indeed the selected families exhaust the Bézout count. In the two sheets definiteness is equivalent to old definiteness. In the intersection chart the additional direction forces the sign of each nonempty height block to agree with that direction, so the negative numerator and sign-matching conditions are necessary as well as sufficient. The same estimates as for the lower bounds now apply to absolute discrepancies, including the separate rank-two argument and the factor $2^{1-r}$ for larger ranks.

Write 'matched' for an extremum of nonzero value which is a maximum of the log absolute value, and 'unmatched' for a minimum of the latter. The projection construction in rank $r$ has $A_r$ maxima, all positive to leading order. In one variable this follows from interlacing. At the square step $-Q^2+\tau B$, every graph maximum requires a maximum of the smaller height, with exactly the signed match when a further nonempty block is present. This gives the convolution with $D$ and positive sign by induction in dimension. The off-graph family gives no maxima. All minima arise off the graph with negative value, from precisely the matched extrema of $Q$. Thus if $m_r$ denotes their leading fraction, $m_r=2^{-r}(A_r+m_r)$, giving $m_r=D_r$ by the doubling identity. This fixed-point estimate has the stated error for $r\ge2$ by contraction after multiplication by degree, and rank one is direct. Boundedly many increases affect only the error.

For the terminal construction in dimension $r\ge3$ the same graph argument gives exactly $T_r$ maxima to leading order even allowing either sign, and $D_r$ minima from the projection input. In dimension two the split terminal example has $1/2$ maxima and negligible minima by the planar index relation (or the split count itself). Dimension one has total fraction one. Consequently $E$ is the generating series of the total extremum fractions, with zero constant term.

## Directional charts and the two consecutive degrees

For a standard translated homogeneous input of degree $d$ let $p_q(d),u_q(d)$ be the fractions of matched and unmatched extrema, in units $d^q$, of the last chart of its first $q+1$ coordinates. The first chart of its last $q+1$ coordinates gives the very same fractions. Indeed the last chart on an initial interval is a translated lower-dimensional terminal polynomial after restriction to successive tops. In the opposite chart, for a suffix beginning at $i>1$, divide variables by $-L_{i-1}$ and values by $(-L_{i-1})^d$ as in the terminal construction. This reduces to the suffix first chart one level down. Inverting at coordinate $i$ multiplies the old function by a factor tending smoothly to one after constant normalization as $L_i$ increases. This preserves both logarithmic Hessian types, and the full stationary count excludes additional points. For $i=1$ the same inversion argument uses the entire translated polynomial. Repetition reduces to the same terminal polynomial used at the other endpoint. When the reduction stops at a binary split top both complementary charts have only matched extrema by interlacing. Positive coordinate dilations and nonzero constant factors do not change this argument. Thus $p_q+u_q=E_q+O_n(1/d)$ for $q\ge1$. Reversing the order just exchanges the two roles.

At an increase from $d$ to $d+1$, in direction $j$ the limiting radial expression after normalization is $b^d(P+bJ)$, where $P$ is the old prefix chart in $j-1$ variables and $J$ is the new suffix chart in $n-j$ disjoint variables. The stationary radius is $b=-dP/((d+1)J)$. The value $v=b^dP/(d+1)$ has sign opposite to the radial curvature. For a maximum we therefore need $v>0$. The reduced log absolute value is
$$
 (d+1)\log|P|-d\log|J|+\text{constant}.
$$
Thus both a matched old extremum and an unmatched new extremum are necessary whenever their respective blocks are nonempty. The separated Morse families exhaust the added count. In units $d^{n-1}$ this bounds new maxima by
$$
 p_{n-1}(d)+u_{n-1}(d+1)+
 \sum_{i+j=n-1,\ i,j\ge1} p_i(d)u_j(d+1)+O_n(1/d).
$$
Each product is at most $(p_i(d)E_j+E_i u_j(d+1))/2+O_n(1/d)$. The resulting bound is $X(d)+Y(d+1)+O_n(1/d)$ where $X=p_{n-1}+\tfrac12\sum p_i E_j$ and $Y$ uses $u$ in place of $p$. Thus $X(d)+Y(d)\le B_n+O_n(1/d)$. Sum after weighting by $d^{n-1}$ and absorb the endpoints, including any exceptional initial input, into $O_n(U^{n-1})$. This gives the stated upper bound.

## Strict comparison

Coefficientwise $D'\ge1/2-t/4+D$. Indeed $jD_j\ge D_{j-1}$ for $j\ge3$ by direct computation for $j=3,4$, and thereafter by $D_j=A_j/(2^j-1)$ and $A_j\ge A_{j-1}/2$. Using $1+E=T+D-h$ gives
$$
 2T'-2E-E^2\ge 1+A^2[(1+h)(h+2D(D-h))-(t/2)(D+h)]-(D-h)^2
 \ge 1+h A^2.
$$
For the second inequality use $2D(D-h)=(D-h)^2+D^2-h^2$ and $D(D-t/2)\ge hD\ge (t/2)h+h^2$. Taking coefficients proves the strict claim for every $n\ge3$.

## A different obstruction in three variables for elementary tropical triangulations

Here the homogeneous input $J(x,y,z)$ of degree $d$ need not have the translated structure. Assume the following specific tropical mechanism at each increase, in a fixed order of coordinates. Take the exponent triangle of $(y,z)$, with corner $O=(0,0)$ corresponding to $x^d$. Assume all three axis coefficients are present, the regular lower subdivision is a triangulation, and after removing $O$ the new lower subdivision is again a triangulation. Require each triangle in either subdivision to be **elementary in the following sense**. Its normalized area and unordered lattice edge lengths must be one of
$$
 (1;1,1,1),\quad(2;1,1,2),\quad(4;2,2,2).
$$
These are precisely triangles whose edge difference lattice has quotient killed by two, as usual when binomial systems realize the entire mixed count in real roots. Assume the full real stationary chart requirements used for each ordinary anisotropic increase, and that all but $O(d)$ stationary points of $J(1,y,z)$ come from the nonzero, nondegenerate trinomial limits of the deletion triangulation, with nonzero leading value **before** restoring the constant. Use generic lifting heights (in particular no coincidence of a deletion triangle plane with the lifted corner). All $O$ constants must be uniform in degree. These are restrictions on the method, not consequences of reality alone.

Then the leading coefficient of maxima contributed by a run from $L$ to $U$ is at most
$$
 \frac13\left(\frac12+\frac38+\frac{3}{2\pi^2}\right)(U^3-L^3)
 +O(U^2\log(2U)).
$$
The factor in parentheses is less than $17/16$. Thus this method also falls short of $17/48$ in a macroscopic run.

To prove it, the last-direction term of an increase from degree $d$ uses at most $d^2/2+O(d)$ matched plane extrema by the plane index bound. The middle-direction term uses at most $d^2/4+O(d)$ when $d$ is even. Indeed $v>0$ requires a positive maximum of the old line polynomial, and the new line polynomial has at most half unmatched extrema up to bounded error. The latter follows by alternation of log maxima and minima on each nonzero interval, with maxima next to any zero when a critical point is present. When $d$ is odd $v>0$ requires a negative maximum of the **new** line, so the product is at most $d^2/2+O(d)$. This averages to the $3/8$ term.

For the first-direction term we bound unmatched plane extrema of $J(1,y,z)$ in degree $d$. At a stationary trinomial with nonzero coordinates let $p,q,r$ be its exponent vectors and normalize the three signed term values by their sum. The results are the barycentric coordinates of $O$, all nonzero. In log absolute coordinates the log absolute Hessian is the sum of the three outer products of exponent vectors weighted by those barycentrics. Its inertia is that of the diagonal barycentric matrix with one positive direction removed, by adjoining a last coordinate one to each exponent vector and using the barycenter identity. Thus no log minimum is possible since $O$ is outside the triangle. A log maximum requires two negative barycentrics. Each triangle supplies at most its normalized area in points since the two independent monomial ratios are fixed.

Restoring the constant leaves the stationary locations unchanged. Only in the new triangles retriangulating the old star of $O$ can the constant dominate, since every old triangle away from the corner lies on a strict lower supporting plane below that corner. In a new triangle where the constant dominates, the only way to supply an unmatched extremum is to reverse the sign of the leading value at a log maximum. It suffices to bound the mass of triangles with two negative barycentrics in this region.

For a counterclockwise directed edge $p\to q$ assign weight
$$
 \operatorname{sgn}\det(p,q)\,\gcd(|p_1-q_1|,|p_2-q_2|).
$$
The three signs around a triangle are exactly the signs of the opposite barycentrics. Their weighted sum $S$ is nonpositive when two are negative, by the edge length lists. Otherwise $S$ is at most normalized area, since not all three signs are positive. In a collinear case with one sign zero the other two have opposite signs, as $O$ is outside. Interior edges cancel in the sum over the retriangulated region. All outer edges of the original star opposite $O$ have positive sign. Its two radial boundary edges have lengths at most two. The part removed from the convex hull by deleting $O$ lies in the triangle bounded by the two axis neighbors and $O$, hence has bounded area and bounded lattice boundary length. Consequently the total possible mass of log-maximum triangles is at most
$$
 \text{normalized star area}-\text{star lattice boundary length}+O(1)
 =2\,\#\{\text{interior lattice points of the star}\}+O(1)
$$
by Pick's formula. Every original triangle has no interior lattice point, so these points occur only at midpoints of doubled radial edges. They are primitive vectors of positive coordinates with sum at most $d/2$. Their number is at most $3d^2/(4\pi^2)+O(d\log(2d))$ by Möbius inversion of the triangular count, using $\sum \mu(k)/k^2=6/\pi^2$. This gives the remaining term. Summation over degrees absorbs the one-degree shifts and any exceptional starting top.
