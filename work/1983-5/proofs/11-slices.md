# [1983-5](../../../catalog/1983/1983-5.json) · Slicing the projection mesh at a family of gaps

29 December 2026. Candidate auxiliary argument, using the interior mesh of [14-slabs](14-slabs.md), the power and edge arguments of the [paper](../paper.tex), and the schedule of [15-grid](15-grid.md). In this note $X,Y$ are the coordinates of the plane, with projection onto $X$. Put $e=2m$ large and set $k=4$ in 14-slabs.

## Goal

Take $r$ divisible by four in $[e/8,e/4]$ and put $\beta=B(2r+1)$. For fixed $e$, choose $B$ sufficiently large. There is a polynomial $P(X,Y)$ of degree $e$ depending on $t\downarrow0$ with the following properties.

* Its top splits simply and has nonzero axis coefficients, positive on the first axis. It has all $(e-1)^2$ real Morse critical points with nonzero values. There are $e(e-1)$ real regular simple projections on $P=0$, with $e^2/2-O(e)$ or more satisfying $P_X<0,P_{YY}<0$.
* Write $Y=-t^{-\beta}W$. Fix $\kappa>1$ sufficiently close to one, depending on $e$, and $\delta_\pm=(\sqrt\kappa\pm\sqrt{\kappa-1})^2$. On the closed interval between these two $Y$ levels, even slightly enlarged in $W$, there are no projections or ordinary stationary points. On small open neighborhoods of the endpoints in $W$, $P(\cdot,Y)$ has $e$ simple real roots.
* Let $c_r<d_r$ be any two $Y$ levels from these two endpoint neighborhoods, and put $A(Y)=\#\{X:P(X,Y)=0,\ P_X<0,\ P_Y>0\}$. Then
$$
 A(c_r)-A(d_r)\ge e/40-O(1).
$$
* Near $Y=0$ and near both infinities the slices are also simply split and there are no projections or ordinary critical points. The constants and locations of these last neighborhoods may depend on $t$.

## Completing the mesh

Restrict the lifting of 14-slabs to $i,j\ge0,\ i+j\le e$. Every retained point is exposed and the old triangles lying in this region persist. The triangles of the infinite mesh have uniformly bounded diameter. Thus except for an $O(1)$ strip along the boundary, the entire old mesh persists. Raise both $(0,0)$ and $(e,0)$ enough to make the two unit corner triangles lower faces. This follows because a sufficiently steep supporting plane through either corner and the two closest boundary neighbors is strictly below the other vertices. The other points remain exposed. Make all heights generic by a sufficiently small perturbation, but keep equalities on the selected vertical pairs described below. All triangles are unimodular as in the paper. For precision one can first perturb only points in the boundary strips. Any lower face with four or more vertices could only occur on these strips where no vertical equality is required. Every further sufficiently small change preserves this triangulation.

At every interior horizontal edge or interior radial edge (collinear with zero), impose the paper's exceptional rule on the endpoints and both opposite vertices, namely negative at even-even points and positive elsewhere. This affects only $O(e)$ triangles. Indeed there are only boundedly many candidate directions in the interior, so the radial edges lie on a fixed number of lines, and there are no horizontal edges in the interior. Set the coefficient sign at $(e,0)$ positive. This vertex has no exceptional obligations by its unit corner triangle. All other signs are unchanged. Take the resulting signed sum with magnitudes $t^{h(i,j)}$.

By the ordinary, horizontal and radial calculations in the paper every stationary point and fold counted there persists, with nonzero ordinary stationary values. In particular these points come in disjoint families whose second-coordinate orders are exactly the second components of supporting slopes (or the midpoints for exceptional edges). Both the degree-$e$ part and the restriction at $Y=0$ split simply by successive binomial balances of their boundary segments. The top and the full counts give smoothness over the complex numbers. The signs in 14-slabs show at most $O(e)$ losses to the count of right folds with $P_{YY}<0$, since the right folds number $e^2/2+O(e)$ by the alternation argument of the paper. If necessary, after all choices make an arbitrarily small generic perturbation to avoid stationary points and folds at $Y=0$.

## Slope at an active level

At the second slope $\beta=B(2r+1)$ consider
$$
 M_i=\min_{0\le j\le e-i}\big(h(i,j)-\beta j\big).
