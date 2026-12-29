# [1970-6](../../../catalog/1970/1970-6.json) · Holomorphic period charts and moving join

Auxiliary certificate for three equal waves, 29 December 2026. Use the notation and strict real inversion in [16-nome](16-nome.md) and the certified arithmetic in [05-nome](05-nome.md). Set $p=e^u$ and let $\omega=\log\Omega$. In each of the three center choices $c=0,\pm1$, the signed nome $q$ and $\omega$ admit a joint holomorphic extension to neighborhoods of the indicated closed cells. In all cells take $|\Re\phi|\le.22,\ |\Im\phi|\le.08$.

| $p_0=e^{\Re u}$ | allowed $|\Im u|$ |
| --- | --- |
| $(0,.40]$ | .40 |
| $[.40,1]$ | .15 |
| $[1,4]$ | .10 |
| $[4,25]$ | .04 |

Throughout these strips $|\omega_u|\le1.6$, $|\omega_\phi|\le.75$ and $\Re\omega_p<0$. At the same phases there is also an extension over the entire complex disk $|p|\le.15$ including its center with $|p\omega_p|\le1.6$, $\Re\omega_p<0$. The bound there on $|\omega_\phi|$ is given below.

The disk bound is $|\omega_\phi|\le.80$. For real $\phi_0$ in the stated range, $\Omega=.40$ has exactly one solution $u_0$ for $p\in(0,25]$, with $e^{u_0}$ in $(2.35,2.41)$ for $c=0$ and $(1.87,2.73)$ otherwise. This solution continues to $u_*(\phi)$ on $|\phi-\phi_0|\le.04$, with
\[
 |u_*(\phi)-u_0|\le.076,\qquad |u_*'|\le1.9,
 \qquad \Re\omega_u<-.26 .
\]

## Differential identities

