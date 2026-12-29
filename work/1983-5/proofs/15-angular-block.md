# [1983-5](../../../catalog/1983/1983-5.json) · More extrema in the last three-coordinate block

29 December 2026. Candidate strengthening of [11-block](11-block.md), version c2250889, by changing its planar arrangement. With its notation the gain over $T_n$ is at least $S_{n-3}/48$ in both degree parities, for each fixed $n\ge4$. This argument uses a trigonometric arrangement in the spirit of the Füredi–Palásti construction cited in [the line-arrangement draft](../../1983-4/paper.tex), §3. Here is a direct verification for the signs needed in the block.

For even $m$ and $0\le i<m$ let
$$
 \theta_i=(i+1/6)\pi/m,\qquad
 A_i=(x\sin\theta_i+y\cos\theta_i-\sin 3\theta_i)/\sin\theta_i .
$$
All lines are monic in $x$ with distinct slopes. At their $ij$ crossing, $i<j$,
$$
 x\sin\theta+y\cos\theta-\sin 3\theta
 =4\sin(\theta-\theta_i)\sin(\theta-\theta_j)\sin(\theta+\theta_i+\theta_j).
$$
Indeed the difference is a first harmonic with the two nonantipodal zeros. The third factor never vanishes on the remaining labels since the offset in the index sum is $1/2$. Thus the arrangement is simple. Write $D_{ij}=\prod_{h\ne i,j} A_h$. Its sign at the crossing is
$$
 (-1)^{1+\lfloor(2i+j)/m\rfloor+\lfloor(i+2j)/m\rfloor}.
$$
The first two factors give $i+j-1$ negative signs in total, and $\sum_{h=0}^{m-1}\lfloor(h+i+j+1/2)/m\rfloor=i+j$, from which we omit the terms at $i,j$.

In the triangle $0\le u<w<1$ the floors of $2u+w,u+2w$ differ if one of the thresholds $1,2$ lies in $(2u+w,u+2w]$. The region for threshold one has area
$$
 \int_0^{1/3} (1-2u-(1-u)/2)\,du=1/12.
$$
The other has the same area by reflection up to boundary. Thus the number of negative $D_{ij}$ is $m^2/3+O(m)$, counting mesh squares and allowing $O(m)$ boundary squares. Each such crossing has a positive chamber above it between the two lines, since their two signs are opposite there. This chamber has its unique lowest point at the crossing, so these chambers are distinct. Only $2m$ chambers are unbounded, by intersection with a large circle.

Translate $y$ to put the new $y=0$ line sufficiently far below all vertices. For the line product its interlacing stationary points there have nonzero $y$ derivative: under dilation the section tends to the homogeneous top at $y=-1$, with simple real roots and nonzero stationary values, and Euler gives the derivative claim. Then translate $x$ far enough that every root is positive. For $P=\prod_i A_i+\rho^2\sum_{i<j}D_{ij}$ all requirements of 11-block hold for small positive $\rho$. In particular $P(0,0)>0$, $P_x(0,0)<0$ by the simple positive roots and monicity. The planar fold calculation uses only distinct slopes and monicity, with the $x$ second derivative sign given by $D_{ij}$. The distant-section proof uses only that the homogeneous top is monic and split with distinct slopes. Every positive bounded chamber supplies a maximum, so we have at least $m^2/3-O(m)$ maxima of $P$ and $2m^2/3-O(m)$ planar folds with $P_{xx}<0$.

In (1) of 11-block this increases the lower coefficient for extrema of $R$ from $1/4$ to $7/24$, since $a=m/2$ sheets each gain $m^2/12$ to leading order. In (2) it increases the polar extrema coefficient from $11/24$ to $13/24$ by the fold improvement on those sheets. All other counts are unchanged.

For $l=n-2$ the gain over the original graph step is now
$$
 (13/24-1/4)2^{-4} S_{n-3}=7S_{n-3}/384.
$$
For $l\le n-3$ the number of choices of common curvature for the last three coordinates increases by a factor $7/6$ over the original guarantee. Only the total number of extrema is needed, since the other later univariate coordinates can match either curvature and the solved coordinate supplies either sign with the same guaranteed multiplicity. This contributes an additional
$$
 \frac16\cdot 2\sum_{j=4}^n 4^{-j} S_{n-j}
 =\frac{S_{n-3}}{384}
$$
by the recurrence with $S_0=1$. Together these give $S_{n-3}/48$, as claimed, with the same $O_n(d^{n-1})$ error.

## The fourth dimension

