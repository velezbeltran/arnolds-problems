# [1983-5](../../../catalog/1983/1983-5.json) · Coupling the two projection charts in rank three

29 December 2026. Candidate increase of the exponential rate in the [paper](../paper.tex), appendix. Use the simultaneous tests, height sign $s_r=(-1)^r$, notation $U_r,a_r,D_r,T_r$ and construction there. The new input relies on [14-slabs](14-slabs.md), [11-slices](11-slices.md) and [15-grid](15-grid.md).

## Quantitative target

Choose $g=1/(40\cdot4\cdot64^2)$. Modify only the rank-three recurrence to
$$
 U_3=U_3/4+D_1a_2+D_2a_1+g,\qquad
 a_3=(1-2^{-3})U_3 .
$$
Thus $U_3=5/12+4g/3$. Keep all other recurrences, in particular $T_n=[z^n](1+z^2/8)/(1-D(z))$. We claim the same bounds, both versions, with the new coefficients. The value $g$ here is intentionally conservative.

## Coordinating two planes

For target rank three and degree $d$, set $e=2m$ the largest even integer strictly below $d$. Use the polynomial $P(X,Y)$ of degree $e$ in 11-slices. Choose $q(Y,w)$ of degree $m$ from 15-grid. In addition to its ordinary and projection requirements arrange the following:

