# [2002-8](../../../catalog/2002/2002-8.json) · The rational subgroup visible in a limiting diagram

**29 December 2026 UTC · Candidate theorem, conditional only on the separate tightness estimate.** Fix any pattern on $k$ ordered positive blocks of uniform total $n$ (each composition of the fixed integer has equal weight). Use the old-to-new convention, the skew translation matrix $\Omega$ and the finite band encoding from [the collision proof](15-collisions.md). Write $r=\operatorname{rank}_{\mathbb R}\Omega$. Assume the total number of cycles is tight as $n\to\infty$. This hypothesis is supplied for rank $r\ge4$ without isolated blocks by the [separate band-count proof](13-cycle-tail.md) and for the three-run rank-two case by the elementary count. We make no claim of novelty. **First remaining problem:** identify the full law of the real row sizes beyond the rational subgroup described here.

Let $X_n$ be the sorted cycle lengths divided by $n$, padded by zeros. For a sequence of totals along which each divisibility test has stabilized, let $X$ be any weak subsequential limit in $\ell^1$. For a finite-mass partition $x$ let $L(x)$ denote the additive subgroup generated over $\mathbb Z$ by its positive row sizes. For every integer $d\ge1$,
$$
 \Pr\left(1/d\in L(X)\right)=
 \begin{cases}
 d^{1-r}\lim_n\mathbf1_{d\mid n},&\mathbf1\in\operatorname{im}_{\mathbb R}\Omega,\\
 d^{-r},&\mathbf1\notin\operatorname{im}_{\mathbb R}\Omega.
 \end{cases}
$$
The limit uses the specified sequence of totals. The event is Borel, a countable union of equalities involving finite integer combinations of coordinates. In particular the limiting partition laws cannot agree for even and odd totals whenever $\mathbf1$ belongs to the image. This includes every full-rank order with $k\ge4$, such as an even reversal. More strongly, convergence of the normalized law on any such sequence requires stabilization of all divisibility tests. No converse for the full diagram is asserted.

## Graph relations survive passage to the limit

Temporarily retain hidden band labels. There are $h$ bands of widths $m_i$ (the number of identical rows) and heights $q_i$ (the row lengths), $i=1,\ldots,h$. An edge of the directed band graph runs from the band on the left of a chain of gaps to that on the right. Its positive length $\ell_e$ counts gaps. The seam edge $e_0$ consists of the single gap at site 0. The real circulation space $V$ of this connected graph has dimension $s=k-h+1$. The outgoing sums define linear functions $q_i$ on $V$. Set $W=\{x\in V:x_{e_0}=0\}$; it is the circulation space with the seam deleted.

Tightness of $\sum_i m_i$ permits further extraction so the full labelled information (discrete graph, seam, and ordered widths, with real coordinates $q_i/n\in[0,1]$) converges in law. Indeed bounded widths leave finitely many discrete states, each with a compact box of heights. Fix any deterministic band labelling. In the limit write $y_i$ for the height fractions. Almost surely $\sum_i m_i y_i=1$. Repeating $y_i$ by their widths, sorting and padding with zeros gives the law of $X$, by continuity on each discrete state. The argument does not require that different bands have distinct limiting heights.

For each fixed state of positive limiting probability put $A=\sum_i m_iq_i$ and $E(x)=x_{e_0}$. The forms $A,E$ on $V$ are independent, since $E(\ell)=1$, $A(\ell)=n$ are feasible at arbitrarily large totals. For any fixed $u\in\mathbb Z^h$, let $B=\sum_i u_i q_i$. Then almost surely on this state
$$
 u\cdot y=0\quad\Longleftrightarrow\quad B|_W=0.
$$
If $B$ is proportional to $E$ then $B(\ell)/n\to0$. If $B$ belongs to the span of $E,A$ but is not proportional to $E$, its normalized value tends to a nonzero constant. Otherwise $E,A,B$ are independent on $V$. Count positive integral vectors $\ell$ with $E=1$, $A=n$, $|B|<\delta n$. There are at most $1+2\delta n$ choices for the integer $B(\ell)$. For each, choose $s-3$ independent edge coordinates freely in $[1,n]$; the rest are determined by linear algebra. Reconstruction has at most $O_k(\prod q_i)=O_k(n^h)$ choices by the chain encoding. Dividing by $\binom{n-1}{k-1}$ gives $O_k(\delta+1/n)$. Applying the open-set inequality for weak convergence to the fixed state and $|u\cdot y|<\delta$, then letting $\delta$ decrease to zero, excludes accidental relations. The states and integer vectors form a countable family.

## Congruences lift integrally

Let $b_i$ be the visit vector (numbers of visits to the blocks) of one cycle in band $i$, so $a=\sum_i m_i b_i$. For coefficients $u_i$ over $\mathbb Z$ or $\mathbb Z/d$ the following assertions are equivalent for the actual composition:
$$
 \Omega\sum_i u_i b_i=0
 \quad\Longleftrightarrow\quad
 \exists (P_i):\ P_{\operatorname{head}(e)}-P_{\operatorname{tail}(e)}
 = u_{\operatorname{tail}(e)}\quad(e\ne e_0).
