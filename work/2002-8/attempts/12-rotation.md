# [2002-8](../../../catalog/2002/2002-8.json) · First returns and the fixed-total law

**2026-12-29 · Candidate proof for three reversed blocks.** Take a uniform ordered composition of a fixed integer $n\ge3$ into positive integers $a,b,c$. Reorder the blocks as $C,B,A$ preserving the internal order. A cyclic permutation means one conjugate in $S_n$ to a translation of $\mathbb Z/n$, a transitive one has one orbit. The goal here is an exact formula for the entire cycle partition and quantitative asymptotics for both events. The first unresolved extension of this route is to find a comparable reduction for an arbitrary given order of $k$ blocks. I checked the English statement on p. 144 and both headings on p. 626, including Arnold's $n=11$ example. This argument was developed independently of the team draft. Literature comparisons follow separately.

## Reduction to a rotation

Index positions from 0. Write $x=a+b$, $y=b+c$, so $x+y=n+b$. On $[0,x+y)\cap\mathbb Z$ rotate by $+y$ modulo $x+y$. Its first return on $[0,n)$ is the requested operation from old to new positions.

* On $[0,a)$ the image is $[y,n)$.
* On $[a,x)$ the image is $[n,n+b)$, which returns to $[c,y)$ on the next step by subtracting $x$.
* On $[x,n)$ subtracting $x$ gives $[0,c)$.

If the convention is new to old, the inverse has the same partition. The rotation cycles are precisely the residue classes modulo $d=\gcd(x,y)$, since its step generates the multiples of $d$. All meet the return interval because $d\le x<n$. Taking first returns simply deletes the omitted entries in each cycle. Thus if $n=qd+r$, $0\le r<d$, the diagram consists of $r$ rows of length $q+1$ followed by $d-r$ rows of length $q$. It is transitive exactly for $d=1$ and cyclic exactly for $d\mid n$. Indeed all translation orbits have equal length, and for $d\mid n$ translation by $d$ realizes the required cycle type. No stronger conjugacy preserving the interval order is claimed.

## Exact count with no inversion

Let $\Phi(t)=\sum_{1\le j\le t}\varphi(j)$, taking $\varphi(1)=1$. For $1\le d<n$ set $M=\lfloor(n-1)/d\rfloor$. Then the number of compositions with exactly $d$ rows is
$$
 N_d(n)=\Phi(M)-\mathbf1_{d\mid n}\varphi(n/d),
$$
where a term with false indicator is omitted. Indeed the original triangle has $x,y<n$ and $x+y>n$, with inverse $a=n-y$, $b=x+y-n$, $c=n-x$. Dividing the coordinates by $d$ gives coprime pairs in $[1,M]^2$ with sum strictly greater than $n/d$. There are $2\Phi(M)-1$ coprime pairs in the square by grouping by maximum. Those with sum at most $M$ number $\Phi(M)-1$ by grouping by sum. Exactly when $d\mid n$ the excluded triangle also contains the diagonal of sum $M+1=n/d$, all of whose positive pairs fit in the square. This removes $\varphi(n/d)$ more pairs. For $d\ge n$ put $N_d(n)=0$.

Consequently transitive and cyclic counts are respectively
$$
 T(n)=\Phi(n)-2\varphi(n),\qquad
 C(n)=\sum_{q\mid n} \Phi(q)-2n+1 .
$$
The second identity sums $T(q)$ over divisors $q>1$ and uses $\sum_{q\mid n}\varphi(q)=n$ (partition the fractions $j/n$, $1\le j\le n$, by reduced denominator). At $n=11$ both counts are $42-20=22$. For primes the two events coincide. For $n=8$ they have sizes $14$ and $16$ among 21 triples.

## Uniform estimates

Write $B_n=\binom{n-1}2$ and $\kappa=1/\zeta(2)=6/\pi^2$. Counting coprime pairs in the square by inclusion-exclusion gives
$$
 2\Phi(M)-1=\sum_{j\le M}\mu(j)\lfloor M/j\rfloor^2
 =\kappa M^2+O(M\log(2M)).
$$
The error comes from summing $2M/j$ and bounding the omitted tail of $\sum \mu(j)/j^2$ by $1/M$, using absolute convergence to invert the zeta series. Since $|M-n/d|\le1$ and $\varphi(m)\le m$, uniformly for $1\le d<n$,
$$
 \left|N_d(n)/B_n-\kappa/d^2\right|\ll\frac{\log(2n/d)}{nd}.
