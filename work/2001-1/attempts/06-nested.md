# [2001-1](../../../catalog/2001/2001-1.json) · The lower pair for nested infinity ovals

**29 December 2026, candidate restriction.** In [10-nested](10-nested.md) all four off-axis loops have the same type. If they use the lower pair, all eight roots of the octic lie in $(\sqrt{\delta/3},q_3)$. In the ordering $x_4=p_2$ this is impossible by a finite certificate. The final section of [10-nested](10-nested.md) independently tests the other ordering $x_4=q_2$ after using the same root localization. Together these exclude lower pairs in the smooth nested case. Upper pairs and singular transfer are separate questions.

Use the smooth hypotheses and notation of that note. Each lower loop requires three positive $t$ roots over its open projection interval. Thus $Pq>0$ and $C>0$ there. Its interval lies over $(x_5,x_6)$ since $Pq<0$ on $(x_4,x_5)$. We have $P,q>0$ on $(x_5,x_6)$. The loop is inside the host. Indeed the highest root must come from the host by vertical exit from the axis point in its disk, and there are only three roots. Following the vertical from the axis point without that exit stays inside the disk. The open interval in $t$ above the loop up to the highest root therefore lies in the positive definite shell, as the loop is the boundary of an inner disk.

If $q_2<x\le0$, then $h_0>q_2$ gives
$$
 C\le -3x^2+9q_2x-2\delta\le 6q_2^2-2\delta<0,
$$
using $|q_2|<\sqrt{\delta/3}$. For $0<x\le\sqrt{\delta/3}$ one has $w\le0$, so $C=-3xr+2w>0$ requires $r<0$. Both diagonals $P-3xt,q+rt$ decrease with $t$ and are strictly positive in the interval above the loop. Consequently their product is strictly decreasing from $t=0$ to that interval while $t(t-w)^2$ increases. This precludes three positive roots. Thus every open loop interval lies above $\sqrt{\delta/3}$. In the lower case the eight loop endpoints give signs $(+,-)^4$, followed by a final lower birth with positive sign strictly before $x_6=q_3$ by 10-nested. This proves the claim on all eight roots. The same loop folds have $W<0$ at the endpoints. We also have
$$
 h_0>(3x^2+2\delta)/(9x)\ge2\sqrt{6\delta}/9
$$
at any interior abscissa.

## The coefficient test

Dilate to $q_3=1$. Assume $x_4=p_2$, so $-1/2<q_2<p_2<0$, $q_1<p_1<0$, $p_1+p_2>q_1+q_2=-1$. In $X=x-1$ write
$$
 q=-X(X^2+3X+s),\quad r=3(X-e),\quad P=(5+K)(X^2+SX+T)(X-g).
$$
Here $s=(1-q_1)(1-q_2)=3-\delta$, $S=2-p_1-p_2$, $T=(1-p_1)(1-p_2)$. Hence $2<s<9/4$, $2<S<3$, $1<T<S^2/4<9/4$. The bounds $p_2<p_3<1$ and $2/5<h_0<1$ give $-3/2<g<0$ and $-3/5<e<0$, with $K>0$. The eight roots in the original coordinate lie in $(1/2,1)$ and $Z(1)>0$. Thus
$$
 2^8(1-z)^8 Z(1+z/(2(1-z)))
$$
has all coefficients strictly positive, by the eight finite negative roots in $z$. The certificate below eliminates these simultaneous signs except inside one small region.

## The small region

Compare with $(e,g,K,S,T,s)=(0,-3/5,0,3,9/4,9/4)$. At this point direct substitution gives
$$
 W=2(6(x-1/2)^2+3/4)^3\ge27/32.
$$
This comparison uses the definite square degeneration noticed by reviewer 10. The exceptional region has respective absolute deviations at most
$$
 (0.00006,\ 0.00015,\ 0.000101,\ 0.0001,\ 0.000125,\ 0.000025).
$$
Uniformly for $1/2\le x\le1$ we have $|q|\le1/2$, $|q'|\le2.25$, $|r|\le1.5$, $|P|\le6.76$, $|C|\le4.51$, $|B|\le16.8$. Indeed $q$ increases with $s$ here and is nonnegative, and its comparison value is decreasing. The quadratic factor of $P$ differs from the comparison factor by at most $0.000175$. The product rule for differences gives
$$
 |\Delta P|\le0.000101(2.251)(0.601)+5(0.000175)(0.601)+5(2.25)(0.00015)<0.00236 .
$$
Also $|\Delta q|\le0.0000125$, $|\Delta q'|\le0.000025$, $|\Delta r|\le0.00018$, hence $|\Delta C|\le0.00059$ (the comparison $C$ is at most $4.5$ in magnitude), $|\Delta A|\le0.00127$, $|\Delta B|\le0.005$. Consequently
$$
 |\Delta W|\le27(0.00127)+9(4.51(0.005)+16.8(0.00059))+6(4.51)^2(0.00059)<0.41 .
$$
This contradicts the necessary negative value of $W$.

## Verification

Run from the repository root
~~~sh
c++ -std=c++20 -O3 work/2001-1/experiments/06-pockets.cpp -o /tmp/check-nested
python3 work/2001-1/experiments/06-nested.py | /tmp/check-nested work/2001-1/experiments/06-nested.txt nested
~~~
The negative of each displayed transformed coefficient is expanded in tensor Bernstein form as in [06-pockets](06-pockets.md). In order use the six affine unit variables for $(e,g,K,S,T,s)$ on the intervals given above, substituting $K=v/(1-v)$ and clearing $(1-v)^2$ instead for the third. The degree bounds are $(3,2,2,2,2,4)$. The Python function trans expands the monomial $((a(1-v)+bv)/w)^i$ using the binomial theorem after multiplying by $w^n$ and inserting $(v+(1-v))^{n-i}$. For $K$ it suppresses the insertion to retain the factor $(1-v)^{n-i}$. The C++ checker uses the same rounding and sum bounds as 06-pockets. The G leaf tests that each unit coordinate except the second lies within $10^{-4}$ of its comparison endpoint and the second within $10^{-4}$ of $0.6$, giving exactly the tolerances above or smaller. There are 2851 leaves of maximum depth 89 and one G leaf.
