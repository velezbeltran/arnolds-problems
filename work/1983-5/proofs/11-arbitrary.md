# [1983-5](../../../catalog/1983/1983-5.json) · Arbitrary-dimensional square iteration

**Candidate theorem, 29 December 2026.** Combine [15-two-sided](15-two-sided.md) with the projection arguments of [14-iteration](14-iteration.md) and the ordered graphs of [11-ordinary](11-ordinary.md). For fixed $n$ let $M_n^{\rm real}(d)$ count the largest possible number of maxima when all $(d-1)^n$ critical points are real Morse. Then
$$
 \liminf_{d\to\infty}\frac{M_n^{\rm real}(d)}{d^n}\ \ge\ A_n,
 \quad \sum_{n\ge0} A_n z^n=\frac1{1-D(z)},
 \quad D(0)=0,\quad D'(0)=1/2,
 \quad D(2z)=D(z)+\frac{D(z)}{1-D(z)}.
$$
In particular $A_n$ has exponential base about $0.78720$ as $n$ grows. The degree limit is taken separately for each fixed dimension.

## Data

Use the tests of 15-two-sided in degree $d$ in dimension $N$, including its affine suffixes, top consecutive intervals in both charts, power tests for arbitrary prescribed finite lists, and positivity on coordinate axes and at the affine origin. Track guarantees for each affine suffix and each last-coordinate-one top chart. In either case write $r$ for the number of free variables, $f$ for the polynomial being tested, and $z$ for its first variable. A lower fraction $a$ means at least $a d^r-O(d^{r-1})$ selected points, with errors depending on the dimension and fixed iteration depth. Record

* $A_r$ for positive-valued maxima;
* $c_r,b_r$ for projections to $z$ on $f=0$ with respectively negative and positive definite **numerator**, meaning the Hessian of $f$ in the variables other than $z$. Put $C_r=c_r+b_r$. In each of these two classes require half the guarantee on each sign of the projected value times the Hessian of the height $z$ on the surface. Equivalently, half on each sign of $z f_z$, since the latter Hessian equals the numerator divided by $-f_z$.

At $r=1$ set $A_1=1/2,c_1=C_1=1,b_1=0$. This convention puts every root into the negative numerator class. At simple nonzero real roots the signs of $z f_z$ split equally up to a bounded error by alternation on each side of zero. All these guarantees follow from the split-root test. Write $A_0=1$. Until the limit calculation the data depend on the construction stage.

## Induction

Use depth zero provided by 15-two-sided, with zero guarantees in dimensions $r>1$. At positive depth and target degree $d$ sufficiently large take the greatest even $e<d$, say $e=2m$. We first construct in degree $e$, giving the ordinary stationary and polar tests and all finite lists of powers $|z|^a$ with $a>0$ or $a<-e$ on affine suffixes and last-coordinate-one top charts. Neither the exponent $-e$ nor the opposite charts are needed at this intermediate stage.

Choose $Q$ in dimension $N$ at degree $m$ from the previous depth. For $N\ge2$ take $P$ of degree $e$ in dimension $N-1$ at the **current** depth. Use induction on depth, then dimension, starting dimension one by 15-two-sided. Form
$$
 R=-Q(x_1,\ldots,x_N)^2+
 \tau P(x_1/\delta_1,\ldots,x_{N-1}/\delta_{N-1}).
$$

Take $\delta_i=\lambda^{N-i}$ with $\lambda>0$ sufficiently small, then $\tau>0$ sufficiently small. Write $B$ for the perturbing term without $\tau$. On an affine suffix it ignores the last coordinate. On a top chart it is the top of $P$ applied to the indicated scaled variables, setting variables outside the interval to zero and the last one in the interval to one before scaling. In that case it uses all the free variables. On each such chart the first term is the negative square of the corresponding top test of $Q$. We use $Q$ also for that chart polynomial.

### Stationary tests

Fix a suffix or chart with $r\ge2$. Relabel its free variables $x_1=z,\ldots,x_r$ locally and use the corresponding original scales. For $|z|^p R$ with $p=0,p>0$ or $p<-e$, the off-surface count is supplied by $|z|^{p/2}Q$ at Morse points of nonzero value. The power-zero notation always means the unweighted function, even at zero. Squaring preserves these Morse points, which persist at small $\tau$.

On the regular part of $Q=0$ use the height $|z|^p B$. Its Morse points with nonzero value (and $z\ne0$ for nonzero powers) give Morse points of $|z|^p R$ with one additional negative direction and the sign of the height. This follows by solving the normal equation with coordinate $Q$, then dividing the restricted function by $\tau$. Use the following charts indexed by $l=1,\ldots,r$, writing $j=r-l+1$.

