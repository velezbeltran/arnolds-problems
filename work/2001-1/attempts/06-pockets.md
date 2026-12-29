# [2001-1](../../../catalog/2001/2001-1.json) · Excluding right-hand negative pockets

**29 December 2026. Candidate obstruction.** A quintic even in one coordinate, up to affine changes and affine summands, cannot have a smooth complex projective Hessian sextic with eleven real ovals and no real points at infinity. The proof uses the ordering and mirror restrictions of [09-mirror](09-mirror.md) and the large coefficient test in [10-compact-transfer](10-compact-transfer.md). The latter note separately discusses singularities. Ten compact ovals and the general case without reflection symmetry remain unresolved. The main local estimate below does not require projective regularity.

## A local criterion

Use $s=\pm1$ and an even quintic
$$
 f=p(x)+q(x)y^2/2+(3x+b)y^4/12,\qquad
 p''=-sk(x-p_1)(x-p_2)(x-p_3),\quad q=s(x^3-x+d)
$$
where $k>0$, $p_1<p_2<0$, $p_3>q_3$ with $q_3$ the largest of three distinct real roots of $q$, and $\beta=sb>0$. I claim that **no bounded nonempty open set with closure in $q_3<x<p_3$, $y>0$ has strictly negative Hessian determinant inside and zero determinant on its boundary**.

Suppose that such a set exists. In this strip $s f_{xx}>0$. On the boundary $s f_{yy}\ge0$, and at each fixed abscissa $s f_{yy}$ is affine in $y^2$ with strictly positive constant term. It therefore remains nonnegative on the closure by restriction to each vertical interval. In fact $s f_{yy}>0$ on the boundary as well. Write $w=3x^2-1>0$. If both $s f_{yy}$ and $f_{xy}$ vanish then $s=-1$, $y^2=w$, and $s(3x+b)<0$. At fixed $x$, $s f_{yy}$ decreases strictly through zero. The derivative of the determinant in $y$ at that point is strictly negative, since $s f_{xx}>0$ and $f_{xy}=0$. Thus in a sufficiently small ball the only negative side includes points with this same $x$ and strictly larger $y$. It is connected and meets our open set, hence lies in that set by the boundary assumption. This contradicts the nonnegativity of $s f_{yy}$ throughout the closure from the vertical interval argument.

Minimize
$$
 x^{-3}sD^2_{(1,v)}f
$$
over the closure and all $v\in\mathbb R$. It is coercive in $v$ uniformly and nonnegative at the boundary. It takes negative values inside by indefiniteness. At a negative minimum use the independent coordinates
$$
 u=1/x,\qquad \tau=y^2/x^2,\qquad \lambda=-vy/x.
$$
Set
$$
 L=k(1-p_1u)(1-p_2u)(p_3u-1),\quad Q=1-u^2+du^3,\quad D=\sqrt Q,\quad R=3s+\beta u.
$$
The expression minimized is
$$
 L-2\lambda(3-u^2)+R\lambda^2+(3-2s\lambda)\tau+Q\lambda^2/\tau .
$$
Here $L,Q>0$. Thus $\lambda\ne0$, and stationarity in $\tau$ gives $a=\sqrt{3-2s\lambda}>0$. After minimizing in $\tau$ the last two terms become $2|\lambda|aD$. Necessarily $\lambda>0$. Indeed if $s=1$ then $R>0$ and a negative $\lambda$ gives a strictly positive value. If $s=-1$ and $\lambda<0$, a negative value requires $R<0$. At fixed $u$, the resulting function of $l=-\lambda>0$ then has strictly negative second derivative because $l\sqrt{3-2l}$ does, impossible.

## Three incompatible inequalities

Let $H=-D'$ and $B=\beta\lambda$. From stationarity in $\lambda,u$, respectively,
$$
 Bu=\tfrac32(a^2-1)(1-D/a)-u^2,
 \qquad Z:=L'/\lambda=2aH-4u-B>0.
$$
The last sign holds because $L$ is a product of positive increasing factors. Furthermore $L''<4L'/u$. Indeed, up to a constant, the factors at $u$ are $A_1,A_2,A_3$ with derivatives one, $A_1,A_2>u$ and $A_3>0$, and $u(A_1+A_2+A_3)<2(A_1A_2+A_2A_3+A_3A_1)$. Hence the second derivative in $u$ at fixed $\lambda$ requires
$$
 J:=4Z/u+4-2aH'>0.
