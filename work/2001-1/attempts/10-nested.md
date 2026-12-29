# [2001-1](../../../catalog/2001/2001-1.json) · Nested infinity ovals

**29 December 2026, candidate necessary conditions.** Consider a smooth reflection-symmetric M-Hessian as in [06-folds](06-folds.md), except that the four transverse infinity intersections lie on two nested ovals. I derive restrictions on the interval of real roots of the octic, including the side of each coefficient inequality. These restrictions alone do not prove nonexistence.

Normalize as there, writing
$$
 P=k\prod(x-p_i),\quad q=-Q=-\prod(x-q_i)=-x^3+\delta x-d_0,
 \quad r=3(x-h_0),\quad k>5,
$$
and
$$
 H=(P-3xt)(q+rt)-t(t-w)^2=A+Bt+Ct^2-t^3,
 \quad w=Q',\quad C=-3x^2+9h_0x-2\delta.
$$
Use $V=C^2+3B$, $W=-27A-9CB-2C^3$, $Z=2VW'-3V'W$. We can use generic parameters by persistence. In particular assume $B\ne0$ at the six axis crossings. At a root of $P$ this follows from $D=w^2-3xQ>0$ by real-rootedness, and at a root of $q$ one can perturb $h_0$.

The center of reflection is exterior. Indeed the inner disk would have to contain one of the two fixed points on the infinity line, and the other would be outside the host. Both ovals are invariant by uniqueness of the two disks at infinity and their different nesting levels. If the center is inside both disks then neither of their boundary ovals has any axis crossings, since an invariant disk containing the center cannot also contain an axis point (lift to the sphere).
In fact the definite shell of the host, lifted to the sphere over its disk, is connected and has constant definite sign. A lift through the center would be preserved by $(x,y,z)\mapsto(-x,y,-z)$, which changes that sign by oddness and reflection equivariance of the cubic matrix. This excludes the center. Thus the horizontal point at infinity is inside both disks.

The mirror argument in 06-folds gives six transverse axis crossings $x_1<\cdots<x_6$, mirror pairs $(14)(23)(56)$ after a possible reversal, and three strictly negative $t$ roots on $(x_2,x_3)$. There the vertical line misses all original oval disks. The original pairs are $(16)(25)(34)$, since the nested disks cut intervals through horizontal infinity and the gap must lie outside both. Their shell signs near $(x_1,x_2)$ and $(x_5,x_6)$ are negative and positive respectively, following the axis lift across infinity. In particular $x_1=q_1,x_6=q_3$. The mirror ring argument of 09-mirror gives two roots of each factor in the first four slots and thus $x_5=p_3$. Its vertical passages give $p_2<0,h_0>q_2$. Also $h_0<q_3$ by first exit from the host at $q_3$, since $q(q_3)=0$ and the shell there requires positive second diagonal at some positive height.

## Locating the folds

On the projective abscissa interval going from $x_6$ through infinity to $x_4$, all three $t$ roots are real and distinct. Before $x_1$ the vertical meets both nested original ovals and the mirror outer oval. From $x_1$ to $x_4$ the mirror outer and middle disks require two negative roots, complemented by a third negative root or one positive according to the axis interval. Simplicity at axis crossings follows from $B\ne0$ and these counts, using the remaining distinct ovals there. Hence all four extra positive-sheet loops lie over $(x_4,x_6)$. Their projections are disjoint and all four use the same adjacent pair, by quadratic interpolation as in 06-folds.

The first fold to the right of $x_4$ is an **upper death**, before all loops. Here and below the first loss of three roots must be an ordinary fold, since a triple root of a smooth curve gives locally negative discriminant on both sides. At $x_4$ the lowest root is strictly negative on the outer mirror. The upper two are on the middle mirror or on the original oval $(34)$, joined at $x_4$. Neither can reach the axis at $x_5$ on either of those ovals. Before $x_5$ they cannot meet the lowest root since their ovals differ. If the three roots persist through $x_5$, only the lowest can cross the axis there, continuing on the host. The two upper roots still cannot meet it. This proves the assertion since a pair of roots on a disjoint loop requires an intervening fold.

The first fold to the left of $x_6$ is a **lower birth**, after all loops. The highest root comes from the host. The two lower roots are on the inner original or outer mirror, connected at $x_6$. If they continue to $x_5$ without a fold, a zero there is possible either on the lowest root or the highest, since $B(x_5)<0$. A zero on the lowest would join the inner original to the host through the positive lowest branch from $x_6$, impossible. Thus the highest crosses onto the outer mirror. If the two upper roots now meet before any lower fold, the branches between this meeting and $x_5,x_6$ close the mirror outer oval in a bounded interval, impossible as it meets infinity. The relevant second root must indeed come from $x_6$, since both lower roots are negative at $x_5$ and the second is zero at $x_6$ in this alternative. This proves the second assertion.

