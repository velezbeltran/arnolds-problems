# [2001-1](../../../catalog/2001/2001-1.json) · One marked oval with disjoint invariant disks

**29 December 2026. Candidate exclusion of the right-hand marked disk.** Suppose a quintic even in $y$ has a smooth projective Hessian sextic with ten real components. Suppose also that one oval $O$ contains all four distinct infinity marks. Use the normalization of [10-single](10-single.md) and its section “Two involutions”. In particular, the middle disk of $O$ approaches infinity on the left, and the end disks approach on the right. Use generic coefficients, since the assumed scheme, crossings, orientations and order persist on an open set.

The two invariant disks meet the axis in intervals with endpoints $x_1<x_2<x_3<x_4$. Suppose those intervals are disjoint, and $O$ takes the right pair $(34)$. Use $t=y^2$, $L=-P$, $R=3(h-x)$,
$$
 H=(L+3xt)(Q+Rt)-t(w-t)^2=A+Bt+Ct^2-t^3,
 \quad w=Q',\quad Q=x^3-\delta x+c,
$$
where $P=p''$ has leading coefficient $k=5+K>5$. Thus
$$
 B=LR+3xQ-w^2,\qquad C=3xR+2w.
$$

### Locating the roots

Each of the two arcs of the upper half of $O$ from an axis crossing toward negative infinity in $x$ gives a positive root on every vertical over $x<x_3$. The arcs are distinct, separated by the end arc through positive infinity. They are on the negative semidefinite boundary by continuity from negative infinity. No tangency occurs on this open half-line on either arc, since it needs at least three roots counting multiplicity on that arc (its two ends are on opposite sides of the vertical). Consequently all four off-axis loops in $t>0$ project strictly to the right of $x_3$, since at $x_3$ a loop fold would have to coexist with an axis point and a positive root of $O$.

Along $(x_3,x_4)$ the two diagonal entries on the axis are negative by the sign near the boundary (there is no inner disk on this axis segment). Hence $x_4$ is the largest real zero of $P$. Over every $x_i$, $1\le i\le3$, the middle boundary has a negative semidefinite point at positive height, including at $x_3$ by following the arc from $x_4$. Therefore each such zero of $P$ has $x_i>0$, and each such zero of $Q$ has $x_i<h$, by the diagonal entries $P-3xt$ and $-Q-Rt$. Equalities may be avoided by genericity. At $x_1,x_2$ both roots besides zero are positive, so $B<0$, $C>0$ there. If $Q$ has three real zeros, they must be $x_1,x_2,x_3$, with $x_1<0<x_3<h$ and $\delta>0$. But $C(x_1)=-3x_1^2+9hx_1-2\delta<0$. Thus $P$ has three real roots $0<p_1<p_2<p_3=x_4$ and $Q$ just one, $q<h$. In particular $x_3=\max(p_2,q)>0$.

Let
$$
 V=C^2+3B,\quad W=-27A-9CB-2C^3,\quad
 Z=(2VW'-3V'W)/27=-2VA'+3V'A+B(CB'-2BC').
$$
The fold and interpolation arguments of [06-folds](06-folds.md) give four loops of one pair type and signs $(-,+)^4$ at the upper loop folds, or $(+,-)^4$ at lower loop folds. For upper loops the end arc has its left extremum after the loops since its two roots persist for every larger abscissa. At this fold the remaining root is below the double root. Indeed the extremum lies at $x>x_3>0$, and the end arc has semidefinite positive matrix, forcing $P>0$ and $x>x_4$ by $P-3xt\ge0$. Hence $A<0$. The last sign is negative.

Lower loops require three positive roots, so they all lie before $x_4$. Just right of $x_3$ the cubic has three distinct real roots, by continuity of the two positive simple roots from the left and generic $B(x_3)\ne0$. The first loss before the first loop is a lower death. For $B(x_3)>0$ there are two negative roots (the root crossing zero goes negative) and these must meet first. For $B(x_3)<0$ all three are positive, with the two highest continuing from different arcs over $x<x_3$. These two cannot meet in the affine open half-plane since they belong to separate arcs. A loss is mandatory before the first loop birth, since its two roots are absent immediately before the birth. The extra sign preceding the four lower loops is negative.

