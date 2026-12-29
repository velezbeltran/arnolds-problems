# [1983-5](../../../catalog/1983/1983-5.json) · Fully real quartics in every dimension

**29 December 2026. Candidate proof of a lower bound.** Define $C_0=1$, $C_1=2$, $C_k=2C_{k-1}+C_{k-2}$. Then a real polynomial of degree four in $n$ real variables can have all $3^n$ finite critical points real Morse with at least $C_n$ local maxima. The numbers begin $2,5,12,29,70,169$. This does not settle optimality above the plane. The quadratic recursion here specializes the idea behind the [flag construction](15-flag.md) while recovering full reality.

Use the coordinate flag $F_k=\{x_{k+1}=\cdots=x_n=0\}$. We construct polynomials satisfying the asserted counts on each positive-dimensional member of the flag. Count the unique point in dimension zero as one nondegenerate critical point and maximum.

Suppose $P$ already works in $n-1$ variables, starting with a constant when $n=1$. Denote its restrictions to the coordinate flag by $P_k$ for $0\le k<n$ and extend independently of $x_n$ to $P_n$. We may assume the following generic conditions:

* At every critical point of $P_k$ with $1\le k<n$, the coordinate $x_k$ is nonzero.
* For $1\le k<n$ the derivative $\partial_{x_k}P_k(x',0)$ is nonzero at every critical point $x'$ of $P_{k-1}$.

Indeed the conditions are equivalent given the flag relation, and a linear perturbation in $x_k$ avoids finitely many forbidden values while keeping the lower restrictions fixed. Work upwards and take all perturbations small enough to preserve every required Morse point. We may also arrange that no restriction has further critical points by genericity of the simultaneous leading forms and Bézout.

Starting with $R_0=1$, choose small positive constants successively and put
$$
 R_k=x_k^2-\delta_k R_{k-1},\qquad 1\le k\le n.
$$
Each $R_k$ is a diagonal quadratic plus a nonzero constant, so it has a single Morse point at zero of nonzero value and the hypersurface $S_k=\{R_k=0\}$ is smooth. Take $\delta_k$ small enough that $R_k>0$ at the finitely many critical points of $P_k$ for $k<n$, using $x_k\ne0$.

We inductively obtain $3^k-1$ Morse critical points of the restriction of $P_k$ to $S_k$, including at least $C_k$ maxima. For $k<n$ their Lagrange multipliers $\lambda$ defined by $dP_k=\lambda\,dR_k$ are nonzero, since no unrestricted critical point of $P_k$ lies on $S_k$. Among these constrained maxima there will be at least $C_{k-1}$ with negative multiplier.

**First group.** At every critical point of $P_{k-1}$, the previously fixed $R_{k-1}$ is positive. Locally $S_k$ is two graphs
$$
 x_k=\pm\sqrt{\delta_k}\sqrt{R_{k-1}(x')}.
$$
The restricted functions converge smoothly there to $P_{k-1}$. This gives $2\cdot3^{k-1}$ Morse critical points, at least $2C_{k-1}$ of them maxima. For $k<n$ the multipliers on each pair have opposite signs by $2x_k\lambda=\partial_{x_k}P_k$ and the generic hypothesis. This proves the required negative multiplier count using just this group. For $k=1$ the first group suffices.

**Second group, $k\ge2$.** At one of the previously selected $3^{k-1}-1$ critical points of $P_{k-1}|_{S_{k-1}}$, take coordinates $(u,v)$ on $F_{k-1}$ with $v=R_{k-1}$. Its multiplier is $\lambda=\partial_v P_{k-1}\ne0$. Write $x_k=\sqrt{\delta_k}\,w$. Then $S_k$ is given by $v=w^2$, and in the variables $(u,w)$ its restricted height converges smoothly to
$$
 P_{k-1}(u,w^2).
$$
At the old point and $w=0$ the Hessian consists of the old constrained Hessian and one more entry $2\lambda$, with zero mixed terms. These are Morse points, giving a further $3^{k-1}-1$ points, at least $C_{k-2}$ of them maxima by the negative multiplier count. The two groups are disjoint for small scales since the first lies near finitely many points with $R_{k-1}>0$ and the second tends to $R_{k-1}=0$. The counts give the claimed recurrence.

Finally put $f=-R_n^2+\tau P_n$ for sufficiently small $\tau>0$. On $F_k$ this has form $-a_kR_k^2+\tau P_k$ for a fixed $a_k>0$ since all higher coordinates vanish. Every selected Morse point on $S_k$ yields a Morse point with one additional negative direction, by using $R_k$ as a coordinate, solving the normal critical equation, and dividing the reduced function by $\tau$ to obtain a smooth limit $P_k|_{S_k}$. The origin also gives a persisting Morse point of the unperturbed $-a_kR_k^2$. This gives $3^k$ distinct real Morse points on every $F_k$. A final small generic perturbation preserves all of them and ensures smooth complex projective leading forms on all positive-dimensional flag members. The latter is a finite list of proper algebraic exceptions as the sum of fourth powers shows. Thus Bézout excludes further complex points. The leading coefficients are nonzero in every dimension, proving the induction.

## Improvement from the fourteen-maximum example

Use the hyperboloid model of reviewer 13. In coordinates $(x,y,u)$ it is
$$
 P_3=-(u^2-x^2-y^2-1)^2+\epsilon\left[p(u)+\operatorname{Re}((x+iy)^3(u+13.48+5.97i))\right],
$$
where
$$
 p'(u)=-4.01u^3-40.12u^2-19.79u+55.66.
$$
Use the proved counts of that construction for sufficiently small positive $\epsilon$. We need, in addition, a plane and a line inside it with the respective counts five and two under full reality.

Take the plane $x+iy=v e^{i\theta}$ with $v\in\mathbb R$ and $e^{3i\theta}=(2491+300i)/2509$. The perturbing height on $v^2=u^2-1$ is $p(u)+v^3 B(u)$, where
$$
 B(u)=(2491(u+13.48)-300\cdot 5.97)/2509 .
$$
At $v=0$ there are two simple stationary points because the second derivative in v is $p'(\pm1)/(\pm1)\ne0$. For $v\ne0$ the derivative in u is $p'+vJ$ with $J=3uB+(u^2-1)B'$. Direct rational substitution gives signs of
$$
 E=(p')^2-(u^2-1)J^2
$$
at $-100,-20,-12,-5,-1$ equal to $+,-,+,-,+$, and at $1,11/10,3/2$ equal to $+,-,+$. Thus all six roots of E are simple and exterior to $[-1,1]$. Each gives exactly one Morse stationary point on the hyperbola since the two factors cannot vanish simultaneously. The height tends to minus infinity at all four ends by $4.01/4>2491/2509$. On two real lines with eight Morse stationary points in total this gives five maxima and three minima. Each gains a negative normal direction for small positive $\epsilon$, while the origin persists as a saddle. On the line $v=0$ the quartic is a small perturbation of $-(u^2-1)^2$, giving three Morse points and two maxima.

Thus a simultaneous quartic flag through dimension three has counts $(1,2,5,14)$ starting from dimension zero. Perturb generically as in the main induction. At each lift each positive-dimensional new flag count for $k\ge2$ is at least twice the old count at $k-1$ plus the old count at $k-2$. The dimension-one entry remains two. In particular after $n-3$ successive lifts the top count is at least
$$
 C_n+2^{n-2}\qquad (n\ge3),
$$
since the improvement by two at dimension three propagates to the highest entry with factor two at each lift. This gives $14,33,78,185$ in dimensions three through six with full reality. One must not assume the improved top count persists on the same dimension of the next flag.

## Stronger recurrence by a tilted hyperplane

In fact define $B_2=5$, $B_3=14$, and $B_{k+1}=2B_k+B_{k-1}$ for $k\ge3$. Then one can attain at least $B_n$ maxima with all $3^n$ points real Morse. This gives $14,33,80,193,466$ and supersedes the previous bound. The point is to keep only two successive dimensions, using a tilted restriction instead of the old coordinate hyperplane.

Maintain in dimension $k$ a quadratic $Q$ and an affine hyperplane $L=0$ such that both $Q$ and its restriction have nonsingular Hessians and **negative** values at their respective centers. Maintain also a quartic height $h$ with the following lower bounds for real Morse points and maxima:
$$
\begin{array}{c|cc}
 &\#\mathrm{Morse}&\#\mathrm{maxima}\\\hline
 h|_{Q=0}&3^k-1&B_k\\
 h|_{Q=L=0}&3^{k-1}-1&B_{k-1}.
\end{array}
$$
For $k=3$ take [13-fourteen](13-fourteen.md), $Q=u^2-x^2-y^2-1$ and the angular plane above. The constrained count on the hyperboloid itself follows directly at zero perturbation: the eight sign changes in w exhaust degree eight of $U^2 P-(1-w^2)B^2$ in the notation of that proof, so are simple. Each gives three angular stationary points, half maxima, and the two poles are Morse maxima by $p'(\pm1)/(\pm1)<0$. The center conditions are immediate.

Choose $b>0$ sufficiently small so the same counts persist on $Q=b$ and $Q=b,L=0$ by smooth persistence. Set $P=-Q^2+\epsilon h$ for small positive $\epsilon$. Then both P and its restriction to $L=0$ have the full counts $3^k,3^{k-1}$ of selected real Morse points including at least $B_k,B_{k-1}$ maxima. Indeed the unperturbed center persists, and the other points gain a negative normal direction as before. All selected points have $Q<b$. Translate the hyperplane by arbitrarily little to avoid the selected full-dimensional points, maintaining the strict properties by persistence. On $Q=b,L=0$ the height P still has the required constrained counts because its restriction is $-b^2+\epsilon h$.

Put $R=L^2+\delta(Q-b)$ with $\delta>0$ small. Then $R>0$ at every selected full-dimensional point. Its Hessian is nonsingular and its central value is negative. Indeed in affine coordinates $(v,t)$ with $t=L$ eliminate the v variables by the stationary equations of $Q(v,t)$ for fixed t. The quadratic block is invertible and after elimination the remaining expression is $t^2+\delta(q(t)-b)$ for a quadratic q with $q(0)<0$. Its central value is $\delta(q(0)-b)+O(\delta^2)$.

On $R=0$ consider P. Near each selected critical point of $P|_{L=0}$ the two sheets $t=\pm\sqrt\delta\sqrt{b-Q(v,t)}$ converge smoothly to that plane. Their two Morse lifts have opposite nonzero multipliers in $dP=\lambda\,dR$, since $P_t\ne0$ at the old point (arrange this by the same tiny translation, or a generic small perturbation of h before defining P), while $R_t=2t+O(\delta)$. To justify that choice without assumptions on any other critical points, after fixing $\epsilon$ add a tiny multiple of L to h. The restricted function is unchanged and the finitely many forbidden normal derivatives are avoided. The full-dimensional selected points still miss the hyperplane. The remaining lifts lie near $L=0,Q=b$. In coordinates $(s,t,d)$ with $d=b-Q$, put $t=\sqrt\delta\,w$ and $d=w^2$. The restricted functions converge smoothly to $P(s,0,w^2)$. The derivative $P_d=2b+O(\epsilon)$ is positive near the selected points, so each supplies a further Morse point with nonzero multiplier (use $R_d=-\delta$). Thus the restricted count is at least $2\cdot3^{k-1}+3^{k-1}-1=3^k-1$, and at least $B_{k-1}$ of its maxima have negative multiplier by the first group.

Now put
$$
 Q_{\rm new}=R-z^2,\qquad h_{\rm new}=P,\qquad L_{\rm new}=z-L.
$$
On $Q_{\rm new}=0$ each selected critical point of P gives two lifts since $R>0$. Each selected critical point on $R=0$ supplies one more, with new Hessian entry $2\lambda$ by substituting $R=z^2$. This totals $3^{k+1}-1$ with at least $2B_k+B_{k-1}$ maxima. On $L_{\rm new}=0$ the new quadratic is **exactly** $\delta(Q-b)$ and the restricted height on its zero locus is $-b^2+\epsilon h$. Hence the other required counts persist. Both quadratic center conditions hold. This completes the induction. A final negative square plus a small positive multiple of the height, and an arbitrarily small generic perturbation as in the original argument, give the claimed real Morse counts in ambient space.

## Unrestricted recurrence from 35 in dimension four

Dropping full reality, set $D_3=14$, $D_4=35$, $D_{n+1}=2D_n+D_{n-1}$. I claim at least $D_n$ strict quartic maxima, giving $84,203,490,1183$ in dimensions five through eight. This uses [12-quartic](../attempts/12-quartic.md), §Four variables by iterating the threefold radial calculation.

First, the same four-dimensional quartic has a restriction to a three-plane with fourteen witnesses. Take
$$
 y=15.4-2.82x
$$
in that construction. Keep its notation, so now $q=p+(15.4-2.82x)^2$ and $K=J+3Aq-q^3/D$. In the radial maximum limit, the three angular branches each reduce to K. On the axis the limiting profile after positive rescaling is $-D(q+D)$. Rational substitution gives
$$
\begin{array}{c|rrrrrrrr}
 x&-200&-50&-4&-2&0&2&4&6\\\hline
 \operatorname{sgn} K' &+&-&+&-&+&-&+&-
\end{array}
$$
and the derivative of $-D(q+D)$ has signs $+,-,+,-$ at $0,1,3,5$. These are direct evaluations using
$$
 K'=J'+3(A'q+Aq')-3q^2 q'/D+q^3D'/D^2 .
$$
The first derivative after multiplication by $D^2$ has degree at most seven and the second is cubic. Thus the relevant maxima are simple. The four angular-profile peaks produce twelve maxima, while the two axis peaks give two more. The plane equation leaves the angular and radial variables untouched, and the same compact convergence and strict transverse signs as in the cited argument apply. All the finite witnesses in both dimensions work for the same sufficiently small positive parameter.

For the lift, suppose a quartic P has $D_n$ witnesses, with $D_{n-1}$ on the plane $L=0$, L affine and nonconstant. An arbitrarily small perturbation makes the chosen maxima Morse in both spaces, by genericity for the two linear perturbations induced by varying a single ambient linear term. We can assume the derivative normal to the plane is nonzero at every selected planar maximum by adding a tiny multiple of L, and no selected ambient maximum lies on the plane by translating it slightly. Order these choices so the strict conditions persist.

With $\delta>0$ small then $\tau>0$ small put
$$
 F=-(w^2-L^2+\delta)^2+\tau P.
$$
On $w^2=L^2-\delta$ each selected ambient maximum gives two Morse maxima of the restricted height P. Each selected planar maximum gives one more. Indeed in affine coordinates $(s,L)$ the sheets $L=\pm\sqrt\delta$ carry persisting maxima of $P(s,\pm\sqrt\delta)$. Choose the sign opposite to $P_L$ at the original planar maximum. Locally the hypersurface has $L=\pm\sqrt{\delta+w^2}$, so at the perturbed maximum and $w=0$ the extra Hessian entry is $P_L/L<0$ with vanishing mixed block. All selected points are disjoint and regular on that hypersurface. Adding the negative square gains one negative normal direction, as before. Finally on the tilted plane $w=L$ the restriction is **exactly** $\tau P-\delta^2$, securing the next induction hypothesis. The argument uses no estimate on unselected stationary points.
