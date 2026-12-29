# [1983-5](../../../catalog/1983/1983-5.json) · A three-coordinate block in the last graph step

**Candidate proof, 29 December 2026.** Combine [11-projective](11-projective.md), [15-ternary-base](15-ternary-base.md), [15-three](15-three.md) and [11-transfer](11-transfer.md). In every fixed dimension $n\ge4$ the proposed improvement is
$$
 M_n^{\rm real}(d)\ \ge\
 \left(T_n+\frac5{384}S_{n-3}\right)d^n-O_n(d^{n-1}),
 \qquad T_n=\tfrac12(3/4)^{n-1}+2^{-n-1}+2^{3-n}/96,\qquad
 S_j=\tfrac12(3/4)^{j-1}\quad(j\ge1).
$$

## Block requirements

Take $a\ge2$, $m=2a$, $e=2m$. Use coordinates $(z,x,y)$. We construct a degree-$m$ polynomial $R$ such that

1. $R$ has $(m-1)^3$ real Morse points of nonzero value, including at least $(1/4)m^3-O(m^2)$ extrema.
2. On $R=0$ the projection to $z$ has $m(m-1)^2$ selected real Morse points, all regular on the surface, with at least $(11/24)m^3-O(m^2)$ extrema.
3. For all sufficiently large $|z_0|$, the restriction $R(z_0,x,y)$ has $(m-1)^2$ real Morse points of nonzero value. On its zero curve the projection to $x$ has $m(m-1)$ real Morse points, all regular on the curve, half maxima and half minima up to $O(m)$.
4. For such $z_0$ and sufficiently large $|x_0|$, the restriction $R(z_0,x_0,y)$ has $m$ simple real roots.

### The planar height

Use the $m$ lines $A_i=x-i+i^2y$, $1\le i\le m$. Their crossings are $(ij/(i+j),1/(i+j))$, with $D_{ij}=\prod_{h\ne i,j}A_h$ of sign $(-1)^{j-i-1}$ at the crossing when $i<j$. Each remaining factor is $(h-i)(h-j)/(i+j)$. Thus there are no triple intersections. With $\rho>0$ sufficiently small put
$$
 P=\prod_i A_i+\rho^2\sum_{i<j}D_{ij}.
$$
Each bounded chamber gives a persisting Morse point by strict concavity of the log absolute product. At every crossing a Morse saddle persists with nonzero value $\rho^2D_{ij}+O(\rho^4)$ evaluated using the original crossing. This exhausts $(m-1)^2$ points. At least $m^2/4-O(m)$ are maxima. Indeed the chamber directly above each crossing, between its two lines, has sign $-\operatorname{sgn}D_{ij}$ and that unique lowest vertex by convexity. Half the crossing signs are negative up to $O(m)$, and only $2m$ chambers are unbounded.

On the zero curve of $P$, the height $y$ has two simple folds near each crossing since the local equation up to scaling tends to
$$
 (X+i^2Y)(X+j^2Y)+1=0 .
$$
There $P_y\ne0$ and $P_{xx}$ has the sign of $D_{ij}$. Also $P(0,0)>0$, $P_x(0,0)<0$, and $P(x,0)$ has $m$ simple positive roots with $m-1$ interlacing critical points. The line misses all plane critical points since before smoothing $P_y/P=\sum i^2/(x-i)$ is negative at every stationary abscissa on $y=0$. Subtract $x^2\sum 1/(x-i)=0$ to obtain $-\sum(i+x)$.

### A smoothed arrangement

Use exactly the construction of [15-three](15-three.md) with $a$ planes instead of $m$, degree-$m$ height $P$, $x_0=c=0$, and distinct positive $\lambda_i$ sufficiently close to 1. In particular
$$
 \ell_i=z-t\lambda_i y-t^2\lambda_i^2 x-t^3\lambda_i^3,\quad
 \delta_{ij}=-(\lambda_i-\lambda_j)^2
 (x/t+2\lambda_i+\lambda_j)(x/t+\lambda_i+2\lambda_j).
$$
Take the same $\delta_{ijk}$ using the derivatives of $P$, smoothing $\epsilon$ and smoothed product $Q$. Put $R=-Q^2+\tau P$. As always take $t,\epsilon,\tau$ successively small and positive. The proof for $R$ needs the plane Morse count, the real Morse count on $y=0$ with $P_y\ne0$ there, and $P_x(0,0)\ne0$, all supplied above. Its selected critical values are nonzero since the limiting height on each stratum has nonzero critical values, including $P(0,0)$ at triples and pair-coefficient zeros. The count of extrema is at least
$$
 a\big(m^2/4-O(m)\big)+\binom a2 \frac m2+2\binom a3+\binom{a-1}3
 =m^3/4-O(m^2),
$$
from the plane maxima, pair maxima, triple maxima and bounded chamber minima respectively. This proves (1).

### The polar over the smoothed planes