1. At every projection level of $P=0$ onto $X$ (here and below the required fiber of $q$ is at the **$Y$ coordinate** of the projected point), and every ordinary stationary point of $P$, there are $m$ simple real $w$ roots of $q$.
2. Pair the $m(m-1)$ simple folds of $q=0$ over $Y$ into a disappearance at $c$ and reappearance at $d'$ of two roots as $Y$ increases. The graph $Y=b(w)$ satisfies $b''<0$ at $c$ and $b''>0$ at $d'$. For each such pair the polynomial $P(\cdot,Y)$ is simply split at both levels. No $Y$ in $[c,d']$ is the $Y$ coordinate of any ordinary stationary point or projection point of $P$.
3. With $A$ as in 11-slices,
$$
 \sum_{(c,d')}(A(c)-A(d'))\ \ge\ (e/40)\lfloor m/64\rfloor^2-O(e^2).
$$

Indeed take $a=b=\lfloor m/64\rfloor$ in 15-grid and pad by distant lines after the grid is constructed. The $a+b-1$ needed levels fit among the consecutive available rows $r$ divisible by four in $[e/8,e/4]$. Assign these rows in order to the differences $i-j$ of the grid. Use step $8B$ and the common scale with negative sign so that the indicated abscissae of the grid are precisely $-t^{-B(2r+1)}(\delta_\pm+o(1))$ from 11-slices. Use the $\kappa$ of that note, fixed before $t$. Smooth and complete ends, then pad, at fixed small $t$ with the assigned endpoint neighborhoods preserved. All the extra pairs can be taken in the neighborhoods of zero or infinity in 11-slices. Their contributions are zero by continuation there. This gives all the assertions since outside the gaps all $q$ fibers are split. Each is an open requirement in the coefficients at fixed parameters. In particular the pairings persist if $q$ is replaced by a sufficiently close polynomial in $Y,w$ of the same degree.

Translate $P$ in $X$ by a sufficiently large positive amount $M$ (new $X=$ old $X+M$), retaining the notation. Besides the ordinary stationary condition in item 1 we can impose it on all the needed $e(e-1)$ stationary points of $|X|P$ off $X=0$. In fact the old stationary points persist near their old locations after undoing the translation. The additional $e-1$ points have $X/M\to1/(e+1)$ and $Y/(X-M)$ tending to stationary arguments of the old split top on $X=1$, by the translation proof in the paper. Make these arguments nonzero by a tiny generic perturbation before translating, preserving all strict requirements. Hence all those $Y$ values escape and have full $q$ fibers. All the required stationary values are nonzero. The projected points of $P$ now have $X>0$.

At each fold level of $q$, the one-variable polynomial $P(\cdot,Y)$ has $e-1$ ordinary and $e$ weighted Morse stationary points off $X=0$ of nonzero value by interlacing, with $P_Y\ne0$ at them. For the weighted version use interlacing with an extra zero at $X=0$. The inequality for $P_Y$ follows in both cases from item 1 including its weighted extension: stationarity at the fold level with $P_Y=0$ would contradict the simple fibers. Here all stationary counts are exhausted by Bézout on $P_X=P_Y=0$ and $XP_X+P=P_Y=0$ respectively. The same argument gives $P_Y\ne0$ at every root of every fold slice. All such roots now have $X>0$.

## Realizing the suffix

Use the rank-three polynomial $Q(z,y,w_0)$ of degree $m$ from the induction on degree, retaining all its required full affine counts and estimates. We use its last charts on initial intervals as in the paper. In place of the standard proper suffixes we need its restriction at $z=0$ to be, after a change
$$
 Y=A_0y+C_0,\qquad w=A_1 w_0+C_1 y+C_2,\qquad A_0 A_1\ne0 ,
$$
as close as desired to $q(Y,w)$ after scalar normalization. No signed projection estimate is needed for this suffix.

To ensure this, in the last degree increase of $Q$ use as raising form the homogenization (in the third coordinate) of $q(u-L,v+K)$ with $L$ large positive, then $K$ sufficiently large positive. We may first shear $w$ by a constant times $Y$ so the leading coefficient on the first axis is positive, using the simply split top. It stays monic on the other axis up to a positive scalar, so large $K$ gives positive value at the origin. This shear preserves the schedule and fold types and is allowed by the displayed change. The old-count requirements for this increase follow exactly as in the paper. Explicitly, the first charts on suffixes of this raising form use the full stationary count of $q$ under projective inversion after large $L$, then the split line at $Y=-L$ under inversion after large $K$, and finally the nonzero constant term. Its initial last charts are the split top line and $q$ itself after translation. They meet tests 1 and 3 by interlacing and the ordinary translation argument using the simply split top. Positive diagonal dilations do not matter. Thus the last increase preserves the signed estimates on full space and gives the needed top tests even though no prescribed count on preferred points of $q$ is used.

After the large negative first-coordinate shift of $Q$ in the paper the restriction $z=0$, in positively rescaled remaining variables $s,t_0$, tends coefficientwise up to a positive scalar to
$$
 t_0^m q(1/t_0-L,\ s/t_0+K).
$$
Here the later shifts can be absorbed into the affine change. Use the permitted triangular inverse coordinates
$$
 s=(Y L^{-2}-L^{-1})K,\qquad t_0=L^{-1}-Y/L^2+w/(KL).
$$
Indeed the latter gives, on multiplying the chart polynomial by $L^m$,
$$
 (1-Y/L+w/K)^m q\left(\frac{Y-Lw/K}{1-Y/L+w/K},
                             \frac{w}{1-Y/L+w/K}\right),
$$
which tends coefficientwise to $q(Y,w)$ by taking $L$ large then $K/L$ sufficiently large. This proves the required approximation, taking the first shift of $Q$ only after fixing the other scales. Below use the actual restriction as $q$ since all requirements are open.

## The square

Set
$$
 R=-Q^2+\tau P(-z/\epsilon,A_0 y+C_0)
$$
with $\epsilon$ sufficiently small and then $\tau$ sufficiently small. For the stationary calculation off $Q=0$ and the two projected sheets above old projections of $Q=0$ nothing changes: the perturbation is positive at every such projection by the coefficient of $X^e$ and the nonzero $z$ there.

For the ordinary and power-$1$ stationary counts on $Q=0$ first set $z=-\epsilon X$ and use the displayed affine coordinates. At $\epsilon=0$ the constraint is $q(Y,w)=0$ and the height, after normalization, is $|X|^p P(X,Y)$ for $p=0,1$. At all selected stationary points in $X,Y$ every one of the $m$ sheets gives a simple lift. At each $q$ fold solve $Y=b(w)$ instead. The one-variable stationary points in $X$ give the other simple lifts, since the extra Hessian entry is $|X|^p P_Y b''\ne0$ and there is no mixed term. This supplies
$$
 m(e-1)^2+m(m-1)(e-1),\qquad
 me(e-1)+m(m-1)e
$$
respectively, precisely the $j=1,2$ counts of the paper. For $j=3$ work away from $z=0$, where the normalized height tends to a positive multiple of $|z|^{e+p}$, retaining all old projected centers. They are separate from the points with $z\to0$.

In the initial last chart $w_0=1$, the constraint uses the degree-$m$ form of $Q$ and the perturbing height uses the degree-$e$ form
$$
 P_e(-z/\epsilon,A_0 y).
$$
At $z=0$ the constraint has $m$ simple nonzero $y$ roots by simple splitting of the top of the actual restriction $q$ and the nonzero axis coefficients. In the variable $X$ this gives the required one-dimensional counts by interlacing on the split top of $P$, just as above.
 Away from $z=0$ use $|z|^{e+p}$ again. On the remaining one-variable chart $y=1,w_0=0$ each of the $m$ simple nonzero roots of the restricted top of $Q$ splits into two by the sign of the coefficient of $X^e$, and interlacing suffices. All tests needed for the subsequent degree adjustment therefore follow by the usual square argument.

## Projections on the intersection

It remains to project the intersection of $Q=0$ with the perturbing height zero. With $z=-\epsilon X$ the limiting equations are
$$
 q(Y,w)=0,\qquad P(X,Y)=0
$$
and the normalized height is $-X$. On a regular sheet of $q$ over $Y$, each of the $e(e-1)$ old projected points of $P$ has $m$ lifts. In the notation of the paper the coefficient $\alpha$ of $dP$ in $d(-X)$ is $-1/P_X$. Thus the old $e^2/2-O(e)$ points with $P_X<0$ and $P_{YY}<0$ each yield $m$ projections of positive height Hessian after lifting the intersection, with negative numerator. They are the desired ones since $s_3=-1$.

At a fold of $q$ take any of the $e$ roots in $X$. The height $-X$ on the intersection has second derivative
$$
 (P_Y/P_X)b''
$$
with respect to $w$, and $\alpha=-1/P_X$ again. All resulting projections are simple. For positive definite lifted height we need $P_X<0$ and $P_Y b''<0$. At a disappearance $c$ there are $A(c)$ such points. At a reappearance $d'$ there are $e/2-A(d')$ by simple splitting. Thus these paired counts exceed the old $m(m-1)e/4$ by at least
$$
 (e/40)\lfloor m/64\rfloor^2-O(e^2)
 =g d^3-O(d^2).
