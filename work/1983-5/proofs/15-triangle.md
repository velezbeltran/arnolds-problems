# [1983-5](../../../catalog/1983/1983-5.json) · Triangular schedule

29 December 2026. Candidate improvement of [11-coupling](11-coupling.md). Reviewer 11 suggested replacing the rectangle of [15-grid](15-grid.md) by a triangle.

## All folds and stationary points from squares

For $m\ge2$, $\kappa>1$ fixed, write $t\downarrow0$, $b>0$ fixed. Take
\[
 A_i=t^{bi}\kappa^i,\qquad B_j=t^{bj}\kappa^j,
 \qquad
 q(Y,w)=\sum_{i,j\ge0,\ i+j\le m}(-1)^{i+j}
 w^{m-i-j}Y^j \kappa^{ij}\prod_{u=1}^i A_u\prod_{v=1}^j B_v .
\]
The binary top ($i=0$) splits into $m$ simple real linear factors with nonzero finite slopes by consecutive binomial balances at $w/Y\sim B_j$. The restriction at $Y=0$ splits likewise.

For each $i,j\ge1$, $i+j\le m$ use
\[
 w=A_i\kappa^{j-1}W,\qquad Y=t^{b(i-j)}V.
\]
After division by the coefficient of $W^{m-i-j+2}V^{j-1}$, the limit on compact sets with derivatives is
\[
 W^l V^h [W(W-1)-V(W-\kappa)],\quad l=m-i-j,\quad h=j-1 .
\]
Indeed the exponent of $t$ divided by $b$ at a general index $(u,v)$ exceeds that at $(i-1,j-1)$ by
$((u-i)(u-i+1)+(v-j)(v-j+1))/2$. Only the indicated unit square survives, with mixed coefficient $\kappa$ after normalization. The ordered pair of scales determines $i,j$ uniquely.

As in 15-grid each cell gives two simple folds over $Y$, at
\[
 Y=t^{b(i-j)}(\delta_\pm+o(1)),\qquad
 \delta_\pm=(\sqrt\kappa\pm\sqrt{\kappa-1})^2 .
\]
The discriminant $(1+V)^2-4\kappa V$ changes from positive to negative, then back. At both folds the double $W$ is positive and the derivative in $V$ nonzero. When $h=0$ the mixed derivative at the unique selected stationary point $W=\kappa$, $V=(l+2)\kappa-l-1$ is nonzero and the second derivative in $V$ is zero. When $h>0$ eliminate $V$ by stationarity to obtain, up to a nonzero constant,
\[
 \frac{W^{l+h+1}(W-1)^{h+1}}{(W-\kappa)^h}.
\]
Its logarithmic derivative has quadratic numerator with simple roots in $(0,1)$ and $(\kappa,\infty)$ by endpoint signs. Both give nonzero $V$ and nonzero second derivative in $V$. Hence all selected stationary points are Morse with nonzero values. The counts
\[
 2\binom m2=m(m-1),\qquad 2\binom m2-(m-1)=(m-1)^2
\]
exhaust folds and stationary points respectively by Bézout. In particular outside all closed gaps every fiber splits simply, since the large fibers do and the prescribed changes in the number of real roots are exhaustive. One can perturb to distinct endpoint levels keeping strict window tests. Multiplication of all $Y$ levels by a common negative constant reverses their order but preserves disappearance at the smaller and reappearance at the larger endpoint of each gap.

## Matching the diagonal layers

Use [14-diagonal](14-diagonal.md), with $e=2m$ divisible by twelve. We use its interior gain at $n=4,8,\ldots,e$ (omitting any bounded number of boundary rows has no effect). Let $n_0$ be a multiple of four within two of $e/\sqrt2$. Choose $b=8B$ and multiply all grid levels by $t^{-B(2n_0-1)}$. Then for the pair indexed by $i,j$ the new levels are
\[
 Y=t^{-B(2n-1)}(\delta_\pm+o(1)),\qquad n=n_0+4(j-i).
\]
The two $\delta$ values are positive reciprocals, so the endpoints in decreasing order in the coordinate $W=t^{-B(2n-1)}/Y$ correspond to their increasing order in $Y$. Choose $\kappa$ close enough to one for all the finite endpoint tests before choosing $t$.

Here is the comparison on surplus rows. At slope $\beta=B(2n-1)$ the leading cost $B(i+j)^2-\beta j$ in column $i$ is, up to an affine function of $i$,
\[
 B(i+j-n)(i+j-n+1).
\]
For $n\le0$ the unique minimizer in the column is $j=0$, and the minimum is strictly convex in $i$ by the quadratic term. For $n>e$ it is $j=e-i$, and the minimum is strictly convex after including the horizontal slope table on this row. The assertions hold for $B$ large then all small height perturbations, including the end columns. Hence each slice with the indicated $W$ bounded above and away from zero splits simply by consecutive binomial balance. All ordinary stationary points and projections have second slope different from $\beta$. Indeed each triangle lies in two consecutive degree rows $a-1,a$ with $1\le a\le e$, so its second slope from the quadratic term is $B(2a-1)$ plus a bounded error (at fixed $e$). Every horizontal pair uses a midpoint of such slopes. Thus no such point can have $W$ on any fixed compact subinterval of the positive axis for small $t$. The counts $A(c),A(d')$ in 11-coupling agree on each surplus gap, by continuation of simple roots and nonvanishing of $P_Y$ there.

Put $x=(j-i)/m$ and $c=1/\sqrt2$. For each fixed difference the number of grid cells is $\lfloor(m-|j-i|)/2\rfloor$. The gain in the paired slice count is therefore bounded below, using the deterministic estimate $n/6-O(1)$ for each active row, by
\[
 \frac{e^3}{48}\int_{-1}^1(1-|x|)(c+2x)\,\mathbf1_{0<c+2x<1}\,dx-O(e^2).
\]
Indeed the mesh in $x$ is $1/m$, the summands have bounded variation after normalization, and replacing $n_0/e$ by $c$ moves only boundedly many differences through the two cutoffs. For an arbitrary $0\le c\le1$ the integral equals
\[
 \frac12\int_0^1 y(1-|y-c|/2)\,dy
 =\frac16+\frac c8-\frac{c^3}{12}.
\]
It is maximized at $c=1/\sqrt2$. Thus the recurrence in 11-coupling gets
\[
 g=\frac{4+\sqrt2}{1152}.
\]
For general large target degree $d$ one uses the largest multiple of twelve strictly below $d$ as $e$, then the bounded number of degree adjustments in the paper. This costs $O(d^2)$ in the rank-three count.