Put $\beta=(2\pi c-\phi)/3$, $x=\delta\cos\beta$, $k=4x^2$, $Y=3+k(e^{-p}-1)$. Here $\delta=1$ for the hexagon and $-1$ otherwise. Then $X=|E_c+\cos\phi|e^{-p}=4x^3 e^{-p}$ on the real domain, and $\delta E=xY$. In terms of the theta constants $A,B$ of 16-nome set
\[
 n=9B^4-A^4,\ m=3B^4-A^4,\ r=A^4/B^4,\quad
 h=-\frac{r(9-r)}{18r'}=-\frac{An}{72B^3(A'B-AB')}.
\]
By the real inversion
\[
 Z=Y e^{p/3}=\frac{3(3-r)}{[r^2(9-r)]^{1/3}}.
\]
In particular $q=0$ at $p=0$ since $Z=3$ there. Differentiating gives $dq=h[r^2(9-r)]^{1/3}\,dZ/3$. These identities hold as germs by the real derivative test of 16-nome (also directly $r'(0)=-8$).

In either chart use
\[
 dq=U(q)\,dT,\qquad d\omega=d\log x+dF+V(q)\,dT .
\]
The first chart takes $T=Z$, $F=-p/3$, and
\[
 U=h\frac{(n A^8)^{1/3}}{3B^4},\qquad
 V=-\frac U3\left(\frac{n'}n+5\frac{A'}A-3\frac{B'}B\right)
\]
from $X/\Omega^3=(4/27)nA^5/B^3$. The second takes $dT=dY/Y+dp/3$, $dF=dY/Y$, and
\[
 U=h\frac m{B^4},\qquad
 V=U\left(\frac{A'}A+\frac{B'}B\right)-\frac h{B^4}m'
\]
from $xY/\Omega=m/(AB)$. Only cells with $Y$ bounded away from zero use this chart. Both formulas use the positive cube root at real centers. The polynomials in Atlas called A,B in the implementation enclose $U,V$, respectively.

### Complex continuation on a cell

Take a real pair $(p_c,\phi_c)$ and the certified real nome $q_c$ there. On a product of complex disks centered there with radii $a,b$, the direct terms $T_p,T_\phi,F_p,F_\phi,x_\phi/x$ are holomorphic by the denominator tests. Suppose $U,V$ holomorphic on a disk of width $d$ around a computed $q_0$ within $\eta$ of $q_c$, and
\[
 \eta+\sup|U|\big(a\sup|T_p|+b\sup|T_\phi|\big)<d .
\]
Solve the displayed differential equations on straight segments from the center. This inequality prevents exit from the nome disk. Ordinary existence, continuation on compact subdisks and holomorphic dependence on the segment endpoints give a joint extension. Equivalently, on finitely many sufficiently short subsegments Picard iteration converges locally uniformly in the endpoints.
The germ identities therefore persist by holomorphic uniqueness. The cells glue because intersections of products of disks with real centers are convex and, when nonempty in their interiors, have a real open overlap in the original parameter range (by taking points between centers in each coordinate). The same argument applies to small open enlargements, possible by strict margins. This proof uses no assumption about complex branches of period integrals.

The program takes $p,\phi$ from real rectangles and enlarges their circumscribed disk radii by $t p_{\max}$ and $.08$, respectively, where $t$ dominates the applicable strip height. These contain the stated strips since $|e^{iv}-1|\le |v|$ for real $v$. At the rounded-down $.40$ endpoint the preceding enlarged disk covers the gap of less than one last unit even at the larger height, since $|e^{iv}-1|\le2\sin(.20)<.398$ there. It separately tests the center disk and checks the indicated derivative bounds. The initial real input to [05-nome.h](../experiments/05-nome.h) is exactly dyadic, and the rounded $q_0,\Omega_0$ differ from the center values by less than $\eta=2\cdot2^{-44}$. At $p=0$ only $q_c=0$ is needed. The iteration on width simply tries positive $d$ until the strict inclusion above succeeds.

To locate the join, enclose the real frequency over each unexpanded rectangle by multiplying the center enclosure by $\exp D(0,\rho)$, with $\rho$ the sum of the respective half-widths (rounded out) times the bounds on $|\omega_p|,|\omega_\phi|$. The boundary signs and strict decrease in $p$ give real existence and uniqueness. Any possible join rectangle undergoes a new test with enlargements $.084p_{\max}$ and $.04$, covering $|u-u_0|\le.08$ since $e^{.08}-1<.084$. There $\Re\omega_u<-.26$ and $|\omega_\phi/\omega_u|\le1.9$. Following $du_*=-\omega_\phi\,d\phi/\omega_u$ along segments stays within $.076$ of $u_0$ and gives the stated continuation, again gluing on overlaps.


## Power series enclosures

In [05-charts.cpp](../experiments/05-charts.cpp) the P arithmetic encloses analytic functions on the closed unit disk in $v=(q-q_m)/R$. A degree-27 polynomial has coefficients on scale $2^{250}$ using GMP integers. The residual e, on the same scale, bounds the sum of absolute Taylor coefficients of the remainder, hence bounds it pointwise. Ordinary addition and convolution propagate this norm by the triangle inequality. On multiplication, include the absolute dropped products beyond degree 27 and at most 28 last places for coefficient floors plus one for scaling the error. Inverting a polynomial enclosure $a$ first suggests a polynomial $b$. With $t=\|1-ab\|<1$ from certified multiplication, the exact reciprocal is enclosed around $b$ with error $\|b\|t/(1-t)$. Here $\|\cdot\|$ refers to the coefficient sum with any residual added. For cube root the positive constant coefficient of a trial $b$ fixes the sign. Certify $1/b$ and $t=\|(a-b^3)/b^3\|<1$. The correction to $b$ is bounded by $\|b\|t$ because the absolute nonconstant coefficient sum of $(1+z)^{1/3}$ is one, by substitution at $-1$. At the real center $a$ is positive after these checks, and $b$ and the resulting root are positive. Thus no accuracy assumption on the trial division or Newton coefficients is needed.

For theta constants and derivatives, $\lambda=|q_m|+R\le.95$. Raise the affine polynomial to successive powers. At each step propagate the dropped tail by $\lambda$ times the old bound plus $R$ times the absolute last coefficient, and the coefficient rounding error by $\lambda$ times the old error plus $56$ units. All errors are rounded upward. Sum the resulting powers with factors $2(-1)^j$ or $2(-1)^j mj^2$ for exponent $mj^2$ or $mj^2-1$, respectively, $m=1$ or 3.
After $j\le64$ the optional early stop adds $10^7$ times the norm bound on that power. Indeed the omitted multiplier is bounded by $\sum_{i\ge1}6(64+i)^2(.95)^i<10^7$, since the exponent increases by at least $i$. After 64 terms the absolute tail is below $2^{-230}$ by geometric domination from $6\cdot65^2(.95)^{4224}$ with ratio at most $.01$.

The final polynomial disk evaluations use [20-grid.h](../experiments/20-grid.h) with 44 fractional bits. Each GMP coefficient is floored and enlarged by one such unit, and the residual rounded upward. All atlas centers and radii are exact on both grids. Require $|v|<1$ including the trial radius. In Disk, a real center with nonnegative radius represents a complex disk. Addition is exact. For multiplication use $|a_0|r_b+|b_0|r_a+r_a r_b$ plus outward rounding including one center unit. For inversion require $|b_0|>r_b$ and use $r_b/(|b_0|(|b_0|-r_b))$ plus one center unit, with the bound computed in outward real intervals. The real square root of three is bracketed by integer square root and its successor. The exponential uses argument divided by 64 with modulus at most $1/2$, degree 18 and one unit for the tail before six squarings. The trigonometric sums use degree 22 for cosine and sine divided by its argument on the unit disk, also with error less than one unit by the factorial tails. Failed attempts may be discarded. Only a completed covering with assertions enabled counts.

## Replay

From the experiments directory use LP64 with GMP and the standard 44-bit configuration of 20-grid.h, adding local GMP paths if necessary.

    clang++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined \
      -fno-sanitize-recover=all 05-charts.cpp -lgmp -o /tmp/charts05
    /tmp/charts05 > /tmp/charts05.tbl
    shasum -a 256 /tmp/charts05.tbl

My sanitizer run completed with 27456 lines, SHA-256
c1eea61a31c5dcb6aa2c06b774d48a9d02a6ee4cb5f7d50ff8df62134db360ad.
Each row gives center label $c$, lower and upper $p$ endpoints, lower and upper $\phi$ endpoints, upper bounds for $|q_u|,|q_\phi|,|\omega_u|,|\omega_\phi|$ on the extended cell, lower and upper real $\Omega$ bounds on the original rectangle, and an indicator for the additional join test. Except $c$ and that indicator all integers carry scale $2^{44}$.
