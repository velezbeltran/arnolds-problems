# [2002-8](../../../catalog/2002/2002-8.json) · Forced and exceptional coincidences

**29 December 2026 UTC · Candidate partial proof.** Fix any nonidentity order of $k$ blocks. Sample a positive ordered composition $a$ of $n$ uniformly. Preserve internal order. Let $T$ map old sites to new ones, and let $H$ count its cycles. For a cycle with visit vector $b$ (counts by input block), call $\Omega b$ its translation vector on the marked subset, where
$$
 \Omega_{ij}=\mathbf1_{\pi(j)<\pi(i)}-\mathbf1_{j<i}
$$
and $\pi(i)$ is the output position of block $i$. The claim is that the probability of two cycles of equal length with **different translation vectors** is $O_k(n^{-1}(1+\log n)^k)$, with no restriction on those lengths. The first remaining step for a complete cycle law is to count the generic configurations rather than these exceptional ones.

This develops the gap-chain construction independently suggested by slots 13 and 15, using the streamlined fixed-width summation in [slot 13’s reversal proof](13-gap-chains.md). The distinction between forced and exceptional equalities is necessary for orders with nontrivial kernel. For geometric context see [Zorich, Lecture 11, PDF pp. 33–35](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf), on bands and cumulative statistics. The proof here is discrete at each fixed total.

## Data and their dimension

Index sites modulo $n$ in input order starting at zero. Let $X$ be the set of $k$ input block starts and $Y=TX$ the output starts. Regard a site $x$ also as the gap just before it. Follow $T$ on gaps except at $X$, where there is no outgoing edge. The result consists of directed cycles and $k$ chains, starting at $Y$ and ending at $X$. Let $\ell_e$ be the number of gaps on chain $e$. The seam 0 belongs to both $X,Y$, giving a distinguished chain $e_0$ of length 1.

Cut at every chain gap. The strips of sites are permuted by translation since the uncut gaps, exactly those on directed cycles, are permuted with their two adjacent sites. Each strip lies within a block. Call a cycle of strips a band. For band $i$ let $m_i$ be its common strip width, $q_i$ the number of strips. Then $\sum_i m_i q_i=n$. This band consists of $m_i$ cycles of identical visit type $b_i$ and length $q_i$, one cycle per offset. Let $r$ count bands.

Each chain $e$ has one band on each side throughout, since at every nonterminal gap the two adjacent sites move together. Draw an edge from the band on the left to the band on the right, allowing loops. The resulting directed graph $G$ on $r$ vertices is strongly connected by horizontal traversal of the whole circle. At each vertex $i$, both the outgoing and incoming totals of $\ell$ equal $q_i$, counting the ends and starts of its strips. Hence $\ell$ belongs to the circulation space $V$ of dimension $k-r+1$. Indeed the signed incidence matrix has rank $r-1$ by connectedness, as seen by computing the kernel of its transpose.

There are boundedly many choices of graph, names of input and output cuts, and cyclic chain orders on both boundaries of each band. Each boundary is a single circuit, since its sites have the extreme left or right offset in the band. Record the orders in which the chains occur under $T$ there. Given such combinatorial data, widths and lengths, at most $\prod_i q_i$ compositions can occur. Number strips in band $i$ by phase modulo $q_i$ advancing by one under $T$. Fix phase zero at a chosen start of its left boundary circuit. Its chain lengths determine the phases of all left endpoints. Its right boundary has a single free offset modulo $q_i$ from which all other phases follow. Now each chain gap joins a specified right endpoint to a specified left endpoint. Together with successors inside each strip this determines the horizontal successor on all sites. If that successor is one cycle, starting just after the seam recovers the original site numbering and the labelled terminal gaps recover $a$. Invalid encodings can be discarded.

## Why forced coincidences preserve translations

Write $q_i(x)$ for the sum over edges leaving $i$ applied to $x\in V$. Suppose $q_i=q_j$ identically on $V$. Set $u=e_i-e_j$ in vertex coordinates. The vector assigning $u_{\rm tail}$ to every directed edge annihilates all circulations, so belongs to the row space of the signed incidence matrix. There is a potential $P$ on bands with
$$
 P_{\rm head}-P_{\rm tail}=u_{\rm tail}
$$
on every edge. Mark the first site of each strip in band $i$ with $+1$, in band $j$ with $-1$, other sites with 0, giving a signed function $f$. Its total is zero. On each strip of band $v$ put $F=P_v$ on the first site and $F=P_v+u_v$ on all others. Then
$$
 F(Tx)=F(x),\qquad F(x+1)-F(x)=f(x).
