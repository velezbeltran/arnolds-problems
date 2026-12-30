# [1999-9](../../../catalog/1999/1999-9.json) · Review of the Lean statement

**29 December 2026.** This internal AI review compares [the formal theorems](../lean/Answer.lean) with [the printed question on p. 129](../../../book/arnolds-problems.pdf#page=144). Lean refutes the prediction of concentration at $1/n$ in the sampling model below. The problem also asks for a description of the fraction. The [manuscript](../paper.tex) proposes a more detailed answer to that part.

## What is sampled?

The [location table](../../../book/locations.csv) places 1999-8 and 1999-9 on scan page 144. They use positive integer generators with joint gcd one and nonnegative integer coefficients. The unsigned [comment on p. 616](../../../book/arnolds-problems.pdf#page=630) points to [M. B. Sevryuk’s joint comment starting on p. 614](../../../book/arnolds-problems.pdf#page=628). It supplies the two-generator motivation and discusses existence of the conductor.

Problem 1999-9 leaves the distribution of large vectors implicit. We adopt uniform sampling in dilations of a fixed region, following the nearby comment on 1999-10 and the manuscript. Other choices of probability law require separate justification.

* **Tuples.** [Tuples.lean](../lean/Tuples.lean) uses ordered $n$-tuples. Joint coprimality allows common factors in pairs. Repetitions and redundant generators are permitted. Removing a least generator for the proof preserves representability, the gcd condition and the count, even when the minimum occurs at several indices.
* **Counting.** The coefficients may all be zero. Each integer in $[0,K)$ is tested once for the existence of a representation. [Canonical.lean](../lean/Canonical.lean) proves that $K$ is the least threshold for representing all subsequent integers. For valid tuples of positive length it exists, and $K=0$ holds exactly when an entry equals one. The samples exclude this case.
* **Probability.** [Sampling.lean](../lean/Sampling.lean) takes the finite set of admissible tuples $b$ with $b/T\in D$. For $T>0$ the membership theorem identifies this set exactly. An event has probability equal to its cardinality divided by the sample size. This weights each tuple equally. Pooling all the counts and dividing by the sum of conductors would weight each tuple by $K$.
* **Regions.** The proof requires a bounded subset of the positive orthant with nonempty interior. [Domains.lean](../lean/Domains.lean) checks that boundedness, positive Lebesgue volume and zero volume of the boundary suffice in that orthant. Coordinates can approach zero. The scale $T$ is real and tends to infinity.

## How a finite inequality gives a probability statement

Let $d=n-1$, let $q$ be the smallest generator and write $w(x)$ for the cost of a vector of coefficients on the remaining $d$ generators. [Apery.lean](../lean/Apery.lean) chooses one representative of minimum cost per residue modulo $q$, breaking ties lexicographically. This gives a set $A$ of $q$ points closed under decreasing any coordinates. Write $W=\max_A w$, $S=\sum_A w$ and $N=\#(H\cap[0,K))$, where $H$ denotes the generated semigroup. The [conductor calculation](../lean/Conductor.lean) gives

$$
K+q=W+1,\qquad 2q(K-N)+q(q-1)=2S.
$$

For each $x\in A$, consider the last point of $A$ along each positive coordinate direction from $x$. Sum the differences between $W$ and the costs of these last points, counting all $d$ directions at every $x$. Call this total $E$. The [coordinate reflection identity](../lean/Fiber.lean) is

$$
E+(d+1)S=dqW.
$$

Set $C=10000d$ and $G=C^d(d+1)C$. [Balance.lean](../lean/Balance.lean) gives $qW\le GE$ for sufficiently large $q$. Two cases are essential.

1. If every step is small, [Hole.lean](../lean/Hole.lean) produces a missing point well below $W$. Otherwise two points beyond $W$ obtained by moving in different directions from the same interior point would yield a collision of representatives after cancellation.
2. If some step is large, [Small.lean](../lean/Small.lean) supplies a cheap direction. A suitable number of steps in that direction moves the cost away from both zero and the cost of the large step. This forces a deficit on at least one of the corresponding coordinate lines.

In both cases [Prefix.lean](../lean/Prefix.lean) uses paths of at most $d$ coordinate changes from low-cost points. Fixing the path position makes the map from the starting point to the visited point injective. This bounds the multiplicity by $d+1$. The integer arithmetic in [Gap.lean](../lean/Gap.lean) then gives

$$
\frac{N}{K}\ge \frac1{d+1}+\frac1{2G(d+1)}
\quad\text{if}\quad
q\ge C^d+(2Gd+1)^d+2.
$$

The constants are deliberately conservative. The hypothesis concerns the smallest generator. Large norm by itself does not suffice. For example, $(3,3k+1,3k+2)$ for $k\ge1$ has conductor $3k$ and represents only the $k$ multiples of three below it, counting zero. This illustrative calculation lies outside the certificate.

[Interior.lean](../lean/Interior.lean) fits a grid of side comparable to $T$ inside $TD$. All its entries are at least two. [Density.lean](../lean/Density.lean) bounds the number of tuples sharing a divisor by summing over possible divisors. At least $1/12$ of a sufficiently large such grid is primitive. This proves eventual nonemptiness and a lower bound of order $T^n$ on sample size. A fixed threshold on the smallest entry excludes at most a constant times $T^{n-1}$ tuples. Hence even the **closed** neighborhood of $1/n$ of radius half the displayed gap has probability tending to zero.

## Triple bounds and remaining claims

The [finite triple inequality](../lean/TripleLarge.lean) is $8K\le18N+b_1+b_2+b_3-1$. Its boundary term matters. The [example tests](../lean/Checks.lean) include $F(5,8,9)=5/13<4/9$. For triples whose largest and smallest entries have bounded ratio, the boundary error tends uniformly to zero as the minimum grows. For sampling, first discard tuples with a coordinate below $\eta T$, for any fixed $\eta>0$. The remaining triples have bounded ratios. The discarded proportion can be made arbitrarily small by taking $\eta$ small.

The [two explicit families](../lean/Family.lean) show that both extreme limits occur along growing comparable triples. These examples and the probability bounds do not establish convergence in distribution, positive probability near either endpoint or attainment of every intermediate value. The manuscript’s random lattice law, absolute continuity and endpoint asymptotics require separate review. The [earlier manuscript assessment](00-verdict.md) discusses the literature and priority.

## Verification

A separate AI review checked the statement against the scan and instantiated the probability result on $(1,2)^n$ for every $n\ge3$. The [verification script](../lean/verify.sh) guards the axiom dependencies of 27 theorems and exports their proof terms with their dependencies. Lean’s kernel and all five additional checkers accepted the export. A fresh project using the pinned dependencies produced an identical export. These checks establish the formal statements under Lean’s standard axioms. They do not establish historical priority or replace human review.
