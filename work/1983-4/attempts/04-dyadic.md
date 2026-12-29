# [1983-4](../../../catalog/1983/1983-4.json) · Simultaneous equality in the two reversal bounds

29 December 2026. **Candidate proof for the abstract sorting problem.** This gives simultaneous equality in [04-walk](04-walk.md) and the elementary slot count at an infinite sequence on their common boundary. No stretchability claim is made.

In a reduced reversal of $t=p+2h$ wires in $p$ columns, number columns and swap slots from zero. Slot $i$ interchanges positions $i,i+1$. A swap is adverse if its slot parity differs from the column parity. Calling the count $b$, the two bounds for even $p$ are
$$
 b\ge hp/2,\qquad 3b\ge h(t-1).
$$
Indeed the first is the walk bound. For the second, any repetition in a preferred slot requires an intervening neighboring adverse swap, which can pay for at most two repetitions. The number of available initial preferred slots is $p(t-1)/2$. For
$$
 h=2^r,\qquad p=4h-2,\qquad t=6h-2
$$
both lower bounds on $b$ are $h(2h-1)$. I construct a reduced reversal attaining them.

## Recipe

The case $h=1$ has columns $(0,2,1,0,2)$ and $(1)$. Assume $h\ge2$. Start each column with its full preferred layer, meaning every available preferred slot once. In some odd columns append blocks
$$
 K_i=(i,i-1,i+1),\qquad i\text{ even}.
$$
They will only act on two consecutive cells, each containing two wires. Use $2h$ fixed cells numbered $j=0,\ldots,2h-1$ with positions $h-1+2j,h+2j$. Thus $K_{h+2j}$ acts on cells $j,j+1$.

Mark the $2h$ wires initially in positions $2h-1,\ldots,4h-2$ as inner. Call all other wires outer. A cell with one of each has letter $R$ if the outer wire is on its right, $L$ if on its left. On a neighboring $RL$ the operation $K$ takes the four wires
$$
 (I_1,A_1,A_2,I_2)\longmapsto (A_2,I_1,I_2,A_1)
$$
where $I$ denotes inner and $A$ outer. Thus it exchanges the letters, preserving the cell of each inner wire.

* Execute $h$ layers. The cells now read $R^h L^h$.
* For $m=h,h/2,\ldots,2$, each consecutive aligned group of $2m$ cells reads $R^mL^m$. Set $k=m/2$. Within each group use neighboring $RL\to LR$ operations to obtain $L^k R^k L^k R^k$. Append these operations in the column just executed. Then execute $m$ more layers.
* Now the cells read $(RL)^h$. Append neighboring $RL\to LR$ operations to obtain $L^hR^h$, then execute $h$ final layers.

To make the middle operation explicit, first move the first $k$ letters $L$ to the front, then the remaining $k$ letters $L$ left across $k$ letters $R$. All appendages are after an even number of layers, hence in odd columns. There are $2h+\sum m=4h-2$ columns.

## Inner wires

Under the full layers a wire travels one position per step, initially right from even positions and left from odd. It waits one step and reverses direction on meeting either endpoint. After an even number of layers the rightward positions are even. At a block operation these are the right slots of the cells.

Write $I_d$ for the wire initially at $2h-1+d$. After the first $h$ layers, $I_{2j}$ is in the left slot of cell $j$, and $I_{2j+1}$ in the right slot of cell $h+j$, for $0\le j<h$. No inner wire has approached an endpoint. This proves the initial cell pattern.

After each middle operation the inner wires in successive $k$-cell runs move right, left, right, left. The next $m=2k$ layers exchange adjacent $k$-cell runs of inner wires, preserving the order within each run. The segments traversed stay inside the group. Thus there is again one inner wire per cell, and the new pattern is $R^kL^kR^kL^k$ as needed. These exchanges toggle successively each binary digit of the cell index within each half of $h$ cells. Therefore at the final operation $I_{2j}$ is in cell $h-1-j$ and $I_{2j+1}$ in cell $2h-1-j$. The final letters $L^h R^h$ send these wires right and left respectively for $h$ steps. Their final positions are $4h-2-2j$ and $4h-3-2j$, exactly the reflected positions.

## Outer wires

