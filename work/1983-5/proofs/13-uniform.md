# [1983-5](../../../catalog/1983/1983-5.json) · A common tilted cubic for all odd degrees

29 December 2026. This alternative to the ten-point calculation of [13-twentyfour](13-twentyfour.md) also handles degree seven and removes the need for a numerical certificate. In the universal cubic of [13-weighted](13-weighted.md) keep every parameter and both rescalings unchanged. Take odd $n\ge5$. The four finite points and their useful sign work unchanged. In proving the six remaining points, replace the two comparison arguments $-1/2,1$ by $-3/4,3/2$.

Indeed on $[-3/4,4]$ the right side of
$$
 \zeta^2-(n-1)\alpha\zeta=T^2(3+(n-3)T)
$$
is at least $-27(n-3)/64$, so the discriminant is strictly positive since $(n-1)^2\alpha^2>16(n-3)/5$. Take the larger root. At $-3/4$ the right side equals $27(7-n)/64$. Thus $\alpha\zeta\le9/2$ since for $n\ge7$ it is at most $(n-1)\alpha^2$ and at five it is at most $4\alpha^2+27/128<9/2$, using the quadratic equation once. Hence
$$
 \zeta F(-3/4)\le -7/4+\frac5{36}\left(\frac{15}4+\frac{16}9\cdot\frac92\right)<0.
$$

At $3/2$ the right side is $27(n-1)/8$, greater than $3(n-1)^2\alpha^2/4$ since $(n-1)/(n-2)\le4/3$. Hence $\zeta>3(n-1)\alpha/2$. Using $\beta_0/\alpha=5(n-2)/3$ and $\alpha\beta_0=16/3$ gives
$$
 \beta_0 F(3/2)
 <\frac59\frac{n-2+k}{n-1}+\frac{64k}{81(n-2)}
 \le \frac59\cdot\frac{17}{16}+\frac{80}{243}<1.
$$
Choose $\beta$ slightly below $\beta_0$, also avoiding $1/\beta=F(1)$. There is still a descending crossing in $(0,3/2)$, distinct from the two crossings in $(3/2,4)$ obtained from $F'(4)<0$. The negative crossing lies in $(-3/4,0)$. The fifth crossing on $Z>0$ remains in $(0,1)$. The same product-degree proof gives simplicity on both branches. On the larger-$\zeta$ branch, wherever $F=1/\beta$ and $T<4$ here, $C_0>0$ gives $Z-\beta D=-k\beta C_0/(3T^2)<0$ regardless of the sign of $D$. In the Hessian test
$$
 D(N_0)_T-Z(N_0)_Z=-6T+(n-3)T^2(T-3)-(n-1)\alpha\zeta
$$
by the quadratic equation. This is strictly negative on $(0,3/2)$ and equals $-56$ at four. Therefore both designated descending crossings remain useful. The sixth point from $Z=0$ still works at $T=-3/(n-3)$, without any restriction to the comparison interval.

The binary-top test in 13-weighted only uses $n>3$. Thus the same universal input works in [13-weighted-joined](13-weighted-joined.md) at every $N\equiv3\bmod4$, $N\ge7$. In the raising and gluing part of 13-weighted, $n=5$ uses just one pair, $j=1$, with $k_0r=6$ and $l=0$. The scale estimates and count remain valid, and the gluing is exactly the weighted $(3,5)$ step of 13-twentyfour. This proves the same ternary bounds, including 24 in degree five, without any finite search.