$$

Write
$$
 r=a/D,\quad h=D^{-2}-1,\quad \xi=uH/D,\qquad C=(r-1)^2(r+1)/r.
$$
Since $d=q_3(1-q_3^2)$, $1/\sqrt3<q_3<2/\sqrt3$ and $0<u<1/q_3$, we have $-1/3<du<2/3$. In particular $h,\xi>0$ and
$$
 \xi/h=(1-3du/2)/(1-du)\le9/8,\qquad u^2/D^2=3h-2\xi.
$$
Direct substitution using $H'=(1-3du+H^2)/D$ now gives
$$
\begin{aligned}
 0< Bu/D^2 &= 2\xi -\tfrac32(3-1/r)h+\tfrac32 C,\\
 0< Zu/D^2 &= 2(r+3)\xi-\tfrac32(5+1/r)h-\tfrac32 C,\\
 0< Ju^2/(2D^2) &= 3(r-3-1/r)h-r\xi^2+8\xi-3C .
\end{aligned}
$$
If $r^2-3r-1\le0$, substitute $h\ge8\xi/9$ into the last expression, giving the upper bound
$$
 -r\xi^2+\tfrac83(r-1/r)\xi-3C.
$$
This is negative for $r\le1$ and for $r\ge3/2$, the latter by $16(r+1)<27r^2$ and the discriminant. For $1<r<3/2$ the first inequality implies $(2-4/(3r))\xi<3C/2$, so $\tfrac83(r-1/r)\xi<3C$, again impossible.

If $r^2-3r-1>0$, use the second inequality to bound $h$ from above instead. The last expression is then less than
$$
 -r\xi^2+\frac{4(r^3-1)}{5r+1}\xi-\frac{3C r(r+2)}{5r+1}.
$$
This is negative since $4(r^2+r+1)^2<3r(r+1)(r+2)(5r+1)$ for $r>1$. The contradiction proves the criterion.

## Application

In the setting of [09-mirror](09-mirror.md) the restrictions on $p_1,p_2,p_3$ and $sr$ there imply the hypotheses above (its $r$ is our $3x+b$). The reflection fixes the enclosing oval and one inner oval. Any additional inner oval has a reflected partner. Take the member above the axis. It cannot project to the left of the gap $(x_2,x_3)$, since the enclosing disk misses the vertical lines in the gap and contains axis points to its right. By the vertical counts of 09-mirror its projection must therefore lie to the right of $q_3=x_5$. It cannot extend past $p_3=x_6$, since at an interior vertical of its projection the enclosing oval supplies a higher positive root in $t=y^2$ in addition to the two from the inner oval. Three positive roots require $p''q>0$.

In fact the endpoint inequalities are strict. At $x=q_3$ there is already the root zero, and a tangency from a disjoint inner oval together with the enclosing oval would use three further roots. At $x=p_3$ the same count applies if the uppermost enclosing root is strictly positive, as it must be on a vertical that meets the closed inner disk. Thus the negative interior of this extra oval satisfies the local criterion, impossible. In particular among the usual three M-schemes only the single-inner scheme survives. This does not control extra unnested ovals, whose interiors have positive determinant.

## Upper-pair births use the far tail

**Further candidate.** In the same normal form, no ordinary vertical fold with positive double root $t=y^2$ above the third root can be a birth of two roots as $x$ increases in $q_3<x\le p_3$. This places **every extra right loop strictly in $x>p_3$** for the compact M-case.

At such a fold $s f_{xx}>0$, and $s f_{yy}>0$ as simultaneous vanishing of $f_{yy},f_{xy}$ gives a nonzero vertical derivative. Use the same directional function in $(u,\tau,\lambda)$ as above. Minimizing in $\lambda$ gives the normalized determinant divided by the positive second diagonal. At the fold this minimum is zero and stationary in $\tau$. Its second derivative in $\tau$ is strictly negative since the double root is above the third. Its derivative in $u$ is strictly negative by the birth assumption and $du/dx<0$. Before minimizing, the Hessian in $(\tau,\lambda)$ thus has negative determinant, since the $\lambda\lambda$ entry is positive. The $\tau\tau$ entry is positive as well, by $Q>0$ and $\lambda\ne0$ from $\tau$ stationarity. Therefore eliminating $\tau$ instead gives a strictly negative second derivative in $\lambda$.

At a stationary zero of the reduced function
$$
 L-2\lambda(3-u^2)+R\lambda^2+2|\lambda|aD
