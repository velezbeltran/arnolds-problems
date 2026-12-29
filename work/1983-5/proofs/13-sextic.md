# [1983-5](../../../catalog/1983/1983-5.json) · A hyperboloid and a plane

**29 December 2026. Candidate proof.** A ternary sextic can have **52 strict local maxima** with all 125 complex affine critical points real and Morse. The general [component estimate](15-higher.md) gives 63 as an upper bound. I also give a construction of degree $d$ heights on a two-sheet hyperboloid with the full count and $d^2-d+2$ maxima for every even $d\ge4$. I use the plane construction of the [paper](../paper.tex), the [angular word](../attempts/14-shell.md) of reviewer 14 with a modified initial cluster, and local smoothing as in [reviewer 15's three-variable argument](15-three.md).

## Angular coordinates and count

Write
$$
 H=XY-L^2-1=z^2-x^2-y^2-1,\qquad X=z+x,\quad Y=z-x,\quad L=y.
$$
At either end of $H=0$ use the signed coordinate $z$ with $(x,y)=z\sqrt{1-1/z^2}(\cos\theta,\sin\theta)$. At infinity the normalized coordinates $(X,L,Y)$ are
$$
 \frac{2}{u^2+v^2}(u^2,uv,v^2),\qquad (u:v)\in\mathbb{RP}^1.
$$
Thus a homogeneous term of degree $j$ restricts at infinity to a binary form of degree $2j$ times the positive factor $(2/(u^2+v^2))^j$. Every such binary form occurs by taking products of $u^2,uv,v^2$. The group of changes of binary coordinates acts on the matrix with rows $(X,L),(L,Y)$ by congruence divided by the absolute determinant of the change. This preserves $H$ and permits any projective motion of the roots.

We recall a count for this surface to justify saturation. In degree $d\ge2$ a generic polynomial restricted to the surface has
$$
 N_d=2(d^2-d+1)
$$
complex critical points. Here is a direct derivation. Homogenize the equation of the surface and let $f$ denote the homogeneous degree $d$ numerator of the height on it, $w$ the homogenizing coordinate. The quadric is isomorphic over the complex numbers to $\mathbb P^1\times\mathbb P^1$ by putting its equation into determinant form and writing a rank-one matrix as a column times a row. Thus $f,w$ have bidegrees $(d,d),(1,1)$. The two components of $w\,\mathrm{d}f-d\,f\,\mathrm{d}w$, with degree denoted by $d$, have bidegrees $(d-1,d+1)$ and $(d+1,d-1)$ by homogeneous differentiation on each projective line. Their intersection number is $(d-1)^2+(d+1)^2$. The $2d$ simple zeroes of $f$ on $w=0$ are transverse intersections, since $(w,f)$ are coordinates there and the form is $w\,\mathrm{d}f-d\,f\,\mathrm{d}w$. There are no other intersections at infinity. No common curve is possible since it would meet $w=0$. Subtracting gives $N_d$. This applies whenever the binary form has simple roots over the complex numbers. When constructing finitely many Morse points it suffices to perturb the top form slightly to achieve this.

## Cubic seed

Use $p(z)+\Re((x+iy)^3)$ with
$$
 p'(z)=-3z^2 T(1/z),\qquad T(w)=a+bw+cw^2
$$
where $T$ interpolates $\sqrt{1-w^2}$ at $1/4,1/2,3/4$. Direct substitution gives $0.968<a<0.969$, $0.205<b<0.206$, $-0.820<c<-0.818$. In particular $T(-1)<0<T(1)$, giving two pole maxima since the pole Hessian is $p'(z)I/z$ there. The angular leading term $\cos3\theta-a$ has six simple roots. On the angular maximum branches the axial critical equation is $T(w)=\operatorname{sign}(w)\sqrt{1-w^2}$, $w=1/z$. There is also a solution in $(-1,0)$ by the endpoint signs. These four roots are simple by squaring and using the degree-four bound. Hence the three positive roots give one maximum and two saddles per angle by the signs of the reduced derivative from $z=1$ to infinity, the negative one a saddle. We get five maxima and nine saddles.

## Higher angular steps

Add a small positive multiple $\epsilon$ of a term of degree $j$ to a height of degree $j-1$. On compact sets of $r=\epsilon z\ne0$ the rescaled height multiplied by $\epsilon^{j-1}$ tends smoothly to $r^{j-1}a(\theta)+r^j b(\theta)$ for the normalized leading terms. Away from their roots the nonzero stationary radius is $-(j-1)a/(jb)$. The reduced function is a positive constant times
$$
 R=(-1)^{j-1} A^j/B^{j-1},
$$
where $A,B$ are the binary forms of degrees $2j-2,2j$. The positive normalizing factors have canceled. The radial second derivative has the sign opposite to $R$. Thus each positive peak yields a maximum, each positive trough or negative peak a saddle. The binary differential $jA'B-(j-1)AB'$ has degree at most $4j-4$ including infinity, by the top cancellation. We force that many distinct roots off the divisors. This proves simplicity and the points persist at the large scale, disjoint from all previous points. The count is $N_j-N_{j-1}$.

* For even $j$ with split $B$ move all $2j-2$ simple real roots of $A$ into one interval of $B<0$. Each of their $2j-3$ interior gaps forces a positive peak. Each of the $2j-1$ other intervals between $B$ roots has a stationary point by divergence of the same sign at both ends.
* For odd $j$ we may prescribe the preceding even split form. Arrange roots in increasing order in one chart using the following word for $s=j-1$:
$$
 D_1=A B B B B A,\qquad D_h=D_{h-1}\ (A B B)\ A,\qquad D_s\text{ the full word}.
$$
Choose the sign of $A$ positive outside the word. Each of the $s$ negative intervals of $A$ contains $B$ roots, forcing a negative peak in each gap between them, $2j-s=j+1$ in total. The exterior positive interval forces one peak. Each of the other $s-1$ positive intervals forces two peaks separated by a trough. Indeed in $D_h$ shrink $D_{h-1}$ into $[0,\delta]$, the parenthesis into $[1,1+\delta]$ and put the final root at 2 in local coordinates. At $2\delta$ and $1-\delta$ the powers of $\delta$ in $R$ are $2(h-1)j-2h(j-1)=2(h-j)<0$ and $j-2(j-1)<0$, whereas values at $1/2$ remain bounded. External factors have finite nonzero limits. All comparisons persist when placing the internal roots recursively, after fixing the outer separations. This gives $2j-3$ positive peaks, $j-2$ positive troughs and $j+1$ negative peaks.
* On a final even step use negative $B$ tending to minus a product of $j$ real linear squares with distinct centers, all in one gap between consecutive roots of $A$. There $R$ is positive, large at the centers and bounded at fixed intermediate points. This forces $j$ peaks and $j-1$ troughs on that gap, plus one peak on each of the other $2j-3$ gaps. It suffices to have the stated limiting negative form with strict negativity for all small parameters. After an allowed projective motion the roots of $A$ can be put into any other open arc.

Thus the split count of maxima starts at 5 and increases by $2j-3$ at each step, giving $d^2-2d+2$. The final negative step gains an additional $d$, giving $d^2-d+2$ as claimed. In particular there are 32 maxima among 62 real Morse points at degree six.

## Prescribing the top form via a plane

Take plane coordinates $(a,b)$ and $O=(2,2)$. Three distinct lines through $O$ of distinct negative slopes each meet $ab=1$ at two distinct positive abscissae. Indeed the line lies above the graph at $a=2$, below it near zero and at its positive horizontal intercept. Let $B_6$ be minus the product of three positive definite quadratic factors approaching the linear squares of these directions in displacement coordinates centered at zero. For example add $\eta^2$ times a fixed positive definite quadratic to each square. We use the final negative step of the plane construction in the paper. Compress a split degree-five predecessor into one interval disjoint from these three directions, take $\eta$ sufficiently small, and append a sufficiently small positive multiple of $B_6$. After multiplication by a positive scalar this gives $P_*$ with top $B_6$, 25 real Morse points and 13 maxima. Write
$$
 P(a,b)=\rho^6 P_*(((a,b)-O)/\rho).
$$
Taking $\rho>0$ sufficiently small makes this arbitrarily close to $B_6((a,b)-O)$ on compact sets with all derivatives.

Choose the homogeneous ternary top of the hyperboloid construction to be
$$
 G_6(X,L,Y)=L^6 P(X/L,Y/L).
$$
The binary angular form is $B(u,v)=(uv)^6 P(u/v,v/u)$. At the limiting homogeneous plane polynomial it is strictly negative on the projective circle for fixed $\eta>0$, including $uv=0$ by the definite top. As $\eta\to0$ it tends to minus a product of six distinct real linear squares by the six intersections above. Thus the final hyperboloid step applies with $A$ concentrated in a negative-$u/v$ interval. All required inequalities persist for the plane perturbation by small $\rho$ at each fixed $\eta$. We can choose the top of the total height $G$ to be exactly $G_6$ by positive rescaling after the angular steps.

Consider $h(t)=P(t,1/t)$. It has twelve simple stationary points. Indeed at the six positive centers the homogeneous limiting values approach zero as $\eta\to0$, while fixed intermediate values stay strictly negative. On the positive branch both ends tend to minus infinity. This forces six maxima and five minima there. On the negative branch both ends again tend to minus infinity, giving one maximum. Multiplying the derivative by $t^7$ bounds its degree by twelve and proves simplicity. At a stationary point let $dP=\beta\,d(ab-1)$. Before the small $\rho$ perturbation, Euler homogeneity gives
$$
 \beta(2-2/t-2t)=6h(t)<0.
$$
Thus $\beta$ is positive on the positive branch and negative on the negative branch. These signs persist at the twelve points for small $\rho$.

Fix all the above data, then choose $M$ sufficiently large. On the plane $L=M$, in coordinates $(X,Y)=M(a,b)$, the height divided by $M^6$ tends smoothly on compact sets to $P$. Hence there are 25 plane Morse points including 13 maxima. Their neighborhoods avoid the conic $C=\{H=L-M=0\}$ since $P$ has no plane critical point on $ab=1$. The 62 selected points on $H=0$ miss the plane. On $C$ parameterized by $t=X/M$ the restricted height divided by $M^6$ tends to $h$. Its twelve simple stationary points therefore persist. At each write
$$
 dG=\alpha\,d(L-M)+\gamma\,dH.
$$
Here $\gamma/M^4\to\beta$, and $\alpha/M^5\to6h<0$, since applying the differential to the radial vector gives $M\alpha+2\gamma$ on $C$. Thus $\alpha\gamma$ has sign opposite to $t$.

## Smoothing and count

Choose a cubic $R$ on the ambient space restricting on $C$ to
$$
 R_C(t)=t^{-3}\prod_{i=1}^6(t-r_i).
$$
Indeed the Laurent modes from $-3$ to $3$ are powers of $X/M$ or $MY/(1+M^2)$. Choose six distinct positive $r_i$, four smaller and two larger than every positive stationary abscissa on $C$. Then $R_C$ has the sign of $t$ at all twelve stationary points. Its derivative has six simple zeroes with nonzero values of $R_C$, five between consecutive roots and one on the negative branch by divergence at both ends, exhausting the degree-six derivative numerator.

Put $Q=H(L-M)+\delta^2 R$. We count Morse points of $G$ on the regular part of $Q=0$ for small $\delta>0$. The selected 62 and 25 points away from $C$ persist. Near $C$ use coordinates $t,u=L-M,v=H$. At each of the twelve selected points scale $(u,v)=\delta(U,V)$. On the surface, $V=-R_C(t)/U+O(\delta)$ smoothly for $U\ne0$. The first variation of the height in $\delta$ at the selected $t$ is
$$
 \alpha U-\gamma R_C(t)/U.
$$
It has two simple real stationary points of opposite type since $-\alpha\gamma R_C(t)>0$. The $t$ derivative of the height and the $U$ derivative divided by $\delta$ have a triangular nonsingular limiting derivative. Thus each pair persists with the indicated normal type and unchanged tangential type. The contribution is 24 critical points, seven maxima.

At each zero $r_i$ take $t=r_i+\delta^2 T$, $(u,v)=\delta^2(U,V)$. After division by $\delta^4$ the equation tends smoothly to
$$
 UV+R_C'(r_i)T+R_u U+R_v V=0.
$$
Solving for $T$, the restricted height with its center value subtracted and divided by $\delta^2$ tends to a quadratic with nonzero mixed coefficient $-G_t/R_C'(r_i)$, no square terms and possible linear terms. This gives six more saddles.

Finally $Q$ has eight real Morse points off its zero set. Two persist from $X=Y=0$ where $3L^2-2ML+1=0$. They are nonzero in value and have indefinite Hessian by the $XY$ term. Along $C$ the normal critical equations have invertible linearization from $uv$, giving $u,v=O(\delta^2)$ smoothly. The reduced $Q/\delta^2$ tends to $R_C$, whose six simple stationary points give the remaining six Morse points with indefinite Hessian and nonzero value.

Set $F=-Q^2+\tau G$. The eight off-surface points persist for sufficiently small positive $\tau$. Each of the $62+25+24+6=117$ regular surface points also persists and gains a negative normal direction. Indeed use $Q$ as coordinate, solve the normal critical equation, and divide the reduced height by $\tau$ to recover the restricted $G$ in the smooth limit. This gives $125$ distinct real Morse points, including
$$
 32+13+7=52
$$
maxima. An arbitrarily small generic perturbation of the leading form preserves these points and makes the projective leading form smooth over the complex numbers, so Bézout gives full reality. The choices can be made rational by openness. The lower bound does not settle the exact maximum.