Take each of the $m(m-1)^{j-1}$ projected points of $Q(0,\ldots,0,x_l,\ldots,x_r)=0$ onto $x_l$, regular with nonzero height. With $w=(x_{l+1},\ldots,x_r)$ write the solved branch at the preceding zeros as $x_l=b(w)$, having a Morse critical point there. For $l=r$ this just means a nonzero simple root.

If $l=r$ on an affine suffix, vary the first $r-1$ coordinates by $x_i=\delta_i V_i$ and solve $Q=0$ locally. The height is exactly the corresponding affine suffix of $P$ times $|V_1|^p$, up to positive scaling. In all other cases put
$$
 x_i=(\delta_i/\delta_l)b(w)V_i \qquad (i<l).
$$
Solve $Q=0$ for $x_l$, which tends smoothly to $b(w)$. Then $\delta_l^e B$ tends smoothly to $b(w)^e P_*(V)$, where $P_*$ is the degree-$e$ top chart of $P$ with its $l$th coordinate one, earlier coordinates $V_i$ in the present interval, others zero. Later terms vanish by scale ratios. Therefore the limiting weighted height after positive normalization is
$$
 |b(w)|^{e+p}|V_1|^p P_*(V).
$$
For $l=1$ omit the $V$ factor and use the positive axis coefficient. The powers of $b$ have nonsingular Hessian at the selected stationary point since $e+p\ne0$. The other factor gives the lower-dimensional tests, with separated Hessian blocks at nonzero critical values.

The centers for different $l$ are disjoint by the first nonzero coordinate. Within one $l$, separate first by projected point and then by $V$. Consequently the unweighted count is
$$
 (m-1)^r+\sum_{j=1}^r m(m-1)^{j-1}(e-1)^{r-j}=(e-1)^r.
$$
For either nonzero power the count is
$$
 2m(m-1)^{r-1}+
 \sum_{j=1}^{r-1}m(m-1)^{j-1}e(e-1)^{r-j-1}
 = e(e-1)^{r-1}.
$$
In the first count positive maxima arise over each positive maximum of the smaller test when $b\,b''$ is negative definite, since $e$ is even. This uses half the definite projection guarantee of $Q$ for $j>1$ and every inverse root for $j=1$.

### Zero-level projections

At every projected point of $Q=0$ onto $z$, $B>0$ for small $\lambda$ by the axis sign, since $z\ne0$. The two sheets $Q=\pm\sqrt{\tau B}$ each give a persisting projection, with the same projected sign and height Hessian as before. The signs of $R_z$ are opposite by the leading term $-2Q Q_z$. Thus the definite projections here supply one of each numerator class per definite projection of $Q$, split evenly by the required sign.

For the rest use the regular intersection $Q=B=0$. At a critical point of $z$ along it write
$$
 dz=\alpha\,dB+\beta\,dQ .
$$
If the critical point is Morse with $\alpha\ne0$, the projection on $R=0$ has a nearby Morse point with one extra curvature sign $\operatorname{sgn}\alpha$. Indeed in coordinates including $B,Q$ put $B=U^2,Q=\sqrt{\tau}\,U$. At $\tau=0$ the added Hessian entry is $2\alpha$, without mixed terms. Also $R_z/\tau\to1/\alpha$ by evaluating the covectors on the coordinate vector varying only $B$. Thus all these definite projections have negative numerator.

Use the charts above with $2\le l\le r$. Put $P_*(V)=0$ on the limiting branch, using each regular Morse projection onto $V_1$ of nonzero value $\rho$. The limiting rescaled projection is $b(w)V_1$. Its Hessian separates into $b$ times the old height Hessian and $\rho b''$. The coefficient corresponding to $\alpha$ in scaled coordinates is
$$
 b^{1-e}/\partial_1P_* ,
$$
nonzero, so the sign persists on returning to the exact charts. Definiteness after the extra direction holds when the old numerator is negative and, for $j>1$,
$$
 \operatorname{sgn}(b\,b'')=\operatorname{sgn}(\rho\,\partial_1P_*).
$$
Indeed compare each Hessian block with the sign of $\alpha$. For $j=1$ the condition on $b''$ is vacuous. In either case the sign of $z R_z$ is the right hand sign. In the special affine chart $l=r$ omit all $b$ factors and use the affine suffix in place of $P_*$. Thus the matched fraction uses all of the negative numerator guarantee for $j=1$ and half the definite guarantee of $Q$ times that negative numerator guarantee otherwise. Both signs of $zR_z$ are equally represented in each lower bound.