First project the surface $Q=0$ to $z$. Each pair-coefficient zero gives a saddle as in 15-three because the derivative of $z$ along the original pair line is $-t^2\lambda_i\lambda_j\ne0$. Each triple still gives six Morse points with two maxima. Indeed at the triple,
$$
 z_{\ell_i}=\lambda_j\lambda_k/D_i,\qquad
 D_i=(\lambda_i-\lambda_j)(\lambda_i-\lambda_k)
$$
by interpolation.
In the scaled triple coordinates of 15-three, $g_i/G\to1/D_i$ since $P_x(0,0)<0$. The height $z$ after subtracting its central value and dividing by $\epsilon$ therefore has limiting coefficients $\lambda_j\lambda_k$, arbitrarily close to 1, with the same normalized cubic surface. The Morse points persist. Altogether we have $2\binom a2+6\binom a3=a(a-1)^2$ stationary points of $z$ on $Q=0$, all with $P>0$ by convergence to $(x,y)=(0,0)$. Thus the two sheets $Q=\pm\sqrt{\tau P}$ supply $2a(a-1)^2$ persisting points, including $4\binom a3$ maxima.

The remaining points are found near $P=Q=0$. At a regular point of this curve where the restricted height $z$ has a Morse point, write $dz=\alpha\,dP+\beta\,dQ$. If $\alpha\ne0$ the height on $R=0$ has a nearby Morse point adding one direction of sign $\alpha$. Indeed take $P,Q$ and a curve coordinate as local coordinates and put $P=U^2,Q=\sqrt\tau U$. At $\tau=0$ this adds the second derivative $2\alpha$ with zero mixed entry. We seek these points in two groups.

* On each plane the height has linear part $t\lambda_i(y+t\lambda_i x)$. On $P=0$ the $m(m-1)$ folds of $y$ persist for this tilted height, off all pair lines since their original $y$ coordinates stay positive for small $\rho$. They persist after smoothing $Q$. At zero tilt the curvature of $y$ along the curve is $-P_{xx}/P_y$ and the normal coefficient after the positive height normalization is $1/P_y$. Thus both signs agree when $D_{ij}<0$ at the associated planar crossing. This gives $a m(m-1)$ points, including at least $a(m^2/2-O(m))$ extrema.
* Each pair line meets $P=0$ at $m$ simple roots away from triples, near the roots of $P(x,0)$. In coordinates $P,\ell_i,\ell_j$ the derivative of $z$ in $P$ at these crossings is $-t^2\lambda_i\lambda_j/P_{\rm line}'$, nonzero. At fixed $P$ the derivatives in $\ell_i,\ell_j$ have opposite signs: their limits are $\lambda_j/(\lambda_j-\lambda_i)$ and $\lambda_i/(\lambda_i-\lambda_j)$, since $dx/dy$ is bounded along $P=0$ and the two slopes in $y$ are $t\lambda_i+O(t^2),t\lambda_j+O(t^2)$. As $\delta_{ij}<0$ there, smoothing on $P=0$ gives a maximum and minimum on the curve by the two-variable product calculation. Both have the same sign of $\alpha$ on continuation. Indeed in coordinates $\ell_i=\epsilon U,\ell_j=\epsilon V$ the curve equation is $UV=\delta_{ij}+O(\epsilon)$ at fixed $P$ with smooth dependence on $P$, so $\partial_P z$ on the solved surface tends to the stated nonzero derivative. Hence the $2m\binom a2$ additional points include $m\binom a2$ extrema.

The lift near the curve is separate from the two sheets at the old stationary points because those have $P>0$. Thus the polar count is
$$
 2a(a-1)^2+a m(m-1)+2m\binom a2 =m(m-1)^2.
$$
The guaranteed extrema total $4\binom a3+a m^2/2+m\binom a2-O(m^2)=(11/24)m^3-O(m^2)$, proving (2).

### Distant section and line

Let $H$ denote the homogeneous top of $R$. In $H(1,x,y)$ the original planes become lines $1-t\lambda_i y-t^2\lambda_i^2x=0$, with crossings
$$
 x=-1/(t^2\lambda_i\lambda_j),\qquad y=(\lambda_i+\lambda_j)/(t\lambda_i\lambda_j).
$$
There are no triples. At a crossing $y/x=O(t)$, so the top $P_m=\prod_{h=1}^m(x+h^2y)$ is positive and its $x$ derivative dominates $t$ times its $y$ derivative. The top pair coefficient $-(\lambda_i-\lambda_j)^2 x^2/t^2$ is negative. Each line cuts $P_m=0$ in $m$ simple points since its direction is close to horizontal and the line misses the origin. The $m-1$ interlacing stationary points have nonzero values and avoid the crossings for small $t$, since in $t(x,y)$ coordinates these points stay bounded while the crossings escape. The derivative normal to the line at each such point is nonzero by Euler's identity.

Consequently the same planar smoothing and normal elimination used above give:
* $(a-1)^2$ critical points of the negative square off the zero curve, from the crossings and bounded chambers,
* $a(m-1)$ points over the interlacing stationary points and $2\binom a2$ points near crossings on that curve, all lifted under $\tau P_m$.

