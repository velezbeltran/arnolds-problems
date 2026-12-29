# A uniform upper tail for the row count, 2026-12-29 UTC

[Arnold 2002-8](../../../catalog/2002/2002-8.json), English p. 144, comments p. 626. **Candidate partial theorem.** Fix $k\ge2$ and an arbitrary output order $\pi$ on $k$ blocks. Take an ordered positive composition $a$ of $n\ge k$ uniformly and preserve order within each block. Let $K$ be the number of site cycles, i.e. rows in the cycle partition.

If no block participates in zero inversions and $\pi$ is not a cyclic shift of the block list, then for all $B\ge1$
$$
 \Pr(K\ge B)\le C_k/B .
$$
Equivalently these assumptions exclude any block that stays fixed for every choice of lengths, and exclude pure rotations. They include every reversal of $k\ge3$ blocks. In particular $\mathbb E K=O_k(1+\log n)$ and the normalized row vectors are tight in the space of decreasing nonnegative summable sequences of sum one, with the $\ell^1$ metric. Neither conclusion here requires averaging over sizes. The first remaining obstacle to a full law is identifying the probabilities of bounded width lists and their rescaled heights.

## Initial reductions

If $T$ has a fixed point then some block has zero translation. Its translation is the sum of the lengths of blocks that crossed it from right to left minus the corresponding sum for left to right. Under the hypothesis every block has a nonzero linear form. On $\sum a_i=n$ each zero set is empty or has dimension $k-2$, yielding $O_k(n^{k-2})$ compositions by fixing free coordinates. Discard these, at cost $O_k(1/n)$, which suffices since $K\le n$.

Use the strip construction and reconstruction in [13-gap-chains](13-gap-chains.md). For a general order the chain ending before input block $h$ continues on its right to $D_h$ and on its left to $D_{\sigma(h-1)}$, where $\sigma$ is cyclic successor in the output order. The seam is the chain starting at the first output block and ending at the first input block, of length one. No connectedness assumption on the bipartite boundary graph is used below.

Build a directed multigraph with $r$ vertices, one for each band. Each of the $k$ chains gives an edge from the band on its left to the one on its right. Both incoming and outgoing lengths at band $i$ sum to its number $q_i$ of strips, so chain lengths give an integral circulation. This directed graph is connected in the undirected sense since walking around the original row encounters every band. With widths $m_i$ we have
$$
 K=\sum m_i,\qquad n=\sum_i m_i q_i,\qquad q_i\ge2.
$$
There are boundedly many choices depending on $k$ of graph and boundary combinatorics. After these, edge lengths and widths are specified, reconstruction costs at most $\prod q_i$ twists. More explicitly, a right-side circuit specifies the phases of leftmost sites of all strips by following $T$. The other boundary circuit of each band permits one phase shift modulo $q_i$. Within each strip there is only one horizontal order, and the chain gaps link consecutive strips. The seam marks the starting site of the horizontal cycle. Invalid reconstructions may be counted for an upper bound.

## Coordinates from simple directed circuits

Successively subtract a simple directed cycle with the minimum positive flow on its edges as coefficient. Such a cycle exists on every nonempty balanced support by following positive edges, and each step eliminates at least one edge. The selected incidence vectors are linearly independent because each has a coordinate positive in it and absent from all subsequent vectors. Their number is at most $k-r+1$, the dimension of the circulation space given by a spanning tree. There are only finitely many such lists for fixed $k$. The seam lies on exactly one selected cycle, with coefficient 1.

Call its vertex set $S_0$. For the remaining $D\le k-r$ cycles write $S_j$ for their vertex sets and $x_j\ge1$ for their coefficients. A simple directed cycle visits any vertex at most once, so
$$
 q_h=\mathbf1_{h\in S_0}+\sum_{j:h\in S_j}x_j,
 \qquad n=M_0+\sum_{j=1}^{D}M_j x_j,
 \qquad M_j=\sum_{h\in S_j}m_h .
$$
The $S_j$ for $j\ge1$ cover every vertex because $q_h\ge2$. In particular $D\ge1$. Below, fix the entire list of directed edges for each selected cycle, so its coefficients determine all edge lengths.

Consider a dyadic shell $V\le m_i=\max_h m_h<2V$ and fix the index $i$. It suffices to bound the probability of this shell by $O_k(1/V)$. Indeed $r\le k$, so $K\ge B$ requires $\max m_h\ge B/k$. We count compositions and divide by $\binom{n-1}{k-1}\asymp_k n^{k-1}$.

## Case I. Some free cycle avoids the widest band

Fix all widths except $m_i$. Choose a free cycle $P$ containing $i$ and a free cycle $J$ avoiding $i$ of largest weight $S=M_J$ among such cycles. Thus $S$ is independent of $m_i$, $1\le S\le 2kV$, and $L=M_P=m_i+\text{constant}\ge V$.

Let $A$ be the union of the free cycles avoiding $i$. For $h\in A$ we have $m_h\le S$ and $q_h\le n/m_h$. For $h\notin A$ every contributing free cycle also visits $i$, so $q_h\le1+q_i\le2n/V$. Thus, setting
$$
 R=\prod_{h\in A}m_h^{-1}\prod_{h\notin A,\ h\ne i}V^{-1},
