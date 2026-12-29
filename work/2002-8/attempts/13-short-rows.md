# Short rows at fixed total, 2026-12-29 UTC

[2002-8](../../../catalog/2002/2002-8.json), English pp. 144 and 626. **Candidate partial result.** Fix a block order on $k\ge2$ letters. Choose an ordered positive composition $a$ of $n$ uniformly, keeping internal order within each block. Write $T_a$ for transport from the original to the new positions and $C_q$ for the number of its cycles of length $q$. I aim to determine all fixed-$q$ means and the conditional distribution of short rows. This does not determine the macroscopic cycle law at higher rank. In particular, a vanishing probability of short cycles need not imply convergence of their means.

## Counting a marked cycle

Write $B_i=\sum_{j\le i} b_j$ for a weak composition $b$ of $q$ into $k$ parts and $B'_i$ for the number of letters preceding block $i$ in the output, counted with lengths $b$. Thus $t_i(b)=B'_i-B_{i-1}$ is the translation on block $i$ (defined also for empty blocks). Let $\mathcal B_q$ consist of those $b$ with $T_b$ one $q$-cycle. For $q=1$ omit blocks involved in no inversion, whose fixed points are counted separately.

Mark all members of one $q$-cycle. If their block counts are $b$, the induced permutation of their ranks is precisely $T_b$. Thus $b\in\mathcal B_q$. Conversely a marked invariant set with such $b$ is a cycle. This avoids any multiplicity for choosing a starting point.

Form a directed multigraph $G_b$ on vertices $0,\ldots,q$. For $0\le j\le b_i$ take one edge
$$
 B_{i-1}+j\ \longrightarrow\ B'_i+j
$$
for the run of unmarked points inside block $i$ with exactly $j$ earlier marks in that block. Each edge carries its run length, a nonnegative integer, required positive if $b_i=0$. The initial vertex counts all earlier marks before the move, the terminal vertex counts them after the move. The marked set is invariant exactly when each gap between successive marks, including the two exterior gaps, has unchanged size. This says that the lengths form a circulation (each vertex has equal incoming and outgoing total). The construction is reversible, including lengths zero at consecutive marks.

Let $F_b(z)$ count such circulations by total length. The fixed-total identity is
$$
 {n-1\choose k-1}\,\mathbb E C_q
 = [z^n]\sum_{b\in\mathcal B_q} z^q F_b(z)
$$
plus, for $q=1$, $\binom{n-1}{k-1}n/k$ per block in no inversion. Indeed each such block stays fixed pointwise for every $a$.

For $q\ge2$ the active edges (those with $b_i>0$) alone connect the underlying undirected graph. Both $r-1$ and $r$ are connected respectively to $T_b(r)-1$ and $T_b(r)$ for every marked rank $r$. Transitivity connects all left gaps and all right gaps, two overlapping sets. The active edges admit a strictly positive circulation by taking $a=3b$ with the middle member of each consecutive triple marked, temporarily ignoring empty blocks. A connected graph with positive circulation is strongly connected, since the vertices reachable from any one vertex have no outgoing edges, hence no incoming edges. Each extra edge therefore belongs to a directed cycle, so strict positivity extends to the whole graph.

For $q=1$ the two vertices are strongly connected exactly when the mark's block crosses blocks in both directions. Otherwise the one-directional crossing edges must carry zero and the prescribed positive lengths are impossible. Discard these impossible $b$.

## Lattice span and leading constant

For each remaining $b$, the $q+k$ edges and $q+1$ vertices give a dimension-$k$ circulation space $V$. The incidence equations have rank $q$ by a spanning tree. Write $\Lambda=V\cap\mathbb Z^{q+k}$, $s(x)=\sum_e x_e$, and $d_b=\gcd s(\Lambda)>0$. Put
$$
 P_b=\{x\in V:x\ge0,\ s(x)=1\},\quad
 A_b=(k-1)!\operatorname{vol}_{\Lambda\cap\ker s}(P_b),
$$
normalizing a fundamental cell of the indicated translation lattice to volume one. This polytope is rational, compact, and of dimension $k-1$ by strict positivity.

A convenient exact formula is
$$
 d_b=\gcd_{i,j}|t_i(b)-t_j(b)|.