$$
The first assertion holds by offset preservation. The second holds inside each strip by definition and across every chain gap by the potential equation, including width one.

At an input start $x_s$ the signed prefix sum of $f$ equals $F(x_s)-F(0)$. At its image $Tx_s$ the same sum in output order equals $F(Tx_s)-F(0)$, because $T$ preserves the marks. The difference of these two prefix sums is exactly $(\Omega(b_i-b_j))_s$. It vanishes for every $s$. Thus equal lengths with distinct translation vectors require a **nonidentical** linear equation $q_i=q_j$ on $V$.

For example, with output order $231$ and lengths $(2,1,1)$ the two 2-cycles have visit vectors $(1,1,0)$ and $(1,0,1)$ but their translation vectors coincide. Merging these notions for arbitrary orders would be an error.

## Exceptional count

Fix the combinatorial data and a pair for which $q_i=q_j$ is nonidentical on $V$. On $V$ impose this equality and $\ell_{e_0}=1$. If feasible they are independent, leaving affine dimension $D=k-r-1$. Consider the resulting closed polyhedron of nonnegative lengths.

If it is bounded then all lengths and heights are bounded in terms of $k$ alone, by finiteness of the combinatorial data. The area equation determines one width given the others, so there are $O_k(n^{r-1})=O_k(n^{k-2})$ encodings. If unbounded it has a nonzero nonnegative recession direction $v$ satisfying the corresponding homogeneous equalities. For example normalize a sequence of unbounded norm and pass to a limit on the unit sphere. For any fixed positive widths $m$, the linear form $\sum m_i q_i(v)$ is positive since every edge contributes positively at its tail. Imposing area $n$ therefore leaves dimension $D-1$. Each length lies in $[1,n]$, giving at most $O_k(n^{D-1})$ integer choices by projection to independent coordinates. Multiply by the reconstruction bound
$$
 \prod_i q_i\le n^r/\prod_i m_i
$$
and sum over $1\le m_i\le n$. The result is $O_k(n^{k-2}(1+\log n)^r)$ encodings. Summing over pairs and discrete data, then dividing by $\binom{n-1}{k-1}$, proves the claim.

## A sharper estimate for the cyclic event

Put $s=\operatorname{rank}(q:V\to\mathbb R^r)$. Suppose all bands have the same length $Q$, necessarily a divisor of $n$ greater than 1 since a nonidentity order moves at least one site. If two translation vectors differ, $s\ge2$ by the forced-coincidence argument and the presence of a nonzero constant height vector. To prescribe $q_i=Q$ for all $i$ first leaves dimension $k-r+1-s$. The seam gives one further independent constraint. To see this, split each vertex into outgoing and incoming copies, with an edge connecting the copies at its tail and head. All incident sums must equal $Q$. If the seam edge were a bridge then summing the signed incidence equations over one side after its deletion would make its length a multiple of $Q$, impossible. Otherwise its edge lies on an even cycle in this bipartite graph, allowing an alternating signed perturbation preserving all incident sums while changing its length.

There are $O_k(Q^{k-r-s})$ length choices because each length is at most $Q$, and feasible data require $k-r-s\ge0$. Widths totaling $n/Q$ admit $O_k((n/Q)^{r-1})$ choices. Twists cost $Q^r$. Hence the total for one divisor is $O_k(n^{r-1}Q^{k-r-s+1})$, which sums to $O_k(n^{k-s}(1+\log n))$ using $k-r-s+1\ge1$ and $\sum_{h\le n}1/h\le1+\log n$.

Write $g(a)=\gcd_i |(\Omega a)_i|$, nonzero since a positive nonidentity order moves letters. Each marked cycle of length $Q>1$ gives a primitive translation vector: on its $Q$ ordered ranks the bounded permutation is a single cycle with shifts $(\Omega b)_i$ on occupied blocks. A common divisor greater than one would preserve more than one residue class. Thus if all lengths equal and all translation vectors agree then $\Omega a=H\Omega b$ implies $g(a)=H$. Conversely $H=g(a)$ and $H\mid n$ force exactly one cycle per residue class and all classes have equal size. Therefore the cyclic probability equals
$$
 \Pr(H=g(a),\ H\mid n)+O_k((1+\log n)/n).
