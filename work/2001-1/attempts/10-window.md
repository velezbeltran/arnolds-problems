# [2001-1](../../../catalog/2001/2001-1.json) · Limiting residue inequality for paired marks

Candidate partial theorem, 29 December 2026. Use the normalization of [06-christoffel](06-christoffel.md) with zero quartic, allowing also the perturbation
$Y(y^3+\Re(-il(x+iy)^3/\kappa))$ of the cubic as in [07-limit](07-limit.md). Suppose
$$
 m\to\infty,\qquad l/m^2\to\rho\in(0,1/4),\qquad
 X/m\to-b,\qquad U/m\to-\rho a,\qquad V=1,\qquad Y\to0,
 \qquad a,b>0.
$$
Assume the four real polar values divided by $m$ have **strict** limiting signs $+,-,-,+$ in increasing slope order. Then thirteen or more affine Hessian components, even singular, require
$$
                         a+b/2<1 .
$$
This is a necessary limiting condition, with quadratic terms completely unrestricted. In the notation $V=1/2$ of [07-limit](07-limit.md), divide all cubic coefficients by $V$ here. Thus the restriction there is $a+3c^2/2<V$. A positive spatial dilation followed by renormalization of the leading layer supplies the change of scale.

## Passing the signed test to the limit

Suppose there is such a sequence with $a+b/2\ge1$. Write angular slope $t=m\tau$. The real distinguished slopes in the scaled variable tend to the four roots
$$
 -d,-e,-f,g\quad\text{of}\quad
 \Delta(\tau)=\tau^4-(\rho+\tau)^2,\qquad
 d=1-e,\quad ed=\rho=f(1+f),\quad g=1+f,\quad 0<f<e<1/2 .
$$
The polar value divided by $m$ tends to $\lambda=-b+\sigma(\tau-\rho a)$, where $\sigma=-1$ on the first pair and $+1$ on the second. Consequently
$$
          e<b-\rho a<d,\qquad R=b+\rho a<g.
$$
Adding the upper bounds gives $b<1$, so $a>1/2$.

Apply [10-separation](10-separation.md) to **each** counterexample before taking $m$ to infinity. Its assumed-scheme argument only uses four simple marks, the removable quartic and the signed counts. Thus generic matrix smoothings need eleven ovals and twenty real direction roots. The two switches occur between the first and second distinguished directions and between the third and fourth. They each use a negative interval of the octic $a_*$ in 06-christoffel. Take a separating quadratic with one root in each switch gap, of the same sign as the real labels, and select the eight distinguished roots. The residue inequality is that the distinguished sum on the separating quadratic times $\tau^2$ must be nonpositive. This remains true on passing to the limit of smoothings for each fixed potential, as the distinguished weights converge. To justify selection, the nonreal polar values are nonzero for large $m$ by the asymptotics below. The real polar values are nonzero by hypothesis.

We specify more precisely where the roots of the separating quadratic can be taken. Set
$$
 P=a\tau^2-b,\quad L=2\rho a+(a-1)\tau,\qquad
 N=(\rho+\tau)P-\tau^2 L=\tau^3-\rho a\tau^2-b\tau-\rho b .
$$
At the four real marks $N=(\rho+\tau)\lambda$. Hence $N$ has three simple roots
$$
                -x\in(-d,-e),\quad -y\in(-e,-f),\quad z\in(-f,g).
$$
In fact $z>0$ and $\rho<y<e$ by the signs at zero and $-\rho$.

In the two nonsplit intervals $(-d,-e),(-f,g)$ away from zero there are no limiting residual real roots where $(\rho+\tau)N>0$. Indeed in spatial coordinates $(\xi,(l/m)s)$, after dividing the binary cubic by 20 and the linear part by $6m$, their limits are
$$
 \xi^3-3\tau^2\xi s^2-2\tau(\rho+\tau)s^3,
 \qquad P\xi+\tau Ls .
$$
Indeed the additional perturbation equals $Y(3x^2y-\Re(m(x+iy)^3/\kappa))$, so the changes in $P_m/m$ and $R_m$ below are both $O(Y)$ coefficientwise in $\tau$. The derivative of the first along $(\rho+\tau,-\tau)$ divided by three is
$(\rho+\tau)\xi^2+2\tau^3\xi s+\tau^2(\rho+\tau)s^2$,
definite with sign $\rho+\tau$. The derivative of the second is $N$. The strict same-sign obstruction to a real affine singularity persists locally, even for sufficiently small generic smoothings, by definiteness of the full homogenized quadratic derivative. There is no singularity at infinity by the simple spatial roots. This also excludes residual limits at $-d,g$ by the corresponding **finite** nonsplit test in [07-pocket](07-pocket.md) and the transverse node there, as explained next.

