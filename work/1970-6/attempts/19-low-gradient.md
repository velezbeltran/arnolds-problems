# [1970-6](../../../catalog/1970/1970-6.json) · First collar and two leading profiles

29 December 2026. **Auxiliary estimates for the odd sector.** Use the normalized quadrant conventions of [19-odd-low](19-odd-low.md) and [20-trace](20-trace.md). Put $p=\pi/2$, $R=p/\omega\in[3.9269,24]$, $g=p/K$, $m=Ka/(p^2 E)$, $E=-a K_a$. Use a prime for $d/dK$ and put $\eta=.10$ below $K=8$, $.14$ above. For every positive odd $j$ write
$$
 T_j(h)=\frac1K\int_0^K (u\sin(j\theta)+v\cos(j\theta))\,d\tau,
 \qquad h=u+i v
$$
in the real parity subspace. Use the following weights, zero off the specified domains.

| Order | Domain | $\rho_j$ |
|---|---|---|
| 1 | $.95R<K<R$ | $\eta K^2/2.12$ |
| 3 | $K\ge4$ | $.10 K^3/3.35$ |
| $5,9,13,\ldots$ | $K\ge4$ | $\eta K^2/2$ |
| $7,11,15,\ldots$ | $K\ge1.46j$ | $.8 K^3/(3.5j^2)$ |

### First collar

With $U(R)=0$ and $U$ locally $H^1$,
$$
 \int_{.95R}^R \frac{K}{R-K}|U|^2 m\,dK
 \le\int_{.95R}^R \rho_1 |U'|^2 m\,dK .
$$
Indeed let $y=(R-K)/(.05R)$ and write $m(y)$ for the corresponding density without the constant Jacobian. For $0\le x\le y\le1$ we have $m(y)/m(x)\le e^{b(y-x)}$ with $b=.55$ when $R\le8/.95$ and $b=1.22$ otherwise. This follows by $-(\log m)'\le 1/E+a|E_a|/E^2$, $a\le e^{p-K}$, $E\ge1-a$, $|E_a|\le1$ from [16-diagonal](16-diagonal.md). The last three bounds give a derivative upper estimate of 1.30 for $K\ge3.73$ and 1.01 for $K\ge8$.

Measure the left side relative to $\int K^2|U'|^2m\,dK$ by integrating the derivative from zero in $y$. In flat $L^2[0,1]$ the resulting operator kernel on $x\le y$ is
$$
 \sqrt{\frac{.05 R\,K(y)m(y)}{y\, K(x)^2 m(x)}}\le
 \sqrt{\frac{.05}{.95 y}} e^{b(y-x)/2}.
$$
The squared norm is bounded by the Hilbert–Schmidt norm of the operator times its adjoint. On $z\le y$ this product has kernel bounded by
$$
 \frac{.05}{.95}\sqrt{z/y}\ e^{by/2}\frac{\sinh(bz/2)}{bz/2}.
$$
By monotonicity of the last factor and integration over both triangles, its Hilbert–Schmidt norm is at most
$$
 \frac{.05}{.95}\frac{\sinh(b/2)}{b/2}
 \sqrt{\frac{1+(b-1)e^b}{b^2}} .
$$
This is below $.04546$ and $.06060$ respectively, as checked by the exponential series through order 15 with a geometric tail. The first is below $.10/2.12$, and the second below $.14/2.12$ when the entire interval is above 8.

### Gradient cost for the two leading spatial modes

For $P=2\cos s\sin t$, $q=i\sqrt2\sin(2s)$ the claim for scalars $A,B$ is
$$
 \sum_j\int \frac{.15\rho_j}{.15-\eta}
     |T_j(AP+Bq)'|^2 m\,dK
 \le .006 |A|^2+.016 |B|^2.                                           \tag{1}
$$
For complex scalars interpret $T_j$ by linear extension on these two basis vectors.

Use $t_*=pK_c/K$, where $K_c$ has modulus $a$. By [20-schur §1](20-schur.md), $t_*'=-g^2/(E(1-a^2))=-f$. Up to the common sign $\sin(j\pi/2)$ the two coefficients are
$$
 U=2g\operatorname{sech}(jt_*),\qquad V=\sqrt2 jg U .