$$
we must have $\lambda>0$. For $s=1$ this is immediate by $L\ge0$, $R>0$. For $s=-1$ and $l=-\lambda>0$, elimination of $R$ by stationarity gives $L=-l(3-u^2+(a+l/a)D)<0$, impossible. Write
$$
 F=3-u^2-(a+s\lambda/a)D.
$$
Stationarity in $\lambda$ gives the same identity for $Bu$ as before and the equation gives $L=\lambda F$. The derivative conditions in $u$ and $\lambda$ now imply
$$
 Z:=2aH-4u-B>L'/\lambda>F/u,\qquad
 F-\lambda^2D/a^3<0.
$$
Indeed $uL'>L$ as the first two factors are increasing and $p_3u-1\ge0$. The second derivative in $\lambda$ is $2(F-\lambda^2D/a^3)/\lambda$.

In the notation of the three inequalities, $F/D^2=3+2\xi-r/2-3(h+1)/(2r)$. Thus the last two strict conditions respectively give
$$
 4(r+2)\xi>15h+3r^2-4r+3,\qquad
 8\xi<9(h+1)^2/r^3+3r-12 .
$$
Since $\xi\le9h/8$, the first forces $r>4/3$. Then $Bu>0$ implies
$$
 h<2(r-1)^2(r+1)/(3r-2)<2r^2/3.
$$
Consequently the right side in the second condition is strictly less than
$$
 (6/r+9/r^3)(h+1)+3r-12
 < \frac{30h+6r^2-8r+6}{r+2}.
$$
For the latter inequality use $(r+2)(6/r+9/r^3)<30$ for $r>4/3$ and $3r^2-2r>0$. This contradicts the first condition.

A right off-axis loop can only use the upper pair by the negative-pocket result. Its left endpoint is a birth, since at an ordinary extreme a smooth oval has an even order of contact with the vertical line, hence order two by the cubic degree in $t$. It cannot occur at $q_3$ by the extra positive root from the host and the axis root. Its entire projection therefore lies to the right of $p_3$. This refinement does not bound the number of loops born still farther out.

## The left end

Write $x_1<\cdots<x_6$ for the six axis marks as in 09-mirror. Every off-axis loop on the left projects strictly into $x<x_1$. To prove this, note that over $(x_1,x_2)$ a loop would require three positive $t$ roots, so in particular the quadratic coefficient $C=s(3x^2+3b x+2)$ of the cubic in $t$ must be positive. For $s=-1$ this is impossible since $b<0$, $x<0$. Assume $s=1$. We have $C(x_2)\le0$ by the mirror gap. If $q_1=x_1$, then $C(q_1)=3q_1(3q_1+b)-2q'(q_1)<0$, and convexity suffices. Otherwise $x_2\le q_1$. For $x<q_1$ and $3x+b\ge0$ we have $C<0$ again.

For $x<q_1$ and $3x+b<0$ put $v=-1/x$, $m=v^2$, $w=3-m$, $Q=1-m-dv^3>0$, $R=3-bv>0$ and $T=t/x^2$. At such an abscissa the zero condition reads
$$
 -p''(x)/|x|^3=F(T),\qquad
 F(T)=T\left(\frac{(T+w)^2}{Q+RT}-3\right).
$$
Here $C>0$ requires $3R>2w$. Since $b>-3q_1>\sqrt3$ this gives $9-3\sqrt{3m}>6-2m$, hence $m<3/4$ using $m<3$. Thus $R<r=3-2m$, $w=(3+r)/2$. Put $p=2r-3\in(0,3)$. As $|d|<2/(3\sqrt3)$ we have $p/3\le Q\le r/3$.

For $T>0$ the expression
$$
 F'(T)=\frac{(T+w)((3T+w)Q+2RT^2)}{(Q+RT)^2}-3
$$
is decreasing in $R$. After replacing $R$ by $r$ its numerator upon clearing the denominator is
$$
 N=2rT^3+(3Q-rp)T^2-2pQT+(w^2-3Q)Q .
$$
Its derivative is $2(3T-p)(rT+Q)$, so it is minimized at $p/3$. There
$$
 N=Q(w^2-3Q-p^2/3)-rp^3/27
 \ge Q(w^2-r-p^2/3-rp^2/9)>0.