Thus $Z$ has degree eight with eight simple real roots above $x_3$ and negative leading coefficient. In particular all coefficients of $-Z(x_3-X)$ are positive. On $x<x_3$ we have $V>0$ since there are two distinct roots, and $\mu=W/V^{3/2}$ is strictly decreasing from $4/\sqrt{K+4}$ by the derivative identity. At each of $x_1,x_2$ put $u=-B/C^2\in(0,1/4)$, so
$$
 \mu=F(u)=(9u-2)/(1-3u)^{3/2}.
$$
Since $0<F'\le108$, we get
$$
 27(1-4u)\ge 2-F(u)>2-4/\sqrt{K+4}\ge K/(K+4).
$$
When $q<p_1$ and $u(p_1)\ge6/25$, also $\mu(0)>F(6/25)>1$. In this case
$$
 27\widehat W(0)>27\widehat V(0)^{3/2}\ge 27\cdot32\widehat V(0)-4\cdot32^3,
 \qquad \widehat W=64W,\quad \widehat V=16V,
$$
by the tangent line of slope 32. These bounds suffice for an integer contradiction.

### Exact certificate

Put $d=x_3$, $p_1=d(1-a)$, $p_2=d-j$, $p_3=d+g$, $q=d-c$, $h=q+e$, $Q=(x-q)((x+q/2)^2+D/4)$ with $0<a<1$, $g,e,D,K>0$. Simultaneous dilation of both coordinates allows the following charts, using another $0<b<1$ (finite equality at chart edges is harmless).

|chart|$d$|$j$|$c$|additional inequality|
|---|---|---|---|---|
|0|1|$ab$|0|none|
|1|1|0|$ab$|none|
|2|1|0|$a+(2-a)b$|tangent bound|
|3|$b$|0|$1+b$|none|
|4|1|0|$a+(2-a)b$|$6C(p_1)^2+25B(p_1)>0$|

The first two account for $q>p_1$. The others cover $q<p_1$ by splitting at $q=-p_2$. Test the nine coefficients, the three signs $C>0,-B>0,27(K+4)(C^2+4B)-KC^2>0$ at each of $x_1,x_2$, the redundant $-Z>0$ at each of $p_1,p_2$, and the extra row shown when applicable. The generator clears powers of four by multiplying $L,Q,R,C$ by four, $B,V$ by sixteen and $A,W$ by sixty-four.

Run from the experiments directory with assertions enabled.
~~~sh
clang++ -std=c++20 -O3 06-single.cpp -o /tmp/06-single
python3 06-single.py | /tmp/06-single
~~~
For each negated row, convert $g,e,D,K$ separately by $t\mapsto t/(1-t)$, multiplying by $(1-t)^m$ for the actual degree $m$ of that row in the variable. Use the normalized tensor Bernstein basis of degrees $(9,9,2,3,4,2)$ in $a,b,g,e,D,K$. Up to a positive common factor, a power $t^j$ contributes $\binom{n-j}{i-j}/\binom ni$ at index $i$ in a bounded variable of basis degree $n$, or $\binom{n-m}{i-j}/\binom ni$ in the other variables. Scale each row by its own positive factor to maximum absolute coefficient $2^{60}$, rounding down.

The checker bisects by half averages rounded down, giving lower bounds at every step. A cell closes only if some nontrivial nonnegative integer combination of retained rows has all lower bounds nonnegative. Floating arithmetic proposes cuts and weights. Signed 128-bit sums of at most 18 terms with weights up to $2^{35}$ suffice. Discarding unused rows cannot make any test unsound. The five pairs of leaf count and maximum depth were $(3366,26),(2495,22),(1971,23),(1420,23),(6074,43)$. This rules out the smooth $(34)$ case. The other ordering and singular limits need separate arguments.