$$
Indeed the expansion of $s$ from [DLMF 22.11.2](https://dlmf.nist.gov/22.11#E2) used in [20-schur](20-schur.md) has cosine coefficient $2\sin(j\pi/2)\operatorname{sech}(jt_*)/j$. Apply $P=-2Xs$, $q=i\sqrt2 XP$, using the half factors in the normalized angular integrals. Thus
$$
 U'=U(jf\tanh(jt_*)-1/K),\qquad
 V'=V(jf\tanh(jt_*)-2/K).
$$
Cauchy–Schwarz reduces (1) to bounding the integral sum of
$$
 H_j=\frac{.15\rho_j m}{.15-\eta}\left(\frac{U'^2}{.006}+\frac{V'^2}{.016}\right)
$$
by one.

For $K\ge3.73$, $a<.1$, $a\le4.04e^{-K}$ and $E>.988$ by evaluating $K,E$ at $a=.1$ and using $E\le1$, $E_a\le0$. Thus $m\le4.09 K e^{-K}/p^2$. The AGM geometric lower bound gives $p\le K_c\le1.003p$, so
$$
 pg\le t_*\le1.003pg,\qquad g^2\le f\le1.023g^2.
$$
On $3.73\le K\le24$, $j\le75$, the [rational check](../experiments/19-low-gradient.py) encloses the formulas in intervals of length $.01$ in $K$. For $j=1$ use $\sup K H_1$ times $\log(20/19)<.0513$, with the interval indicator suppressed. The bounds are $.234897$ for $j=1$ and $.727179$ summed over other orders. Run `python3 work/1970-6/experiments/19-low-gradient.py`. The integer intervals come from [16-diagonal.py](../experiments/16-diagonal.py), including the AGM endpoint check. The exponential function uses $e^{x/128}$ by the nested Taylor recurrence, bounding the normalized tail at order 19 between one and two, followed by reciprocal and seven squarings. The endpoint assertions ensure $0\le x/128\le1/2$.

For the omitted tails put $z=j/K$. Using $.15\rho_j/(.15-\eta)\le .45K^3$, $\operatorname{sech}(jt_*)\le2e^{-2.46z}$, $K^2 f\le2.53$, one has
$$
 H_j\le 30e^{-K-4.92z}\left[167(1+2.53z)^2+310 z^2(2+2.53z)^2\right]
 \le 3\cdot10^6 e^{-K-4z}.
$$
For the second bound apply $z^k e^{-.92 z}\le k!/.92^k$ termwise. On $K\ge24$ sum over all integers $j\ge1$ by $\sum e^{-4j/K}\le K/4$. The integral costs less than $.00071$. For $K\le24$ and $j\ge76$, bound the first exponential by $e^{-4\sqrt{76}}$ and use ratio $e^{-1/6}$ thereafter. This costs below $.000001$. The sum is less than one. No estimates on the rest of the odd-sector proof are assumed here.

### Pointwise frame compatibility

For $R\le4.7$ one can replace $2.12$ in the collar by $2.30$. Indeed the same proof allows $b=.31$ and gives $.04149<.10/2.30$. The derivative certificate uses the larger coefficient with denominator $2.12$, so (1) still applies. On this collar $K\ge3.73$, and for $R>4.7$ we have $K\ge4.465$. In the notation of [16-axis](16-axis.md), the sharp radial coefficient obeys
$$
 K^2/R_{\rm axis}=2+2K^2a^2/((1-a^2)E^2)
 \le 2+2(4.04K e^{-K})^2/(.99\cdot.988^2).
$$
This is below $2.30,2.20,2.12,2.005$ from $K=3.73,4,4.465,8$ respectively. The profile certificate also allows increasing denominators on the orders $5,9,\ldots$ to $2.20$ on $[4,8)$ and $2.005$ beyond 8 for the actual frame payments.

### Uniform damped trace bound

For [20-trace](20-trace.md), the function `upper(Rlo,Rhi,k)` in [19-damped.py](../experiments/19-damped.py) bounds $W(R,k)$ uniformly on $[R_{\rm lo},R_{\rm hi}]\subset[3.9269,24]$ at fixed $0\le k\le20$, using the continuous limit at zero. It uses Python 3 with NumPy and binary64 arithmetic. No monotonicity of $W$ is assumed.

Write $a=\operatorname{sech}^2 U$, $\sin z=\operatorname{sech} r$, $x=U-r$, $C=\cosh r$, $Y=\sin y=a C$. Thus $0\le x\le U$, $dz=dx/C$. With $S(v)=\sinh(v)/v$, the integrand including the Jacobian, before the factor $2(p/R)^2$, becomes
$$
 \frac{2}{1-Y^2}\left[
 C z\frac{S(2kz)}{\cosh(2kz)}
 +\sin(2\theta) C y\frac{S(2ky)}{\cosh(2kz)}
 \right].
$$
At $x=0$ one is at the diagonal, where $\theta=\pi/4$. The time from there to the selected point is $\int_0^x (1-Y^2)^{-1/2}dx\ge x$, hence $\sin(2\theta)\le\cos(2px/R)$.

On a range $l\le R\le h$ use bounds $A\le U\le B$ from endpoint inversion. Split $[0,B]$ into 4096 equal boxes $[x_0,x_1]$. On each box set
$$
 r_-=(A-x_1)_+,\quad r_+=B-x_0,\quad
 u=\cosh A,\quad v=\cosh((A-x_0)_+).
$$
Put $C_\pm=\cosh r_\pm$, $z_\pm=\arcsin(1/C_\pm)$ (so $z_+$ is the smaller angle). Then
$$
 C_+z_+\le Cz\le C_-z_-,\quad
 Y\le v/u^2=:Y_*,\qquad Cy\le(v/u)^2\frac{\arcsin Y_*}{Y_*}=:D .
$$
These follow from monotonicity of $\arcsin y/y$ and from the decrease of $\cosh((U-x)_+)/\cosh U$ in each argument. Thus $y/z\le\min(1,D/(C_+z_+))=:d$. For $0\le d\le1$ the function $S(dv)/\cosh(v)$ decreases with $v\ge0$, by integrating the decreasing functions $\cosh(tdv)/\cosh v$ in $0\le t\le1$. Therefore both fractions above can be evaluated from above at $z=z_+$, $y=d z_+$. Use the nonnegative part of $\cos(2px_0/h)$ for the angular weight, and the prefactor at $l$. Summing whole boxes also covers the partial final box and any unused part beyond $U$. The program may first subdivide the input to reduce overestimation, taking the maximum of these bounds.

**Arithmetic margins.** Use round-to-nearest binary64 operations and square root with errors at most $2^{-53}$ relative, and only ordinary additions for the nonnegative mean. The decimal inputs may be rounded by a unit in their last binary place. The following error allowances explain the deliberately larger endpoint and final margins.

* For $0\le b\le64$ compute $S(b),\cosh b$ by ten Taylor terms past the constant at $b/128$, then seven doublings. Both relative truncations before doubling are below $10^{-26}$. Nested evaluation gives relative error below $10^{-14}$ by summing at most 60 elementary relative errors along any positive monomial. In a doubling the two formulas $S C$, $2C^2-1$ propagate the larger relative error $e$ by at most $4.01e+10^{-15}$ for $e<10^{-7}$, directly by expansion since $C\ge1$. Thus the relative error is below $2\cdot10^{-10}$ at the supplied argument.
* The inverse search uses $1<U<13$, since $K\le p+2\log\cosh U$ at 1 and $K\ge\log(1/a)$ at 13 (integrate $E\ge1-a$). In ten AGM steps the exact log ratio of the two means decreases from below 26 by at least a factor two in each of seven steps, then according to $r\mapsto\log\cosh(r/2)\le r^2/8$ for three more steps. The final log ratio is below $2\cdot10^{-12}$. Input errors below $5\cdot10^{-10}$ in $a$ stay below $6\cdot10^{-10}$ in relative terms by monotonicity and homogeneity, allowing $10^{-15}$ rounding per step. The period being compared is below 28, and $dK/dU=2E\tanh U>1$ there. Thus even an erroneous comparison is within $2\cdot10^{-8}$ of the correct root. The bisection after 38 steps, including rounding of panel endpoints, is enclosed by padding each result by $10^{-7}$. For this claim the first seven steps give $r<26/128$ and the last three bounds are $0.00516,0.00000333,1.4\cdot10^{-12}$.
* Panel coordinates have absolute arithmetic errors below $10^{-12}$ from the padded endpoints. If the outer panels share rounded endpoints, the same inversion and prefactor bounds allow a discrepancy below $10^{-12}$ in their frequency arguments. Recover $z$ from $r$ by $2\arctan(e^{-r})$ or $p-2\arctan(\tanh(r/2))$, using the smaller argument. The ratio inputs have relative error below $10^{-9}$ by the hyperbolic bounds, with $r$ errors contributing at most $10^{-12}$ absolutely in the angle. The chosen arctangent argument is at most $.500001$. Its series through degree 43 has relative tail below $10^{-13}$, and the arithmetic error is below $10^{-13}$ relative by the geometric bound on the absolute series. The second formula is used only with $z>0.9$. Hence both $z$ outputs have relative errors below $4\cdot10^{-9}$. The ten-term arcsine ratio at $Y_*<.32$ loses below $2\cdot10^{-11}$ to truncation and rounding at its argument by geometric summation. The relative input errors of $Y_*$ are below $10^{-9}$, amplified by less than two. This gives relative errors below $5\cdot10^{-9}$ in $D$, below $1.1\cdot10^{-8}$ in $d$ and below $2\cdot10^{-8}$ in $2kd z_+$. The weight cosine, evaluated through degree 20, has absolute error below $10^{-10}$ since its argument has magnitude below 1.58.
* Both hyperbolic kernels have log derivatives bounded by one on the positive axis, so argument errors cost less than $1.3\cdot10^{-6}$ relatively for the numerator and $3\cdot10^{-7}$ for the denominator. The absolute cosine error is harmless since $D S(2kd z_+)\le C_-z_- S(2kz_+)$ by $D\le\arcsin(.32)/.32$ and, more tightly, $D\le C_-z_-$ when $Y_*\le1/C_-$, which holds because $C_-\le v\le u$. Thus the positive sum, including the prefactors, denominator and at most 4096 additions, has relative underestimation below $3\cdot10^{-6}$. The final factor $1.000005$ covers it. Zero arguments use the same continuous polynomial evaluations. These arithmetic claims refer to the stated floating point model.