$$
The last parenthesis is strictly concave in $p\in[0,3]$ with positive value at zero and zero at three. Thus the vertical has at most one positive root. This finishes the open interval exclusion. At $x_1$ the axis root is simple in $t$ after a small generic perturbation of the even potential, and a disjoint oval ending there with a positive double root would require $C(x_1)>0$. For $x_1<q_1$ the same calculations exclude even a positive double root with $C>0$. For $x_1=q_1$ we already have $C<0$. Thus no loop ends there either.

## Finishing the compact M-case by an endpoint test

Reviewers 09 and 10 found a sign error in an earlier derivative test. The following proof replaces it with a direct test on the octic and a separate estimate near a degeneracy.

### Eight changes of sign

Return temporarily to the unscaled coordinates of the local criterion and write
$$
 L=sp'',\quad Q=sq=x^3-x+d,\quad w=Q',\quad R=s(3x+b),\quad D=w^2-3xQ .
$$
Thus $H(x,t)=A+Bt+Ct^2-t^3$ for
$$
 A=LQ,\quad B=LR-D,\quad C=3xR-2s w .
$$
Let $V=C^2+3B$, $W=-27A-9CB-2C^3$. Use the Wronskian of [06-folds](06-folds.md), divided by 27,
$$
 Z=(2VW'-3V'W)/27=-2VA'+3V'A+B(CB'-2BC').
$$
This has degree at most eight. At a simple birth of a double upper root the sign of $Z$ is negative, and at a death positive, by differentiating $4V^3-W^2=27\operatorname{disc}_t H$ as in that note. A smooth vertical extreme with a third distinct root is such a simple event, since locally the two roots form a quadratic factor whose discriminant has a simple zero. We may assume $B(x_1)\ne0$ by a small perturbation of $b$ if $x_1=q_1$ and automatically if $x_1=p_1$. The strict sign and ordering assumptions and smooth configuration persist.

Each of the four off-axis pairs gives a loop in $t>0$, using the upper pair because it is unnested. Its interior abscissas have two transverse intersections with it by the cubic degree. The left endpoint is a birth, the right a death. These intervals have disjoint closures by degree. All lie in the exterior of $[x_1,p_3]$ as just proved.

There is one further upper birth in $x<x_1$, after every left loop. Indeed at $x=x_1$ the axis belongs to the middle mirror oval and lies inside the outer mirror disk. The center of reflection is outside that disk, so there is at least one strictly negative root. The other nonaxis root is real and distinct. If there are two negative roots, then $B(x_1)<0$ and the axis root continues to a small negative root immediately to the left since $A'(x_1)>0$. This branch lies on the middle mirror oval. On such a vertical that oval must supply two crossings above the axis since its disk misses both the axis point and the center. They correspond to the two largest $t$ roots, the outer mirror crossing being farther away. If there is one positive and one negative root instead, $B(x_1)>0$ and the axis root continues to a small positive root to the left. The original oval through $x_1$ now supplies two positive roots by the same vertical argument. To justify distinctness in the two-negative case, the outer mirror must have at least one crossing of odd multiplicity, so a double remaining root is impossible.

In both cases follow this upper pair to the left while the oval continues to project there. Its two branches must join at a leftmost abscissa below $x_1$ (that is, strictly less than $x_1$). In the mirror case the middle disk is compact in the affine chart since infinity meets only the outer mirror oval. In the original case all disks are compact. Over the open interval from that minimum to $x_1$ there are always two crossings from this oval and an outer mirror crossing, so no loop can project there. At the minimum the two contacts coincide in a simple fold by degree, giving the extra birth.

Traverse the exterior interval of the projective abscissa circle from $p_3$ through infinity to $x_1$. Thus $Z$ has signs $(-,+)^4,-$ at nine successive points, interpreting the polynomial as a binary octic, so signs agree across the change of chart. It has exactly eight simple projective roots, all in the open exterior. In particular
$$
 Z(p_3)<0,\qquad Z'(p_3)>8Z(p_3)/(p_3-x_1).
$$
Indeed $Z'/Z$ is the sum of reciprocals of differences from the finite roots. Each summand at $p_3$ is strictly less than $1/(p_3-x_1)$.

### Endpoint formulas

For the rest of the argument allow a simultaneous dilation of the spatial variables and corresponding overall normalization of $f$ so $Q=x^3-\delta x+d$. Thus $w=3x^2-\delta$ and all preceding polynomial identities and the two strict endpoint conditions remain valid. At $x=p_3$ put
$$
 U=-L'(x)=k(x-p_1)(x-p_2),\quad
 z_0=D(CD'-2DC'),\quad z_1=2(C^2-3D)Q+CDR .
