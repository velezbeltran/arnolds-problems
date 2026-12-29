# [1983-4](../../../catalog/1983/1983-4.json) · Equal translations with even and odd pencils

29 December 2026. Candidate refinement of [01-translations](01-translations.md). Let $D\ge3$ bound all finite vertex multiplicities. Write $d_i$ for the number of finite vertices of multiplicity at least three on line $i$. By equal absolute displacements alone, one can increase the signed excess by at least
$$
 \frac{1}{104\log D}\sum_i\sqrt{d_i}.
$$
The parallel-direction gain in 01-translations can still be added afterwards. This is a local perturbation estimate, with no claim of optimal constants. In particular it permits even pencils, for which negating every sign need not negate the gain.

## Sparse random activation

Use the signed gain in 01-translations, written on uniform-displacement signs $x_i$ as
$$
 F(x)=\sum_i c_i x_i+\sum_{e\in\mathcal E} a_e\prod_{i\in e}x_i,
 \qquad |a_e|=(|e|-2)/2.
$$
Here $e$ is the set of lines through a given finite multiple vertex. Distinct such sets meet in at most one label. Thus $d_i$ is the number of sets containing $i$. The argument below uses only this incidence property and the coefficient sizes.

Mark each label independently with probability $0<p\le1/5$, writing $A$ for the marked set. Conditional on $A$, give the unmarked labels independent uniform signs. For each marked $i$ let $\mathcal S_i$ be the sets $f$ meeting $A$ in exactly $\{i\}$, and put $T_{if}=f\setminus\{i\}$. Given the unmarked signs, choose the marked signs independently with means
$$
 \mathbb E[x_i\mid A,(x_j)_{j\notin A}]
 =\sin\left(t_i\sum_{f\in\mathcal S_i}\operatorname{sgn}(a_f)
                  \prod_{j\in T_{if}}x_j\right),
 \qquad t_i=\frac{1}{2\sqrt{d_i}}.
$$
Use mean zero when $d_i=0$. For fixed $i$ the sets $T_{if}$ are disjoint and nonempty. Hence the products in the sum are independent uniform signs, each linear term has mean zero, and a set $e$ with just one marked label $i$ contributes in conditional expectation given $A$
$$
 |a_e|\sin(t_i)\cos(t_i)^{|\mathcal S_i|-1}
 \ge (2/5)|a_e|/\sqrt{d_i}.
$$
Indeed $\sin(t_i)\ge t_i(1-t_i^2/6)$ and the cosine power is at least $1-d_i t_i^2/2$. An unmarked set contributes zero. If $2\le|e\cap A|<|e|$, none of the sums for marked labels on $e$ involves an unmarked label on $e$, since any other set meets $e$ at most once. This contribution also vanishes.

## Fully marked sets

Fix $A$ with $e\subset A$. Expand each sine in the conditional means using the imaginary part of the product of exponential factors. A term chooses an odd subset of $\mathcal S_i$ at each $i\in e$, and has absolute coefficient at most the product of $t_i$ over all selected pairs $(i,f)$. A term can survive averaging only if every unmarked label appears an even number of times.

Write $m=|e|$. Call a nonempty collection of available supports $T_{if}$ even if all its labels have even multiplicity. Every even collection partitions into minimal even collections, by repeatedly removing one. Each minimal even collection has size at least three. Indeed the supports are nonempty and pairwise distinct, as each has size at least two and distinct pencils cannot share two labels. Each unmarked label occurs in at most $m$ available supports, at most one for each $i\in e$.

A specified support belongs to at most $(m-1)^{k-1}$ minimal even collections of size $k$. Start with this support. At each proper prefix of the construction there is a label of odd multiplicity, by minimality. Take the least such label. Add any unused support in the target collection containing it. There is at least one possible choice, and at most $m-1$ because at least one occurrence has already been used. Each final sequence determines its collection.

First suppose $\sqrt{d_i}\ge m-1$ at all $i\in e$. Let $W$ sum the products of support weights $t_i$ over all minimal even collections. Charge each collection to a support with the smallest $d_i$ therein. At most $d_i$ supports can start at $i$, and all remaining weights in that collection are at most $t_i$. Since $(m-1)t_i\le1/2$,
$$
 W\le\sum_{i\in e} d_i\sum_{k\ge3}(m-1)^{k-1}t_i^k
 \le \frac{(m-1)^2}{4}\sum_{i\in e}d_i^{-1/2}.
