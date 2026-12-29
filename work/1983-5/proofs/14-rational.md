# [1983-5](../../../catalog/1983/1983-5.json) · Barrier for the remaining sign-changing mirror

Conditional necessary condition in the generic setup of [12-rational](../attempts/12-rational.md). Suppose there are 40 strict maxima with a plane reflection reversing $Q$. Write $x\in\mathbb R^2$, use the freedom to change $Q$ by a multiple of $D$ to remove $y^3$, and write
$$
 F_0=P_0(x)+B(x)y^2-a y^4+2tyq(x)-(d(x)+y^2)t^2,\qquad d=1+|x|^2.
$$
Here $a>0$ by strict negativity at infinity of the rational quartic after perturbation. Assume the generic saturation conditions of the cited note, so all 79 affine critical points are real Morse of indices four or three and the only projective singularity of the leading form is the pure $t$ point. On the fixed plane there are five maxima of $P_0$ and four saddles. Write $j$ for the number of these maxima with one positive transverse eigenvalue.

In fact $j=1$ by the change of real locus in the cited note for $k=2$. First, $j$ is odd by parity of the ambient maxima. The two new index-two cells give counts $j,7-j,4$ of cells of indices one to three respectively. Thus $\chi(U)=2j-2$ and $b_0(U)\le j+1$. As in [15-involution](15-involution.md), $U$ retracts to a subset of a two-torus. This subset contains a full circle with moving direction along the pure imaginary $t$ axis, since the positive mixed term dominates the small negative fourth power of the moving coordinate at a suitable ratio uniformly over the fixed unit circle. Hence $b_1(U)\ge1$. A proper open subset has zero second homology, forcing $2j-2\le j$. For the full torus the Euler characteristic already forces $j=1$.

Then the exceptional maximum $p$ is **the unique global maximum of $P_0$**, and for every $x$,
$$
 P_0(x)+\frac14\left(\min\left\{0,\max_{u\in\mathbb R}
 \frac{B(x)+2u q(x)-d(x)u^2}{\sqrt{a+u^2}}\right\}\right)^2
 \le P_0(p).
$$

Indeed set $u=t/y$ and eliminate $Y=y^2$ by stationarity in $Y$, allowing either sign. The result on $\mathbb R^3$ is
$$
 G(x,u)=P_0(x)+\frac{M(x,u)^2}{4(a+u^2)},\qquad
 M=B+2u q-du^2 .
$$
At a stationary point with $M\ne0$, $Y=M/(2(a+u^2))$ must be positive since otherwise there are nonreal affine critical points. The elimination removes one negative direction so these points are Morse with index two or three. When $M=0$ one needs $\nabla P_0=0$. Since the transverse form has negative $t^2$ coefficient, precisely $p$ yields such solutions, at the two simple real roots $u_-<u_+$ of $M(p,u)$. These are Morse of index two by using $M$ as coordinate.

The gradient is bounded away from zero outside a large ball. As $|u|\to\infty$, $\partial_u G\sim d^2 u/2$ uniformly since $B/d,q/d$ are bounded. For $u$ bounded and $|x|\to\infty$, a countersequence with gradient tending to zero gives a unit direction and limiting $u$ at which the derivatives in $x,u$ of the degree-four part in $x$ vanish. That part must then vanish by homogeneity. As $(P_0)_4<0$ on unit directions, $M_2\ne0$ there. The same elimination over $\mathbb C$ would give a projective singularity of the leading form of $F_0$ away from the pure $t$ direction, impossible.

Thus superlevel sets grow by zero- and one-handles only as the level decreases. This follows from the ordinary Morse argument, using the bounded normalized gradient outside compact neighborhoods of critical points to traverse any finite range of values. In particular no loop born at an attachment can later die. Since every loop in the whole space bounds in some sufficiently low superlevel by compactness of a filling, no attachment can create a loop.

Write $h=P_0(p)$. On the vertical line through $p$ one has $G>h$ except at the two saddles. The two saddles attach across the three open intervals in order, by the positive second derivative along this line. If there were some entire vertical line on which $\min_u G>h$, its ends could be joined to the corresponding ends of the first line inside $G>h$ using segments at large $|u|$ (uniform growth on the compact joining segment in $x$). The two one-handles at level $h$ would then create a cycle. This argument also works for simultaneous critical values by disjoint attachment. Consequently $\min_u G(x,u)\le h$ everywhere, proving the inequality. Every other planar maximum has $M<0$ everywhere along its line, so its $P_0$ value is strictly smaller.