Both boundary folds therefore have $Z>0$, and the four loops require $(-,+)^4$ or $(+,-)^4$ in between. Thus all eight roots are simple in $(x_4,q_3)$ and $Z>0$ everywhere else. In addition $W<0$ somewhere in that interval, by the lower fold. The function $\mu=W/V^{3/2}$ strictly increases along the projective interval from $q_3$ to $x_4$ through infinity, since $V>0$ there. Its value at infinity is $4/\sqrt{k-1}$.

## Additional restrictions when $x_4=q_2$

Here $x_2=p_1,x_3=p_2$. We have
$$
 0<\mu(\infty)<\mu(q_1)<\mu(p_1)<\mu(p_2)<\mu(q_2).
$$
At $q_1$ the middle root changes sign from positive to negative, so $B(q_1)>0$. At $q_2$ the lowest root is negative. If $B(q_2)<0$ the two other roots besides zero are negative, while $B(q_2)>0$ forces $C(q_2)<0$ by $W(q_2)>0$. Thus $C(q_2)<0$ in both cases.

At $p_i$ for $i=1,2$ the root zero is the highest, $C_i=C(p_i)<0$, and $B=-D$, $D=w^2-3xQ$. Thus
$$
 D(p_1)C_2^2>D(p_2)C_1^2,
$$
since $(2-9s)/(1-3s)^{3/2}$ decreases for $0<s<1/3$, applied to $s=D/C^2$. In particular the derivative of $D/C^2$ has to be negative somewhere in the gap.

Write $q_3-q_2=1$ by dilation, $a=q_2-q_1$, $h=h_0-q_2$. For $a\le1$ and $h\le1/2$, $C<0$ on $[h_0,q_3]$. Indeed $C= -3x^2+9h_0x-2\delta$, $3h_0=a-1+3h$, $3\delta=a^2+a+1$. For $h_0\le0$ check the left endpoint and monotonicity, otherwise $9(a+1/2)^2<8(a^2+a+1)$ on $0\le a\le1$. No loop can project into this subinterval. Three positive roots would require $C>0$ and two positive roots with $P<0$ require $B>0$. But $B=Pr-(w^2-3xQ)<0$ for $P<0$ and $x\ge h_0$, by $w^2-Q Q''>0$ when $xQ\ge0$ and directly otherwise. In fact $C<0$ throughout $(q_2,h_0)$ as well. For nonnegative $h_0$ use the global maximum as above. For negative $h_0$ either $3h_0/2\le q_2$, in which case use $C(q_2)<0$, or $|h_0|<2/9$ and the global maximum is again negative. Thus all loops use upper folds, so all eight sign changes have occurred by the last upper death. In particular all eight roots lie in $(q_2,h_0)$ in this parameter box.

## Two exact exclusions for this ordering

In fact the smooth configuration with $x_4=q_2$ requires **both** $a<1$ and $h>1/2$. Write
$$
 b=(q_2-p_1)/a,\quad c=(q_2-p_2)/a,\quad d=p_3-q_2,\quad K=k-5 .
$$
Then $0<c<b<1$, $0<d,h<1$, $K>0$. Define
$$
 z=(x-q_3)/(x-q_2),\quad v=1-z,\qquad Z_*(z)=v^8 Z(x)=\sum_i z_i z^i .
$$
The $z_i$ are strictly positive, since all eight roots are negative and the constant term is positive. For $a\le1,h\le1/2$ they also obey
$$
 (8-i)h z_i-(i+1)(1-h) z_{i+1}>0\quad(0\le i<8).
$$
Indeed each root is $-r$ with $r>(1-h)/h$. Compare adjacent elementary symmetric functions of the eight reciprocal magnitudes by adding one factor to each product and counting each larger product $i+1$ times. Also all coefficients of $Z_*(z-1)$ must be positive, and those of $Z_*(z-3)$ when $h\le1/4$.

For the exact verification, [10-nested.py](../experiments/10-nested.py) uses $X=3xv$, and $Q,w,R=-r,C,L=-P$ homogenized with powers $3,2,1,2,3$ of $v$ respectively. Thus
$$
 X=3+(a-1)v,\quad Q=(1+av)z,\quad w=3+2(a-1)v-av^2,\quad
 R=3(hv-1),\quad L=-(5+K)(1+abv)(1+acv)(1-dv).