$$
Summing products over all nonempty families of distinct minimal even collections, dropping compatibility conditions, gives an upper bound $\exp(W)-1$ on the absolute sum of surviving coefficients. The actual expected product of the signs on $e$ also has absolute value at most one. Thus
$$
 \left|\mathbb E\left[\prod_{i\in e}x_i\mid A\right]\right|
 \le\min(1,\exp(W)-1)\le 2W
 \le \frac{(m-1)^2}2\sum_{i\in e}d_i^{-1/2}.
$$
If some $\sqrt{d_i}<m-1$, the last bound still holds since its right side then exceeds one.

## Averaging over multiplicities

The fully marked event has probability $p^m$. Each particular unique mark has probability $p(1-p)^{m-1}$. Since
$$
 \frac{(m-1)^2}{2}\left(\frac{p}{1-p}\right)^{m-1}
 \le \frac{(m-1)^2}{2\cdot4^{m-1}}\le\frac18,
$$
subtracting the full-mark loss leaves expected gain from $e$ at least
$$
 \frac14 p(1-p)^{m-1}|a_e|\sum_{i\in e}d_i^{-1/2}.
$$
Choose $p$ with density $1/(p\log(4D/5))$ on $[1/(4D),1/5]$. After averaging, the coefficient of each incidence in the last sum is at least
$$
 \frac{m-2}{8m}\frac{(1-1/(4D))^m-(4/5)^m}{\log(4D/5)}
 \ge \frac{3/4-64/125}{24\log(4D/5)}
 > \frac1{104\log D},
$$
using $3\le m\le D$. Sum over the incidences and take a realization attaining at least the mean.

## Simultaneous gain over sizes

The coordinator and I independently arrived at geometric batches to remove the logarithmic denominator. [00-batches](00-batches.md) gives a uniform coefficient $1/100$. Here I vary the normalization as well to count separately at different sizes. Write $d_{i,l}$ for the number of multiple vertices on line $i$ with $2^l\le m<2^{l+1}$, $l\ge1$. Then equal translations give signed gain at least
$$
  \frac1{10000}\sum_i\sum_{l\ge1}\sqrt{d_{i,l}}.
$$

Use the batching of 00-batches with $\rho=1/4$, $z=1-\rho=3/4$. Thus labels have independent uniform numbers in $(0,1]$. The first batch is $(R,1]$ with independent $R$ of density $1/(R\log 4)$ on $[\rho,1]$. Subsequent batches are $(\rho r,r]$ for $r=R,R\rho,R\rho^2,\ldots$ in that order. Count a pencil when its last occupied batch is reached. Condition on all batch assignments and previously drawn signs. A completed pencil has $k$ fresh labels and its coefficient changes only by a sign from the earlier batches. Let $D_i$ count the completed pencils with $k\ge2$ containing fresh label $i$.

Apply the first marking algorithm with probability $p=1/10$ to this batch, using $D_i$ in place of $d_i$ and only pencils with $k\ge3$ in the sines. The minimal even collection argument applies unchanged to these fresh supports, since each has at least two labels and no two pencils meet twice. Linear and $k=1$ terms have zero mean. For $k\ge2$ the lower bound on the expected contribution is
$$
 |a_e| c(k)\sum_{i\text{ fresh on }e}D_i^{-1/2},
 \qquad c(k)=\mathbf1_{k\ge3}\frac7{16}p(1-p)^{k-1}-\frac{(k-1)^2}{2}p^k.
$$
Indeed in the unique mark case for $k\ge3$, the sine-cosine factor times $\sqrt{D_i}$ is at least
$\frac12(1-1/(24D_i))(1-(D_i-1)/(8D_i))\ge7/16$.
For $k=2$ only a fully marked pair can contribute, because the unmarked member of a singly marked pair cannot appear in the other's sine. The full-mark bound applies with $m$ there replaced by $2$, since $\sqrt{D_i}\ge1$ and the supports still have size at least two. Thus $c(2)=-1/200$ and $c(k)>0$ for all $k\ge3$, by the same decreasing ratio as in 00-batches. We can drop the entire first batch since every pencil completed there has $k=m\ge3$.