$$
the twist count is at most $O_k(n^r R/V)$. We use two counts for the same remaining coefficients and $m_i$.

1. Fix $m_i$ and all free coefficients except $x_P,x_J$ (at most $n^{D-2}$ choices for these other coefficients). The equation $Lx_P+Sx_J=N$ has at most $1+n\gcd(L,S)/(VS)$ positive solutions, since $x_P\le n/V$ and the spacing is $S/\gcd(L,S)$. Summing over $m_i$ in its shell costs
$$
 \sum_{m_i}\gcd(L,S)\le\sum_{d\mid S}d(V/d+1)
 \le (1+2k)V\tau(S),
$$
where $\tau$ counts positive divisors. With the twist bound, normalization and $D+r\le k$, the probability contribution at these fixed other widths is at most
$$
 O_k\!\left(R\left(\frac1n+\frac{\tau(S)}{VS}\right)\right).
$$
2. Instead choose all free coefficients, with $x_P\le n/V$ and $x_J\le n/S$, at cost at most $n^D/(VS)$. The heights are then fixed. Area determines $m_i$ uniquely because $q_i>0$. The probability contribution is now at most $O_k(R n/(V^2 S))$.

The smaller bound is $O_k(R/(V\sqrt S))$, using $\min(1/n,n/(V^2S))\le1/(V\sqrt S)$ and $\tau(S)\le2\sqrt S$. For $W\le S<2W$ each width in $A$ contributes a harmonic sum up to $2W$, and every other unfixed width besides $m_i$ has at most $2V$ choices cancelling its factor $1/V$. The resulting dyadic series
$$
 V^{-1}\sum_{W=1,2,4,\ldots}(1+\log(2W))^k W^{-1/2}
$$
converges. This proves the required bound for Case I.

## Case II. Every free cycle visits the widest band

Every $q_h\le2n/V$, and each $x_j\le n/V$. Given the widths and $D-1$ coefficients, area determines the last. Hence for $D\ge2$ the normalized count is at most
$$
 O_k\!\left(\frac{V^r(n/V)^{D-1+r}}{n^{k-1}}\right)=O_k(V^{-1}).
$$
For $D=1$ and $r+1<k$ this is $O_k(1/n)$, also sufficient. Only $D=1$ and $r+1=k$ remains. The unique free cycle visits all vertices. Put $W=\sum m_i$, $U=\sum_{i\in S_0}m_i$. Then $n=x_1 W+U$.

If $S_0$ is proper, $0<U<W$. For fixed $W$ both $x_1$ and $U$ are determined. Splitting the two positive width sums gives $O_k(W^{r-2})$ choices. Heights are at most $2n/W$, so summing over $V\le W\le2kV$ gives $O_k(\sum W^{-2})=O_k(1/V)$ after normalization.

If $S_0$ also visits all vertices, both selected cycles are Hamiltonian directed circuits. Their union uses all $k=r+1$ edges, hence just one edge of each differs and the differing edges have the same endpoints. In passing horizontally from one band to the next the rightmost site of each strip goes to the first site of a strip in one prescribed successor band. The map between the two cyclic phase lists is a translation on each consecutive chain of gaps. There is only one chain for this passage, or two for the parallel edges. With two chains the two consecutive pieces must still form the same cyclic order, and the map is again a rotation of the entire phase list. This uses that all heights equal $x_1+1$. Consequently horizontal successor commutes with $T$ on the boundary sites as well as within strips. Commutation with an $n$-cycle forces $T$ to be its power, a rotation. Since $T$ takes input blocks in order onto output blocks and cannot cut a block internally, its output block order is a cyclic shift. This is excluded.

## Sharpness of assumptions and status

A block involved in no inversion contributes its full length as fixed points. That length tends to infinity in probability, since the probability of any one specified size is $O_k(1/n)$. For a nonidentity cyclic shift let $s$ be the total length of the moved prefix. Again $\Pr(s=t)=O_k(1/n)$ uniformly by counting splits on both sides. There are $\gcd(n,s)$ cycles. Along squarefree products $n$ of all primes up to a growing threshold, $\Pr(\gcd(n,s)\le B)\to0$ for fixed $B$. Indeed the residue count is at most $\sum_{d\mid n,d\le B}\varphi(n/d)\le B\varphi(n)$, and $n/\varphi(n)$ dominates the partial harmonic sum up to the threshold by the finite Euler product. Thus the classification of orders with a tight cycle count is exact. Tightness of the normalized row vector in the stated case follows because partitions with at most $B$ rows and mass one lie in a compact finite-dimensional simplex.

The elementary circuit argument was developed with slot 11. Slot 13's refinement uses the two area eliminations to avoid a logarithmic loss. Prior context is [Zorich, Lecture 11](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf), slides 33–35, which distinguish bands from individual cycles and discuss the cutoff model. No external asymptotic theorem is used. The uniform bound is a candidate proof pending independent checks and comparison with published fixed-total estimates. There is no claim of novelty.