For $n=4$ one gains a further $1/384$, giving a coefficient $25/96$. In fact the preceding guarantee for $S_1$ comes from the ternary seed, all of it on one sign. The polar extrema in the present block include at least $5m^3/16-O(m^2)$ maxima. To see this, the $4\binom a3$ guaranteed triple extrema are all maxima. At the two planar folds near a negative-$D_{ij}$ crossing the signs of $P_y$ are opposite, by the limiting hyperbola, so exactly one gives a maximum on lifting to each sheet. This accounts for $am^2/3-O(m^2)$ maxima. At the $m$ roots on each pair line, the sign of the normal coefficient $\alpha$ from 11-block alternates as it is the sign of a fixed nonzero constant divided by the restricted derivative. Thus $(m/2)\binom a2$ further maxima occur. The sum gives the claim. Reverse and shift the first block coordinate if necessary to use these for the favorable sign. Relative to the previous averaging this adds
$$
 (5/16-13/48)S_1/8=1/384 .
$$
This last argument uses the seed directly, since after a subsequent graph step the guarantees for the two signs are balanced.

## Using all disjoint triples in the final graph

The centering difficulty in proper weighted tests can be avoided for **disjoint** blocks. Keep the previous polynomial and its tests exactly as in 11-projective with 15-ternary-base. In the last graph alone use $b=\lfloor n/3\rfloor$ consecutive triples after $p=n-3b$ univariate terms, with $n\ge5$. The projections have to keep track of one more sign, computed below.

Use the block $R$ above, with the shifts in 11-block. Its full critical points include maxima and minima in respective fractions at least $13/48$ and $1/48$ of $m^3$, up to $O(m^2)$ error. Indeed among the guaranteed extrema only the bounded-chamber points of the plane arrangement contribute to the minimum term $\binom{a-1}3$. Here and below a guaranteed count makes no assertion that the remaining points cannot contribute.

### Signs transverse to each projection

For the $z$ projection at a definite stationary point, the graph $z=z(x,y)$ has Hessian $-R_{(x,y)(x,y)}/R_z$. For use with a further tail, record the signs of the **numerator Hessian** $R_{(x,y)(x,y)}$. Among the two persisting sheets lifting an extremum of $z$ on $Q=0$, the sign of $R_z$ is opposite as $Q=\pm\sqrt{\tau P}$ and $Q_z\ne0$. Thus the two numerator signs split equally. Both height Hessians are negative for the guaranteed triple maxima. At the points lifting from $P=Q=0$, $dz=\alpha\,dP+\beta\,dQ$ in the limit. The lift has $R_z/\tau\to1/\alpha$ by evaluating $dR=R_z dz$ on the coordinate vector varying $P$ at fixed $Q$ and curve coordinate. The height Hessian of each extremal lift has sign $\alpha$, so every such numerator is negative. The same calculation applies in the distant section to $x$ as a function of $y$, using the homogeneous limit. Its $4\binom a2$ lifted sheet points split evenly in numerator sign and the $am$ line-root lifts have negative numerator. The signs persist on taking $|z_0|$ sufficiently large, since $m$ is even.

Consequently the available fractions for negative and positive numerator, to leading order after dividing by $m^3$ or $m^2$, are
$$
   z:\quad(1/2,1/24),\qquad x:\quad(3/4,1/4).
$$
Indeed for $z$ the paired sheets yield $1/24$ each and the other contributions to the negative sign are $1/3$ and $1/8$. For the final coordinate $y$ each simple inverse branch can take either sign of later Hessian, since the block has no remaining dimensions. The signs of the univariate derivative alternate.

### Shifts, off-surface counts and projections

Start with the terminal block as in 11-block. Prepend the preceding blocks in reverse order. For each such block choose signed distant shifts $z_0,x_0$ and orientations as before, with all selected projections giving positive solved coordinates. Take $y_0$ to be the **leftmost simple root** of $R(z_0,x_0,y)$, using the coordinate $y-y_0$. Thus each prepended block is zero at the shifted origin and all but one of its univariate roots have positive shifted coordinate. Append the block to the current tail $D$ by replacing it with $A R+D$ for $A>0$ sufficiently large. All coordinates here are independent. Setting a whole preceding block to zero recovers exactly the old tail. The origin value of the final tail stays nonzero. In each full block the nonzero unweighted critical values dominate the already chosen later ones, and the same holds on the two-variable section and line.

For a no-tail weighted test starting anywhere in this block, the off-surface stationary equations before squaring and with nonzero denominator force a stationary point of $D$. For each of the selected ones of value $d\ne0$, the remaining function is proportional to $(R+d/A)/u^m$ on the corresponding slice, $u$ the first free shifted coordinate. In the three- and two-variable cases the full counts hold for $1/A$ small by the distant-shift argument before, since the earlier choice of $z_0$ or $x_0$ makes the denominator asymptotically constant after scaling on the relevant neighborhoods. For the line the polynomial $R+d/A$ has $m$ simple real nonzero roots for large finite $A$. Its coefficient of $u^{m-1}$ is nonzero by the choice of the leftmost root before the constant shift. Thus reciprocal interlacing gives $m-1$ simple critical points off zero of nonzero value. The Hessian between the block and the later coordinates has zero mixed entries at all these points. This proves the full off-surface counts. The terminal block uses the original distant $y_0$, with no following tail.

