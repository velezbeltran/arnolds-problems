# [1983-4](../../../catalog/1983/1983-4.json) · An all-size integer bound and its distribution

**Candidate corollary, 29 December 2026 UTC.** Use the explicit angular
recursion and iteration in Section 3 of the [draft](../paper.tex).
They imply for every $n\ge2$
$$
 M(n)\ge\left\lceil n(n-1)/6\right\rceil .
$$
The particular lower bound giving this statement often does better.
For example the sizes where it gives at least $n^2/6$ have natural density
$3/8$. This is a distribution over sizes for the output of the construction,
without any random choice of lines. It is not a distributional claim about
the unknown maxima.

## Exact binary formula

For $n=2^r t$, $t$ odd, define the integer lower bound
$$
 L(n)=R(n)+
 \begin{cases}
 0&r=0,\\
 (t-1)/2&r=1,\\
 n/2-t&r\ge2,
 \end{cases}
 \quad R(2)=0,\quad R(2a-1)=R(2a)=R(a)+\binom a2\quad(a\ge2).
$$
Thus $L(2)=0$ and we use the exact $M(2)=1$ at that size. This
simplified lower bound ignores the special seeds and individual finite
witnesses. For each integer $x\ge0$, write $x_j$ for bit $j$, starting
with the units bit, and put
$$
 D(x)=4\sum_{j\ge0:x_j=0}\lfloor x/2^{j+1}\rfloor .
$$
Then $D(2a)=D(a)+4a$ and $D(2a+1)=D(a)$. Induction in the recursion gives
$6R(x+1)=x(x-1)+D(x)$ for $x\ge1$. In particular
$D(n-1)=D(t-1)=2(t-1)+D((t-1)/2)$. Substitution gives
$$
 6L(n)-n(n-1)= D((t-1)/2)+
 \begin{cases}
 0&r=0,\\
 t-3&r=1,\\
 n-4t&r\ge2.
 \end{cases}
$$
This is nonnegative for $n\ge3$, proving the all-size bound. Since $D(a)$
vanishes exactly when $a+1$ is a power of two, the lower envelope is attained
by this formula at every odd $n=2^k-1\ge3$ and at four times each such
number. These equalities concern $L$ only.

## Linear term over the sizes

Let $X$ tend to infinity through integers and sample $n$ uniformly in
$3,\ldots,X$. The statistic
$$
 Q(n)=\frac{6L(n)-n(n-1)}n
$$
converges in distribution to the following mixture of uniform laws.
$$
 \tfrac12\,U[0,2]+\tfrac14\,U[1/2,3/2]+\tfrac14\,U[0,1].
$$
Indeed put $u(a)=\sum_{j\ge0}(1-a_j)2^{-j-1}$.
We have $D(a)=4a u(a)+O(\log(a+2))$ by summing floor errors and the
geometric tail. For each fixed $r$, the integer $a=(t-1)/2$ runs through a
consecutive initial interval up to bounded omissions, so $u(a)$ is
asymptotically uniform. More explicitly the first $b$ bits of $a$
are asymptotically equidistributed modulo $2^b$ for every fixed $b$,
assigning equal limiting weights to dyadic intervals of length $2^{-b}$.
Endpoints are immaterial, or use intervals open at the left and closed
at the right.

Consequently the conditional limit for $r=0$ is $2U$, for $r=1$ it is
$1/2+U$, and for $r\ge2$ it is
$1-2^{2-r}+2^{1-r}U$, where $U$ is uniform on $[0,1]$. The weights
$2^{-r-1}$ follow by divisibility. The total mass of $r\ge b$ is
bounded by $2^{-b}+O(1/X)$, allowing passage from finite truncations.
For $r\ge2$ the conditional intervals partition $[0,1)$ up to endpoints,
each carrying weight one quarter of its length. This gives the mixture.
Its mass above one is $3/8$. Thus $M(n)\ge n^2/6$ holds on a set of
lower density at least $3/8$.

The limiting mean of $Q$ is $7/8$. More precisely
$$
 \frac1X\sum_{3\le n\le X}L(n)
 =\frac1X\sum_{3\le n\le X}\big(n^2/6-n/48\big)+O(\log(X+2)).
$$
For the error, the sum of $u(a)-1/2$ over an initial interval of length
$Y$ is $O(\log(Y+2))$. Each bit contributes a bounded discrepancy
from its mean after weighting by $2^{-j-1}$, since it is periodic with
period $2^{j+1}$. The tail past $\log_2 Y$ contributes $O(1)$. Partial
summation now bounds the sum of $D(a)-2a$ by $O(Y\log(Y+2))$.
Summing for $Y\ll X/2^r$ over all $r$ costs $O(X\log(X+2))$.
On the class with given $r$, replacing $D((t-1)/2)$ by $t-1$
gives $6L(n)-n(n-1)$ equal to $n$ for $r=0,1$ and $(1-3/2^r)n$
for $r\ge2$, each up to a bounded additive error. The sum of $n$
in each such class differs from $2^{-r-1}\sum_{n\le X}n$ by $O(X)$,
and the omitted tail beyond $r=\lfloor\log_2 X\rfloor$ costs $O(X)$.
This proves the displayed formula.

The obstruction to improving the uniform coefficient by this estimate
alone is the sequence $2^k-1$. A different realization could have
greater excess at those sizes.
