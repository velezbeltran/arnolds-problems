# [1983-5](../../../catalog/1983/1983-5.json) · A neighborhood obstruction from critical lines

29 December 2026. Candidate extension of the arbitrary-perturbation argument in [12-rational](../attempts/12-rational.md), using its projective elimination and annulus test. This concerns neighborhoods of specified singular quartics only.

Let $k\ge1$, $m\ge3$, $n=k+m+1$. Use variables $(x,Y,t)$ of dimensions $k,m,1$. Consider
$$
 B=P(x,Y)+2t x\cdot A(x,Y)-t^2|x|^2,\quad
 U(Y)=(P+|A|^2)(0,Y),\quad L(Y)=A(0,Y)\cdot \partial_x(P+|A|^2)(0,Y),
$$
where $P$ has degree at most four, $A$ at most two. Assume $U$ is generic as below and $L$ is nonzero at every stationary point of $U$. These conditions hold generically since $P(0,Y)$ is free and then the first $x$ derivatives and $A(0,Y)$ can avoid the finitely many exclusions. Put
$$
 h_3=9,\qquad h_m=\binom{m+3}3-m\quad(m\ge4).
$$
In a coefficient neighborhood of $B$, **all** degree-at-most-four polynomials have at most
$$
 \frac{3^n+1}2-\left\lceil\frac{3^m+1-2h_m}4\right\rceil
$$
strict maxima. The improvement over the component bound is three for $m=3$, five for $m=4$. No rate condition on the coefficients is imposed.

## Generic interpolation

Require $U$ to have smooth complex projective top and $3^m$ simple stationary points with distinct values. On **any** $h_m$ of those points require the following.

* For $m\ge4$, evaluation of degree-at-most-three polynomials without the pure cubes is injective.
* For $m=3$, evaluation of these same polynomials has rank nine. Write $C$ as the general element of its eight-dimensional kernel and $H=U_{YY}$. Set the value and first derivatives of $2D_2-\nabla C^t H^{-1}\nabla C$ equal to zero on these nine points, where $D_2$ is an arbitrary quadratic including lower terms. Require rank ten in its ten coefficients. Eliminate those coefficients by linear combinations of the equations. Require the remaining homogeneous quadratics in the eight kernel coefficients, multiplied by each of the eight variables, to span all 120 cubics in these variables.

Also require the coefficient matrix of the pure cubes in the partial derivatives of $U$ to be nonsingular. We verify all the conditions now.

At $U=\sum_i(Y_i^4/4-Y_i^2/2)$ the stationary set is the grid $\{-1,0,1\}^m$. Smoothness, simplicity and the pure-cube condition hold. Values can be separated by small linear perturbations since each continued value has the critical location as its linear-perturbation derivative. For $m\ge4$ evaluation on the whole grid is injective by successive univariate interpolation, so some subset gives a nonsingular square matrix. For $m=3$ the subset in zero-based lexicographic positions
$$
 2,3,4,8,14,15,18,20,24
$$
gives the required ranks. The exact finite calculation in [15-rank.py](../experiments/15-rank.py) takes ranks modulo 1009 and returns 9 for cubic evaluation, 36 for the combined linear system (including ten pivots on the quadratic polynomial), and 120 for the multiplied equations. The script uses the row-reduced kernel basis, the diagonal Hessian entries $3Y_i^2-1$, and the ordinary product rule with $(1/H_{ii})'=-6Y_i/H_{ii}^2$. A nonzero pivot modulo that prime lifts to a nonzero rational pivot. Run with `python3 work/1983-5/experiments/15-rank.py`.

Here is why one subset suffices. In complex coefficient space away from singular tops and nonsimple criticals the stationary points form a finite covering by the implicit function theorem and the bound at infinity from the smooth top. Its monodromy is the full symmetric group. Indeed at the grid vary one summand in variable $z=Y_i$ by
$$
 \lambda z+\epsilon z\sum_{j\ne i} c_j Y_j .
$$
For $\epsilon=0$ each of the two simple branch parameters of $z^3-z+\lambda=0$ gives a collision in every fiber of the other coordinates. The positive and negative folds exchange respectively the middle root with one of the two outer roots, and with the other. The other equations have invertible derivative in those coordinates. Eliminate them near each collision and solve the remaining equation and its $z$ derivative for the branch point and parameter. These are simple folds by the nonzero second derivative. Their parameter velocities in $\epsilon$ are $-\sum c_j Y_j$, all different for generic real $c_j$. Thus for small nonzero $\epsilon$ a loop about one split parameter exchanges exactly one neighboring pair. To identify labels, approach the original fold along the real segment from zero up to a small fixed disk containing its cluster, then travel within that disk. The different two-root neighborhoods there stay disjoint by continuity. Transport back to the grid at $\lambda=0$. All grid edge transpositions occur, and the grid is connected.

Consequently a nonzero evaluation minor for one labeled subset continues to a nonidentically zero minor on every labeled subset. For the second test one may clear the Hessian and row-reduction denominators, including the first nonzero pivot minor in the product. Simultaneous nonvanishing is generic: the product over all ordered subsets is symmetric in the stationary points and algebraic in the coefficients, with finite possible branches permuted by continuation. Equivalently take the product over every labeling in the splitting field of the stationary equations. These nonzero products are rational in the coefficients, giving nonempty Zariski open conditions also over the reals.