For the zero surface, at each coordinate $l$ to be solved set all preceding coordinates zero as before. For each selected stationary point of $D$ take the projections in this block on $R=-d/A$. These persist with the same signs, and the simple univariate roots stay real and become nonzero. With $r$ coordinates remaining in the block including the solved one, this supplies $m(m-1)^{r-1}$ choices per later stationary point. The Hessian for the solved coordinate is the direct sum of the block numerator Hessian and $D''/A$, divided by the negative derivative of $R$ in that coordinate. It is nonsingular, and definite when both summands are definite of the same sign, allowing an empty summand. Solve locally over the earlier free coordinates after all scales are fixed. The first nonzero coordinate and the selected remaining centers separate these graphs exactly as in the univariate argument. The univariate prefix uses that same argument without modification. Thus all no-tail tests have the required count by the induction in 11-block. No proper weighted test has been required on the newly constructed polynomial.

### Leading coefficient

The last solved coordinate contributes $T_{n-1}/2$. For each $2\le j\le n$ put $l=n-j+1$, $h=\lfloor(j-1)/3\rfloor$, $u=(13/48)^h$, $v=(1/48)^h$. Define
$$
 c_j=
 \begin{cases}
 u+v & j=3h+1,\\
 3u/4+v/4 & j=3h+2,\\
 u/2+v/24 & j=3h+3 .
 \end{cases}
$$
For the univariate prefix ($h=b$) replace this by $c_j=(u+v)2^{-(j-3h-1)}$. A guaranteed coefficient for all $n\ge5$ is
$$
 \frac12T_{n-1}+\sum_{j=2}^n 2^{-j-1}c_j S_{n-j}.
$$
In fact $u,v$ count the later blocks with common negative or positive Hessian respectively. For $h=0$ these are both one, and the two disjoint numerator signs in each projection simply add. For $j=3h+1$ the case $h=0$ was already treated separately by $T_{n-1}$. For $h\ge1$ the two later signs are disjoint. The univariate prefix uses the same sign at each additional unsolved root of $p'$, costing a factor $1/2$ each time. All discarded univariate branches near the root zero have only lower-order cost.

For $l>1$ either resulting test sign guarantees $S_{l-1}/2$ to leading order, since the previous dimension is at least four and the graph step has equal guarantees on the two signs for positive first tails. For $l=1$ the sign guarantee $S_0=1$ is on one side only. In a univariate prefix the two derivative signs of the solved coordinate supply equal leading fractions, giving the claimed average. If $l=1$ begins a block, choose the orientation of $z$ so the favorable sign occurs at least half the time, shifting $z_0$ with the corresponding sign so the solved values are positive. Indeed its projections converge to the original ones of $R$, independently of the shift, and reversal changes all their height signs. The choices of $x_0,y_0$ can be made afterwards, and all these sign guarantees are independent of the final previous-dimension scales. This proves the displayed coefficient with the usual $O_n(d^{n-1})$ error and the same transfer.

## Incorporating the improved height of 14-block

The planar height of [14-block](14-block.md) improves both input counts further. The disjoint-triple proof applies unchanged with
$$
 u=(7/24)^h,\qquad v=(1/48)^h,\qquad c_{3h+3}=13u/24+v/24 .
$$
Indeed $5/16-1/48=7/24$ counts the guaranteed block maxima and $7/12-1/24=13/24$ the definite polar points with negative numerator. The prefix rule, when applicable, still overrides the ordinary $c_j$.

The fourth-dimensional coefficient with this choice is $T_4+19S_1/768+1/384$. The last term from the sign imbalance is retained. In fact the guaranteed planar folds with negative $P_{XX}$ split equally in the sign of $P_Y$ to leading order. At each original line crossing the two folds of $D=0$ have opposite height curvatures. Each is lifted twice with opposite signs of $P_{XX}$ and the same height curvature, so the negative-$P_{XX}$ lifts from this pair retain opposite curvatures. At the $m$ simple roots of $q$ on each unsmoothed line the sign of $dY/dq$ alternates by the univariate derivative sign and the constant nonzero slope. This persists after smoothing. Thus these two families of lifts contribute equally to both signs, leaving the same excess $1/12$ from the triple maxima of the three-dimensional polar.
