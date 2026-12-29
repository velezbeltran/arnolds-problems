[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate proof of a recurrence

## A signed doubling calculation, including defective seeds

Here is a second proof of [the aligned construction](02-alignment.md), which also gives the upper bound minus one for $N=12\cdot2^r+2$, $r\ge0$. In this latter case the unresolved step is finding one extra favorable pair with no additional projective defect, or proving a sharper upper bound. The construction is based on Bartholdi, Blanc and Loisel, [Triangles in arrangements of lines and pseudo-lines](https://access.archive-ouverte.unige.ch/access/metadata/8c243162-2bbb-4c6f-a4db-ce49da802e9f/download), Proposition 3.1 and the seeds of Theorem 1.3, pp. 8–10. Here one does not need their triangle counts, metric estimates, or the slope signs at the central pair.

Let $m$ be even, let $A$ contain the $m-2$ numbers $\tan(k\pi/m)$, $0<|k|<m/2$, and $\pm h$, with $0<h<1/(10m)$. Suppose

$$
 P=y\prod_{a\in A}(x-a-y/p_a)
$$

defines a simple affine arrangement, with no parallels, and write $S(P)$ for the sum of its signs over faces. Set $Y=y/\delta$, $\theta_i=(2i+1)\pi/m$, $(s_i,c_i)=(\sin\theta_i,\cos\theta_i)$, $\sigma_i=\operatorname{sgn}s_i$ for $0\le i<m$. Use one of the two choices

$$
\begin{aligned}
 M_i(x)+1 &= (s_i+\lambda\cot(\theta_i/2))x+c_i-\lambda
  &&\text{(iteration)},\\
 M_i(x)+1 &= (1+\lambda^2 c_i)[(s_i+\lambda\sigma_i)x+c_i]+\lambda^3 x
  &&\text{(alignment)}.
\end{aligned}
$$

In all statements choose positive rational $h$ sufficiently small for the desired final size before any other parameters, then in each round positive $\lambda$ sufficiently small and $\delta=\lambda^4$. For

$$
 Q=Y\prod_{a\in A}(x-a-\delta Y/p_a)\prod_i(Y-M_i(x)),
$$

the new arrangement is simple, and

$$
 S(Q)=S(P)+(-1)^{m/2}\binom{m+1}{2}. \tag{1}
$$

### Sweep

For odd size and no vertical lines the leftmost unbounded regions in a vertical sweep sum to zero. Each vertex starts one new face immediately to its right in the sector between the two lines. If the product is $\prod_j(u_jx+v_jY+w_j)$, that face contributes minus the sign of $v_i v_j$ times the signs of the remaining factors at the vertex of lines $i,j$. This follows by convexity of faces and ordering by height. Simultaneous vertices at different heights have disjoint local sectors and may be counted together.

At crossings of two old nonhorizontal lines the extra factor has positive sign, because as $\delta\to0$ their old height $y$ stays nonzero while the new functions stay bounded at the fixed abscissa. Along the old line $x=a+\delta Y/p_a$, intersections with $Y=0$ and the $m$ graphs are near $x=a$ and have bounded heights. All other old factors keep their signs there. Each new factor restricted to this old line has positive coefficient of $Y$, so the $m+1$ sweep terms are the old horizontal crossing contribution times alternating signs starting and ending at $+1$, in height order. Thus they sum to the old term. Distinctness of the heights follows from the comparisons below.

At $Y=0$ the new intercepts approach $b_i=\tan(\theta_i/2)$, distinct from one another and from $A$. For $0\le i<m/2$, exactly $m/2-1-i$ old intercepts exceed $b_i$. Exactly $i$ other graphs have positive height there in the limit, since $\cos(\theta_j-\theta_i/2)>\cos(\theta_i/2)$ precisely for $j<i$. Thus the new horizontal crossing contributes $(-1)^{m/2}$. Negative intercepts give the same result by reflection in the limit, as the number of old factors is even.

### Crossings of two new graphs

Let $i<j$, $k=i+j+1$, $\gamma=k\pi/m$. When $\cos\gamma\ne0$ the limiting intersection has

$$
 x_*=\tan\gamma,\qquad
 Y_*=2\sin(\theta_i/2)\sin(\theta_j/2)/\cos\gamma.
$$

The product of remaining graph signs there is $(-1)^k$. Indeed the sign of $Y_*-M_l(x_*)$ is the sign of
$(\cos((\theta_j-\theta_i)/2)-\cos(\theta_l-\gamma))/\cos\gamma$ in the limit. The numerator is negative exactly for $i<l<j$, and $m-2$ is even.

For clarity, homogenize $M_i+1$ as a form in $(x,z)$. At $(\sin\gamma,\cos\gamma)$ its difference from the $j$ form vanishes initially. If $\sin\gamma\ne0$, the perturbed difference has sign $\sin\gamma$. For iteration this follows from decreasing cotangent. In alignment, opposite $\sigma$ signs give the same result from the linear term. Equal $\sigma$ signs have identical linear shifts and the common shifted value before multiplication tends to $\cos((\theta_j-\theta_i)/2)>0$ since both angles are in the same half circle. Thus the sign is that of $c_i-c_j$, again $\sin\gamma$. The difference has order $\lambda$ or $\lambda^2$. Since $s_i-s_j=-2\cos\gamma\sin((\theta_j-\theta_i)/2)$, the intersection abscissa moves from $x_*$ by this order with sign $\sin\gamma$.

For $x_*\ne0$, write $x_*=\tan(r\pi/m)$ with $|r|<m/2$, so $r\equiv k\pmod 2$. Immediately to its right the number of larger old intercepts is $m/2-1-r$ when $r>0$, $m/2-r$ when $r<0$. Crossing it to the left adds one. The old line shift $O(\delta)$ is negligible, so the old product sign is

$$
 (-1)^{m/2-1-k}\operatorname{sgn}(x_*)\operatorname{sgn}(\sin\gamma)
 =(-1)^{m/2-1-k}\operatorname{sgn}(\cos\gamma).
$$

When $x_*=0$ the crossing stays at zero and the old product has sign $(-1)^{m/2}$, agreeing with this last expression since $k=m$. Multiplying by the signs of $Y$, the remaining graphs, and the sweep minus sign gives $(-1)^{m/2}$ in all finite cases.

For $\cos\gamma=0$ the initially equal slopes $s_i=s_j$ separate with the first larger by the homogeneous comparison above at $(\pm1,0)$. The abscissa tends to infinity of sign $-\operatorname{sgn}(c_i-c_j)=-\operatorname{sgn}s_i$, hence $Y$ tends to negative infinity. The old product is positive as $Y/x$ remains bounded. Among the remaining graphs those with sine more extreme in the direction of $s_i$ have indices strictly between $i,j$. Their number has parity $k$, and switching to the complementary count preserves parity, so the product sign is $(-1)^k$. Here $k=m/2$ or $3m/2$, giving the same sweep contribution. All comparisons were strict for sufficiently small parameters, so in particular there are no new triple points or parallel pairs. Summation proves (1).

### Iteration and alignment

In iteration, the new intercepts are exactly $b_i$. Rewriting the $m$ new factors with coefficient of $x$ equal to one multiplies the sign by $(-1)^{m/2}$, since half the slopes are negative. Thus the next normalized seed has signed sum $(-1)^{m/2}S(P)+\binom{m+1}{2}$. In particular a seed with

$$
 S(P)=(-1)^{m/2}\left((m+2)(m+1)/6-1-\eta\right)
$$

reproduces this formula for $2m$ with the same $\eta$.

In alignment, include the original infinity line in the projective arrangement, so the sign sum is still $S(Q)$ and the number of lines is $N=2m+2$. Use the new infinity $H:Y+1=\lambda^3x$. The chart argument in [02-alignment](02-alignment.md) gives precisely $m/2$ doubled hits at $x=-c_i/(s_i+\lambda)$ for $0\le i<m/2$, the others single. Along $H$ the graph product has sign $(-1)^{m/2}$ off its zeros, by antipodal pairing. Near each doubled hit $Y<0$ and the old product is negative. Indeed its limiting abscissa has index $r=2i+1-m/2$ and moves toward zero, leaving $m/2-r$ larger old intercepts whether $r$ is positive or negative. At $r=0$ the same count holds. Thus the sign next to every double is $(-1)^{m/2}$. Counting interval endpoints on $H$ gives the affine imbalance

$$
 N(N-1)/6-1-\eta+m/2.
$$

### Seed checks

Order lines by $y=0$, then negative noncentral intercepts increasing, positive noncentral increasing, $-h,h$. The following slopes in that order after the horizontal line are from the BBL seeds (reflect the 7-line seed vertically), with a trivial first case. The sign strings give sweep contributions by increasing first index, then increasing second index, for all sufficiently small positive $h$.

~~~
m=2:  1,-1
-- +
m=6:  -3,-1,1,3,7,-7
+--+-- ---+- --+- --+ -+ +
m=14: 1.66,4.4,3.28,14.4,13.1,-65,-52,-12.4,-22,-4.8,-5.3,-1.86,50,-45
-+-+--+-+-+--- -------+----+ ---++------+ ---+-+-+--- -+++-+---+ ++++----+ --+-+++- -----+- ----+- ---+- ---- -+- +- +
~~~

To reproduce by rational arithmetic, form rows $R_i=(u_i,v_i,w_i)$ from $P$. For each $i<j$ take $-\operatorname{sgn}(v_i v_j)$ times the product for $l\ne i,j$ of signs of $\det(R_i,R_j,R_l)/(u_iv_j-u_jv_i)$. The only determinant with zero constant term in $h$ is the triple with the horizontal and two central lines, for which use the linear coefficient. For the other numerators interval substitution suffices. The positive tangents in increasing order are enclosed between $b/10^9$ and $(b+1)/10^9$ for

~~~
m=6:  577350269,1732050807
m=14: 228243474,481574618,797473388,1253960337,2076521396,4381286267
~~~

These bounds follow for instance by using $3.14159265358979<\pi<3.14159265358980$ and alternating Taylor bounds for sine and cosine through degrees 19–22. The sign sums are $-1,-7,-39$, giving $\eta=0,4/3,0$ respectively.

### Another index with defect two

The 19-line seed of Parpalak and Utkin, [The $18\cdot 2^t+1$ Triangle-Maximal Series of Straight Lines](https://arxiv.org/pdf/2604.22035v1), §4 p. 5, equations (4.1)–(4.2), gives the upper bound minus one for $N=36\cdot2^r+2$, $r\ge0$. Take $m=18$ and reflect vertically. In the same order as before, the slopes are

~~~
0.18006,-4.39005,0.32584,4.59586,0.25231,-2.90204,7.39905,-0.44393,
2.17941,-1.31845,23.07892,-0.90192,2.79557,-0.64068,1.74521,-0.15548,
5.67203,-0.84501
~~~

The tangent lower numerators and sweep signs computed by the same interval procedure are

~~~
176326980,363970234,577350269,839099631,1191753592,1732050807,2747477419,5671281819
---+-------------- +---+---++-+-+--- ++--+--++--+-++- --+------------ -+-+-++---+--+ +------------ +---+--+--+- +-+-+-++--+ --------+- +-+-+---+ +-+-+-+- +-+-+-+ +-+-+- +-+-- +-+- +-- -- +
~~~

Thus the sum is $-61$ and $\eta=4/3$. These computations check only the displayed parameter choices for small positive $h$.