Unfold positions $x$ into a circle of length $2t$ by using $x$ for a rightward position and $2t-1-x$ for a leftward position. Here rightward means the preferred layer next goes right, including waiting at the right endpoint, and likewise for leftward. Every full layer advances all unfolded coordinates by one. Each block advances its two outer wires by two in these coordinates, and leaves all other outer coordinates unchanged. Indeed the rightward outer wire travels two places right and the leftward one two places left. Each passes only one opposite-moving outer wire and one inner wire, so the cyclic order of the outer wires is preserved. In particular there is no tie even when comparing the advances at intermediate stages of a block by linear interpolation.

At the end the set of outer coordinates is restored since the positions occupied by inner wires have been restored and the layer count is even. The $p$ outer coordinates are therefore cyclically shifted. The number of blocks is
$$
 b=\sum_{m=h,h/2,\ldots,2}\frac hm\,3(m/2)^2+\frac{h(h+1)}2
   =h(2h-1).
$$
Their total effect and the layers give a summed advance of $p^2+4b=pt$. On the circle this means a shift of $p/2$ places. Indeed lift the initially ordered coordinates to $x_j$ with $x_{j+p}=x_j+2t$. A shift of $s$ places in the lifted list gives summed advance $2ts$. The initial set is invariant under adding $t$, since physical reflection interchanges rightward and leftward, and the outer set is symmetric. The shift thus reflects every outer position.

The final order is the reversal. The word length $p(t-1)/2+3b=\binom t2$ proves reducedness, completing the construction.

## Sharp walk bound for every even $p\ge4h$

Now let $h\ge1$ be arbitrary, $p=4h+2r$ with $r\ge0$, $t=p+2h$. I obtain
$$
                    \min b=hp/2
$$
for these abstract reversals as well. The starting preferred parity can be chosen at will. Indeed moving the first column of a reversal to the end, with slot $i$ replaced by $t-2-i$, changes the preferred parity convention throughout and preserves the adverse count.

Place the $2h$ inner wires centrally at positions $b_0,\ldots,b_0+2h-1$ with $b_0=p/2$. Choose starting preferred parity opposite to $b_0$, so the first inner wire initially heads left. Use the same cells as above with left positions now $b_0-h+2j$. One sweep consists of $h$ full layers, operations $RL\to LR$ sending $R^hL^h$ all the way to $L^hR^h$ in $h^2$ blocks, then $h$ return layers. As before, append the operations to the last outgoing layer. The exposed preferred pairs then coincide with the cells. In a full sweep the inner wire originally at relative position $2j$ goes left $h$ steps, shifts right within cell $j$, then goes right $h$ steps. The wire at $2j+1$ does the reverse in cell $h+j$. Thus the inner interval is restored with its adjacent pairs exchanged. Write $\tau$ for this permutation.

Use two sweeps. In each, omit the preferred swap at the central slot $b_0+h-1$ whenever present on return layers, except that the first sweep keeps the very last layer complete. In return layer $2j+1$ counting from one, whenever $2j<h$, that central swap would involve two inward-moving inner wires. Its two direct continuations in the full sweep end at relative positions $2j$ and $2h-1-2j$. Indeed after the crossing there are $h-1-2j$ straight steps left on each track. These are exactly the central swaps, with disjoint continuations. Omitting one therefore transposes just this reflected pair in the output compared with the full sweep, and no outer wire is affected.

Let $F_1,F_2$ be these output transpositions, multiplied within each sweep. $F_1$ uses the even left positions strictly below $h-1$, and $F_2$ those below $h$. The final inner order, read as initial labels at final positions, is $\tau F_1\tau F_2$. Conjugation by $\tau$ replaces the even left positions of $F_1$ by the corresponding odd ones, so the product is the full reflection. In total $h$ preferred swaps were omitted.

For $r>0$ insert $r$ delays of two layers each within the first sweep. During its cell operations first reach $(RL)^h$ by adjacent exchanges. This is possible by moving each $L$ into place from the left, and the route can still be completed to $L^hR^h$. From $(RL)^h$ swap each $RL$ to $LR$ using one block, then run two new preferred layers, omitting just the $h$ inner-inner swaps of the first layer. Indeed within each four-position group the inner pair now occupies the middle. The first layer leaves it in place by these omissions, and the second moves it to the two outside slots, restoring $(RL)^h$ and the same inner labels. The outer region on each side supplies an incoming outer wire. Append any further blocks to the second layer. These delays add $rh$ blocks and $rh$ omissions.

