# [1983-4](../../../catalog/1983/1983-4.json) · Exact small Hermite calculations

30 December 2026. A [Python 3.10+ check](../experiments/23-hermite.py)
of the [finite formula](../exact.tex) recovers the maxima
**0, 1, 1, 2, 4** for one to five lines. The parameter reductions below
change the stationary samples and moments while preserving the absolute
optimum. Run from the repository root.

~~~sh
python3 -B work/1983-4/experiments/23-hermite.py --raw --details
python3 -B work/1983-4/experiments/23-hermite.py --sizes 36
python3 -B work/1983-4/experiments/23-hermite.py --details
python3 -B work/1983-4/experiments/23-hermite.py --literal
~~~

## Direct calculation on all parameters

The first command uses the [full polynomial data](../lean/StationaryData.lean)
and [moment bounds](../lean/MomentSize.lean) with all $2n$ variables and
all $n^n$ class maps. It implements the [integer matrix](../lean/ReductionTrace.lean)
of the [Lean signature identity](../lean/StationaryMatrix.lean)
by exponent tuples. When exponent $i$ is at least $D$, replace $X_i^D$
by $\partial_i(h^2)$ and reduce the resulting terms recursively. Each
replacement decreases total degree by two. The trace of multiplication by
$X^a$ is the sum over the basis box of the coefficient of $X^b$ in the
normal form of $X^{a+b}$.

| Lines | Largest order | Matrices | Samples | $q$ | $P$ | $M$ |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 1 | 1 | 16 | 0 | 0 |
| 2 | 81 | 6 | 8 | 130 | 4 | 1 |

For two lines, both constant maps give signature $2$. Both injective maps
give $2,-2$ for the empty and singleton subsets, agreeing with the
[hand calculation](lean-audit.md). The order already reaches $11^6=1771561$
at three lines. The second command gives the largest order $29821^{72}$
at 36 lines without forming the matrix. The last two commands use the
smaller charts below, with the last one evaluating a separate trace matrix
for every subset of crossings. This takes 10961 matrices at five lines
and gives the same score counts as the grouped calculation.

## Reducing to one variable

Use the translation argument and polynomial crossing signs of the finite
formula. Thus finite intersections may be taken ordinary. For one or two
parallel classes the regions are strips or a rectangular grid, so one
representative suffices. With at least three classes and $n\le5$, all but
at most one class size are equal. Choosing the vertical direction in an
appropriate gap of the cyclic list puts the sizes in nonincreasing order
of size along increasing slopes. An affine change preserves the absolute
imbalance but may interchange the colors.

**For these sizes we can fix the slopes at consecutive integers.** At fixed
ordered slopes consider the linear forms in the intercepts given by
$b_i-b_j$ within a class and $D_{ijk}$ for triples of distinct classes.
Determinants meeting just two classes factor as within-class differences
times signed slope differences. The rows annihilate the constant and slope
vectors. They have rank $n-2$ since after fixing two intercepts of distinct
slopes at zero these forms force every other intercept of a common zero to
vanish. Deleting the two corresponding columns preserves row relations.

Single rows are nonzero and pairs are independent by distinct supports.
At $n=5$, three rows are independent precisely when their supports cover all
five labels. If so, there are at most nine incidences, so a label occurs just
once and forces its row's coefficient in a dependence to vanish. Otherwise
the union has at most four labels. If at least two slopes occur, restriction
of the two annihilated vectors gives rank at most two. If only one occurs,
the union has size at most three and the rows annihilate the constant vector.

Thus every maximal minor has constant sign, including zero, on the connected
domain of ordered slopes. This preserves all attainable strict signs.
Indeed multiply the rows by their desired signs. All the new forms can be
positive simultaneously exactly when zero is outside their convex hull,
by taking its closest point to zero as a separating vector. A minimal convex
combination giving zero has a unique dependence up to scaling, since a
second relation would let one adjust the weights until one vanished and
renormalize. Extend all but one of those rows to a basis of rows. The
coordinates of the last row are ratios of maximal minors, so their signs
and zeros persist. Hence the positive dependence persists.