For clarity, on the entire nonsplit portion from the outer distinguished slope up to a fixed small distance short of $-x$ or $z$ the exact finite test has the required sign. In the original chart, after writing $D_v^2 F_3/6=P_m \xi+R_m Y$, its cubic
$$
             ((l+mt)P_m+(m-lt)R_m)/m^3
$$
converges coefficientwise to $N$. This follows from $P_m/m\to P$ and $(l/m^2)R_m\to\tau L$. The positive polar value excludes any additional singularity at the outer distinguished slope, and its regular node has a unique continuation. For fixed $m$ the other roots cannot approach this direction as smoothing tends to zero, since any additional real singularity would have to converge to this same nondegenerate node. Thus a switch closer to that outer endpoint may be moved inward through the root-free interval. No uniform smoothing radius is needed.

The right-hand switch cannot limit strictly between $-f$ and 0. The scaled octic there, up to positive scale by the determinant formula, tends to
$$
 \tau^2\big[\tau^2(P^2+L^2)-2(\rho+\tau)PL\big] .
$$
This is strictly positive on $[-f,0)$ since $P<0$, $L>0$, $\rho+\tau>0$. Thus the required negative interval cannot occur there. After subselection the limiting separating quadratic can therefore be taken as $(\tau+s)(\tau-q)$ with
$$
                   e\le s\le x,\qquad 0\le q\le z.
$$

Multiply the distinguished sum by $m^3$. Its limit on $\tau^2(\tau+s)(\tau-q)$ is
$$
 F(s,q)=\sum_{\Delta(t)=0}\frac{(t+s)(t-q)}{\lambda(t)}-\frac{2}{a}\le0.                 \tag{1}
$$
Indeed the real weights are $1/((1+t^2)\lambda_m)$ in original slope, with $\lambda_m/m\to\lambda$. The complex pair from $t^2-ilt+1+im=0$ has one slope $O(1/m)$ and one asymptotic to $i\rho m^2$. Their weights are $-1/((1+t^2)(X+Yt+i(V+lY+(mY-U)t)))$. At the small slope the real part of the polar value divided by $m$ still tends to $-b$, so the contribution tends to zero. At the large slope the polar value is asymptotic to $-\rho^2a m^3$, giving $-1/a$, and likewise for its conjugate.

## Contradiction at the four corners

For $q=0$ the first two summands are
$$
 \frac{d(d-s)}{d-b+\rho a}+\frac{e(s-e)}{b-\rho a-e}> 1-s .
$$
Indeed each denominator is less than $d-e$, and the resulting sum with denominator $d-e$ equals $1-s$. The remaining pair sums to
$$
 \frac{(1+s)(R+2\rho)+\rho(2R-1)}{R(1-R)+\rho},
$$
with slope in $s$ greater than one. Hence before subtracting $2/a$ the sum exceeds
$$
 1+\frac{R+\rho+2\rho R}{R(1-R)+\rho}.
$$
For $R\ge1$ this exceeds four. Otherwise it exceeds $2/(1-R/2)$, since the cleared difference is $R^3/2+\rho R(1-R)>0$. Both bounds suffice as $a\ge1-b/2$.

For $s=x,q=z$, cancel the factors of $N$ to obtain
$$
 F(x,z)+2/a=4-(\rho-y)\Delta'(-y)/\Delta(-y)
 =\frac{4-2h^2-4hy}{1-h^2},\qquad h=(y-\rho)/y^2\in(0,1).
$$
From $b<1-(1-a)e$ and $a+b/2\ge1$ we have $a>(1+e)/(2+e)>(1+y)/(2+y)$. It suffices that $h^2-2hy(1+y)+y>0$. For $y\le.45$ this follows by negative discriminant. For $y>.45$, $h>1-(1/2-y)^2/y^2>2y$ by $\rho<1/4$, and the expression exceeds $y-2hy^2>0$.

For any $s$ in the indicated interval,
$$
 F(s,z)+2/a=\sum_{\Delta(t)=0}\frac{(t+s)(t+\rho)}{(t+x)(t+y)} .
$$
In bounding this sum below we may replace $y$ by $\rho$ in the **three** terms $-d,-e,g$. The first has derivative $(d-s)d^2/((d-x)(d-y)^2)>1$, the second is nondecreasing, and the last has derivative of magnitude below one. The remaining term at $-f$ is at least $f^2/(x-f)$ because $s>y$. Thus
$$
 F(s,z)+2/a>2+(x-s)\left(\frac1{d-x}-\frac1{g+x}\right)+\frac{s-e}{x-e}+\frac{16\rho^2}{25x},