$$
Summing and including the missing tail $d\ge n$ gives total variation $O(\log^2(2n)/n)$ for the row count versus the law $\kappa/d^2$. For normalized row lengths in $\ell^1$, the conditional distance to $d$ equal rows of mass $1/d$ is $2r(d-r)/(dn)\le d/(2n)$. The elementary square bound $N_d(n)\le(n/d)^2$ gives mean distance $O(\log(2n)/n)$. Coupling the row counts with their limiting law and using diameter two thus yields a Wasserstein-1 bound $O(\log^2(2n)/n)$ in this metric. The shapes converge even though the event of being exactly rectangular need not have a limiting probability.

For the arithmetic events,
$$
 T(n)/B_n=\kappa+O(\log(2n)/n),\qquad
 C(n)/B_n=\kappa\sigma_{-2}(n)+
 O\left(\frac1n\sum_{d\mid n}\frac{\log(2n/d)}d\right),
$$
where $\sigma_s(n)=\sum_{d\mid n}d^s$. The latter error is $O(\log^2(2n)/n)$ even using just the harmonic series. The lower limit is $\kappa$ along primes and the upper limit is one along factorials because every fixed divisor is eventually present. The nontransitive cyclic proportion has the corresponding extremes 0 and $1-\kappa$.

## A quantitative tail and the distinction between distribution and moments

For $1\le h\le n$, the same estimate summed for $h\le d<n$ yields
$$
 \Pr(D_n\ge h)=\kappa\sum_{d\ge h}d^{-2}+O\big(\log^2(2n/h)/n\big)
$$
for the row count $D_n$. The error is $o(1/h)$ whenever $h=o(n)$. In particular the probability is asymptotic to $\kappa/h$ when $h\to\infty$ in this range. Weighting the pointwise error by $d$ instead shows $\mathbb E D_n=\kappa\log n+O(1)$ since $\sum_{d\le n}\log(2n/d)=O(n)$ by integral comparison. Thus bounded-test convergence alone misses the first moment.

## Rare tall diagrams and a discrepancy in an earlier table

