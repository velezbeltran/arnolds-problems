# [2002-8](../../../catalog/2002/2002-8.json) · Independent permutation audit

**29 December 2026 · Candidate proof and finite checks.** For a fixed nonidentity order of $k\ge3$ blocks, draw a uniform ordered composition of $n$ into $k$ positive lengths. Preserve internal order. Write $T_n$ for the probability of a single cycle and $C_n$ for the probability of conjugacy in $S_n$ to some translation modulo $n$. The claim below bounds their oscillations. The first unresolved step for an arbitrary irreducible order is to determine the individual fixed-total laws. The argument does not assume that primitive rectangular diagrams are transitive.

## A constraint for any nonidentity order

Let $B_n=\binom{n-1}{k-1}$. Multiplying every length of a composition of $m$ by $d$ sends each position $di+j$ to $d\sigma(i)+j$, $0\le j<d$, using positions starting at zero. Indeed, each original letter is replaced by a run of $d$ letters in its original order, in both the input and output. This gives $d$ equal-length cycles if $\sigma$ is transitive. The lift is injective for fixed $d$, and lifts of transitive inputs for different $d$ are disjoint by their numbers of cycles. Any translation has only equal-length cycles, and conversely $d$ cycles of common length $n/d$ have the cycle type of translation by $d$. Hence
$$
 C_n \ge \sum_{d\mid n,\ n/d\ge k} \frac{B_{n/d}}{B_n}T_{n/d}.
$$
A prime total forces $C_n=T_n$, since the only other rectangular diagram is that of the identity. A nonidentity block order with positive lengths inverts at least one pair of distinct letters, ruling out the identity.

For $n=m!$, retain the terms $1\le d\le D$ for any fixed $D$. Each ratio tends to $d^{1-k}$, so taking lower limits along factorials and then letting $D$ increase gives $\limsup C_n\ge\zeta(k-1)\liminf T_n$. Primes give $\liminf C_n\le\limsup T_n$. Consequently, writing $\operatorname{osc}$ for limsup minus liminf,
$$
 \operatorname{osc}(C)+\zeta(k-1)\operatorname{osc}(T)
 \ge (\zeta(k-1)-1)\limsup T_n .
$$
Positive limsup of transitive probability forces one or both probabilities to oscillate. In particular, a positive lower bound along a subsequence of weighted cumulative transitive proportions suffices, by splitting each average into a fixed initial segment and its tail. If $T_n\to t>0$, then $\liminf C_n=t$ by the prime case and $C_n\ge T_n$, and $\limsup C_n\ge\zeta(k-1)t$.

The lift inequality can be strict. Reverse four unit blocks to get two 2-cycles with primitive lengths. More generally, reversing $(a,b,b,a)$ swaps the outer two and the inner two blocks, with every cycle of length two even for coprime $a,b$. Reversing $(1,1,1,1,4)$ gives two 4-cycles. Neither example by itself implies a nonvanishing asymptotic error.

## Exhaustive check of actual permutations

I wrote [15-enumerate.py](../experiments/15-enumerate.py) before comparing with team drafts. Run `python3 work/2002-8/experiments/15-enumerate.py` from the repository root, without optimization. Standard library only, deterministic, one process. The program concatenates the actual old labels in the required order, inverts this word to obtain old-to-new positions and walks every orbit. For cyclicity it compares the result to the diagrams of all $n$ explicit translations. Reading the word as the permutation instead would give its inverse with the same diagram.