$$
The powers of $v$ cancel in the mixed derivative by $dx/dz=v^{-2}$ and the degrees four and six of $V,W$. Rows 0–8 are $z_i$. Row 9 is
$$
 \frac{D(p_1)C_2^2-D(p_2)C_1^2}{a^2(b-c)}.
$$
Rows 10–13 are $B(q_1)/a^2,-3p_2,-C(q_2),b-c$. Rows 14–21 are the adjacent inequalities, rows 22–29 the first eight coefficients after shifting by $-1$, rows 30–37 those after shifting by $-3$. All required rows must be strictly positive.

The code multiplies every row other than 9 by $1+a$, substitutes $u/(1-u)$ independently for $a,K$ clearing to degrees six and two, and uses the unnormalized Bernstein basis of [06-folds](06-folds.md). The [checker](../experiments/10-nested.cpp) applies that note's exact subdivision formulas to the **negatives** of the rows times $2^{40}$, rounding down in signed C++20 shifts. It suffices to exhibit one row or a nontrivial nonnegative combination of two rows having nonnegative lower bounds on a cell. Floating point proposes weights only. The integer checks bound both weights by $2^{35}$, both input magnitudes below $2^{89}$, and each subdivision multiplier below $2^{16}$ with at most seven terms, within signed 128-bit arithmetic.

Run from the root with assertions enabled.
~~~sh
c++ -O3 -std=c++20 work/2001-1/experiments/10-nested.cpp -o /tmp/verify-nested
python3 work/2001-1/experiments/10-nested.py | /tmp/verify-nested
~~~
Charts 0 and 1 cover $a\le1$ with $h\le1/4$ and $1/4\le h\le1/2$ respectively. Chart 2 covers $a\ge1$ without a restriction on $h$ beyond its unit range, using only rows 0–13. I obtained 104, 103 and 848 terminal cells and depths 14, 12 and 20. The fourth chart is for the additional test below.

## Excluding lower pairs in the remaining box

Keep $x_4=q_2$ and suppose $0<a<1$, $1/2<h<1$. If the four loops are lower pairs, [06-nested](06-nested.md) gives all eight roots in $(\sqrt{\delta/3},q_3)$. In fact only its first argument is needed, which is independent of the certificate there. Three positive roots require $x\in(p_3,q_3)$ and $C>0$. For $q_2<x\le0$ we have $C\le6q_2^2-2\delta<0$, while $0<x\le\sqrt{\delta/3}$ forces $r<0$ when $C>0$. The two positive diagonals in the shell above the inner loop then decrease from the axis to that interval and $t(t-w)^2$ increases, impossible for a lower loop. All eight sign changes of $Z$ therefore occur to the right of that threshold.

In this normalization
$$
 \sqrt{\delta/3}-q_2=\frac{1-a+\sqrt{a^2+a+1}}3>\frac12 .
$$
Thus every root of $Z_*$ lies in $(-1,0)$. The additional strict tests are positivity of $\binom8i z_8-z_i$ for $0\le i<8$ and positivity of the coefficients through order seven of $Z_*(-1-z)$. These are rows 38–53 of the same verification. Chart 3 uses rows 0–13 and 38–53, restricting $a/(1+a)$ to its lower half and $h$ to its upper half. This gives 3072 coefficient leaves and 60 exceptional leaves, maximum depth 82. The exceptional leaves use exact dyadic interval comparisons with
$$
 a/(1+a),K/(1+K)\le1/2048,\qquad
 599/1000\le d\le601/1000,\qquad h\ge1023/1024 .
$$
Here $W>0$ on the entire interval from $q_2$ to $q_3$, contrary to the necessary lower birth. Indeed the Python guard test enlarges the two compactified bounds to $a,K\le1/1024$, and uses independent unit parameters with $x=q_2+z$. With $m=128000$ it computes $3mx,mq,mw,mr,m^4P,m^2 C,m^5 B,m^7 W$ in this order. The same unnormalized Bernstein transformation, followed by at most two bisections of the $z$ coordinate on each parameter coefficient, gives only strictly positive entries. The checker uses exact integers including the dyadic tests, since depth below 100 and comparison factors at most 2048 fit signed 128 bits.

Combined with the separate $x_4=p_2$ lower-pair certificate of 06-nested this leaves only upper loops in the smooth nested case. The upper-loop case with $x_4=q_2$, $a<1$, $h>1/2$, the other upper-loop ordering, and singular transfer are not decided here.