There are now $2h^2+rh=hp/2$ blocks. The same unfolded outer-order argument applies, since only inner-inner swaps have been omitted. Both the outer and inner sets are nonempty and no block reaches an endpoint. The total length is
$$
 p(t-1)/2+3hp/2-h-rh=\binom t2,
$$
so this is again a reduced reversal. The delay also works at the $(RL)^h$ stage of the dyadic construction, on translating its cells by $r$ places with the corresponding parity choice and adding $2r$ wires and columns. Thus dyadic $h$ permits every even $p\ge4h-2$.

## A strict gap for straight lines at 14 plus 22

The first construction at $h=4$ cannot be replaced by any equally good straight realization with separated groups. In a simple real projective arrangement of fourteen old lines $L$ and twenty-two new lines $T$, assume **all old vertices lie in one open projective chamber $B$ of the new lines**. Use either coloring, with the new forms positive in a lift of $B$. Then the adverse count of 04-walk satisfies $b\ge29$, although the sharp sorting bound is 28. In particular the projective defect is at least 12. Indeed $D=F+3b-84$ by 04-walk, with $F=7+D_L$ for a generic infinity avoiding the chamber and vertices. Here $D_L\equiv2\binom{14}2\equiv2\pmod3$ is the old projective defect. Thus $F\ge9$, giving the claim.

### Exhausting sorting words

Suppose $b=28$. Use the cuts and sorting from 04-walk. No arc smoothing is needed, since the disk can contain every old vertex. By (1) of that note every adverse slot lies between 4 and 16 inclusive. Rotate the starting cut so even slots are preferred in column zero. Equality in the slot bound forces every preferred slot to start with one swap and to swap once after each neighboring adverse swap before the next such neighbor or the end of the column. Thus each column can be written as its full preferred layer followed by blocks $K_i$. Indeed move each preferred swap left until just after the preceding adjacent adverse swap, or the beginning if none. All interchanges used are of disjoint swaps. Order the blocks lexicographically minimally among words from commuting disjoint blocks. Then a block at $i$ can be followed only by slots at least $i-2$.

Call a wire outer if it occurs at an extreme position at any cut. There are exactly fourteen outer wires. To see this, extend the word to a second period reflected by $i\mapsto20-i$. Every fourteen consecutive columns reverse the row, by conjugating a moved prefix by reversal. In the full 28 columns, the wire in position zero changes once every other column. Once displaced, it cannot return there for a further fourteen columns, because that would require crossing the replacing wire again. Equivalently start at any cut with it first. Every swap involving it in the next fourteen columns moves it right, and every such swap in the preceding fourteen moves it left. Its time in position zero is therefore one connected pair of cuts on the 28-cycle. The same labels occur at the other endpoint by reflection.

Each outer wire, observed for fourteen columns from a cut with it first, necessarily moves monotonically to last. It cannot be a satellite (first or fourth input) of a block. Such a wire has just swapped on its preferred pair at the start of the column or in the previous block touching that pair, and the satellite move would reverse its direction. It participates in exactly thirteen initial preferred swaps. Indeed its one wait occurs either at the beginning or at the end, according to which of the two consecutive first-position cuts was used. Thus its 21 swaps include four blocks as a central input, moving twice per block. Block incidence per label is invariant under the reflected change of period. This accounts for $14\cdot4=2b$ central inputs. Every block therefore has outer central inputs and inner satellites.

The [enumerator](../experiments/04-dyadic.py) starts with row $0,\ldots,21$, tries the full layers and every allowed succession of blocks (including empty), and only swaps increasing pairs. It records the two required label sets as forced, rejecting conflicts or excess sizes. This gives 28 completions. For each it uses the least sign list below among even starting cuts of the doubled word. Only three lists remain.

### Forced signs

Use a chart containing the closed lifted chamber as a bounded convex polygon with the new forms positive inside. Orient old chord directions $v_c$ toward the successive positive-boundary cuts, taking them counterclockwise. Each two chords cross inside the smaller disk, so their endpoints alternate. Thus their directions have this same cyclic order, with the second half opposite the first. Indeed the oriented area sign of each pair is determined by the endpoint order at their crossing. Use old affine normal $(-v_{c,y},v_{c,x})$. Number the new lines by their order on the initial directed cut. The determinant signs of rows in order are as follows.

