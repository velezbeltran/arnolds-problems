# [2001-1](../../../catalog/2001/2001-1.json) · Ten ovals with a single marked oval and a reflection

**29 December 2026. Necessary conditions only.** Suppose a quintic even in $y$ has a smooth projective Hessian sextic with ten real ovals and four transverse infinity points on one oval $O$. Use [06-folds](06-folds.md) throughout, including
$$
 H(x,t)=(P-3xt)(q+rt)-t(t-w)^2=A+Bt+Ct^2-t^3,\qquad
 t=y^2,\quad Q=-q=x^3-\delta x+d,\quad w=Q',\quad r=3(x-h).
$$
The leading coefficient of $P$ is $k>5$. Use subscripts on $q_i,p_i$ to order **real** roots of the respective cubics. One can assume generic coefficients by stability, in particular $B\ne0$ at axis roots.

### Two involutions

The reflection center and horizontal point at infinity are exterior as in 06-folds. Thus each invariant oval has two axis crossings. The invariant ovals include $O$ and their number is even, so there are exactly two. Write $x_1<\dots<x_4$ for the crossings. One of $P,Q$ has three real roots and the other just one. The remaining eight ovals give four positive loops on the real quotient in $(x,t)$, all of the same adjacent-pair type by quadratic interpolation as in 06-folds.

The smooth quotient has genus four by Riemann–Hurwitz with six simple branch points on the complex axis. The real part is in the line bundle of degree two over the real projective abscissa, since the center is off the sextic. By Harnack all axis crossings and all points over infinity must lie on one remaining circle. In particular its arcs alternate between the two original invariant ovals at $t>0$ and two mirror ovals at $t<0$. More precisely the two positive arcs of this circle lift to the original invariant ovals, while the two negative arcs lift to the mirror ovals $H(x,-y^2)=0$. There are no other mirror ovals. Thus the mirror matching of the four crossings differs from the original one.

The mirror center is outside both mirror disks by the same lift argument as in [09-mirror](09-mirror.md), and horizontal infinity is in exactly one disk since the mirror determinant there is negative in our $H$ convention. The mirror has just two points at infinity. Hence original disjoint pairs $(12)(34)$ force mirror disjoint pairs $(14)(23)$, the first through infinity. Original nested pairs $(14)(23)$ force nested mirror pairs $(12)(34)$, one of the two through infinity.

Reverse $x$ and replace $f$ by $-f$ if necessary so the middle region of the disk of $O$, cut by its two infinity chords, approaches infinity on the negative $x$ side. Indeed the end disks are exchanged by reflection, and the axis is in the middle region. In the middle region outside the inner disks the matrix is negative definite, by tracking the affine lift toward either infinity chord. The end disks approach infinity on the positive side. The upper cap therefore contributes a pair of positive roots from some abscissa onward, with both branches tending to positive infinity in $x$. Wherever these are present no extra loop fits. Likewise every generic vertical left of the left axis endpoint of $O$ meets that oval in at least two positive roots in $t$, by the connected middle region and the absence of axis and center in the disk there.

### Nested original pairs

Here $O$ must be outer, since the line at infinity misses all other disks. The intervals $(x_1,x_2)$ and $(x_3,x_4)$ have both diagonals negative. Hence $x_1=q_1$, the two middle roots have the same label and $x_4$ is the last real root of $P$. On $(x_2,x_3)$ the sign of $P$ is the sign of the mirror ring in the affine lift, since its two diagonals there are $P,-q$. This sign is negative if the outer mirror pair is $(34)$ and positive if it is $(12)$, by continuing along the axis from the corresponding infinite end. This proves the following list.

* $q_1,q_2,q_3,p_1$ with outer mirror $(34)$. We have $h>q_3$ by first exit from the host above $q_3$, since the second diagonal must be negative somewhere at positive height there. Over $(q_1,q_2)$ the two mirror disks use two negative roots and the host one positive. Over $(q_2,q_3)$ the two original disks use two positives and the mirror one negative. Thus $B(q_1),B(q_2)>0$ by the other distinct ovals at these crossings. Together with the leftmost projection argument, all four loops have abscissas strictly above $q_3$.
* $q_1,p_1,p_2,p_3$ with outer mirror $(12)$. First exit above the entire closed interval $[p_1,p_2]$ gives $p_1>0$ by the first diagonal. Over $(p_1,p_2)$ there are two positive roots and one negative, over $(p_2,p_3)$ one positive and two negative. In particular
  $$
  B(p_2)=3p_2Q(p_2)-w(p_2)^2>0,
  $$
  so $3d p_2>6p_2^4-3\delta p_2^2+\delta^2>0$ and $q_1<0$. The loops can only occur in $(q_1,p_1)$ or beyond $p_3$.

In these statements a loop cannot just touch a saturated interval endpoint. A double positive root on a separate loop would have to coexist there with the axis point and at least one other distinct root.

### The octic in the first order

