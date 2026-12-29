# 2002-8. Transitive compositions in prescribed residue classes

29 December 2026 UTC. Candidate extension for [the fixed-total question](../../../catalog/2002/2002-8.json), pp. 144, 626. This supplements the parity argument in [the manuscript](../paper.tex), §8. It is outside the frozen manuscript pending review. I give a full-dimensional residue argument, with an implication for the ordinary averages of the exact-total probabilities. It does not estimate the unsmoothed probability at a specified large integer.

## Target

Fix an irreducible order on $k\ge2$ labels and a modulus $m\ge2$. Keep the sampling and inversion matrix $\Omega$ of the manuscript. Suppose the fraction of transitive compositions among positive input lengths of total less than $X$ tends to $\alpha$. For example this is the full-dimensional input used in §8 for full reversals. For an arbitrary order one may formulate the result on any subsequence with convergent cutoff fraction, without assuming that this limit is known.

Define $S_m$ as the orbit of the first unit vector under the group generated modulo $m$ by
\[
 U_i=I+e_i e_i^{\mathsf T}\Omega .
\]
Then for any bounded Jordan-measurable region $J$ in the positive orthant, the proposed count of transitive integer inputs in $XJ$ congruent to $v$ modulo $m$, divided by $X^k$, tends to
\[
 \alpha\,\operatorname{vol}(J)\,\frac{\mathbf1_{v\in S_m}}{|S_m|}.
\]
For odd prime $p$, $S_p$ is exactly the complement of $\ker\Omega$ modulo $p$. $S_2$ is given by the finite orbit, particularly the weight-one and weight-two vectors for full reversals. Modulo any prime power one takes all lifts of the prime orbit, and distinct primes are independent.

## From cone ergodicity to angular constancy

