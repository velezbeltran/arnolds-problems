# [1983-4](../../../catalog/1983/1983-4.json) · Ten intrusions, three worsenings

Use the 32-line ceiling setup and notation of [03-nearseparation](03-nearseparation.md). This note investigates $\mu=10$ with at least three worsenings. Then $g=3$, $k_*=4$, and $b=1$ or $2$. Indeed $b\ge1$ by [02-hull](02-hull.md), and $k_*-b\ge2$. Write $k=k_L$, $d=r+e$ for old doubles and new doubles split into opposite and similarly oriented pairs. Write $X$ for the mark count. The old double argument in [02-four](02-four.md) applies as $\mu<16$. Thus $k\le1$ and, if present, the old double consumes both black quadrilaterals.

## One adverse crossing

As at seven intrusions, 02-hull gives $v=M=0$, $P_T=2$ and
$$
 D_o=2z-6-3P_L.
$$
Here uniqueness follows from $16-2>6b$. Both adverse sectors are pure triangles with distinct bases. We have exactly two loaded supports of four hits each and two unused lines. No similarly oriented new pair can serve an old single since each such pair is adverse and both sectors are pure.

Every singleton swap is in a chamber with two or four old chords, all joining the separating side to the opposite chain. Indeed the separating label is the unique negative, so only its side can start a chord by the sign-chain argument of 02-hull. In the two-hit case the only interior rank is black inside $B$. In the four-hit case the sole white rank is two. Any black swap can therefore supply at most one further white swap, since two at rank two require an intervening neighbor. Thus $B_2=0$, and $4\le2+\alpha-\gamma$, so at least two triple or higher odd white misses occur. At most one black miss remains possible.

Consequently $P_L$ is at most one and can be positive only with a black singleton. Indeed a pure old exterior face cannot contain an old double since its two finite neighbors would have complementary separator sets. Nor can the possible solitary even miss give such a face. In odd depth a pure old triangle has old white interior, with its middle vertex in the sweep black. All its vertices have identical separator sets since $\mu<16$. The only available black miss at odd depth is a singleton, whose old white sectors give at most one pure triangle in the four-wire sweep, since the other side of a rank one or three swap has no neighboring internal white rank. The only possible pure old exterior quadrilaterals would have to meet $H$ on two old doubles, impossible.

With a black singleton there are at least six finite misses, contradicting $2z\le8+3P_L$. Without one, $z\le4$ forces exactly four finite misses, $z=4,D_o=2$. No old double can then occur. The mark lower bound is $X\ge7-r$, with $X\ge1$ by 02-level. For $r=0$ at most four finite and two interior marks are available. For $r>0$ there are no interior marks, so $r\ge3$ and $r(7-r)\le10$. This forces $r\ge5$, and two marks of depth five cost four worsenings. A single mark would require depth at least six, also impossible since at least two odd multiples consume worsenings. This excludes $b=1$.
