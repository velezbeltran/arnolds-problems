# [1983-4](../../../catalog/1983/1983-4.json) · Threefold symmetry at 36

29 December 2026 UTC. **Candidate finite reduction.** If a straight arrangement at 36 attains 218 and admits a threefold affine rotation, one of 8,115 explicit sign lists must be realizable. No assumption about a nearly separated partition is used. The separate exact check is [01-c3](../proofs/01-c3.md).

## Sweep and first block

Use [the projective identity](03-projective.md). There are no triple points anywhere, all black projective chambers are triangles and exactly nine pairs are parallel. Each black interval at infinity has a single and a double endpoint, and every double is flanked by black intervals. Hence the cyclic direction order consists of nine groups
$$
          A_i,\quad(B_i,C_i),\quad D_i
$$
where the parentheses denote a parallel pair. Each black interval cuts a projective triangle on the pair and the corresponding single, giving two unbounded black affine wedges. All other black chambers are bounded triangles.

Make the symmetry an ordinary rotation by averaging an inner product over its powers. Sweep in increasing $x$, with vertical direction generic in a white gap between groups. Number positions $0,\ldots,35$ from bottom to top. Name the lines by their initial positions so group $i$ is $4i,\ldots,4i+3$. Slopes decrease, breaking ties by increasing intercept. There are 621 adjacent swaps, one per nonparallel pair. The initial contacts $A_i B_i,C_iD_i$ are first on both incident wires by the unbounded wedges. Thus they can be done first, since interchanging consecutive events on disjoint wires preserves crossing orders and determinant signs. Similarly $D_iB_i,C_iA_i$ are terminal contacts on both wires. The final permutation consists of these terminal pairs in reverse group order.

Call each pair of positions $i,i+1$ for even $i$ a site. The gap within a site is black. After the initial swaps the occupants at each site have just crossed one another, with neither having made an intervening crossing. The next swap has to be between sites since wires cannot cross twice. With occupants $a,b,c,d$ of consecutive sites it crosses $b,c$. The black sector toward the lower site uses the edge of $b$ coming from the crossing with $a$ and the edge of $c$ after this swap. This sector belongs to a bounded triangle, since the unbounded wedges have their sole finite corners at the initial or terminal within-site swaps. Hence $a,c$ cross next on both wires. Similarly $b,d$ cross next. Commute these two swaps to the front of the remaining list. This proves by induction the block rule
$$
 [a,b,c,d]\longrightarrow[c,a,d,b]\qquad\text{via }bc,\ ac,\ bd.
$$
There are $(621-18)/3=201$ blocks.

The first block must straddle two groups. Otherwise both outer swaps would be terminal contacts, impossible with crossings against all other groups still pending. We can choose the cut of the cyclic order so the groups concerned become groups zero and one. Rotate the boundary of the slope list past the preceding groups, preserving traversal directions on the four participating wires. On them the three prescribed crossings still come first after their initial contacts. Thus after doing all initial contacts we can take the same block first by commuting disjoint events. Its lower site now has index 2.

## Rotated crossings

Write $H=36$ for infinity and use oriented forms $(m_i,1,b_i)$ at the point $(x,-y,1)$ for $y=m_i x+b_i$, and $(0,0,1)$ for $H$. For a finite crossing $a<b$, the bracket on $a,b,k$ is negative precisely when $k$ is below the crossing, by subtracting $y$ and adding $x$ times the slope in the last column. Brackets with last label $H$ are positive or zero in increasing order.

In the increasing circular order of normals the rotation through $120^\circ$ shifts the half-circle list by 24 labels. Indeed the list extended by antipodes has 72 entries counting ties, and the action divides it into three identical sectors. Exactly the labels with index at least 12 wrap and their oriented forms must be negated. Parallel labels in these wrapped groups also exchange order by the intercept convention. Thus apply $i\mapsto(i+24)\bmod36$, then exchange the middle two in each wrapped group. The inverse has shift 12 and reverses signs and parallel ties on the first 24 labels. Both fix $H$.

Under either power the set of wires below a finite crossing therefore permutes, with membership complemented on labels undergoing sign changes. This follows directly by evaluating the forms at the image point. Omit the two incident labels from these tests.

## Finite search

[The search](../experiments/03-rotation.cpp) starts after the initial contacts. It permits only pairs still in the wrong order compared with the final permutation. It uses the following omissions.

* Among words starting with block 2 take the lexicographically least suffix under commuting blocks on disjoint sites. Thus the next index is at least the current one minus two. After skipping site $i-2$ to take a block at $i$ or above, an unsettled site $i-2$ must next act to the right. Otherwise the index would have to fall to $i-4$ without visiting $i-2$. Thus the first occupant at $i-2$ needs a possible inversion with a later label. This justifies the loop break even when considering indices above $i$.
* A terminal pair cannot be the middle swap. If formed as an outer swap it must already be at its final site. A new site $[c,a]$ that is not settled must have a possible inversion of $a$ with an earlier label or of $c$ with a later one, according to which neighbor is next to act with it. The other new site $[d,b]$ does not supply the latter inversion since $c>d,b$. The symmetric check on $[d,b]$ omits $[c,a]$ since $c,a>b$.
* No wire crosses an already settled terminal pair. The labels before it must therefore belong to the target prefix and the number of remaining inversions within that prefix must be divisible by three. The code counts that number before the first new terminal pair.
* At each swap test the two rotated sets. If an image crossing has occurred, compare its recorded set. Otherwise the relative position of any wire that already crossed either image label is fixed against that label, so must agree with the proposed set. The exclusive-or with the initial lower set in the function **check** identifies exactly these wires. On backtracking, stored sets are read only for pairs still crossed in the current branch.

[The sign conversion](../experiments/03-rotation-signs.cpp) replays each word, checks the final permutation, alternating signs and rotation identities, and forms the full table of 7,770 signs in lexicographic triple order. It retains one original table per distinct minimum of twelve transformed tables. Each transformation permutes labels, reorients selected forms and possibly reverses the ambient orientation. Equal minima therefore suffice to transfer nonrealizability. No completeness claim about this equivalence test is needed.

From the experiments directory, compile with assertions and run

    c++ -std=c++17 -O3 -ftrapv 03-rotation.cpp -o /tmp/r36words
    c++ -std=c++17 -O3 -ftrapv 03-rotation-signs.cpp -o /tmp/r36signs
    /tmp/r36words > /tmp/r36.w
    /tmp/r36signs < /tmp/r36.w > /tmp/r36.s

I obtain 66,278 words and 8,115 sign lists. The SHA-256 values on LF-terminated output, including a trailing space per sign-list row, are

    2e3b3dcd52f3534c56f068e11d1bcb1ce36003d5957ff2f37af9de8d7aa503b0  r36.w
    3dacbe089960be22abeca876330d0e832862eee87705c07582f7a4f6e679cf56  r36.s
