# [1983-5](../../../catalog/1983/1983-5.json) · A large-dimensional construction preserving full reality

**29 December 2026. Candidate proof.** For every fixed $n\ge2$ and even $d=2m$ tending to infinity there are real polynomials with all $(d-1)^n$ critical points real Morse and at least
$$
 \left(\frac12(3/4)^{n-1}+2^{-n-1}\right)d^n-O_n(d^{n-1})
$$
Morse maxima. The exponent base $3/4$ improves on $1/\sqrt2$ for separated constructions. This does not supersede the [unrestricted lower bound](15-flag.md). Here the key is simultaneous construction on finitely many auxiliary maps, to preserve full reality on the next lift.

## Test maps

In dimension $N$ allow the identity and finitely many smooth maps on neighborhoods of the origin of the form
$$
 \gamma(x,u)=(x_1,\ldots,x_k,\psi_1(x,u),\ldots,\psi_{N-k}(x,u)),\qquad 0\le k<N.
$$
The parameter $u$ has arbitrary finite dimension, possibly zero. Require $\psi_1(0,u)$ to have a Morse critical point at zero with value $a\ne0$. Put $\sigma=+$ or $-$ if $a\operatorname{Hess}_u\psi_1(0,0)$ is respectively positive or negative definite. With no parameters either designation is valid. Indefinite maps receive no sign. The maps need not be immersions.

We construct a polynomial $P_N$ of degree $d$ whose pullback to each specified auxiliary map has at least $(d-1)^k$ Morse points in its specified neighborhood. The identity gets at least $(d-1)^N$ Morse points in affine space. We keep track of accompanying maxima on signed maps and on the identity. In dimension zero count a point as a maximum and a Morse point.

## Base in two dimensions

Use a [fully split plane example](15-split.md) with $\binom{d-1}2$ maxima and leading homogeneous part $H$ with $H(1,0)<0$. Substitute $(x_1,x_2)\mapsto(T^2x_1,Tx_2)$ with $T\to\infty$. The identity count is unchanged. For $k=0$ divide by $T^{2d}$ to obtain the smooth limit $H(1,0)\psi_1(0,u)^d$, with one Morse point, a maximum for sign $+$. For $k=1$ set $x_1=v/T$ and divide by $T^d$, obtaining the smooth limit $H(v,\psi_1(0,u))$. At $u=0$ there are $d-1$ stationary $v$ values by Rolle between the $d$ real roots. They are simple with nonzero critical values. The mixed Hessian block vanishes and the $u$ block is $d H(v,a)\operatorname{Hess}_u\psi_1/a$ by Euler's identity. In particular the $m$ maxima of $H(v,a)$ are positive, giving $m$ maxima on a map with sign $-$. All counted points persist and $x_1$ tends to zero. The lower coefficients for the number of maxima after division by $d^k$ are therefore $B_0^+=1,B_0^-=0$, $B_1^+=0,B_1^-=1/2$.

## Inductive step

Given the tests in dimension $N>2$, let $p$ be a monic real polynomial of degree $m$ with roots $0,1,\ldots,m-1$. Choose
$$
 R=1+\sum_{i=1}^N r_i(x_i),\qquad r_i(x)=A_i p(x/\delta_i),
$$
with positive amplitudes and scales fixed in descending index order $i=N,N-1,\ldots,1$. Each amplitude is taken sufficiently large compared to all the already fixed data and then its scale sufficiently small. The final objective is
$$
 P_N=-R^2+\tau P_{N-1}(x_1,\ldots,x_{N-1})
$$
for small $\tau>0$. We specify the previous-dimensional tests before choosing $P_{N-1}$.

Here are the needed consequences of the successive choices. For a test with $k$ free coordinates (identity means $k=N$ and no $u$), write $R_{>l}$ for the restriction of $R\circ\gamma$ with $x_1=\cdots=x_l=0$. Only terms $i>l$ and the constant contribute since $p(0)=0$. Then:

* If $k<N$, choosing $\delta_{k+1}$ small gives a Morse point of $R_{>k}$ near $u=0$, with nonzero value. In fact after positive rescaling it converges smoothly to $\psi_1(0,u)^m$. In a signed test its Hessian sign is $\operatorname{sign}(a^m)\sigma$, where a positive sign means positive definite. For the identity take $R_{>N}=1$ on a point.
* For $0\le l<k$, $R_{>l}$ has at least $(m-1)^{k-l}$ Morse points of nonzero value, one for each choice of a root of $p'$ in each later free variable. At the step adjoining $i=l+1$, use $x_i=\delta_i v$ and send $\delta_i$ to zero. The limit is $A_i p(v)+R_{>i}$, giving the assertion by induction. Its critical values are nonzero for large $A_i$ since $p,p'$ have disjoint roots. The Hessian signs are those of the prior block and the added scalar $p''(v)$. This also explains why the order of choices is valid: at step $i$ tests with $k=i-1$ start their tail, tests with $k\ge i$ extend theirs, and tests with $k<i-1$ require no condition yet.