$$
Then $Z=z_0+Uz_1$. Here $w,Q,D>0$ by $x>q_3$ and strict real-rootedness. If $s=1$ then $C=3x^2+3\beta x+2\delta$ and $R>3x$, with $\beta=sb>0$. We have $Q<x^3$ since $d=\delta q_3-q_3^3$. Hence $z_1=2C^2Q+D(CR-6Q)>0$. Also $xD'-4D=6\delta x^2+9dx-4\delta^2$ is positive at $q_3$ by $(3q_3^2-\delta)(4\delta-3q_3^2)>0$ and increasing thereafter, using $q_3^2<4\delta/3$. As $xC'<2C$, this gives $z_0>0$, impossible.

Thus $s=-1$. Now $C=3xR+2w$, and if $R\ge0$ then $C^2-3D>0$. Furthermore
$$
 CD'-2DC'=3R(xD'-2D)+12xw^2+Q(18x^2-6w),
$$
where $D'=9xw-3Q$. Since $xD'>4D$ and $3x^2>w$, this again gives a contradiction. We conclude $3q_3<\beta<3p_3$.

### Direct coefficient test

Write $g=p_3,\ m=q_3,\ e=\beta/3$. We use the separate large coefficient exclusion in [10-compact-transfer](10-compact-transfer.md), implemented by [10-large-end.py](../experiments/10-large-end.py). It gives
$$
 c=k(1-p_1/g)(1-p_2/g)<40 .
$$
Only the large coefficient test is used here. The inequality is invariant under simultaneous dilation. In particular none of the singular transfer or exchanged oval conclusions are inputs.

For $x_1\le a_0<g$, all nine coefficients of $Z(g-(g-a_0)z)$ in $z^i(1-z)^{8-i}$ must be strictly negative. Indeed on putting $z=u/(1+u)$ and clearing the denominator, we have an octic with negative constant term and eight strictly negative roots. This argument also covers a root of the original binary octic at infinity.

**Charts 0 and 1.** Dilate so $g-q_1=3$. Use parameters $p,s_0,t$ in the unit interval with
$$
 j=1-p,\quad -q_1=(1+s_0)j,\quad m=(2-s_0)j,\quad
 g=3+q_1,\quad e=m+3pt,\qquad \delta=3(1-s_0+s_0^2)j^2.
$$
Indeed $p=(g-m)/3$, $s_0=(q_2-q_1)/(m-q_1)$, and the roots sum to zero. Write
$$
 z=(g-x)/3,\quad \alpha=3/(g-p_1),\quad \gamma=3/(g-p_2),\quad \chi=cg^2/9 .
$$
Then $1<g<3$, $0<\alpha<\gamma<3$, and
$$
 Q=27(p-z)(1-s_0j-z)(1-z),\quad R=9(z-p(1-t)),\quad
 L=27\chi z(1-\alpha z)(1-\gamma z).
$$
If $\alpha\ge1/4$, put $\alpha=(1+11a)/4,\ \gamma=(1+11b_*)/4,\ \chi=40\kappa$. Cover the square of $(p,1-s_0)$ by $(P,PS)$ and $(PS,S)$ respectively. Our cube variables in order are $P,S,t,a,b_*,\kappa$. Use $a_0=q_1$ above. The code computes $16L,16A,16B,16V$ and differentiates with respect to $z$, producing $3\cdot16^2 Z$ with the indicated signs.

**Chart 2.** Otherwise $g-p_1>12$ so $A_0=-p_1/(g-p_1)>3/4$. Now dilate to $g=1$, retaining $A_0$. As in the large coefficient test set
$$
 X=1-A_0z,\quad w_0=X+z,\quad x=X/w_0,\quad
 u=A_0+p_2/(1-p_2),\quad w_0^3 L(x)=cz(1-uz).
$$
Thus $0\le u\le A_0$. Putting $\tilde V=w_0^4V(x),\ \tilde W=w_0^6W(x)$ gives
$$
 3\tilde V'\tilde W-2\tilde V\tilde W'=27w_0^8 Z(x)
$$
with derivatives in $z$. All nine ordinary coefficients must be strictly negative since the closed positive half-line maps to $[p_1,1]$. The unit variables are $1-m,T,H,A_0,Y,c/40$ where
$$
 u=A_0Y,\quad\delta=m^2(12-9T)/4,\quad d=m(\delta-m^2),\quad e=m+(1-m)H .
$$
Here $3/4\le\delta/m^2\le3$ as before. The code clears $4^4$ and restricts $A_0$ to its upper quarter.

### A small region in chart 0

Consider
$$
 7/32\le p\le9/32,\quad S,t\le2^{-14},\quad
 a,b_*\le3/4,\qquad\kappa\ge1/64.
$$
Evaluate at $x=e$, with primes again denoting $x$ derivatives. We have $0.71<e<0.8$, $g-e>0.65$, $R=0$ and
$$
 0<w=9j^2(1-s_0)+3(e^2-m^2)\le9pS+18pt<0.0005 .
$$
Here $0.218<z=p(1-t)<0.282$ and $\alpha,\gamma\le2.3125$, so the last two factors of $L$ both exceed $0.347$. Consequently
$$
 L>0.4,\quad |L'|/L\le1/(3z)+2(2.3125)/(3\cdot0.347)<6,\quad |L''|/L<36,
$$
the last by twice differentiating the three linear factors.

The real-rooted cubic inequality $D\ge0$ gives $Q\le w^2$, and $0\le D\le w^2$, $0\le D'\le9w$, $|D''|=|72e^2-6\delta|\le72$. Thus $C=2w$, $C'=3e$, $C''=-6$, $B=-D$, $B'=-3L-D'$, $B''=-6L'-D''$, giving
$$
 |V|\le10w^2,\quad |V'+9L|\le39w,\quad |V''|\le235+108L\le700L,
$$
$$
 3L\le|B'|\le3.02L,\quad |B''|\le216L,\qquad
 |A|\le Lw^2,\quad |A'|\le1.004Lw,\quad |A''|\le6.01L.
$$
Hence $|Z|<28L^2 w^2$ by substitution. Moreover
$$
 Z'=V'A'-2VA''+3V''A+C(B'^2+B B'')-3C'B B'-2B^2 C''.