For the latter pair count the two normal derivatives of $P_m$ in the two plane factors are opposite in sign at each crossing by the dominance just noted: the $x$ derivatives in those coordinates are opposite and of order $1/t^2$ and the $y$ derivatives are of order $1/t$. This proves the required $(m-1)^2$ real Morse count, with nonzero values. For the $x$ projection on $H=0$ the same opposite signs for $x$ give two folds per crossing of the smoothed line product, each lifted twice by the two sheets since $P_m>0$. The $am$ simple intersections with $P_m=0$ supply one more each, since $x$ varies on each line with nonzero derivative. These give $4\binom a2+am=m(m-1)$ real points, maxima and minima equally divided. Indeed the two folds have opposite types, and at the $m$ roots on a line the derivative of $P_m$ with respect to $x$ alternates, giving opposite new curvatures in succession.

All these points persist on the $z=z_0$ section after rescaling by $z_0$, for $|z_0|$ large. On $H(0,1,y)$ the $a$ unsmoothed line roots $-t\lambda_i$ are distinct with $P_m(1,y)>0$. They persist under smoothing, then each splits into two real simple roots. Thus the last univariate count follows by rescaling with $x_0$. This proves (3) and (4).

## Graph step

At the final step of [11-projective](11-projective.md) only the no-tail tests are required for full reality and transfer. Take the last three variables to be
$$
 u_{n-2}=\pm(z-z_0),\qquad u_{n-1}=x-x_0,\qquad u_n=y-y_0.
$$
Choose $|z_0|$ large of the sign making every selected $z$ projection value give positive $u_{n-2}$. Choose $x_0$ large negative making the selected $x$ projection values give positive $u_{n-1}$, and then $|y_0|$ large. These thresholds are successive. Besides (1)–(4), the following properties hold.

* On each no-tail test starting in these three coordinates, the off-curve points are the Morse points of the square of the block polynomial divided by the first free coordinate to power $e$. Their counts are $(m-1)^k$ in $k=1,2,3$ free variables. This follows on each slice by multiplying by the corresponding shift to power $e$ and taking that shift large, recovering the square on fixed neighborhoods of its nonzero critical points. On the final line use interlacing between the simple real roots.
* For the points on the zero set solve for each successive coordinate after fixing all preceding coordinates at zero. The nonzero solved coordinate has a Morse critical point in the remaining variables at each selected stationary point of projection, or just a simple solution for the last variable. The projection is regular in the solved coordinate because $R=0$ is smooth there and the height is stationary. Small neighborhoods are disjoint by the first nonzero coordinate and then the branch points selected in each slice.

Use $R$ in place of $1+\sum_{i=n-2}^n r_i$ in the construction, appending the remaining $r_i$ with $i=n-3,\ldots,1$ in descending order as before. Each new summand vanishes on setting that coordinate to zero. For every no-tail test, each graph solving for free variable $l$ has $m(m-1)^{k-l}$ centers by (2)–(4) and the old descending induction. The only change to that proof is starting the tail with the $(m-1)^3$ stationary points of $R$. The off-surface count for tests with earlier variables follows as before using the first reciprocal coordinate. Consequently each no-tail test has all $(e-1)^k$ selected Morse points by the same disjoint graph argument. The previous dimension is constructed on the required finite list of induced tests near the origin in its free variables, including the new graphs for $l=n-2,n-1$. No bound on the size of the auxiliary parameter centers is needed, since one recenters them. If necessary all no-tail points can be moved into arbitrarily small neighborhoods by a common dilation after construction.

In the identity count the graphs with $l=n$ give the same $m$ copies of the previous identity as before. For $l=n-1$ the half-and-half split of the $m(m-1)$ extrema gives the same leading lower bound as before. For $l\le n-3$ use the extrema of the full block and take all succeeding univariate second derivatives with the same sign as that extremum. The terminal three univariate critical points formerly gave $2(m/2)^3+O(m^2)$ choices of common sign; with either sign allowed the new number is at least as large to leading order by (1). For the solved coordinate, either derivative sign is available with at least $m/2-1$ positive branches, so the previous sum of guarantees still applies.

For $l=n-2$ fix the orientation in $u_{n-2}$ to assign the more numerous type of definite projected points in (2) to the larger of the two previous guarantees. This can be done before making the test list: the sign counts in [15-ternary-base](15-ternary-base.md) depend only on a fixed seed before dilation, and later recurrences use only explicit counts. Choose the shift with the corresponding sign as above. Thus on average over these extrema we use at least $S_{n-3}/2$ as leading coefficient. The number of these extrema has increased from the guaranteed $m^3/4+O(m^2)$ to at least $(11/24)m^3-O(m^2)$. This gives an increment in the coefficient of $e^n$ of at least
$$
 (11/24-1/4)\,\frac{S_{n-3}}{2}\,2^{-3}
 =\frac5{384}S_{n-3}.
$$
As before $P_n(0)\ne0$ since $R(z_0,x_0,y_0)\ne0$. Use the no-tail tests and projective inversion to get the flag and full count in degree $e$. The transfer of [11-transfer](11-transfer.md) covers $e+1,e+2,e+3$ preserving the coefficient. This completes the candidate argument.