Use the state and induction definitions of §8, but take the unsmoothed measure $X^{-k}\sum_a\delta_{a/X}$ restricted to transitive inputs in the prescribed residue at each state. Joint vague subsequential limits have densities $f_{\pi,v}$ between $0$ and $m^{-k}$ by grid domination. Include all simultaneous relabellings, so the densities transform by the corresponding permutations of coordinates and residues. On every Rauzy inverse branch $B$ from an initial state $\pi$ to a terminal state $\pi'$ the density equation is
\[
 f_{\pi,Bv}(Bx)=f_{\pi',v}(x).
\]
This follows by testing inside the open cone of the branch, where the first-return bijection on integral vectors preserves transitivity and the branch inverse has determinant one.

We use the **unnormalized** induction on the positive cone. [Miernowski and Nogueira, Exactness of the Euclidean algorithm and of the Rauzy induction, Theorem 6.3, p. 14](https://arxiv.org/pdf/1104.3980) state its Lebesgue ergodicity on the reduced class. The sorted list of all densities at $x$ is invariant and unaffected by relabelling, so is constant almost everywhere. In particular all density values belong to a fixed finite set off a null set. For each $c>0$ the function
\[
 D_c(\pi,x)=\sum_v |f_{\pi,v}(cx)-f_{\pi,v}(x)|^2
\]
is likewise invariant and unaffected by relabelling, hence equals a constant almost everywhere. As a function of $c$ this constant is continuous, by integrating over a compact box of positive volume and using continuity of dilation in local $L^2$ (approximate by continuous functions on a slightly larger compact set). It takes values in a fixed finite set and vanishes at one. Thus it vanishes identically. Fubini in $(x,c)$ and polar coordinates now imply that each density is a function of direction alone almost everywhere.

As in the proof of Lemma 8.2 of the manuscript, existence of a positive loop matrix and recurrence imply constancy for each residue separately by the projective cylinder variance argument. This only uses that all matrices permute the finite set of residues. Recurrence is [Viana, Theorem 4.1 and Lemma 4.16](https://w3.impa.br/~viana/out/ietf.pdf). The loop construction for arbitrary orders is below.

## Loop matrices and reachability

For a labelled state the two elementary moves rotate the suffix after the winner in the losing row. They are invertible as moves on the finite set of irreducible states, since repeating the same kind of win rotates this suffix all the way back. Irreducibility persists, as a proper prefix agreeing in the two rows would have to avoid the winner, where both prefixes are unchanged. Every reachable state therefore has a return path.

Every label can be made a right endpoint. Let $E$ be the set of labels ever appearing at the right end of either row from the initial state. If a label is a right endpoint, every letter after that label in the opposite row lies in $E$ by repeated wins. Thus each move rearranges only a terminal segment of $E$-letters. The longest such terminal segment in either row keeps the same set of letters along paths. At any state where label $i$ is an endpoint, it belongs to that terminal segment in both rows. Consequently the two initial segments of terminal $E$-letters both have set $E$. Irreducibility forces $E$ to be the entire alphabet.

For one move with inverse length matrix $B=I+e_w e_l^{\mathsf T}$, the next skew matrix is $\Omega'=B^{\mathsf T}\Omega B$. Indeed when the top wins, the final bottom loser moves immediately after the winner, crossing exactly the labels between them, which are precisely those contributing $-1$ in the winner row. Hence adding the winner row to the loser row and making the skew column change gives the new matrix. For a bottom win, interchange rows and negate the skew matrix. This gives the same rule along a path by composition.

For label $i$, choose a path with product $B$ to its first appearance as endpoint. Then $Be_i=e_i$ as the label has never lost. A complete cycle of wins of $i$ at that state has inverse matrix $L=I\pm e_i e_i^{\mathsf T}\Omega'$ since the opposite suffix is exactly its inversion neighborhood. For a returning path $R$, both $BLR$ and $BR$ are loop matrices. Their quotient $BLB^{-1}$ equals $U_i$ or its inverse. This proves the loop group contains the generators. In particular a strictly positive loop matrix exists. Indeed the product monoid of loops consists of nonnegative matrices with diagonal at least one. Its real linear span contains inverses by Cayley–Hamilton, hence contains $U_i$ and all their products. For each inversion $ij$ some loop has a positive $(i,j)$ entry, since $U_i$ has nonzero entry there. Multiplying these loops keeps all those entries positive. The inversion graph is connected by irreducibility, hence raising the result to the power $k$ gives a positive matrix.

All unit vectors belong to one orbit, since adjacent basis vectors for an inversion are connected via $e_i+e_j$ using powers of the two generators. Under a move the new transvections conjugate back into the old group, because $Be_j=e_j$ except $Be_l=e_l+e_w$, itself in the unit-vector orbit. In detail all $U_i$ preserve the skew form by direct multiplication, so transvection along an orbit vector is a conjugate of a generator. The same statement holds when deleting an unused label and including vectors with a zero in that position, by the principal submatrix formula.

Any transitive integral input reduces by the same first-return procedure to a one-site input. At a tie choose either winner, shorten it to zero, then remove it. The disjoint deleted interval still returns immediately, and the new pattern of positive blocks must be irreducible by transitivity. Each step decreases the total. At a single positive label only one site is possible. Lifting the unit vector backwards using the preceding conjugation shows that every transitive input belongs to $S_m$. Since the limiting densities are constant and invariant under loops, they agree on $S_m$ and vanish outside. Their sum is $\alpha$ by the cutoff hypothesis on the unit simplex. This proves the assertion for the full subsequence because every further extracted limit agrees. Grid domination handles boundaries.

## Local orbit calculation

Over a field of odd prime order, a coordinate $i$ can be set arbitrarily when $(\Omega x)_i\ne0$ by taking powers of $U_i$. Call such a coordinate available. For $x$ outside the radical choose a representative with minimal support. No supported coordinate is then available.

An available exterior vertex $j$ has exactly one supported neighbor. It has at least one by availability. If there were two, set its value to $c\ne0$, clear the first neighbor, then clear the second. Before clearing the second, its translation is a nonconstant affine function of $c$ since the first clearing simply removes the original value at the first neighbor. At most one $c$ is excluded, leaving a choice over an odd field. The resulting support is smaller. Moreover the unique supported neighbor $i$ of $j$ is isolated within the support. Otherwise after activating $j$ and clearing $i$, the other supported neighbor of $i$ becomes available, a contradiction. One can change $x_i$ to **any** other nonzero value without changing support by activating $j$, setting $i$, and clearing $j$ again.

If another supported vertex exists, take a shortest path from $i$ to the remaining support in the connected graph. At distance two the intermediate vertex could be made available by the preceding change of $x_i$, contrary to its having two supported neighbors. At distance greater than two the next vertex has only $i$ as supported neighbor, hence is available. Move the support there by activating it and clearing $i$, obtaining a new minimal representative whose moved vertex has an available exterior neighbor (the old $i$). Its distance to the remaining support has decreased. Repetition yields the same contradiction. Thus minimal support has size one, with any nonzero scalar available. This proves the odd prime claim. At two the definition suffices.

At $p^a$, $a\ge2$, it suffices inductively to lift from $e_i$ modulo $p^{a-1}$ to any vector in its fiber. The directions $v$ in the orbit of basis vectors with $v^{\mathsf T}\Omega e_i\ne0$ modulo $p$ span the full vector space. Neighbors of $i$ supply their unit vectors, and $e_i+e_j$ for a neighbor supplies the missing direction $e_i$. For a vertex farther away use the successive sums of basis vectors along a shortest path out of $i$, omitting $i$. These sums are orbit vectors by adding one next neighbor at a time, since a shortest path has no chords. Only the first vertex of the sum is adjacent to $i$, so each sum pairs nontrivially. Successive differences supply all remaining directions. Conjugated transvections along these integer vectors raised to multiples of $p^{a-1}$ therefore supply all corrections in the fiber, independently modulo $p^a$. A group element taking any prescribed lower-level orbit vector to $e_i$ transfers the conclusion to that fiber. Finally the Chinese remainder theorem isolates each prime-power component by exponents of the generators, since $U_i^t=I+t e_i e_i^{\mathsf T}\Omega$ for every integer $t$.

## Consequences and limits

If the full cutoff fraction tends to $\alpha$, partial summation with $B_k(n)=\binom{n-1}{k-1}$ gives
\[
 \lim_{X\to\infty} X^{-1}\sum_{\substack{n\le X\\ n\equiv a\bmod m}}T_n
 =\alpha\frac{\#\{v\in S_m:\sum_i v_i=a\bmod m\}}{|S_m|}.
\]
Indeed the weighted cumulative count up to $X$ is the displayed constant times $X^k/k!+o(X^k)$ with the error understood additively, and division by $B_k(n)$ contributes the endpoint and integral terms in proportions $1/k$ and $(k-1)/k$. For the reversal at two this gives the ordinary Cesàro version of the signed transitive law of §8, and the same divisor-lift proof there works for the cyclic law. For odd primes with $\mathbf1$ in the image and rank $r$ modulo $p$, the fraction in the zero class is $(p^{k-1}-p^{k-r})/(p^k-p^{k-r})$, strictly below $1/p$. Thus positive $\alpha$ obstructs convergence for those orders. This gives averaged statements only. I do not obtain the distribution on a fixed residue-stabilized sequence, or a pointwise asymptotic for the individual transitive probabilities.
