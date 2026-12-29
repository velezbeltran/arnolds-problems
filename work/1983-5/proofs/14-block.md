# [1983-5](../../../catalog/1983/1983-5.json) · A planar height with many folds of prescribed sign

**Candidate improvement to [11-block](11-block.md), 29 December 2026.** Keep its $m=2a\ge4$. Replace its planar height by $P$ below. Besides meeting the stated tests the new $P$ has at least $3m^2/8-O(m)$ maxima and at least $3m^2/4-O(m)$ real folds of the $y$ projection on $P=0$ with $P_{xx}<0$. All counts below concern distinct real Morse points.

## Auxiliary curves

Use $A_j=X-j+j^2Y$ for $1\le j\le a-1$ and
$$
 D=\prod_j A_j+\rho^2\sum_{i<j}\prod_{h\ne i,j} A_h,\quad
 q=q_0(X)+\delta(1-KY),\quad q_0=\prod_{r=1}^a (X-b_r)^2.
$$
Take distinct negative $b_r$, then $K$ so large that $1-KY<0$ at every $X=b_r$ on every line. Take $\delta,\rho>0$ successively small. The line crossings are $(ij/(i+j),1/(i+j))$. No three concur. On each line $q$ has $m$ simple real roots near the $b_r$, thus $m-1$ interlacing simple stationary points with nonzero values, including $a-1$ maxima. The crossings have $q>0$ with tangential derivatives nonzero on both incident lines, since $q_0'(X)>0$ there. In coordinates $A_i,A_j$ the two partials of $q$ have opposite signs since the corresponding derivatives of $X$ are $j^2/(j^2-i^2),-i^2/(j^2-i^2)$. The same signs are opposite for $Y$. Hence each of $q,Y$ on $D=0$ gains a maximum and minimum at each crossing. Indeed after scaling $A_i,A_j$ by $\rho$ the local equation tends smoothly to $UV=-1$ and the rescaled function after subtraction tends to $gU+hV$ with $gh<0$. All the earlier line points also persist on $D=0$, off $Y=0$ since at $X=j$, $Y=0$ the line derivative of $q$ is nonzero and $q>0$. The roots of $q$ on $D=0$ have $D_X\ne0$ there.

At the $a-1$ distinct roots of $D(X,0)$ near the positive integers, use coordinates $u=Y,v=D$. Both derivatives $g=q_u,h=q_v$ are nonzero since $D_Y/D_X\to j^2$ and $q_0'(j)>0$. Interpolate a real $G(X)$ of degree at most $a-2$ taking the sign of $gh$ at each such point. Set
$$
 s=\kappa^{3/5},\qquad F=YD-sG,\qquad P=-F^2+\kappa q
$$
with $\kappa>0$ sufficiently small after all earlier choices.

## Plane Morse count

Away from $YD=0$, the bounded chambers of the original $a$ lines including $Y=0$ give $\binom{a-1}2$ points by strict log concavity of the absolute product. Also each $A_i,A_j$ crossing yields a saddle of $YD$ of nonzero value after smoothing, by continuation and the nonzero order-$\rho^2$ perturbation there. All these points persist for $P$. On the smooth parts of $YD=0$, each Morse point of restricted $q$ persists with one extra negative direction and value $\kappa(q+o(1))$, by solving in the normal coordinate $F$. The $Y=0$ line contributes $m-1$ such points including $a-1$ maxima since $q_0'$ vanishes simply at the $b_r$ and once between consecutive roots. The $D=0$ curve contributes $(a-1)(m-1)+2\binom{a-1}2$ as above.

At each $Y=D=0$ intersection three points occur, writing $G_*$ for the central value. On the scale $(u,v)=(\kappa/s)(U,V)$, the two derivatives of $P$ divided by $\kappa$ tend smoothly to $(2G_* V+g,2G_* U+h)$ since $\kappa^2/s^3\to0$ and $s^2/\kappa\to0$. This gives a saddle. On the scale $(u,v)=\sqrt s(U,V)$ use $U,W=F/s$ near $UV=G_*$, $U\ne0$. After subtracting $\kappa q_*$ and dividing by $s^2$ the function becomes
$$
 -W^2+\frac{\kappa}{s^{3/2}}\left(gU+h(G_*+W)/U+o(1)\right)
