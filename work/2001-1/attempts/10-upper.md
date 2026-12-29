# [2001-1](../../../catalog/2001/2001-1.json) · Upper loops in the nested case

29 December 2026. **Candidate exclusion for smooth even potentials.** Assume the two nested ovals at infinity and the axis ordering $x_4=q_2$ of [10-nested](10-nested.md). This note excludes the remaining case of four upper loops. I use the preceding note's notations and its necessary conditions, including $0<a<1$, $1/2<h<1$, $0<c<b<1$, $0<d<1$, $k>5$. I make no singular transfer here.

## Two extra tests

The octic $Z_*(z)$ has eight distinct negative roots. The last upper death, where $V,W>0$, lies to the right of all eight in the $z$ coordinate. Indeed the initial upper death and the four successive upper birth/death pairs have signs $+,(-,+)^4$. The lower birth later has $W<0$.

1. For any real shift $w$, write $p_i=[z^i]Z_*(z+w)$. Necessarily
$$
 i(8-i)p_i^2 \ge (i+1)(9-i)p_{i-1}p_{i+1}\qquad (1\le i\le7).
$$
Apply $(n-1)(g')^2\ge n g g''$ to the derivative of order $i-1$ at $w$, with $n=9-i$. Rolle gives real-rootedness and the inequality is Cauchy–Schwarz for the reciprocal distances from the roots, extended by continuity. A strict reverse inequality with both outer coefficients of prescribed common sign defines a convex cone. For example after choosing both positive use positive definiteness of the matrix with diagonal $p_{i-1},p_{i+1}$ and off-diagonal $p_i\sqrt{i(8-i)/((i+1)(9-i))}$. Thus testing the reverse inequality with the same sign on every Bernstein coefficient triple excludes a whole parameter cell.
2. If some coefficient of $Z_*(z-1)$ is nonpositive then at least one root lies in $[-1,0)$, by the product formula. The last upper death must then have $z$ in this interval. To refute this we may show that either $V\le0$ or $W\le0$ at every point there. The positive homogenization factors of 10-nested preserve these signs.

## Exact certificate

Use [10-upper.py](../experiments/10-upper.py) and [10-upper.cpp](../experiments/10-upper.cpp) with assertions enabled. Also run [10-nested.py](../experiments/10-nested.py) for its embedded corner test. From the experiments directory, in a shell with a temporary output location,

~~~sh
python3 10-nested.py >/dev/null
c++ -O3 -std=c++20 -Wall -Wextra -Werror 10-upper.cpp -o /tmp/check-upper-10
python3 10-upper.py | /tmp/check-upper-10
~~~

Rows 0–12 are those of 10-nested, using $k$ directly in place of $5+K$. They must be strictly positive. Use six unit variables $a,b,c,D,h,U$ restricted to the upper half for $h$.

* Chart 0 covers $kdh\le3$ by $D=5/k,\ U=kdh/3$. Thus $d=3DU/(5h)$. Clear $25D^2h^2$. Require row 13, $5h-3DU$, strictly positive.
* Chart 1 covers $kdh\ge3$ by $D=d,\ kdh=3+U/(1-U)$. Clear $D^2h^2(1-U)^2$. Row 13 is $(3-5Dh)(1-U)+U>0$.

Rows 14–21 are the first eight coefficients shifted by $-1$ and rows 22–33 the coefficients of the homogenized $V(-z),W(-z)$ of degrees four and six. They are cleared as in each chart before testing. Transform all to Bernstein degrees $(6,3,3,2,5,2)$ in the parameter variables. The last variable on chart 1 is already in the unnormalized basis after the denominator clearing.

The C++ checker negates the rows, normalizes by binomial factors, scales by powers of two and rounds down. Rows 0–8 share one scale. Half-box restriction uses adjacent averages rounded down, with at most six rounds per cut. Thus the exact scaled normalized coefficient lies between the stored number and that number plus $7+6l$ at recursion level $l$, allowing also the initial restriction on $h$. Dropping a constraint without using it cannot invalidate an exclusion. The leaf counts in order below are

~~~text
chart 0 depth 80 leaves 2512 2852 932 0 73 9
chart 1 depth 78 leaves 41271 4765 9294 291 177 7
~~~

* A row among 0–13 has nonnegative lower bounds everywhere.
* A nonzero nonnegative combination of two such rows has nonnegative lower bounds everywhere.
* A shifted reverse Newton test succeeds on every parameter coefficient. The shift is $-s/32$ with integer $|s|\le64$. The checker restores signs and uses Horner's rule on the coefficients times the Taylor binomials. Multiplication by the shift rounds down. For the absolute error one adds the scaled input error times the binomial and rounds $|s|$ times the previous error divided by 32 down plus two, allowing one for the rounded error bound and one for the rounded Horner step. For the product comparison, simultaneously halve the two positive lower bounds and the absolute upper bound as needed, rounding the former down and the latter up.
* Some row among 14–21 has nonnegative lower bounds. Take $t=-z$ in $[0,1]$. For each parameter coefficient transform the lower bounds from rows 22–33 to normalized Bernstein degree six in $t$, multiplied by 60. The transformation uses only nonnegative entries, since each $t^i$ contributes $60\binom ji/\binom6i$ at index $j\ge i$. Take minima over the parameter indices independently at each $j$. Up to six bisections of the resulting univariate bounds suffice to show one of the two negated functions nonnegative on each subinterval.
* The cell belongs to the 10-nested corner where $W>0$ over the whole interval from $q_2$ to $q_3$, impossible at the lower birth. Check $a\le1/1024,\ k\le5+1/1024,\ h\ge1023/1024,\ .599\le d\le.601$ by monotone endpoint substitution. Keep the enclosing dyadic cell of depth at most 32 per variable.
* The same dyadic enclosure gives $b\le c$.

Stored inputs have magnitude below $2^{62}$ by assertion. Their sums fit signed 64 bits. All other large integer computations use signed 128 bits. The depth limit 135 keeps the coefficient errors below 820. The shifted Horner recursion has at most nine steps with factor at most two and binomials at most 70, keeping even the pre-shift products below $2^{88}$. Newton products use factors below $2^{58}$ after halving, with multipliers at most 25. Pair weights are at most $2^{35}$, and the degree-six conversion costs a factor below $60\cdot 2^6+1$. The corner products are bounded by $2^{111}$. Floating point is used only for proposing weights and filtering candidates before integer proof.