### Comparing two and three fresh labels

Fix an incidence $i\in e$ with $|e|=m$. For a later batch $(\rho r,r]$ in which $e$ completes and $i$ is fresh, $D_i$ equals one plus the sum of independent Bernoulli variables indexed by the other pencils $f$ on $i$. Indeed their remaining labels are disjoint from each other and from $e$. Their success probabilities are
$$
 q_f(r)=(1-\rho r)^{|f|-1}-(1-r)^{|f|-1}
$$
since all remaining labels must exceed $\rho r$ and at least one must be at most $r$. Write $h(r)$ for the mean of $D_i^{-1/2}$ in this law. It does not depend on $k$.

Then $\sqrt r\,h(r)$ is nondecreasing. To see this, take $0<r<s\le1$ and $a=r/s$. By integration of the derivative of the powers, $q_f(r)/r$ is nonincreasing. Hence each success probability at $r$ dominates that at $s$ thinned independently with probability of retention $a$. Conditional on $n$ successes before thinning, the retained number $B$ satisfies
$$
 \mathbb E(1+B)^{-1/2}\le\sqrt{\mathbb E(1+B)^{-1}}
 =\sqrt{\frac{1-(1-a)^{n+1}}{a(n+1)}}.
$$
The identity follows by integrating $(1-a+ax)^n$ on $[0,1]$. This proves the monotonicity.

The weighted probabilities for completion in the later batches are
$$
 A_k=\frac1{\log4}{m\choose k}z^k\int_0^1r^{k-1}(1-r)^{m-k}h(r)\,dr.
$$
Indeed summing the shifted logarithmic integrals tiles $(0,1]$, and $i$ is among the $k$ fresh labels with probability $k/m$. Thus the incidence contributes at least $(m-2)/(2m)$ times $\sum_{k\ge2}k c(k) A_k$.

We have $A_3/A_2\ge z/2$. Under the probability density proportional to $r^{1/2}(1-r)^{m-2}$, multiplying by the nondecreasing factor $\sqrt r\,h(r)$ and renormalizing can only increase the mean of $r/(1-r)$, by nonnegative covariance of increasing functions. The original mean is $(3/2)/(m-2)$ by integration by parts. Multiplying by the binomial ratio $z(m-2)/3$ proves the assertion. Therefore
$$
 \sum_{k\ge2}k c(k) A_k\ge (3c(3)-4|c(2)|/z)A_3 > .072 A_3 .
$$

### Counting across bands

Without $h$, the integral expression for $A_3$ equals $z^3/(3\log4)>1/10$, since $\log4<1.4$. Normalize its density $r^2(1-r)^{m-3}$ to probability. Its mean $r$ is $3/(m+1)$. For $m$ in band $l$ and $f$ of size $m'$ in band $l+j$, the mean of $q_f(r)$ is at most
$$
 K_j^2=\min(6\cdot 2^j,1,(12\cdot 2^{-j})^3).
$$
The first bound uses $q_f(r)\le m'r$. For the last use $q_f(r)\le e^{-r(m'-1)/4}$, bound the density by $m^3 r^2/2$, and integrate on $[0,\infty)$ to obtain $(4m/(m'-1))^3$. Also $\sum_j K_j<11$. The geometric sums for $j\le-3$ and $j\ge4$ are less than three and two respectively, and six indices remain.

Fix $i$, suppress it in $d_l=d_{i,l}$, and put $\Lambda_l=\sum_h K_{h-l}^2 d_h$. By convexity $A_3\ge (1/10)(1+\Lambda_l)^{-1/2}$. Since $(m-2)/(2m)\ge1/6$, the total gain charged to $i$ is at least
$$
 \frac{.072}{60}\sum_l\frac{d_l}{\sqrt{1+\Lambda_l}}
 \ge \frac1{10000}\sum_l\sqrt{d_l}.
$$
For the last inequality use Cauchy and
$\sum_{l:d_l>0}\sqrt{1+\Lambda_l}\le\sum_l\sqrt{d_l}+\sum_{l,h}K_{h-l}\sqrt{d_h}\le12\sum_l\sqrt{d_l}$.
Taking an outcome attaining the mean or better proves the claim.