$$
If $\ker\Omega\cap\{x:\sum x_i=0\}=0$, equal translation vectors of equal-size cycles imply equal visit vectors, hence $a=Hb$. Then $b$ is a positive transitive composition, with all visits positive because $a$ is. Writing $B(m)=\binom{m-1}{k-1}$ and $T_m$ for transitive probability, this gives
$$
 C_n=\sum_{d\mid n,\ n/d\ge k}\frac{B(n/d)}{B(n)}T_{n/d}
       +O_k((1+\log n)/n).
$$
The sum counts disjoint lifts, each with $d$ cycles. In particular it covers every reversal, since successive row differences of $\Omega x$ are $x_i+x_{i+1}$; for an alternating vector the first row is $\sum x_i-x_1$, which forces $x_1=0$ when both totals vanish.

The graph proof uses no computational assumption. Numerical stress tests, including orders with forced coincidences, are documented separately in the [audit](../proofs/15-permutation-audit.md).

## Layer counts in the presence of a kernel

Let $d=\dim(\ker\Omega\cap\mathbf1^\perp)$, $r_0=k-1-d$. Then $r_0\ge1$ for a nonidentity pattern because skew symmetry gives rank at least two. For every $h\mid n$ write $q=n/h$. The count of $H=g(a)=h$ can be reduced to correlations of transitive inputs of size $q$.

Write $S_i=a_1+\cdots+a_i$, $S_0=0$, $z_i=S_i\bmod h$ in $[0,h)$ so $z_0=z_k=0$. The condition $h\mid g(a)$ says that the prefix sum immediately before block $i$ agrees modulo $h$ in input and output orders. Equivalently $z_{i-1}=z_j$ whenever $j$ immediately precedes $i$ in output, taking $j=0$ before its first block. Indeed equal starts give equal ends for each block, so an output predecessor's end must be the successor's start. Conversely induction in output order gives equality of every start. These equations simply identify variables. Their number of free classes is $d$, since the same argument over the reals with total zero parametrizes $\ker\Omega\cap\mathbf1^\perp$ by free prefixes. Hence there are exactly $h^d$ residue lists before imposing positivity.

Put $B_i=\lfloor S_i/h\rfloor$, $b_i=B_i-B_{i-1}$. Given a residue list and a weak composition $b$ of $q$, reconstruct $a_i=hb_i+z_i-z_{i-1}$, rejecting any nonpositive entry. The restriction to the sites congruent to $j$ modulo $h$ has block prefix lengths
$$
 B_i+\mathbf1_{z_i>j},\qquad 0\le j<h .
$$
This follows by counting such sites strictly below each $S_i$. Their ordered ranks transform by the same block order with these new lengths, because each site remains in its residue class and each block preserves internal order. The final layer $j=h-1$ has lengths $b$. Count the pair exactly when every one of the $h$ layers gives a single cycle. Then $H=h$ and $g(a)=h$, the latter because $h\mid g(a)$ and $g(a)\le H$ by the residue-class obstruction. Conversely every input with $H=g(a)=h$ passes the test, so this is an exact finite count with no multiplicity.

For $k\ge3$, this gives
$$
 \sum_{h\mid n} h^{1-k}T_{n/h}-O_k(\tau(n)/n)
 \le C_n\le
 \sum_{h\mid n} h^{-r_0} T_{n/h}+
 O_k\left(\frac{1+\log n+\tau(n)}n\right),
$$
setting $T_q=0$ for $q<k$. The lower bound uses zero residues and positive $b$. The upper bound uses all $h^d$ lists but tests only the last layer, with at most $O_k(q^{k-2})$ additional weak compositions since a zero entry must occur. For $B(q)=\binom{q-1}{k-1}$, zero for small $q$, the polynomial estimate $B(q)=q^{k-1}/(k-1)!+O_k(q^{k-2})$ gives a total error per divisor at most $O_k(h^{1-r_0}/n)$ after division by $B(n)$. Add the preceding cyclic exception bound. Since $r_0\ge1$, the displayed error follows.

One cannot merely count the last layer as an equivalence. With output $25143$ the vectors $(1,2,2,2,1)$ and $(1,1,3,1,2)$ have identical translations $(3,-1,3,-1,-5)$ but cycle diagrams $(8)$ and $(4,4)$ respectively. Their sum $(2,3,5,3,3)$ has these as residue layers for $h=2$, giving $(8,4,4)$. Reflecting both orders gives output $32514$ and lengths $(3,3,5,3,2)$, with the transitive layer now last but the same nonrectangular diagram.