$$
Mark the first site of every strip in band $i$ by $u_i$, all other sites by zero. Denote this function by $f$; it is invariant under the site permutation $T$. Put $F(x)=\sum_{0\le j<x}f(j)$. The value $F(Tx)-F(x)$ is constant on each input block because $T$ acts there by translation and preserves $f$. At its first site this difference is the marked output prefix minus the marked input prefix, exactly the corresponding entry on the left side. Thus the vanishing condition means $F$ is constant on site cycles. It takes a common value $P_i$ on all first sites in band $i$, and $P_i+u_i$ on other sites by horizontal summation. Crossing any chain gap except the seam therefore gives the potential equation, also for width one. Conversely a potential defines an invariant function by these two rules with the correct horizontal differences except at the seam. It differs from the indicated prefix sum only by a constant. This proves both implications.

Over the integers the potential condition is equivalent to $B|_W=0$. Indeed $B(x)=\sum_e u_{\operatorname{tail}(e)}x_e$. Annihilating the circulation space of the graph without the seam is exactly belonging to its incidence row space over the reals. Potentials with integral differences can be taken integral by subtracting a basepoint value in each connected component.

Every modular solution lifts to an integer relation with the same $u$ residues. Choose canonical representatives $0,\ldots,d-1$ for the potentials. For any tail all nonseam heads have equal residues and hence identical representatives. Take the common difference as the lifted $u$ for that tail. If there is no such outgoing edge, lift $u$ arbitrarily. This explains why ordinary real linear algebra suffices even for a composite modulus.

On a fixed limiting state the congruence $\Omega a\equiv0\pmod d$ is therefore a property of the state alone. It holds if and only if $m=(m_i)$ is congruent modulo $d$ to some integer relation $u\cdot y=0$. By $m\cdot y=1$, this is equivalent to $1/d\in L(X)$: take $(m-u)/d$ for the integer combination, or conversely $u=m-dv$ from $v\cdot y=1/d$. This equivalence is almost sure in the limit and proves that its probability is the limit of the finite congruence probabilities. There is no appeal to continuity of a rational-dependence test on the row space.

## The finite congruence probabilities

Write $z_i=\sum_{j\le i}a_j$, $z_0=0$. Vanishing translations over the reals or modulo $d$ mean that every block has equal starting prefix in both orders. Equivalently $z_{i-1}=z_j$ when $j$ precedes $i$ immediately in the output order, using $j=0$ for the first output block. This follows by passing from equal starts to equal ends, or conversely by induction in output order. These conditions are just identifications among prefix variables. Before imposing the total they have $k-r$ free classes, by dimension over the reals. The endpoint $z_k$ is identified with zero precisely when the sum vanishes on $\ker\Omega$, or equivalently $\mathbf1\in\operatorname{im}\Omega$ by skew symmetry. In this case there are $d^{k-r}$ solutions with prescribed total $n$ modulo $d$ when $d\mid n$, none otherwise. In the other case one free class is fixed by $z_k=n$, leaving $d^{k-r-1}$ solutions.

All $d^{k-1}$ residue lists satisfying the total constraint have asymptotically equal probability for uniform positive compositions. Indeed, choosing representatives in $[1,d]$ leaves a nonnegative composition of $(n-\sum\text{representatives})/d$, whose count is $n^{k-1}/((k-1)!d^{k-1})+O_{k,d}(n^{k-2})$. This proves the displayed law. If a divisibility test oscillates, extract two subsequences stabilizing all tests with opposite answers to that one and use tightness. Their limiting diagram laws differ, as claimed.

For even reversal the first row of $\Omega x$ is $\sum_i x_i-x_1$ and consecutive row differences are $x_i+x_{i+1}$. Vanishing forces alternation and then the total is zero by evenness, so $x_1=0$ and $\Omega$ has full rank. For this example the two limiting probabilities of $1/2\in L(X)$ are $0$ and $2^{1-k}$.

**Verification status.** This is a candidate argument extending the potential proof in [15-collisions](15-collisions.md), with the rank and tightness inputs separately audited. The [finite checker](../experiments/15-enumerate.py) is an independent test of combinatorial identities, not a proof of the passage to the limit.

## A second parity test from the sign

A useful alternative for orders without isolated blocks of rank at least four needs only the shortest-row estimate from the draft. Define $Q(x)=\sum_{i<j:\pi(i)>\pi(j)} x_ix_j$ on $\mathbb F_2^k$. If $Q$ vanishes on the kernel of $\Omega$ modulo two, the normalized diagram laws on even and odd totals cannot have a common subsequential limit. Indeed the sign of a block permutation is $(-1)^{Q(a)}=(-1)^{n-H}$ for $H$ cycles. The limiting difference of the expectations of $(-1)^H$ on even versus odd totals is
$$
 2^{1-k}\sum_{x\in\mathbb F_2^k}(-1)^{Q(x)}
$$
by the fixed-total residue count. Squaring the sum, substituting $x,x+y$ for the pair of summation variables, and using the polar form $x^t\Omega y$ shows the square equals $2^k\sum_{y\in\ker\Omega}(-1)^{Q(y)}$. This is nonzero precisely under the stated hypothesis, since the restriction to the kernel is linear. To see why sign information survives, truncate the diagram at $\lceil1/\eta\rceil$ rows and replace the count of positive rows by the sum of $\min(1,x_j/\eta)$ on these coordinates. The cosine of $\pi$ times this sum agrees with $(-1)^H$ except when the shortest row has normalized length below $\eta$, an event of probability $O_k(\eta)$. Hence any two common weak limits would force that difference to vanish.

For odd full reversals even where this sign test fails, [slot 13's multiplicity argument](13-gap-chains.md) proves stronger nonconvergence using the complementary-support obstruction. The [finite checker](../experiments/15-enumerate.py) tested the congruence criterion for both widths and signed coefficients on 63,090 permutations at moduli $2,3,4,6$.