$$
The last term is nonnegative. Bounding the other terms except $CB'^2$ in absolute value gives
$$
 \frac{Z'}{L^2 w}\ge18-9.05\cdot1.004-
 (20\cdot6.01/0.4+2100+432\cdot0.0005/0.4+9\cdot3.02/0.4)0.0005>7 .
$$
Thus $(g-e)Z'+8Z>0$. But $Z<0$ and $Z'/Z>-8/(g-e)$ since each of its eight projective roots lies outside $[x_1,g]$ and $x_1<e<g$. This is a contradiction.

### Exact subdivision certificate

From the repository root run
~~~sh
python3 work/2001-1/experiments/10-large-end.py
c++ -O3 -std=c++20 work/2001-1/experiments/06-pockets.cpp -o /tmp/verify-pockets
python3 work/2001-1/experiments/06-pockets.py | /tmp/verify-pockets work/2001-1/experiments/06-pockets.txt
~~~
The Python program expands the nine row polynomials of each chart in the six parameter variables with degree bounds $(14,5,3,2,2,2)$, $(9,14,3,2,2,2)$ and $(9,4,3,8,2,2)$. In each variable it multiplies the monomial $x^i$ by $(x+(1-x))^{n-i}$ and divides the resulting coefficient at $j$ by $\binom{n}{j}$ for the normalized Bernstein basis. Each row is separately scaled by a positive power of two, then rounded down to integers. The C++20 checker bisects by adjacent Bernstein averaging, with signed shifts rounding down. This preserves coefficient lower bounds. Inputs have magnitude at most $2^{87}$, weights at most $2^{35}$, with at most nine summands and depth at most 110. The dyadic endpoint comparisons use factors at most $2^{14}$. All fit signed 128-bit arithmetic.

The text file is a preorder traversal, digits 0 to 5 selecting the variable to halve, lower child first. A G leaf checks inclusion in the analytic region just excluded. At an F leaf the given row has all lower bounds nonnegative. At an L leaf a list of row indices and positive integer weights ending in $-1$ gives a nonempty combination with all lower bounds nonnegative. Since the Bernstein basis is nonnegative, these last two alternatives contradict the required strict negativity of all nine rows. The three trees have respectively 1614, 589 and 95 leaves with maximum depths 97, 23 and 14, with four G leaves in chart 0 only. This completes the obstruction under the stated symmetry and smoothness assumptions. It does not decide the maxima for general nonsymmetric potentials.