$$
Indeed $\gcd_i t_i(b)=1$, since $T_b$ is transitive for $q\ge2$ and a crossing displacement is $\pm1$ for $q=1$. All translations cannot be equal because their $b$-weighted sum is zero. Modulo the gcd of their differences, the translations have a common invertible residue. Summing head minus tail against a circulation gives zero, so that gcd divides every total. In the other direction, label each vertex $v$ by the length modulo $d_b$ of any directed path from 0 to $v$. This is well-defined by closing both paths with the same return path. Each edge increases the label by 1. Subtract the two edge equations associated to the gaps flanking marked rank $r$. Consecutive label increments agree at $r$ and $T_b(r)$, so by transitivity the label is $cv$ for a constant $c$ modulo $d_b$. Then $ct_i(b)=1$ for every $i$, yielding the reverse divisibility.

In particular $d_b\mid q$, since $\sum b_it_i(b)=0$. For fixed $q$ the marked contribution of type $b$ to the expectation equals
$$
 \mathbf1_{d_b\mid n}\left(A_b+O_{k,q}(n^{-1})\right).
$$
In fact $s(x)=n-q$ is impossible off the indicated classes. Otherwise its lattice is a translate of $\Lambda\cap\ker s$. Comparing $(n-q)P_b$ with the fundamental cells based at its lattice points gives volume plus $O_{k,q}(n^{k-2})$ cells, since only cells at bounded distance from finitely many facets can disagree. Strictly positive constraints on empty blocks remove at most the same error by strict feasibility. Divide by $\binom{n-1}{k-1}$. Thus every leading constant here is positive and computable by finite rational polytope operations. All asymptotics take $n$ fixed at each sampling step.

## Full reversal

Here $t_i(b)=q-B_i-B_{i-1}$, so $d_b=\gcd_{i<k}(b_i+b_{i+1})$. If $d_b>1$ the lengths alternate modulo $d_b$ between $b_1$ and $-b_1$, with $b_1$ invertible by $d_b\mid q$ and $t_1(b)=q-b_1$. This forces every $b_i>0$, and odd $k$ is impossible by summing the residues. For even $k$, $q\ge kd_b/2$.