$$
using $f=\rho/g>4\rho/5$. This suffices already if $a\ge1$.

For $a<1$ we may require $s\ge\min(x,2\rho)$, following a connectedness observation by reviewer 06. Indeed for $e<w<x$ set
$$
 D=b-aw^2,\qquad J=2\rho a+(1-a)w,\qquad T=(w-\rho)/w^2.
$$
Here $D>0$ since $N(-x)=0$ and $J>0$. The sign $N(-w)>0$ gives $0<J/D<T$. The limiting octic at $-w$ is nonpositive exactly when
$$
                  J/D\ge T-\sqrt{T^2-1}.
$$
This persists strictly to the right of any such point through $\min(x,2\rho)$, since $J/D$ increases strictly and $T$ increases up to $2\rho$. At $w=x$ the ratio equals $T>1$. Therefore a switch limiting earlier can be moved to this endpoint. More precisely, choose its root initially in the negative octic interval. Its limiting location, if earlier, is not $e$ by strict polarity. Every compact subinterval immediately to its right through the proposed new point has strictly negative limiting octic, hence no direction roots for large indices. To rule out an intervening root approaching the initial switch point itself, the derivative there is strictly negative in $w$ if the limiting octic vanishes, by the same strict derivative comparison. This persists under coefficient convergence. No other switch is affected.

It remains only to check $s=2\rho<x$ at $q=z$. Set $H=x-\rho>x^2$. Since $b=x^2(x+\rho a)/H$, we have $2/a\le2+2x^2(x+\rho)/(2H-x^3)$. In the previous lower bound use $g>1$, then put $e=t/2$, $x=2\rho+(d-2\rho)u$, $p=e+du$. The required inequality becomes
$$
 \frac{u}{1-u}-\frac{x-2\rho}{1+x}+\frac{e}{p}+\frac{16\rho^2}{25x}
 >\frac{2x^2(x+\rho)}{2H-x^3}.
$$
The [short rational check](../experiments/10-window.py) clears the displayed positive denominators and takes Bernstein coefficients on the unit square in degrees $(13,7)$, sufficient by direct multiplication. Newton interpolation gives the monomials and the coefficient of $X^j$ contributes with multiplier $\binom{k}{j}/\binom{n}{j}$ in slot $k$ of degree $n$. Of the 112 coefficients, 104 are positive and the others zero, so the inequality holds in the open square. Bilinearity now contradicts (1).

## Nonzero limiting transverse coefficient

Keep the same scales and strict real signs, now with
$$
 Y\to\eta\ne0,\quad X/m\to-b,\quad b\ne0,\quad (Y-U/m)/\rho\to a\ge1.
$$
Here $a$ includes the transverse correction. Under these hypotheses **no sequence can attain thirteen affine components**, with unrestricted quadratic.

Direct substitution gives the same leading cubic and new linear expression $P\xi+Ks$ with
$$
 P=-b+2\eta\tau+a\tau^2,\qquad K=\rho\eta+2\rho a\tau+(a-1)\tau^2.
$$
At the marks $\lambda=-b+\eta\tau+\sigma(\tau-\rho a+\eta)$. The monic cubic $N=(\rho+\tau)P-\tau K$ again equals $(\rho+\tau)\lambda$ there. Its roots are $-x,-y,z$ with $e<x<d$, $f<y<e$, $-f<z<g$ and $z$ of sign $b$. The limiting octic is
$$
 U=\tau^2 K^2-2\tau(\rho+\tau)PK+\tau^4P^2=N^2+\Delta P^2 .
$$
The same support argument including the outer split exclusion of [07-pocket](07-pocket.md) puts all residual limits in $[-x,z]$. Inequality (1) holds with these $\lambda,a$ since the large complex polar is asymptotic to $-\rho^2 a m^3$ and the small one to $i\eta\rho m^2$. Take the smoothings sufficiently close at each index, including in all scaled coefficients and distinguished sums.

The scaled constant entries of [07-limit](07-limit.md) remain bounded. Indeed the original directional discriminant is nonzero by 06-singular. Its degree-sixteen residual factor has only real roots of bounded scaled support by passage from smoothings, the eight distinguished nodes having nonzero polars. If constants diverge, another spatial scaling by the cube root of their norm gives a limiting residual proportional to the binary discriminant times the fourth power of a nonzero angular quadratic. This nonzero form has a root at infinity, impossible.