All these intersection points persist by regularity and nondegeneracy, first at small $\lambda$, then at small $\tau$. They are separate as in the stationary argument, away also from the two sheet families since $B>0$ at the latter centers. The total count equals the nonzero-power count displayed above.

### Finishing a step

On the affine last line the perturbation is the positive constant $P(0)$, so each root of the restricted $Q$ splits into two real roots. Translate the last coordinate to put zero on the positive side of one of these simple roots, retaining all roots nonzero and giving $R(0)>0$. This preserves every higher-dimensional affine test because none uses this coordinate as first variable. Top charts are unchanged. The lines in the last-coordinate-one charts have simple real nonzero roots too, by splitting the old roots by a positive term at the corresponding axis in the ordered scales. For a split line the ordinary test follows by interlacing. Adding a positive power of the absolute variable inserts zero as an endpoint and gives $e$ intervening criticals. For exponent $-s$ with $s>e$, split the real line at zero. On each occupied half-line count all intervening gaps and one outer gap up to infinity. These give $e$ points, simple by the degree-$e$ derivative numerator.

Raise degree from $e$ to $d$ in one or two steps by 15-two-sided. The old polynomial only needs affine stationary, projection and nonborderline tests, plus stationary, projection and positive-power tests of its last-coordinate-one top charts. All exponent requests are finite. Take the polynomial being homogenized in dimension $N-1$ at the raised degree from the current depth. Thus the new top also carries the same lower bounds in every required last-coordinate-one chart, by the lower-dimensional affine and top guarantees. Positive dilations and tiny perturbations of the new top used for the borderline test preserve finite Morse lists and signs. This finishes the induction.

## Fractions and passage to the limit

Superscript “old” denotes preceding depth, no superscript the current depth. Put $D_1^{\rm old}=1/2$ and $D_j^{\rm old}=2^{-j-1} C_j^{\rm old}$ for $j\ge2$. For $r\ge2$ take
$$
 A_r=\sum_{j=1}^r D_j^{\rm old} A_{r-j},\quad
 b_r=2^{-r}C_r^{\rm old},\quad
 c_r=2^{-r}C_r^{\rm old}+\sum_{j=1}^{r-1} D_j^{\rm old} c_{r-j}.
$$
Indeed each graph has $m^j$ possible projection centers to leading order, and conversion to degree $e$ costs $2^{-j}$. For $j>1$ matching signs costs another factor $1/2$. The two sheet projection counts use the full old definite fraction in dimension $r$ for each of the two numerator signs. The bounded number of degree raises and the substitution $m=d/2+O(1)$ each cost at most $O(d^{r-1})$ choices. The estimates are by induction on depth, then dimension, and hold at every sufficiently large degree for each fixed depth and dimension. The selected fractions have uniform errors over the finite lists since additional requests only affect smallness thresholds.

All coefficients converge as depth increases. Induct on $r$, using $C_r=2^{1-r}C_r^{\rm old}$ plus a convergent forcing term for $r\ge2$. Since the affine stationary count yields all $(d-1)^n$ real Morse points after a small generic perturbation and Bézout, the liminf dominates each fixed-depth fraction, hence the limit. Uniform error in the depth is unnecessary.

For the limit use ordinary generating functions $A,C,c,D$ named by their coefficients, with constant terms zero except $A_0=1$. Then
$$
 A=1+DA,\quad D=\tfrac14z+\tfrac12 C(z/2),\quad
 c=C-C(z/2)+z/2,\quad c=z/2+C(z/2)+Dc.
$$
Thus $c=2D/(1-D)$ and $D(2z)=D(z)+D(z)/(1-D(z))$ as claimed.

For completeness $D$ has strictly positive coefficients bounded by one since the fractions are bounded by the total counts. It is analytic at least for $|z|<2$ by its definition from $C$. There is a unique $r\in(0,2)$ with $D(r)=1$ by positivity and the first two terms. On $|z|=r$ at every other point strict triangle inequality holds, hence $A_n\sim r^{-n}/(r D'(r))$ by subtraction of the simple pole. To bracket $r$ iterate $v\mapsto v+v/(1-v)$ from $D(x/2^k)$ for positive $x<2$. The latter is bounded between $u/2$ and $u/2+u^2/(1-u)$ for $u=x/2^k$. One can round the bounds outward at every step.