In the $q_1,q_2,q_3,p_1$ order, write $V=C^2+3B$, $W=-27A-9CB-2C^3$, $Z=2VW'-3V'W$. Then $Z$ has eight distinct roots above $q_3$ and negative leading coefficient. For upper loops this follows exactly as in 06-folds from their signs $(-,+)^4$ followed by a final upper birth on the upper cap. Even if this birth occurs before $p_1$, the host's middle disk contains the axis there, providing a root below the cap.

Lower loops require three positive roots, hence lie below $p_1$. At $q_3$ the host gives a positive root, and just to its left the highest root belongs to the host and the second to the inner oval. The first loss of three roots on the right before the loops is a lower death. Indeed if $B(q_3)>0$ the two smaller roots are negative until that event. If $B(q_3)<0$ the lowest crosses zero while the two positive roots continue on distinct ovals and cannot meet before the first fold. In both cases a loss is necessary before a separate loop can appear. Together with $(+,-)^4$ this forces all eight roots in $(q_3,p_1)$.

Thus $W/V^{3/2}$ decreases from its infinity value $4/\sqrt{k-1}$ up to $q_3$ on the left tail, using $V>0$ there. After normalizing $q_3=1$, set $X=x-1$. The unresolved constraints include all coefficients of $Z(1-X)$ strictly negative with
$$
 Q=X(X^2+3X+s),\quad 0<s<9/4,\qquad
 P=k((X-a)^2+b)(X-g),\quad g,b>0,\quad h>1.
$$
The upper-loop branch remains unresolved. For lower loops the following candidate certificate gives a contradiction.

### A lower cutoff in the upper-loop case

Write $e=h-1$ and let $d_*$ be the positive solution of $3(X-e)w=Q$. It is unique since the derivative of $3(X-e)w-Q$ is positive for $X\ge e$, and $d_*>9e/8$ by $Xw<3Q$ for $X>0$. For upper loops we necessarily have
$$
 g>d_*,\qquad \text{all eight roots of } Z(1+X)\text{ exceed }d_* .
$$

Indeed for $0<X\le g$ with $X<d_*$, put $Y=-P\ge0$. The expression
$$
 H=(Y+3xt)(Q-rt)-t(t-w)^2
$$
is strictly positive at $t=w$. There is exactly one simple root above $w$. Until $Q-rt$ ceases to be positive the ratio $t(t-w)^2/((Y+3xt)(Q-rt))$ increases strictly from zero to infinity. Its logarithmic derivative is positive since $3x/(Y+3xt)\le1/t$ and $-r/(Q-rt)<1/t$. No upper-loop birth can occur there. At $X=d_*\le g$ the root $w$ is simple by $r>0$ and all other positive roots are smaller, so again no upper birth.

Suppose $g\le d_*$. At $X=g$ the zero root belongs to the host and $B=-D<0$, with $D=w^2-3xQ>0$ by strict real-rootedness of $Q$. There are two further positive roots since the determinant is negative just above zero and positive at $w$, or just below $w$ in the equality case. Immediately to the left of $g$ there are therefore three positive roots. The lowest one cannot have persisted from $X=0$ without a fold. In that case it would continue through positive values from the inner oval at $q_3$ to the host at $p_1$. Indeed at $q_3$ the other roots besides zero are nonzero and if both are positive the lowest is zero. Thus a lower birth must have occurred in $(0,g)$, since the highest root continues simply throughout. This gives $Z>0$ before the first upper loop birth, impossible by the exhausted eight sign changes. Hence $g>d_*$. The location of the eight roots follows since the first upper loop birth is strictly beyond $d_*$.

### Upper cutoff for lower loops

In the lower-loop case we still have $g>d_*$. In fact $H(1+g,t)$ cannot be positive at any $t>0$. Otherwise at $X=g$ we have two simple positive roots in addition to zero. They continue to infinity since for $X>g$ the constant term is negative and the only possible first loss would be upper death, excluded by $Z<0$. The interval between them would therefore be positive definite as at positive infinity. At $X=g$ it is negative definite by $P=0$, a contradiction. At $g\le d_*$ the preceding test at or just below $w$ gives positivity.

All lower-loop endpoints satisfy $X<3e$, so all eight octic roots satisfy $X<\min(g,3e)$. To prove this take the positive double root $t$ at any such endpoint. We already have $P<0$ and $X>0$, so $Y=-P>0$. It suffices to consider $r>0$. Assume the generic absence of a simultaneous zero $Q-rt=w-t=0$ at a fold, which also follows by differentiating in $t$ there. Then $Q-rt>0$, and
$$
 Y=t(F-3x),\qquad F=(w-t)^2/(Q-rt).
$$
The derivative of the right hand side with respect to $t$ vanishes at this root. Thus $F>3x$ and $F_t<0$. Since $F_t/F=-2/(w-t)+r/(Q-rt)$, we have $w>t$ and $r(w+t)<2Q$. But $Q<Xw$, so $3(X-e)=r<2X$ as required.

### A finite exclusion for lower loops in the first order