In particular $-R^2$ on the original test has at least $(m-1)^k$ Morse points away from $R=0$. For each $1\le l\le k$ we also obtain branches of $R=0$. At $x_1=\cdots=x_{l-1}=0$ and $x_l=\delta_l v$ the limiting equation as $\delta_l\to0$ is
$$
 A_l p(v)+R_{>l}(z)=0,\qquad z=(x_{l+1},\ldots,x_k,u).
$$
Near each counted stationary $z$ the $m$ inverse branches are simple, since $A_l$ was chosen large. Their values $v$ are nonzero because $R_{>l}$ is nonzero there. Each $v(z)$ has a Morse critical point with Hessian equal to that of $R_{>l}$ multiplied by $-1/(A_l p'(v))$. These properties persist for fixed sufficiently small $\delta_l$. All tests together are finite. The earlier terms with indices below $l$ subsequently vanish identically at $x_1=\cdots=x_{l-1}=0$, so the branches extend over neighborhoods in those remaining free variables by the implicit function theorem.

On the resulting graph solve for $x_l$ and drop the last ambient coordinate. For $l<N$ this is an auxiliary test in dimension $N-1$ with $l-1$ free coordinates, new parameters $z$ centered at the just-constructed critical point, and first tail $x_l$. The nonzero Morse-value condition was just verified. For $l=N$ it is the identity in dimension $N-1$, with $m$ separate lifts. In this last case we require $P_{N-1}$ to give its identity points in a fixed neighborhood of the origin; this can always be arranged in the construction. More explicitly, impose an arbitrarily small identity neighborhood at each induction step. In the base step the diagonal dilations place the identity points there. At later steps the $x_i=\delta_i v$ choices place the centers in the prescribed neighborhood, and one requests each subsequent identity neighborhood small enough for all its lifts.

All the graphs for one original test can be taken disjoint. At their centers the first nonzero free coordinate is precisely $x_l$. For fixed $l$ the later stationary parameters and inverse branches are separated. Choose small neighborhoods after all scales are fixed. Applying the induction hypothesis to these finitely many maps gives on $R=0$ the required constrained Morse points of $P_{N-1}$. The hypersurface in the parameter domain is regular there because $x_l$ was solved by a simple equation. Solving the extra normal critical equation for $-R^2+\tau P_{N-1}$ and dividing the reduced height by $\tau$ recovers these points with one additional negative direction. The off-surface points persist as well. Their combined count is
$$
 (m-1)^k+\sum_{l=1}^k m(m-1)^{k-l}(2m-1)^{l-1}=(2m-1)^k .
$$
This proves the induction for full Morse counts, including unsigned maps.

## Signs and leading coefficients

For $k=0$ the off-surface point is a maximum on a positive test and this suffices. For a signed test with $k\ge1$ choose the $k-l$ later roots of $p'$ with curvature sign agreeing with the tail block; each step has at least $m/2-1$ choices. If the tail is zero-dimensional simply designate one sign. The graph with first tail $x_l$ has sign equal to the sign of the definite later block multiplied by $\operatorname{sign}(-v/p'(v))$. Among inverse branches close to **nonzero** roots of $p$ at least $m/2-1$ give each multiplier sign. Indeed the derivative signs alternate along the $m-1$ positive roots. Thus for each new sign we can use at least $(m/2-1)^{k-l+1}$ graphs. The case $k=N$ (identity) is treated separately: at $l=N$ all $m$ lifts contribute, and for $l<N$ the later curvature signs may all be positive or all negative, thereby doubling the graph count for each new sign.

Let $S_k=B_k^++B_k^-$ denote the sum of the leading lower coefficients on the two signed tests, for a proper $k$-flag. The notation denotes guaranteed counts simultaneously, not exact maxima. We have $S_0=1$, $S_1=1/2$, and at each subsequent step we may take
$$
 S_k=2\sum_{j=1}^k4^{-j}S_{k-j}=\tfrac12(\tfrac34)^{k-1}\quad(k\ge1).
$$
Here $j=k-l+1$, and a coefficient $B_k^\pm$ refers to the leading factor of $d^k$ up to $O_N(d^{k-1})$. The recurrence for $k=1$ gives the same sum as the base irrespective of the distribution between signs. For the identity the leading coefficient satisfies
$$
 T_2=\tfrac12,\qquad T_N=\tfrac12 T_{N-1}+2\sum_{j=2}^N 4^{-j} S_{N-j}.