D. Baygoushev, [On geometry of Young diagrams for Arnold permutations](https://www.sch2.ru/images/Metod_materials/Baygushev_paper.pdf), p. 4, defines vertical asymmetry as height divided by longest row. Table 1 in Theorem 5, p. 8, lists $1/\zeta(2)$ for its asymptotic mean. I checked the actual table image and the definitions. The passage below Table 1 replaces the count law by its fixed-height asymptotic for unrestricted statistics. That replacement needs tail control, and fails here.

Put $L_n=\lceil n/D_n\rceil$. The corrected candidate is
$$
 \mathbb E(D_n/L_n)=
 \sum_{m\ge1}\frac{\Phi(m)}{m+1}\left(\frac1{m^2}-\frac1{(m+1)^2}\right)
 +O(\log(2n)/n).
$$
For $t\in(0,1]$, let $m=\lfloor1/t\rfloor$, $g(t)=t\Phi(m)/(m+1)$. At $t=d/n$ away from reciprocal integers this equals $N_d(n)d/(n\lceil n/d\rceil)$. At a reciprocal integer $t=1/m$ with $m>1$, the actual summand is $(\Phi(m)-2\varphi(m))/m^2$. Its distance from $g(1/m)$ is at most $3/m$, since $\Phi(m)\le m^2$ and $\varphi(m)\le m$. At $m=1$ the actual summand is zero and the same bound holds. Summing the error over divisors costs $O(\log(2n))$ before division by $n$.

On $(1/(m+1),1/m]$ we have $0\le g(t)\le 1$ and variation at most $1/m$. The jump to the next piece as $t$ decreases is at most $2/m$, by $\Phi(m+1)-\Phi(m)\le m+1$. Thus variation on $[1/n,1]$ is $O(\log(2n))$. The difference between the integral and right Riemann sum on this interval is bounded by variation divided by $n$, by estimating each mesh interval separately. The first mesh interval costs $O(1/n)$. Multiplication by $n^2/B_n=2+O(1/n)$ now gives the claimed formula on integrating each piece. The mean is driven by diagrams whose height is a positive fraction of $n$, each rare but with a proportionally large ratio.

For a short rational comparison, the first twelve $\Phi(m)$ are
$1,2,4,6,10,12,18,22,28,32,42,46$.
The corresponding terms of the series, multiplied by $10^4$ and rounded down, are
$3750,925,486,270,203,126,107,80,65,50,46,36$.
Their sum is $6144$, giving a lower bound $0.6144$. Yet $\zeta(2)>\sum_{j=1}^5j^{-2}+1/6>1.63$, so $1/\zeta(2)<0.614$. The two constants are distinct.

The other four entries in Baygoushev's column have the stated leading terms. Indeed $L_n=n/D_n+O(1)$ and $L_n/D_n=n/D_n^2+O(1)$, so the pointwise probability estimate yields means $\kappa\zeta(3)n+O(\log(2n))$ and $\kappa\zeta(4)n+O(\log(2n))$, respectively. Density $n/(D_nL_n)$ lies between $1-D_n/n$ and 1, hence its mean tends to one. The height estimate above proves the remaining entry.

## Moment refinements

For all $s>1$ the high moments satisfy
$$
 \frac{\mathbb E D_n^s}{n^{s-1}}
 =\frac{2\zeta(s)}{(s+1)\zeta(s+1)}
 +O_s\left(n^{1-s}+\frac1n\sum_{j=1}^n j^{1-s}\right).
$$
To see this write, for $1\le d\le n$,
$$
 N_d(n)=\Phi(\lfloor n/d\rfloor)
 -2\mathbf1_{d\mid n}\varphi(n/d)+\mathbf1_{d=n}.
$$
The last two terms contribute at most $(1+2\sum_{m\le n}m^{1-s})/n$ to the average $n^{-1}\sum_d (d/n)^s N_d(n)$. Expanding the first term gives
$$
 \sum_{m\le n}\varphi(m)\left[\frac1n\sum_{d\le n/m}(d/n)^s\right]
 =\sum_{m\le n}\varphi(m)\left[\frac{1}{(s+1)m^{s+1}}+O\left(\frac1{nm^s}\right)\right].
$$
This is monotone integral comparison on $[0,1/m]$, with a possible final partial mesh interval. The infinite main sum follows by $\sum_{d\mid j}\varphi(d)=j$ and absolute convergence. Its tail costs $O_s(n^{1-s})$. Multiplication by $n^2/B_n$ finishes the estimate. For example, $\operatorname{Var}(D_n)\sim 2\zeta(2)n/(3\zeta(3))$.

There is also an elementary second term at the logarithmic transition $s=1$. Let $\gamma$ denote Euler's constant. Then
$$
 \mathbb E D_n=\kappa(\log n+2\gamma-1/2)-\frac{\zeta'(2)}{\zeta(2)^2}+O(n^{-1/2}).
$$
For $\tau(m)$ the divisor count, splitting the pairs $ab\le X$ at $u=\lfloor\sqrt X\rfloor$ gives
$$
 \sum_{m\le X}\tau(m)=2\sum_{j\le u}\lfloor X/j\rfloor-u^2
 =X\log X+(2\gamma-1)X+O(\sqrt X).
$$
Here $\sum_{j\le u}1/j=\log u+\gamma+O(1/u)$ by summing the tail of the difference between the harmonic sum and the logarithmic integral. Partial summation gives
$$
 S(X)=\sum_{m\le X}m\tau(m)=\frac{X^2}2(\log X+2\gamma-1/2)+O(X^{3/2}).
$$
By inclusion-exclusion $\varphi(k)=\sum_{ja=k}\mu(j)a$, hence
$$
 \sum_{d\le n} d\Phi(\lfloor n/d\rfloor)=\sum_{j\le n}\mu(j)S(n/j).
$$
The errors total $O(n^{3/2})$. Extending the main series to infinity costs $O(n\log(2n))$ by absolute values, and $\sum \mu(j)\log j/j^2=\zeta'(2)/\zeta(2)^2$ by absolute differentiation. The exact count subtracts $2\sum_{d\mid n} d\varphi(n/d)$ and adds $n$, in total $O(n\tau(n))=O(n^{3/2})$ by pairing divisors. Division by $B_n$ gives the expansion.

## Prior results and verification boundaries

* I. Pak and A. Redlich, [Long cycles in abc-permutations](https://www.math.ucla.edu/~pak/papers/abc4.pdf), p. 1, Main Theorem and Lemma 1, give the transitive limit and its coprimality criterion. The [erratum](https://www.math.ucla.edu/~pak/papers/abcfix.pdf) addresses Lemma 2. No step above uses either version of that lemma.
* Baygoushev, linked above, Theorem 1, subsequent remark, Corollary 1 and Theorems 3–4, pp. 5–7, gives the residue-class cycles, fixed-height asymptotic and balanced lengths. His coprime triangle on p. 7 is precisely the one counted here. The return-map proof is a separate derivation. No priority claim is made for that device or for consequences of the triangle count.
* The limit form discussed by Baygoushev in §3.3 is an envelope of diagrams. The probability law above concerns the random list of ordered row masses, a different observable.
* The argument is a draft for independent review. I used Python for finite rational arithmetic in the comparison with Table 1. All necessary integers and bounds are displayed for hand verification. No numerical extrapolation enters the proof.

## Supplement · Sharper density estimate and arithmetic range

For the density $\lambda_n=n/(D_n L_n)$ one can strengthen convergence to
$$
 1-\mathbb E\lambda_n
 =\frac{\kappa\log n}{2n}
 +O\left(\frac{(\log n)^{2/3}(\log\log n)^{1/3}}n\right).
$$
Indeed put $\delta_d=\lceil n/d\rceil-n/d\in[0,1)$. Then the conditional density deficit at $D_n=d$ equals $d\delta_d/(n+d\delta_d)$, differing from $d\delta_d/n$ by at most $d^2/n^2$. Averaging this error costs $O(1/n)$ by the elementary square bound. Substituting the uniform pointwise estimate in the linear term incurs an additional $O(1/n)$ since $\sum_{d<n}\log(2n/d)=O(n)$. It remains to estimate
$$
 \frac\kappa n\sum_{d<n}\frac{\delta_d}{d},\qquad
 \delta_d=\frac12-\left(\left\{\frac{n-1}d\right\}-\frac12\right)-\frac1d.
$$
The shift by one accounts for the exact divisors as well. Apply Y. Suzuki, [On error term estimates à la Walfisz for mean values of arithmetic functions](https://arxiv.org/pdf/1811.02556v2), Theorem 1 (7), p. 3, with $v\equiv1$, $C=2$, the theorem's exponent $\kappa_{\rm Suzuki}=1$, $x=n-1$, $\theta=1/2$, $y=x\exp(-\sqrt{\log x})$. Conditions (V1)–(V3) are immediate from boundedness and zero prime differences, and (V) is the harmonic sum bound. This estimates the centered fractional parts with harmonic weights up to $y$ by the displayed logarithmic error before division by $n$. The rest costs $O(\sqrt{\log x})$ by a harmonic tail. The $1/d^2$ correction is summable. This supplement uses Suzuki's theorem as stated in the cited preprint.

By C. Sanna, [On the closure of the image of the generalized divisor function](https://iris.unito.it/retrieve/e27ce42c-20c8-2581-e053-d805fe0acbaa/closure.pdf), abstract and example following Theorem 1.1, the full set of subsequential limits of $C(n)/B_n$ is
$$
 \kappa\left([1,\pi^2/9]\cup[10/9,\pi^2/8]\cup[5/4,\pi^2/6]\right).
$$
Indeed Sanna gives the closure of the range of $\sigma_{-2}$, and every value $\sigma_{-2}(m)$ is itself a subsequential limit by multiplying $m$ by primes tending to infinity. The fixed-total error tends to zero. With cut points strictly inside the two gaps, the corresponding three bands have asymptotic frequencies $1/3,1/6,1/2$ over uniform integer totals by the same reference. This assertion uses cuts in the gaps to avoid assumptions about the direction of finite-size errors near endpoints.

For the continuous rotation antecedent see P. Arnoux, V. Berthé, Z. Masáková and E. Pelantová, [Sturm numbers and substitution invariance of 3iet words](https://emis.de/ft/4758), Integers 8 (2008), A14, §3 p. 5, where exactly this return map is recalled with credit to Katok and Stepin. The present proof restricts the construction to integer positions.