Pass to convergent constant entries. Write $h$ for the leading cubic and $J=(h_\xi U_s-h_s U_\xi)/3$ before evaluating at $(-K,P)$, where the unevaluated quadratic is $\tau^2\xi^2+2\tau(\rho+\tau)\xi s+\tau^4s^2$. As in [10-means](10-means.md), up to positive normalization the label forms are $U$ and $V_*=J+\delta w$ with $\delta=4\tau^2((\rho+\tau)^2-\tau^4)$ and $w$ proportional to the square of the angular constant. At the marks $J=2\tau^6\lambda^3$. At zero,
$$
 U=2\rho^2\eta b\tau+O(\tau^2),\qquad V_*=-2\rho(\rho\eta)^3\tau+O(\tau^2).
$$
Hence $4U^3-V_*^2$ has order two, taken by the two reserved nonreal roots. The Wronskian $2UV_*'-3U'V_*$ has a simple zero with derivative of sign $b$. For nearby generic smoothings a real Wronskian root lies in a negative discriminant gap containing a fixed neighborhood of zero. This cannot be a switch gap by equality in [10-wronskian](10-wronskian.md). Both endpoint labels are $-\operatorname{sgn} b$, the Wronskian sign on the left since the discriminant decreases at the left endpoint.

Call an additional positive label significant on the left if it precedes the left switch and limits strictly to the right of $-x$. On the right require it to follow the right switch and limit strictly to the left of $z$. **Both sides cannot have significant labels.** Otherwise on each side the interval from the extreme distinguished root to that significant root costs at least two octic zeros. It contains $-x$ or $z$ strictly inside in the limit. There $U\le0$. If negative, use positivity at the two endpoints before taking the limit. If zero then $P=N=0$ there, so the root is at least double in a neighborhood disjoint from all other counts.

Each switch gap costs two more zeros. Finally a negative octic piece near zero needs two more. It is distinct from the switch gaps by the Wronskian argument. For $b>0$ the right switch lies between this piece and the significant right root. For $b<0$ we have $\eta>0$ by $\lambda(-e)<0$. The central piece then starts toward positive slopes, with a fixed positive-octic test point between $z<0$ and zero on the negative side. This separates the two costs even if both pieces belong to the same negative discriminant gap. Take that test point in the fixed root-free neighborhood. On the left the switch separates the central piece from the left outer interval in both cases. The total cost ten is impossible.

Thus one may choose either $s=x$ or $q=z$ in (1): if there is no significant label on that side, take the separator between the last positive root and the first negative one on the left, or conversely on the right, with the indicated limit by residual support. Always $s\in[e,x]$ and $q\in[-f,z]$ can be arranged. It therefore suffices to show that the sum before subtraction exceeds two at $(x,z),(e,z),(x,-f)$. At $(x,z)$ the earlier formula applies with $-1<h<1$, giving this since $y<1/2$. At $(e,z)$ the preceding estimate still works for $y\ge\rho$. For $y<\rho$ the three nonzero terms give the lower bound
$$
 \frac{d-e}{d-x}\left(1-\frac{f^2}{d-f}\right)
 +\frac{g+e}{g+x}+\frac{f^2}{x-f}.
$$
This exceeds two by $1-(d-x)/(g+x)>(e+f)/(1+f)>f^2/(d-f)$, using $d>1/2$ and $f<.21$.

At $(x,-f)$ it remains to check
$$
 \frac{(d-f)d^2}{(d-y)(d+z)}+
 \frac{(e-f)e^2}{(e-y)(e+z)}+
 \frac{(g+f)g^2}{(g+y)(g-z)}>2.
$$
The [exact certificate](../experiments/10-window-edge.py) uses $t=(e-f)/(e+f)\in(0,\sqrt2-1)$, so $e=t(1+t)/(1+t^2)$ and $f=t(1-t)/(1+t^2)$. Put $y=f+(e-f)u$ and $z=-f+(g+f)tv/(1-v+tv)$ for $0<u,v<1$. Clear positive denominators. The numerator has degrees at most $(17,3,3)$ in $(t,u,v)$ by multiplication. On each third of the $v$ interval take Bernstein coefficients in $u,v$ and divide out $1-2t-t^2$ when exact. This factor is positive on the physical interval. All resulting polynomials have nonnegative Bernstein coefficients on $0\le t\le5/12$, and on every third some row has strict positivity in the first and last slots, covering the seams. The numbers of nonzero polynomials are 16, 16 and 15. This completes the exclusion.