$$
Consequently $T_N-S_N=(T_2-S_2)2^{2-N}=2^{-N-1}$. All errors are uniform for fixed dimension since graph counts per sign are explicit, and scale choices carry no numerical cost. Finally an arbitrarily small generic degree-$d$ perturbation of the identity polynomial preserves the real Morse points and ensures a smooth complex projective leading form, so Bézout excludes any further points.

## Transfer to odd degree

**Transfer lemma.** Put $d=e+1$ with $e$ even. Suppose an affine polynomial of degree $e$ has $(e-1)^n$ real Morse critical points and leading homogeneous form $H$. Assume there is a linear flag $V_1\subset\cdots\subset V_n=\mathbb R^n$ with $\dim V_N=N$, and write $H_N=H|_{V_N}$. In coordinates $(x,w)$ on $V_N$ with $V_{N-1}=\{w=0\}$ assume $H_N(x,1)$ has $(e-1)^{N-1}$ nondegenerate real critical points of nonzero value for every $N$. Then the original maximum count is also possible as a lower bound in degree $d$ with full reality.

Inductively choose degree-$d$ homogeneous forms $J_N$ on $V_N$ such that the degree-zero ratio $H_N^d/J_N^e$ has at least $e^N-(e-1)^N$ nondegenerate real stationary directions off its zeros and poles. For $N=1$ use the single point of projective dimension zero and any nonzero $J_1$. For $N\ge2$ let $L$ be a linear form nonvanishing at the selected lower-dimensional directions. Set
$$
 J_N(x,w)=\eta^{e+1/2}J_{N-1}(x)
 +\int_0^w\prod_{i=1}^e(s-i\eta L(x))\,ds .
$$
In the chart $w=1$ the denominator form tends to the nonzero constant $1/d$, hence we retain $(e-1)^{N-1}$ stationary points there. Near each selected direction of $V_{N-1}$ choose a projective chart in $x$ and put $w=\eta v$. With $K(x,v)=\int_0^v\prod_i(s-i L(x))\,ds$ the normalized denominator is $J_{N-1}(x)+\eta^{1/2}K(x,v)$. The log-absolute-value derivatives of the ratio in the $x$ directions tend to those of the previous ratio. Dividing the $v$ derivative by $\eta^{1/2}$ gives limit $-e\prod_i(v-iL(x))/J_{N-1}(x)$. The triangular limiting derivative is invertible at each root, giving $e$ nondegenerate directions per old one. The count follows by addition. Finally adding a sufficiently small positive multiple of $J_n$ to the affine polynomial above supplies these new points at an outer scale. Indeed the limiting radial pencil is $r^e H+r^dJ_n$ in any directional chart. Its nonzero radial solution is $-eH/(dJ_n)$ with nonzero second derivative, and the restricted value is a nonzero constant times the ratio. This adds the remaining $e^n-(e-1)^n$ Morse points and Bézout finishes after a small generic perturbation.

## An odd-degree lower bound by weighted tests

**Candidate proof.** For $d=e+1$, $e=2m$ even, $n\ge2$, one obtains all $e^n$ real Morse points and a lower coefficient $\tfrac14(3/4)^{n-2}$ for the number of maxima. This only improves the separated construction in sufficiently high dimension. It uses the transfer lemma with a deliberately compatible flag.

Construct the even-degree polynomial in $N=n-1$ variables as in the first part but with a univariate base. In addition to the ordinary tests, require the same full counts, without a sign requirement, on the following weighted tests. Fix the first $s$ coordinates to zero for any $0\le s<N$, followed by $k$ free coordinates and then an arbitrary smooth tail as above. If $s+k=N$ there is no tail and no parameter, otherwise the first tail function at zero free coordinates has a Morse critical point of nonzero value at the parameter origin. Evaluate
$$
 P_N(x)/x_{s+1}^{e}
$$
on this map, requiring $(e-1)^k$ Morse points away from the denominator zero in the prescribed neighborhood. Require also $P_N(0)\ne0$.

For $N=1$ take $P_1(x)=B(Tx)$ with $B$ of degree $e$, negative leading coefficient and $e$ distinct positive roots. On the identity test both ordinary and weighted counts are $e-1$, by Rolle applied to $B$ and to the reciprocal polynomial $v^eB(1/v)$ respectively, with all points approaching zero and the weighted ones nonzero. For a nonzero first tail $a$ at the test point, the ordinary limit after division by $T^e$ is a negative constant times $\psi_1^e$, giving a maximum on positive tests. For the weighted test the first nonconstant term after removal of the leading constant and suitable rescaling is a nonzero multiple of $1/\psi_1$ since the coefficient of $x^{e-1}$ in $B$ is nonzero. Both yield the required Morse point.