**Candidate proof.** Write $z=X/g$ and $E=9e/(8g)$, so $0<E<1$. For each endpoint the preceding argument gives $3(X-e)w<2Q$ also when $X\le e$. The corresponding equality has a unique positive solution. Indeed
$$
 \frac{Q}{Xw}=\frac{X^2+3X+s}{3X^2+6X+s}
$$
is decreasing, and $3(1-e/X)$ is increasing. Thus each root $z_i$ of $Z(1+gz)$ satisfies
$$
 0<z_i<1,\qquad z_i<8E/3,\qquad
 3(1-e/(gz_i))<2\frac{z_i^2+3Gz_i+sG^2}{3z_i^2+6Gz_i+sG^2},\quad G=1/g .
$$
The fraction increases with $G,s$, as seen by differentiation. Also $Q/(Xw)\le (3X+s)/(6X+s)$. Substitution gives $12X^2+(s-18e)X-3es<0$ and therefore $X<3e/2+s/12$ (the quadratic there is $s^2/6$).

Use the two charts
$$
 P=k(X^2\pm2abX+a^2)(X-g),\qquad a>0,\quad 0\le b<1 .
$$
These exhaust all possible complex pairs. Let $c_i$ be the coefficients of $Z(1-gz)$ in order of ascending powers of $z$, and $d_i$ those of $(1-z)^8 Z(1+g/(1-z))$. All must be strictly negative since the positive numbers $z_i$ and $(1-z_i)/z_i$ give the negatives of their roots respectively, and $Z$ is negative at $X=0,g$ in shifted coordinates. We have $d_8=c_0$. For any common upper bound $z_i<U\le1$ the following additional strict tests hold for $0\le i<8$:
$$
 -(8-i)c_i+(i+1)Uc_{i+1}<0,\qquad
 (8-i)Ud_i-(i+1)(1-U)d_{i+1}<0.
$$
These follow by writing the polynomials as products of positive linear factors times a negative constant and comparing adjacent elementary symmetric sums. The inequalities also hold with $U=8E/3$ if it exceeds one, the second then trivially. The last two static rows use that choice with $i=7$ in the first test and $i=0$ in the second, scaled by three.

The [generator](../experiments/10-single.py) expands the nine $c_i$, first eight $d_i$ and two static rows above in unnormalized tensor Bernstein form. All have the same positive rescaling. For $g\le1$ use
$$
 E,\ g,\ (k-5)g^2,\ a/g,\ b,\ s/g
$$
and divide the polynomial by $g^4$. For $g\ge1$ use
$$
 E,\ 1/g,\ k-5,\ a/g,\ b,\ 4s/9
$$
and divide by $g^9$. These powers follow immediately by substitution in the octic. Each unbounded nonnegative variable is changed to $u/(1-u)$ and its denominator cleared using the chart degree. The smaller-$g$ chart permits arbitrary $s/g>0$, relaxing the upper bound on $s$. There are additional constant positive factors from clearing $8/9$, $9/4$ and dividing by 27.

The [checker](../experiments/10-single.cpp) bisects these parameter cubes using midpoint de Casteljau. A leaf is accepted by nonnegative coefficients of some static row, a nontrivial nonnegative linear combination of two rows, or a violated strict ratio test above. In the third test it takes $U$ to be the least of 1, the rounded upper bound on $8E/3$, and one further rounded upper bound. In the smaller-$g$ chart the latter is $4E/3+(s/g)/12$ when the compactified $s/g$ is bounded away from 1. In the larger-$g$ chart bisect the displayed rational inequality for $z$ with $e/g,G,s$ rounded upward to multiples of $2^{-16}$. The right endpoint starts at 4 and is only replaced after a strict check of the reverse inequality. Parameter bounds themselves are rounded outward to multiples of $2^{-32}$.

Normalized coefficients are scaled by $2^{33}$ and floored. Every averaging stage adds at most one unit to their downward error. With axis degrees at most nine and depth below 80, error is less than 1000, so the ratio test's subtraction of 10000 covers the factor of at most eight. Static rows and their nonnegative combinations use only lower bounds. Floating point only suggests integer weights, each at most $2^{35}$ and their nonzero sum checked. Normalized scaled coefficients have absolute value below $2^{88}$ by assertion. Weighted sums use less than $2^{125}$ in absolute value and the ratio products less than $2^{127}$, since the numerator and denominator are at most $12\cdot 2^{32}$. Other fixed point operations use at most products of four 18-bit quantities times small constants. The split score is at most $(2000+19\cdot11250)1000$, in signed int range.

Run from the repository root with assertions enabled:

```sh
c++ -std=c++20 -O3 work/2001-1/experiments/10-single.cpp -o /tmp/single
python3 work/2001-1/experiments/10-single.py | /tmp/single
```

For the charts $(+,g\le1),(+,g\ge1),(-,g\le1),(-,g\ge1)$ I obtained depths $24,18,26,28$ and leaf counts by single row, row combination and ratio test respectively
$$
 (83,213,80),\quad (32,33,44),\quad (333,406,318),\quad (559,135,2736).
$$
This excludes lower loops in the $q_1,q_2,q_3,p_1$ case only.