$$

Each is counted also for the negative numerator bound since every definite projection obtained on the intersection has negative numerator. The total at the intersection is $me(e-1)+m(m-1)e$ as required. These finite comparisons persist for small $\epsilon$, then small $\tau$. They use the regularity and signed extra Hessian entry in the paper, unchanged by our affine coordinates preserving the projected height up to positive normalization.

## Consequence

Make the final degree increases and ordered shifts for $R$ as in the paper using ordinary lower-dimensional inputs, so that no custom suffix remains except when specifically requested as above for a future rank-three use. The old projection guarantees are inherited by persistence. Every projection counted for the improved leading term has height Hessian of the desired sign before shifting. The loss from same-rank induction is multiplied by $1/4$ before the degree-halving correction, just as in the paper. All the other errors here are $O(d^2)$. Thus the stated new recurrence holds with the same error convention by induction. This is independent of the improvements in [11-radial-transfer](11-radial-transfer.md); we do not add their contributions together.

Writing $a(z)=\sum_{r\ge1}a_r z^r=D(2z)-D(z)+z^2/8$, one has $D(2z)=2D(z)+D(z)a(z)+g z^3$, since only the rank-three inhomogeneous term changes. Thus in the paper's explicit doubling equation the right side gains $g z^3/(1-D(z))$, as noted by reviewer 10. Both $D$ and $T$ have nonnegative coefficients. The argument on the dominant pole in the paper applies verbatim with this extra polynomial. The new solution of $D(r)=1$ is strictly smaller than the old one since the coefficient of degree three strictly increases and no coefficient decreases. Thus the exponential rate strictly increases.