In the induction use the same $R$, with $p$ as before, and $m\ge2$. The fixed zero coordinates contribute nothing. Graphs on $R=0$ are built identically on these remaining variables. When there is at least one free variable the first one must be nonzero at the selected points of a weighted test. Indeed if this is the solved variable, its center is nonzero, and otherwise the inductively requested weighted test imposes exactly this condition. Dropping the last ambient coordinate retains that same denominator. The sole exception is $s=N-1,k=1$ on the branch solving for $x_N$, where the graph is just a point. The normal elimination still works there. The off-surface points require a separate check of the denominator:

* For $k=0$, write $v=\psi_1$ for the first tail coordinate. Dividing $R$ by $v^m$, the leading term as $\delta_{s+1}\to0$ is constant. The next term is a nonzero constant times $\delta_{s+1}^{1-m}/v$ since $p$ has nonzero coefficient of degree $m-1$. All later terms are of lower order smoothly near the center. Thus $(R/v^m)^2$ has the desired local Morse point after subtracting its constant leading term and rescaling. It has nonzero value there.
* For $k\ge1$ use $x_{s+1}=\delta_{s+1}v$ and the same earlier construction of all later critical points. Let $B$ now denote $R$ with the first free variable also fixed to zero, a function of the remaining free variables and parameters. It has $(m-1)^{k-1}$ selected Morse points of nonzero value. The scaled quotient $R/v^m$ tends smoothly away from $v=0$ to
$$
 (A_{s+1}p(v)+B)/v^m .
$$
At each selected stationary value of $B$, for large $A_{s+1}$ the numerator as a polynomial in $v$ has $m$ simple real nonzero roots. Its reciprocal polynomial has $m-1$ simple real derivative roots, none zero because the coefficient of $v^{m-1}$ in $p$ is nonzero. Thus the quotient has $m-1$ simple stationary points of nonzero value. The mixed derivatives there vanish and the remaining block is the old Hessian times $v^{-m}$. This supplies $(m-1)^k$ points off the surface for the negative squared quotient.

The earlier scales affect none of these weighted tests because their coordinates are fixed at zero. Each scale therefore handles all requested tests simultaneously by the same descending order as before. The term $\tau P_{N-1}/x_{s+1}^e$ preserves the off-surface points for $\tau$ small. On each surface graph it is the required reduced height after division by $\tau$. The normal Hessian of $-R^2/x_{s+1}^e$ at $R=0$ is negative and nonzero. The identity $R(0)=1$ gives $P_N(0)\ne0$ for small $\tau$. Thus the graph count holds, including every added weighted test.

For the ordinary tests the earlier sign count applies with $T_1=1/2$, $S_0=1$, so $T_N=S_N=\tfrac12(3/4)^{N-1}$. In the radial construction below a positive value loses at most one maximum per critical point.

Use the weighted tests with no tail for each $s=0,\ldots,N-1$. Make a tiny generic perturbation preserving them and the ordinary identity count, ensuring that all selected critical values are nonzero. For the latter it suffices to add a small constant: the derivative of each continued critical value is either one or the nonzero reciprocal weight. Put $H(y,z)=P_N^{\rm hom}(y,z)$ and let the flag in dimension $n$ be defined by fixing successive coordinates $y_1,\ldots,y_s$ to zero, in that order. On this subspace, in the chart $y_{s+1}=1$, each weighted test gives ordinary stationary points of $H$ by the projective coordinate change from $z=1$. The denominator is nonzero there. This chart has precisely the next flag space as its hyperplane at infinity. The final line uses $P_N(0)\ne0$. Hence the transfer lemma applies.

First form a degree-$e$ affine polynomial $H(y,z)+g(z)$ with
$$
 g'(z)=\prod_{i=1}^{e-2}(z-i\delta).
$$
In coordinates $(y,z)=(zu,z)$ this is $z^eP_N(u)+g(z)$. Every selected ordinary critical point of $P_N$ yields $e-1$ nonzero simple real radial critical points for small $\delta$. Indeed $eP_N(u)z^{e-1}+g'(z)$ has $e-2$ roots on the scale $z=\delta v$ near $v=1,\ldots,e-2$ and one near $-1/(eP_N(u))$. There are at least $e/2-1$ radial maxima. The angular block has the original signs and mixed terms vanish. This supplies $(e-1)^n$ Morse points and at least $(e/2-1)$ maxima per selected maximum of $P_N$. Finally apply the transfer lemma. The preserved maximum count has leading coefficient $T_N/2$ as asserted.