For $k\ge3$, $d_b$ cannot be even. Otherwise all $b_i$ are odd. The reversal is $JK$, where $K$ reverses within each block and $J$ reverses the whole interval. Draw one colored edge per two-cycle of each involution, retaining parallel edges. The number of path components (isolated vertices included) is $(\#\{i:b_i\text{ odd}\}+q\bmod 2)/2$, by counting missing colored incidences. An all-odd vector at even $k\ge4$ has at least two such components, contradicting transitivity. This graph obstruction is classical (see references below).

Consequently for odd $k$ every fixed short-row mean converges with error $O_{k,q}(1/n)$. For even $k\ge4$, the same holds for $q<3k/2$. For $k=4$, $q=6$, the two possible exceptional vectors are $(1,2,1,2)$ and its reverse, both transitive. The first has orbit $1,6,2,4,3,5$ and spans $d_b=3$.

For this vector, name the flows $x,y,w,u$ on $0\to5,1\to6,3\to5,3\to2$ respectively. The six other edges have flows
$$
 4\to0:x,\quad6\to2:y,\quad5\to1:x+w,\quad2\to4:y+u,
 \quad 1\to3:x+w-y,\quad4\to3:y+u-x.
$$
Thus $s=3(x+y+w+u)$, with $w\ge(y-x)_+$ and $u\ge(x-y)_+$. Splitting by the order of $x,y$ gives
$$
 z^6F_b(z)=\frac{z^6(1+z^6)}{(1-z^6)^2(1-z^3)^2}.
$$
The reflected vector gives the same series. Along $n=3m$, expanding in $z^3$ gives leading coefficient $m^3/12+O(m^2)$ per vector, by a pole of order four at 1 and only order two at $-1$. Hence for some fixed rational $A$,
$$
 \mathbb E C_6=A+\tfrac1{27}\mathbf1_{3\mid n}+O(n^{-1}).
$$
The observed arithmetic dependence survives in this mean even though the probability of any 6-cycle tends to zero.

## Sources and scope

- [Coll, Giaquinto and Magnant, Meander graphs and Frobenius seaweed Lie algebras](https://arxiv.org/pdf/1011.1294), Definition 4.3 and Theorem 4.5, pp. 5–6, on products of involutions and the single-path criterion.
- [Karnauhova and Liebscher, Connected components of meanders I](https://arxiv.org/pdf/1504.03099), Theorem 3.2 and Corollaries 3.3–3.4, pp. 14–15, on path counts, parity and the odd-entry obstruction.
- [Zorich, Lecture 11, 7 April 2026](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf), slides 28 and 34–35, on statistics of bands with a size cutoff. The marked-cycle calculation here singles out an exact cycle length and fixes the total.

The flow argument and its consequences are a candidate derivation. No priority claim is intended. The first gap towards a full Young diagram law is uniform control as $q$ grows with $n$.

## How many short rows occur together?

For an admissible $b$ write $M_b(a)$ for the number of marked cycles with this visit vector. I obtain the following stronger fixed-$q$ result for every full reversal $k\ge3$. With
$$
 A_q(n)=\sum_{b\in\mathcal B_q,\ d_b\mid n} A_b
$$
omitting the impossible types as above,
$$
 n\Pr(q C_q/n>t)=q(k-1) A_q(n)(1-t)^{k-2}+O_{k,q}(1/n),\qquad 0\le t\le1.
$$
In particular, given $C_q>0$, $qC_q/n$ tends to a Beta$(1,k-2)$ variable. There is always a span-one type. For $q=1$ take any non-extreme block. For $q\ge2$ take $b=(1,q-1,0,\ldots,0)$, which rotates its $q$ ranks by one position up to sign and has gcd of consecutive sums one. The estimates below are uniform in $t$. For even $k\ge4$ even different fixed lengths occur simultaneously only with probability $O(n^{-2})$.

**One band per type.** Use the half-open real interval with left endpoint zero, so integer sites are $0,\ldots,n-1$. Write $i(r)$ for the input block of rank $r$ among the $q$ marks, $1\le r\le q$. For the orbit to close we need
$$
 \sum_i b_i t_i(a)=0,
$$
equivalently $a\cdot t(b)=0$, since the translation matrix is skew-symmetric (each inversion contributes the two opposite entries). On this plane $H_b$, define $s_1(a)=0$ and $s_{T_b(r)}(a)=s_r(a)+t_{i(r)}(a)$, using the transitivity of $T_b$ on ranks. For $L_i=\sum_{j<i}a_j$, the allowed smallest marked point $x$ belongs to
$$
 I_b(a)=\bigcap_{r=1}^q[L_{i(r)}-s_r,\ L_{i(r)}+a_{i(r)}-s_r).
$$
When nonempty this interval produces marks in strictly increasing rank order. Indeed, two different ranks must eventually be in different blocks under their simultaneous $T_b$-iterations. Otherwise their numerical rank difference would be constant, impossible by transitivity and the occurrence of both extreme ranks. As long as they share a block their order is preserved by translation, and at the first separation the block order fixes it. The same argument shows that for two successive ranks $r,r+1$, the intervals $I_b+s_r$ and $I_b+s_{r+1}$ are disjoint in that order. In particular $s_{r+1}-s_r\ge |I_b|$.

Thus on integral inputs $M_b=|I_b|$ (integral endpoints), and this length extends to a continuous homogeneous piecewise-linear function on the real plane, using zero for empty intersection. Put $W_b=\{a>0:a\in H_b, |I_b|>0\}$. This is a relatively open polyhedral cone. For every real $u\ge0$,
$$
 \{a\in W_b: |I_b(a)|>u\}= W_b+u b,\qquad
 |I_b(a+ub)|=|I_b(a)|+u\quad(a\in W_b).
$$
In fact $s_r(b)=r-1$. Within each occupied block only its first rank contributes to the maximal lower bound and its last to the minimal upper bound, because $s_r$ increases. Adding $ub$ fixes each first lower bound and adds $u$ to each last upper bound. Subtracting $ub$ when $|I_b|>u$ leaves all ranks strictly ordered by the separation just proved. Each occupied block has length at least $b_i|I_b|$ by disjointness, so all new lengths remain positive. This proves both directions.

**Volume and arithmetic.** For the single type this argument applies to any order with the conditions in the preceding graph construction. The linear form $t(b)$ is primitive. The integer kernel of $a\mapsto t(b)\cdot a$ has total-length image $d_b\mathbb Z$. To see this, write $a=ne_k+\sum_{i<k}a_i(e_i-e_k)$ when $\sum_i a_i=n$. Solvability is equivalent to $d_b\mid nt_k(b)$ and $t_k(b)$ is a unit modulo $d_b$. The slice at total $n$ has lattice dimension $k-2$. For $d_b\mid n$ and $0\le t<1$, the real set $|I_b|>tn/q$ in this slice is a translate of $(1-t)n$ times the slice of $W_b$ at total 1. Counting cells as before gives
$$
 n\Pr(q M_b/n>t)=D_b(1-t)^{k-2}+O_{k,q}(1/n),
$$
for $D_b$ equal to $(k-1)!$ times its unit-slice lattice volume. A bounded scaling factor gives bounded absolute counting error, while larger factors incur at most $O(n^{k-3})$ boundary cells, proving uniformity even near $t=1$. Off the admissible congruence classes the probability is zero. Integrating the tail on $[0,1]$ and comparing with the marked expectation along multiples of $d_b$ gives $D_b=q(k-1)A_b$. This comparison avoids differencing leading terms whose errors might have the same size as the desired result.

**Overlap.** For the full reversal the vector $t(b)$ is decreasing in the weak sense, with some strict decrease for every admissible type. Proportional primitive vectors must therefore coincide. If $t(b)=t(c)$, equality of successive differences forces $b-c$ to be alternating. At equal $q$, the first translation $q-b_1$ fixes the first entry, hence all. At unequal $q$ equality is impossible when $k$ is even since the alternating vector has sum zero. Two distinct planes have at most $O_{k,q}(n^{k-3})$ compositions in common for bounded lengths: two independent homogeneous constraints together with total $n$ either have independent normals or are inconsistent. The union bound over pairs permits summing the tails with error $O_{k,q}(1/n)$ after multiplying by $n$. At odd $k$ different lengths may share a plane, so this last argument was only made at a fixed $q$.

## Exact computation and independent checks

Run `python3 work/2002-8/experiments/13-short-rows.py` with Python 3.10 or newer. Standard-library calculations use integer and rational arithmetic. For the four-block reversal the script gives the following coefficients.

| $q$ | $\sum_{d_b=1} A_b$ | Further term |
| --- | --- | --- |
| 2 | 5/9 | 0 |
| 3 | 7/36 | 0 |
| 4 | 46/225 | 0 |
| 5 | 49/450 | 0 |
| 6 | 482/3675 | $1/27$ when $3\mid n$ |
| 7 | 59/784 | 0 |
| 8 | 79417/793800 | 0 |

The computation enumerates simple directed cycles of the gap graph. Their indicator vectors generate the nonnegative circulation cone, by subtracting a cycle of minimum available edge weight at each step, and each is extreme since conservation forces equal flow around it. Non-tree edge coordinates are integral lattice coordinates, since the signed tree flows completing any such choices are solved over the integers by leaf elimination. The program triangulates the cone by coning from its first extreme ray to all facets missing that ray and recursing. Every facet of every face is obtained by setting a further coordinate to zero since the only inequalities are coordinate nonnegativity. Intersecting with $s=1$ justifies this decomposition by ordinary coning of convex polytopes, allowing overlaps in lower dimension.

For a simplicial piece with ray columns $v_j$, the contribution to $A_b$ is
$$
 d_b |\det(v_1,\ldots,v_k)|/\prod_j s(v_j).
$$
Indeed, the simplex from zero to $v_j/s(v_j)$ has $k$-volume $|\det(v_j)|/(k!\prod s(v_j))$. The lattice height functional is $s/d_b$, so the height of its opposite facet is $1/d_b$. This yields the displayed formula. The span can equivalently be computed from ray lengths, because every integral circulation is a difference of nonnegative integral circulations by adding a sufficiently large multiple of a strictly positive one.

The script separately constructs the actual permutations for all four-block orders up to total 10 and $q\le4$, and for the full reversal through total 18 and $q\le6$. It compares every marked count against interval intersection, then tests the expansion and contraction formulas. Those checks passed. The arithmetic jump of $1/27$ was also derived analytically above and does not rely on those finite tests.