* $T_i,L_c,L_d$ is positive for $c<d$, by evaluating at the old crossing and using $\det(v_c,v_d)>0$.
* $T_i,T_j,L_c$ is positive exactly when $i$ precedes $j$ on cut $c$. Use columns in homogeneous coordinates given by a point $P$ of the chord inside the disk at height one, its direction $v_c$ at height zero and the chosen normal at height zero. This basis has positive determinant. The arc is traversed through $v_c+uP$ with $u$ decreasing from positive infinity to negative infinity. Both new factors have positive slope in $u$, giving the sign stated.
* For $i<j<k$, $T_i,T_j,T_k$ is positive exactly when $ij$ crosses before $jk$. At $U$ where $T_j$ meets cut zero, $T_i(U)<0<T_k(U)$. Choose $V$ on the kernel of $T_j$ with $L_0(V)>0$. The basis $P,U,V$ is positive, by taking the above representative of $U$ and $P$ on the initial chord. The half of $T_j$ in the successive columns runs from $U$ to $-U$ through $uU+V$ with $u$ decreasing, since $L_0$ is positive toward the next cut. At the zero of $T_i$ the sign of $T_k$ is exactly the sign of the triple determinant by expansion in this basis. It is positive precisely in the claimed order.

No old-only determinant is required. The use of straight old cuts here is why this argument assumes all old vertices inside $B$.

### Verification

Use the exact log-bracket obstruction of [01-nine](../proofs/01-nine.md). The Python file emits the existing C++ solver with dimension 36, three cases and the pivot loop restricted to the 22 new rows. No bracket with three old rows occurs in any inequality. Every pivot has 35 distinct directions by projective simplicity. As in that proof, the search uses floating point only to suggest weights. Acceptance requires an exact nonzero nonnegative integer combination of strict inequalities summing to zero. From the experiments directory run

    python3 04-dyadic.py --solver > /tmp/dyadic.cpp
    clang++ -O3 -std=c++17 -ftrapv /tmp/dyadic.cpp -o /tmp/dyadic
    python3 04-dyadic.py | /tmp/dyadic

My output was

    Support 7416, Certified 1
    Support 7156, Certified 2
    Support 7156, Certified 3

Thus none of the equality words in the separated case is straight-realizable. This makes no exclusion for unrestricted arrangements on 36 lines.

## Straight examples at smaller gaps

For comparison, $h=1$ attains $b=p/2$ for every even $p\ge2$ with all old vertices inside the chamber. Let the new rows be $(u_i,1)$ where $u_i$ are the vertices of a regular $(p+2)$-gon centered at zero. First take old lines through the origin. On each directed cut of direction $v$, the order of the new labels is the order of projections $u_i\cdot v$ from least to greatest. During a half-turn the ties occur at the $p+2$ symmetry axes. At each edge-midpoint axis the projection levels are pairs, and at each vertex axis they are two extremes with pairs between. Thus the slot parities alternate by axis. Place the old directions so three consecutive axes, with a vertex axis in the middle, lie together in one column, and every other column has one axis each. Choose the coloring so precisely the middle axis is adverse, contributing $p/2$ swaps.

At $h=2,p=6$ simultaneous equality is also straight. Take old rows $(u,0)$ with
$$
 u=(-2,-17),(-1,17),(-9,14),(-14,-9),(-6,-16),(-4,-17)
$$
and new rows $(w,1),(-w,1)$ for each of
$$
 w=(-3,1),(-3,-6),(-1,8),(-1,-4),(0,4)
$$
in that order, numbered from zero. Color the negative product black. Direct multiplication of $\det(T_i,T_j,X)$ over all remaining rows $X$ gives negative sign just for
$$
 (0,3),(0,5),(1,2),(1,4),(2,3),(4,5)
$$
and positive sign for the other 39 pairs. These six negative products count exactly the adverse crossings, even for antipodal normals, since the total degree is even.

In both examples the old directions are distinct. Generic sufficiently small perturbations of the old constant terms separate the old crossings, keep all of them near zero in the common positive chamber, and preserve all the products at new crossings. The new rows themselves are simple, by the circle in the first example and the nonzero products in the second.