$$
smoothly. Normal elimination leaves two Morse points since $hG_*/g>0$, one giving a maximum. The values of all three are asymptotic to $\kappa q_*>0$. Thus the total is
$$
 2\binom{a-1}2+a(m-1)+2\binom{a-1}2+3(a-1)=(m-1)^2,
$$
including at least $a(a-1)+\binom a2$ maxima.

## Folds of $Y$ on $P=0$

* At each of the $2\binom{a-1}2$ folds on $D=0$, $q>0$ so the two sheets $F=\pm\sqrt{\kappa q}$ each give a fold. Exactly one has $P_{XX}<0$. At the stationary point $F_X=O(\sqrt\kappa)$ and $F_{XX}$ tends to $Y D_{XX}\ne0$.
* Each of the $m(a-1)$ roots of $q$ on $D=0$ gives a fold with $P_{XX}<0$ because $F_X$ stays nonzero. In coordinates $q,F$ put $q=W^2,F=\sqrt\kappa W$. The limiting height has second derivative $2\,dY/dq$ along $D=0$ at the root, nonzero.
* In $Y=\sqrt\kappa T$ the equation divided by $\kappa$ tends smoothly to $q(X,0)-T^2D(X,0)^2=0$. Thus consider $Z=q(X,0)/D(X,0)^2$. This tends to positive infinity at both ends of every pole gap, including the unbounded ones. In the leftmost gap it has $a$ deep wells at the $b_r$ up to small displacements. Indeed choose fixed separating sample points with positive limiting values, then take $\delta,\rho$ sufficiently small. Thus there are at least $2a-1$ stationary points there and one in each of the other $a-1$ gaps. This exhausts degree $3a-2$ of $q_XD-2qD_X$, so they are simple. Since $Z>0$ these give $6a-4$ folds on the two branches $T=\pm\sqrt Z$.

The total is $4\binom{a-1}2+m(a-1)+6a-4=m(m-1)$. At least $2\binom{a-1}2+m(a-1)$ have $P_{XX}<0$.

## Translation and application

The top $P_m=-Y^2\prod_j(X+j^2Y)^2+\kappa X^m$ has $m$ distinct real projective zeros by splitting each double direction, and $P_m(1,0)>0$. Choose the new line $y=0$ at a sufficiently negative constant $Y$, below every selected fold. Then $P(x,0)$ has $m$ simple roots by scaling to the homogeneous limit. Its $m-1$ stationary points have $P_y\ne0$ by Euler's identity in the limit. Translate $X$ so every root is positive, giving $P(0,0)>0,P_x(0,0)<0$.

All distant-section arguments in [11-block](11-block.md) use only real simple top directions and positivity near $(1,0)$. With the new planar counts the respective lower bounds for block extrema and polar extrema become
$$
 a(3m^2/8)+\binom a2 m/2+2\binom a3+\binom{a-1}3-O(m^2)=5m^3/16-O(m^2),
$$
$$
 4\binom a3+a(3m^2/4)+m\binom a2-O(m^2)=7m^3/12-O(m^2).
$$
The polar term thus improves the previous baseline $T_n$ by $S_{n-3}/48$ for $n\ge4$. There is a further gain for graphs solving coordinate $l\le n-3$. Put $j=n-l+1$. The $j-4$ intermediate univariate stationary choices must have the same curvature sign as the block extremum. Either sign gives $(m/2)^{j-4}+O_n(m^{j-5})$ choices. Either prescribed sign of the solved derivative has at least $m/2-1$ positive branches. Hence for each such derivative sign we gain $(m^3/16)(m/2)^{j-3}-O_n(m^{j-1})$ over the baseline. Dividing by $(2m)^j$ and summing the two previous guarantees gives the candidate coefficient
$$
 T_n+\frac{S_{n-3}}{48}+\frac12\sum_{j=4}^n4^{-j}S_{n-j},\qquad S_0=1.
$$