## Many branches must be constant

Suppose a sequence converging to $B$ violates the bound. Preserve a finite witnessing list of strict boundary gaps and perturb its members generically so all have smooth complex top, $3^n$ simple stationary points, and distinct real critical values. Write $D=3^n$ and $M$ for the real maximum count. By [the component argument](15-higher.md),
$$
 D+1-2M\ge \#\{\text{nonreal points}\}
       +\#\{\text{real points with at least two positive Hessian directions}\}.
$$
Indeed at least $M-1$ index-one points of the negative are required to merge components. Thus the number of points on the right is strictly less than $(3^m+1)/2-h_m$, using integrality of $M$.

In the homogeneous chart $t=1$ write $(b,h)$ for the coordinates corresponding to $Y$ and the homogenizing coordinate. Eliminate the $x$ derivatives near the origin by the Hessian $-2I$ of the limit. The reduced analytic functions $S_i(b,h)$ converge on a fixed complex neighborhood. The limit begins with the homogenizations of $U,L$ in degrees four and five. Indeed solving gives $x=\widetilde A(0,b,h)+O_3$ and the square in $B=P+|A|^2-|tx-A|^2$ costs order at least six. Translate $b$ by a vector tending to zero so the pure cubic coefficients of $S_i(b,0)$ vanish. This is possible by the pure-cube matrix condition. These changes amount to real affine shears.

Let $S_{ij}$ denote the homogeneous Taylor terms and set $s_i=\max_{0\le j<4}\|S_{ij}\|^{1/(4-j)}$. This tends to zero and is positive because otherwise the perturbed leading form would have a singular point. With $v=s_i t$, $h=s_i/v$, the reduced affine height is
$$
 h^{-4}S_i(hY,h)=V_i(Y,v)+h L_i(Y)+O(h^2),\qquad
 V_i=\sum_{j=0}^4(v/s_i)^{4-j} S_{ij}(Y,1),
$$
where $L_i\to L$. The remainder is analytic with uniform bounds near bounded $Y$ and small $h$. Along a subsequence $V_i\to V$, a quartic with $V(Y,0)=U(Y)$, depending nontrivially on $v$ by normalization, and with no pure cubes in its $v$ coefficient.

At least $(3^m-1)/2$ stationary points $a$ of $U$ are nonreal or not maxima, by the component bound. For each solve the $Y$ equations near $a$ treating $v,h$ as independent small variables. Write $M_i(v,h)$ for the resulting height and $M_0$ for its limit. Then $M_{0,h}(0,0)=L(a)\ne0$. If $M_0(v,0)$ varies first at degree $j\ge1$, the derivative
$$
 M_{i,v}(v,h)-(s_i/v^2) M_{i,h}(v,h)
$$
after substitution has winding $j-1$ on a small fixed outer circle and $-2$ on the inner circle of radius $s_i^{2/3}$ by dominance. This gives $j+1$ simple stationary points in the annulus by the argument principle, since all lifts are simple. These neighborhoods are separate for distinct $a$. If $a$ is nonreal, all those points are nonreal. Otherwise the $Y$ block retains a positive direction. If none of the counted points incurs the cost above, all zeros must be real with negative reduced second derivative by the Schur complement. Each of the two real intervals would then allow at most one downward crossing, and the signs at the two inner endpoints agree by the leading term $-s_i L(a)/v^2$, so only one interval allows any. This contradiction shows that each varying branch costs at least one unit. Consequently at least $h_m$ branches have $M_0(v,0)$ constant.

## Interpolation contradiction

Each constant branch is a stationary line of $V$. In fact the solutions of $V_Y=0$ satisfy $|Y|\le C(1+|v|)$ by smoothness of the top of $U$, dividing by $|Y|^3$ otherwise. The solutions are simple outside finitely many parameters since at zero they are simple and the top in $Y$ is fixed and smooth. Continue a constant branch along any loop based at zero avoiding the exceptional parameters. Its value is unchanged, so it returns to the same point by distinctness of stationary values. Thus it extends single-valuedly and the exceptional parameters are removable by boundedness. Linear growth makes this entire solution affine. The remaining derivative $V_v$ vanishes along it by constancy.

Write
$$
 V(Y,v)=U(Y)+vC(Y)+v^2D_2(Y)+v^3E(Y)+v^4F .
$$
At the $h_m$ selected points $C$ vanishes. For $m\ge4$ this forces $C=0$ by interpolation. For $m=3$ let $g=H^{-1}\nabla C$ near each point. The stationary line is $Y=a-vg(a)$ by its first derivative at zero. Comparing order two along this line, first for the value and then for $V_Y=0$, gives at $a$
$$
 2D_2=\nabla C^t H^{-1}\nabla C,\qquad
 2\nabla D_2=2 C_{YY}g-U_{YYY}[g,g]
            =\nabla(\nabla C^t H^{-1}\nabla C).
$$
Since $C$ lies in the eight-dimensional kernel, the interpolation condition forces every cubic monomial of its basis coefficients to vanish. Again $C=0$. The lines are now constant in $Y$. Thus $D_2,E,F$ vanish separately together with their first derivatives there, by the stationary line equations. Hence they vanish identically by the stated interpolation conditions. This contradicts the dependence on $v$.

The argument gives no obstruction at exceptional interpolation data, nor does it restrict quartics outside these neighborhoods.