$$
Before the small perturbations, the minimum is at
$j_i=\min(ki+r,e-i)$, with a second choice $j_i+1$ only for $i=1\bmod 6$ with both indicated rows available. Indeed the quadratic in the row index has equal minima at $r,r+1$, and the 14-slabs table gives the excess on the next row as
$$
 (933,0,40,4525,9070,5397)
$$
repeated periodically. At the raised corners $r>0$ keeps $(0,0)$ out and the last column has only one term.

The $M_i$ form a strictly convex sequence. In unclipped columns this follows from the row slopes. In clipped columns the quadratic contributes a strictly convex excess $Bv(v+1)$ where $v=(k+1)i+r-e>0$ increases by $k+1$ each step. At the first clipped column this excess is strictly positive, and on the next step it more than doubles (the first $v$ is at most $k+1$). Take $B$ sufficiently large for each $e$ to dominate the remaining table terms. The raised last corner only strengthens this. Strictness persists under small perturbations.

Keep the tie only at columns away by a sufficiently large fixed distance from the two ends of the unclipped range, the boundary and the fixed radial lines and their exceptional vertices. Thus both immediate neighbors have unmodified signs, are strictly inside the triangle and are also away from all radial lines. At the other ties give the upper point a tiny additional height. The changes are simultaneous since different active row pairs are disjoint. Each row retains
$$
 \frac{e-r}{6(k+1)}-O(1)\ \ge\ e/40-O(1)
$$
ties, because lines through zero parallel to this row miss it by a growing distance and every other fixed strip meets it in bounded length.

At this $\beta$ no radial midpoint can occur. Such an edge would have to join minimizing exponents, necessarily in consecutive columns by strict convexity. Without a tie, neighboring unclipped exponents have determinant $-r$ and positive ordinate difference $k$. Across the first clipping the determinant is even more negative and the difference can vanish only in the single case $v=k$ at the first clipped column. In the clipped range the difference is $-1$ and the determinant $-e$. Tied columns avoid both exceptions by construction. To remove the possible horizontal midpoint alignment at the clipping transition, perturb heights near its endpoints by tiny generic amounts so that its halfway second slope differs from $\beta$.
 For example the midpoint second slope depends nontrivially on the height of either off-edge vertex, since each has ordinate distance one. These vertices are in the unprotected boundary strip, or are themselves not in protected ties (any triangle adjacent to a protected vertex lies wholly in the original mesh, which has no horizontal edges). Do this generically within all strict requirements. Thus the only triangles contributing stationary or projection points at second slope $\beta$ use a protected tie together with one of its immediate neighbors.

At $W=1$ the tied coefficient cancels exactly and the adjacent column does not cancel. The trinomial zero equation is then impossible, and the logarithmic $X$ derivative cannot vanish either, since the other column has positive first exponent. Thus all limiting second coordinates for projections and stationary points at this slope avoid $W=1$. With only finitely many to avoid we may subsequently choose $\kappa$ as claimed.

## Exchange of signs

For fixed $W$ close to but different from one, each column has a nonzero leading coefficient. Hence the strict convexity gives $e$ separate simple real roots by balancing consecutive columns. The limiting roots and their $W$ derivatives hold uniformly on small closed neighborhoods of both endpoints. For a pair not touching a tie the sign of the root and of $P_X$ is constant on these two neighborhoods together. So is the sign of $P_Y$, since there is no projection in the interval and the same simple binomial root continues through $W=1$.

At a tie $i=1\bmod6$ the leading coefficient after its common power of $t$ is $W^{ki+r}(W-1)$, and both neighboring coefficients are positive powers of $W$. Of the two resulting roots, one has $P_X<0$ (the smaller real argument, since the exterior columns have even first exponent and positive coefficient). For $W<1$ it is from the first pair and is, after positive scaling, asymptotic to
$$
 \frac{1}{W^k(1-W)} ,
$$
with strictly positive derivative. For $W>1$ it is from the second pair and is asymptotic in its own scale to
$$
 -(W-1)W^{-k},
$$
with strictly negative derivative. On $P_X<0$ the sign of $P_Y$ is the sign of $dX/dY$, opposite to that of $dX/dW$. The smaller $Y$ level has $W>1$, so we gain one per tie as desired. This proves the assertions.

All window assertions can be taken on closed intervals with strictly nonvanishing comparisons, and are open in the coefficients for fixed small $t$. For example to rule out new points with $Y$ in a compact interval and $X$ unbounded use the nonzero $X^e$ coefficient in $P$ and $P_X$. These observations justify the final generic perturbation and the simultaneous use of the prescribed windows.