Translation sets the first intercepts of the first two classes to zero.
The first intercept of the third is nonzero and a scalar dilation makes
it one. This leaves at most two free intercepts. With two, say $u,v$, all
forbidden equalities are affine lines. Cut the $u$-axis at vertical
exclusions and at intersections of distinct nonparallel threshold graphs
for $v$. On each remaining interval their order is constant, so use one
rational $u$. No strict sign pattern requires an exceptional value by
openness. Clear denominators by a positive dilation. Each resulting chart
has at most one variable $x$. Use a dummy variable when none remain.

## Trace matrices and checks

Take $h$ to be the product of all within-class differences and all sorted
triple determinants meeting at least two classes. Slope differences are
nonzero constants. For example $y=0,t,x,2x+1$ gives $h$ proportional to
$t^3(t+1)$. Specialization can destroy homogeneity. Put $H=\deg h$ and
choose one rational point per interval complementary to the roots of $h$,
forming a finite set $B$. Take

$$
L=1+\max_{t\in B}\left\lfloor |t|^{H+1}/|h(t)|\right\rfloor,
\quad g=(Lh)^2,\quad D=2H+1,\quad f=x^D-g'.
$$

Then $g(x)-x^{D+1}/(D+1)$ is positive at each test point, nonpositive at
finite endpoints and tends to minus infinity at infinity. Hence each
interval contains a zero of $f$. For constant $h$ this gives $D=1$, $f=x$.

Compute the trace $\tau_r$ of multiplication by $x^r$ by summing the
coefficients of $x^j$ in $x^{j+r}\bmod f$ for $0\le j<D$. For each subset
$J$ of crossings set $w=g\prod_{e\in J}p_e$. The integer matrix has entries
$\sum_\ell w_\ell\tau_{i+j+\ell}$. Its signature $\sigma_J$ counts signs
on the distinct real roots as in the finite formula. Multiplicities merely
scale each evaluation form by a positive integer. A conjugate pair contributes
a multiple of $\operatorname{Re}(wz^2)$ on one complex coordinate, of signature
zero. The script computes characteristic coefficients by expanding a Schur
complement at infinity and uses Descartes' rule on the matrix and its negative.
Grouping exploits that off $h=0$ each product's sign is determined by its
leading sign and the set of roots of odd multiplicity.

With $m$ crossings the coefficient of any specific subset of size $j$ in
the moment expansion updates by $a'_j=c a_j+j a_{j-1}+(m-j)a_{j+1}$.
For the charts use $U=1+\binom n2$, $D_*=2(\binom n2+2\binom n3)+1$,
$b=n+1+2n\,\operatorname{bitlength}(D_*)$, $q=2Ub$.
The script checks that fewer than $2^b$ valid samples occur. Thus the
moment $P=\sum_{\mathrm{charts}}\sum_J a_{|J|}\sigma_J$ determines $M$
by $M^q\le P<(M+1)^q$ as in the finite formula.

| Lines | Charts | Largest order | Matrices after grouping | Samples | $q$ | $M$ |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 1 | 1 | 1 | 8 | 0 |
| 2 | 2 | 1 | 2 | 2 | 44 | 1 |
| 3 | 3 | 1 | 3 | 3 | 224 | 1 |
| 4 | 5 | 9 | 15 | 13 | 630 | 2 |
| 5 | 21 | 15 | 659 | 173 | 1452 | 4 |

At four lines $P=8+2\cdot2^{630}$, and at five
$P=63+53\cdot2^{1452}+5\cdot3^{1452}+6\cdot4^{1452}$.
For each chart the inverse transform
$2^{-m}\sum_J(-1)^{|A\cap J|}\sigma_J$ recovers the count for negative-sign
set $A$. The script verifies integrality, nonnegativity, the moment, and
agreement of the nonempty patterns with those at the test points. At each
point it also enumerates region sign vectors on vertical strips between
successive crossing abscissae and on each outer side. Every region meets
one of the chosen vertical lines and each sign vector is convex. The total
must be $1+n+m$, and the color sum must equal the predicted signed score.