I checked the [English statement, p. 144](../../../book/arnolds-problems.pdf#page=159) and [comment, p. 626](../../../book/arnolds-problems.pdf#page=640). For a reversed triple the literal rotation interpretation fails for every choice, since the displacements on the first two blocks differ by $a+b\in(0,n)$. Arnold's count at $n=11$ and [Zorich, Lecture 11, PDF pp. 12–14](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf#page=12) support the conjugacy interpretation.

For the 341,376 triples with $3\le n\le128$ the program checked the complete predicted partition with $d=\gcd(a+b,b+c)$ rows and row lengths differing by at most one. It also checked cyclicity iff $d\mid n$ iff $d=\gcd(a,b,c)$, and transitivity iff $d=1$. For $1\le d<n$ it checked the count
$$
 \Phi(\lfloor(n-1)/d\rfloor)-\mathbf1_{d\mid n}\varphi(n/d),
 \qquad \Phi(x)=\sum_{j\le x}\varphi(j),
$$
omitting the correction for nondivisors. The totients were computed by counting coprime integers. The following are counts, not estimates.

| $n$ | All | Transitive | Cyclic | Cyclic but intransitive |
|---:|---:|---:|---:|---:|
| 3 | 1 | 0 | 0 | 0 |
| 11 | 45 | 22 | 22 | 0 |
| 12 | 55 | 38 | 48 | 10 |
| 60 | 1711 | 1070 | 1574 | 504 |
| 120 | 7021 | 4322 | 6532 | 2210 |
| 127 | 7875 | 4706 | 4706 | 0 |
| 128 | 8001 | 4894 | 6462 | 1568 |

The run also checked the lift and prime implications for every order and every positive composition for $k=2,3,4$ through $n=18$, $k=5$ through $n=12$ and $k=6$ through $n=10$. No assertion failed. These finite checks do not establish convergence.

## Independent checks of the count and limiting argument

For reversed triples, enlarging the set to $n+b$ letters and inducing a rotation of step $b+c$ on the initial $n$ letters gives exactly the desired map. The deleted letters form the first image of the middle block, and their following image fills its final position. The longer rotation visits each residue class modulo $d$ in a single cycle. Each survives since $d<n$. This proves the row formula, consistent with [Baygoushev, Theorems 1 and 3](https://www.sch2.ru/images/Metod_materials/Baygushev_paper.pdf). In particular every cyclic triple is a scaled transitive triple because $d\mid n,a+b,b+c$ implies $d\mid a,b,c$. Thus the lift inequality is an equality here.

The independent count follows from the bijection with coprime pairs $(x,y)=((a+b)/d,(b+c)/d)$ in the square of side $M=\lfloor(n-1)/d\rfloor$ whose sum exceeds $n/d$. Counting pairs by maximum leaves $2\Phi(M)-1$ before imposing the sum condition. Removing sums through $M$ costs $\Phi(M)-1$. Only for $d\mid n$ must one also remove sum $M+1$, costing $\varphi(M+1)$. This agrees with the [independent derivation in slot 12](../attempts/12-rotation.md). The cases $M=1$, $d=n$ and $d=1$ must be kept distinct. At $d=n$ the count is zero by definition. At $d=1$ it is $\Phi(n)-2\varphi(n)$ for $n\ge3$, with the latter expression equal to $-1$ at $n=1$, explaining the $+1$ correction in the divisor sum.

For the limiting argument, [Pak and Redlich, Main Theorem](https://www.math.ucla.edu/~pak/papers/abc4.pdf) give $T_n\to6/\pi^2$. Their [erratum](https://www.math.ucla.edu/~pak/papers/abcfix.pdf) replaces the original finite-product step. No finite independence assumption is needed here. Each weight $B_{n/d}/B_n$ is at most $d^{1-k}$ because $(n/d-j)/(n-j)\le1/d$ for $1\le j<k$ when $n/d\ge k$. Thus the tail in the equality for triples is uniformly summable. Retaining finitely many small divisors first gives $C_n=(6/\pi^2)\sigma_{-2}(n)+o(1)$. The moving indicator $d\mid n$ remains inside this sum.

[Sanna, Theorem 1.1 and the paragraph immediately following it](https://arxiv.org/abs/1507.08091) give the closure of the values of $\sigma_{-2}$ as $[1,\pi^2/9]\cup[10/9,\pi^2/8]\cup[5/4,\pi^2/6]$. Each fixed value at $m$ can be approximated arbitrarily closely at arbitrarily large $mp$ with $p$ prime and $p\nmid m$. Hence this closure scaled by $6/\pi^2$ is the exact cluster set of $C_n$. Sanna's component densities $1/3,1/6,1/2$ transfer directly to disjoint open neighborhoods of the three scaled components by choosing the neighborhoods separated by gaps. A vanishing error alone would not justify counting membership exactly at an endpoint.

## Further adversarial checks

I reviewed the draft through the rank-two and joint component laws. The three-block mean vertical asymmetry argument correctly accounts for reciprocal endpoints. I inspected the definition on p. 4 and Table 1 on p. 8 of the linked Baygoushev text. Independently summing the first twelve proposed terms gives $14386474667672507/23398054007328000>0.6148$, already larger than the table's proposed limit. In direct enumeration, the integer part of $10^8$ times the sample mean of height divided by width is 64095442 at $n=60$, 65045385 at $n=120$ and 67078102 at $n=127$. The proof needs the uniform tail estimate, not this finite comparison.

For the short-row estimate I checked the lattice congruence after eliminating the extremal translation coordinates. The common divisor of coordinate differences divides $n$ once the normal is primitive, and the reduced congruence is surjective. The empty coordinate set at $k=2$ has modulus one. The dyadic shell argument uses only $r$ independent coordinates, so the sum over common divisors costs $\sum_{g\mid n}g^{2-r}$, uniformly bounded for $r\ge4$. For the normalized partition of a direct sum of rotation patterns the discrete dependence is observable even after sorting because distinct components have different row masses almost surely in the limit. I found no contradiction in these steps.

The script additionally checked the directed graph criterion of [the collision argument](../attempts/15-collisions.md) on 63,090 inputs using every order for $k=2,3,4,5,6$ through totals $10,10,12,10,8$, respectively. Among them 13,959 had at least one forced equal-length pair of bands and 6,652 at least one accidental such pair. These counts need not be disjoint. I tested the potential condition, the gcd-of-translations criterion for rectangular diagrams, and independence of the distinct active visit vectors modulo $2,3,5,7,11$. The small tests alone do not certify asymptotic error bounds.

Slot 13's independence argument also works for every prime $p$. Choose one actual cycle of each type in a putative dependence. Delete types of coefficient zero, expand every letter of each remaining marked cycle by its coefficient in $\{1,\ldots,p-1\}$ and discard all unmarked letters. Each resulting input block has length divisible by $p$. The permutation is therefore a $p$-fold lift, giving multiplicities of each visit type divisible by $p$. But rank-order compression and expansion preserve the individual marked itineraries and replicate them by exactly the coefficients, a contradiction.

### Sharpness at fixed length

For a fixed $q\ge2$, suppose the inversion graph is nonempty and not complete bipartite. It contains either a triangle or an induced edge with an isolated third vertex. Otherwise its complement has no induced three-vertex path, hence is a union of cliques, and absence of triangles forces exactly two parts in the inversion graph. Choose an inverted pair $i<j$ and a third index $v$ with no crossings to this pair or an extreme vertex of the triangle. Let $b_i=1,b_j=q-1$ and other entries zero. Then $w=\Omega b$ has $w_i=q-1,w_j=-1,w_v\in\{0,q,-q\}$. The word on just those two blocks rotates by $-1$.

Choose all $k-2$ other lengths in $[\delta n,2\delta n]$, for sufficiently small fixed $\delta>0$ depending on $q,k$. Determine $a_i,a_j$ by total $n$ and $w\cdot a=0$. In particular $qa_i=n-\sum_{s\ne i,j}(1+w_s)a_s$, so one choice of $a_v$ modulo $q$ suffices. There are $\gg_{k,q} n^{k-2}$ positive integer solutions, all with $a/n$ arbitrarily close to $b/q$ for small $\delta$. For the limiting two-block map every start in $[1/(3q),2/(3q)]$ visits $i$ once and $j$ exactly $q-1$ times before returning. Its first $q$ visits stay at least $1/(3q)$ away from all cuts. The finitely many translated positions and cut locations depend continuously on the lengths for this itinerary, so the same itinerary holds throughout this interval at the chosen nearby lengths. The return displacement vanishes by $w\cdot a=0$ and skew symmetry. Each integral start in the scaled interval lies on a different cycle, since each visits $i$ only once. Thus $\gg n$ cycles of length $q$ occur with probability $\gg_{k,q}1/n$. The finitely many possible normals for this fixed $q$ give an upper bound $O_{k,q}(1/n)$ by choosing all but two independent coordinates. A complete bipartite inversion graph instead gives a rotation, requiring $q\mid n$.

## Audit of the band and induction arguments

I checked the draft's subsequent band, cyclicity and parity arguments. In the width count $tS\le n$ follows by summing the areas on the chosen circuit, since $t$ is the shortest period. Among the two special coefficients the one on the circuit through the shortest band is fixed by the period equation, and the other circuit omits that band. Thus neither unknown reappears in the right side of the reduced two-variable area equation. When prescribing equal heights, a seam bridge would make its unit length a multiple of that height, leaving only height one, excluded for a nonidentity pattern. I found no missing seam degree of freedom.

For the parity argument I checked the exact first-return bijection for both winners, the positive loop, its residue action and the signed normalization. [Viana, Lemma 4.16, p. 136](https://w3.impa.br/~viana/out/ietf.pdf#page=136) explicitly includes the projectivized induction. Lebesgue conditional expectations on finite path atoms suffice because the finitely many residue densities are bounded, and convergence is only needed on the measurable shrinking event. The lower bound on projective distortion uses column sums of a product ending with the chosen positive loop. The draft's logarithmic proof is consistent with these checks. An [extension to ordinary means](15-radial-comparison.md) avoids assuming radial homogeneity of unaveraged limits.

The 63,090 graph checks above additionally tested the nonseam potential equivalence modulo $2,3,4,6$ both on the vector of widths and on an alternating signed coefficient vector. These tests cover composite moduli. They do not justify the weak-limit step, which uses a separate small-neighborhood estimate in [the rational subgroup proof](../attempts/15-rational-spectrum.md).

## Versioned audit of the global cyclicity prediction

**29 December 2026 UTC.** I checked [the manuscript](../paper.tex) at SHA-256 prefix `725f7c4005831dcc` (Theorem 7.1, subgroup proof and statement of the general prediction) and the proof in [11-incidence, §4, cyclicity subsection](../attempts/11-incidence.md) at `35cf86e6e08c1c37`. Assume the asserted approximation for bounded Lipschitz tests, weak continuity of $K_\rho$ for profinite totals and shortest-row tightness under the same hypotheses. I found no gap in the deduction of the cyclicity formula from these inputs. Here is an independent quantitative argument guarding against the discontinuity of rectangularity. Mere weak convergence would not justify it, as the fixed-total counterexamples in [15-slice-audit](15-slice-audit.md) illustrate.

For $H\le D$, take $0<\eta<1/(4D)$ and $n>4D$. Write $q_{\max},q_{\min}$ for the largest and smallest integer row sizes, and $g=\gcd(\Omega a)$. I obtain
$$
 \Pr(H\le D,\ q_{\max}-q_{\min}\le\eta n,\ g\ne H)
 \ll_k D^k(\eta+1/n).
$$
Indeed at least one cycle has length greater than one, so if all $\Omega b_i$ agree, the common vector is primitive by compression and $g=H$. Choose two with different translations. By the graph potential argument $B=q_i-q_j$ does not vanish identically on the seam-zero circulation space. Write $A=m\cdot q$ and $E$ for the seam coordinate. If $E,A,B$ are independent, prescribing $E=1,A=n$ and one of $O(1+\eta n)$ integer values of $B$ leaves at most $n^{k-h-2}$ edge choices, where $h$ is the number of bands. The twist bound $n^h$, at most $D^k$ ordered width lists and a bounded number of graph types give the estimate after normalization.

For the dependent case take a simple directed circuit containing the seam, with indicator $v$. It exists by the positive circulation. Then $E(v)=1$, $A(v)\le D$, $|B(v)|\le1$, so $E,A$ are independent given the actual realization at $n>D$. Write $B=\beta A+\gamma E$. The seam-deleted circulation space is spanned by signed simple circuits of the underlying multigraph, including loops, by choosing a spanning forest and its fundamental circuits. On each such circuit every outgoing signed sum is in $\{-1,0,1\}$. One circuit has $|B|\ge1$ and $|A|\le D$, giving $|\beta|\ge1/D$. Therefore $|B(\ell)|\ge(n-D)/D-1>\eta n$ by subtraction of $v$. This case cannot contribute.

For fixed $h\le D$ multiply $\mathbf1_{H=h}$ by a Lipschitz plateau in $X_1-X_h$, one for spread at most $\eta/2$ and zero from $\eta$ onwards, with linear interpolation. When $g=H$ all residue classes give separate cycles and the normalized spread is at most $1/n$. Thus for $n>2/\eta$ the plateau expectation differs from $\Pr(H=g=h)$ by at most the displayed error, with the same bound for sums over any subset of $h\le D$. Along any sequence tending to $\rho$ the plateau integrals against $K_\rho$ at two scales $\eta'\le\eta$ differ by $O_k(D^k\eta)$ uniformly in $\rho$. This follows by applying the estimate at both fixed scales before passing to the limit. Letting $\eta'\downarrow0$ gives the rectangular atom by dominated convergence, since $K_\rho$ has $H$ positive entries and total mass one by shortest-row tightness. Hence each atom is a uniform limit of continuous functions of $\rho$. The finite sums with indicators $h\mid\rho$ are continuous as well.

On $g=H$ exact rectangularity holds precisely for $H\mid n$. The exceptional small-spread bound controls all other rectangular diagrams of bounded count. The uniform row-count tail is $O_k(1/D)$ for the exact laws and also for $K_\rho$ by passage along sequences. Thus the approximation for cyclic probability has limsup absolute error at most $O_k(D^k\eta+1/D)$, since there are only finitely many plateau tests at fixed parameters. First let $\eta$ decrease and then $D$ increase. This proves the global formula and continuity of its main term without treating an individual shape atom as a continuity set.

There is also an exact converse useful for checking the finite graph states. If $g=H$ then each orbit is one residue class modulo $g$. For each block, its input and output prefixes differ by a multiple of $g$. The signed difference in counts of any one residue in these two prefixes is therefore exactly this difference divided by $g$, even when the orbit omits the block itself. Thus every visit column satisfies $\Omega b_i=(\Omega a)/g$. Conversely equality of all these vectors implies $g=H$ for nonidentity orders by compression. The [finite checker](../experiments/15-enumerate.py) rechecked all 63,090 graph cases with this equivalence, the scaled vector equality, and the two possible adjacent sizes, excluding identity orders from the positive-gcd test. All assertions passed.
