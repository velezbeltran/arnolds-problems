[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Audit and candidate stronger mutation obstruction

**Audit.** I independently checked [00-flips](00-flips.md) at SHA-256 prefix `a240491c9f7d24d2` and ran [its integer checker](../experiments/00-flips.py) at `98536a51c1b0f0b5`. The ten-flip lower bound passes. In particular, edge neighbors lose a side and opposite neighbors gain a side, in accord with the lost and gained triangular tope. A path between initial terminals alternates removing and creating vertices with both ends removing, and quotient Hamming distance is at most two per flip on this path. Both sets of diameters agree. The parity argument at net loss six handles even a component with more than six initial marks. I obtain the following refinement, still conditional on the same individual flip model.

## At least fourteen flips

Reaching 172 from this 171 example by individual triangle flips, allowing arbitrary changes of affine chart, requires **at least fourteen flips**. There is no claim here that a 172 arrangement exists. Use the mark graph of [00-flips](00-flips.md). Call flips that delete black triangles creators, those that delete white triangles removers. Label a flip by its associated white triangle, called its center. Consecutive flips on a graph path have centers at distance at most two. A path between creators passing through one remover thus spans at most four.

The signed-count argument there leaves only the case where black stays the final majority. To lose six marks, two more removers than creators are needed. Suppose there are at most five creators, i.e. at most twelve flips.

### Local information

Group the eight initial black quadrilaterals into their four pairs at distance two. For each group $G$, use the following sets of initial or potential white labels.

* $Q_G$ consists of the two white quadrilaterals shared by its two black faces.
* $X_G$ consists of the other white neighbors of either black face and of the additional whites adjacent to any other black neighbor of a member of $Q_G$. They are all hexagons. Each of those other black neighbors is a triangle.
* $C_G$ consists of the centers produced by flipping any of those black triangles on its original sides. Each such center is at distance two from its corresponding member of $Q_G$. Any two of the three black beneficiaries of this flip have exactly two possible common white neighbors in the full sign quotient. One is that new center. The other belongs to $Q_G\cup X_G$.

Between distinct groups $G,H$ there is a distance bound $d_{GH}$ equal to 16 for two disjoint opposite pairs of groups and 8 otherwise. The distances from $Q_G\cup C_G$ to $Q_H\cup C_H$ are at least $d_{GH}$. Replacing one of these sets by $X$ reduces the lower bound by two, and replacing both reduces it by four.

I checked exactly these facts by running

    python3 work/1983-4/experiments/04-flips.py

The [checker](../experiments/04-flips.py) uses the initial topes, without a search over mutations. The new center is the XOR of the triangle's three white neighbors modulo complement, because each neighbor toggles one of its three sides. The three black beneficiaries are also forced by these labels, each toggling two sides of the deleted black triangle. Equivalently they are the three adjacent old labels of the new center apart from the deleted triangle. Two vectors at distance two have exactly two common neighbors in the full quotient for $n=32$, by the two orders of toggling the differing bits. The checker returns two quadrilaterals, six hexagons and four possible centers per group.

### Reserving the initial marks

On each initial black quadrilateral reserve its initial mark until the first deletion of an original white neighbor. This is possible since, until such a deletion, all four original neighbors remain and the black face cannot disappear. Earlier removals at this face delete only newly acquired sides, which can use the corresponding newly acquired marks. If no original neighbor ever disappears, the initial mark lasts to the end. Call a group active if either initial mark is removed. At least three groups are active, as only two final marks exist.

To delete an initial white $s$-gon for the first time, at least $s-3$ distinct original black neighbors must previously have disappeared, costing that many creators. In fact immediately before its deletion at least that many original neighbors are missing. For each use the last creator that deleted the missing neighbor. Its center is at distance two from the white $s$-gon because that white was still present then. This cost adds across different groups by the distance bounds, since no black vector is adjacent to two whites at distance at least four. These arguments use only the local mutation incidences, including persistence of adjacency while both faces survive.

If no member of $X_G$ is deleted, the first deletion affecting the reserved marks of an active group $G$ removes both by deleting a common $W_G\in Q_G$. The two black quadrilaterals are still present. At least one original black triangle next to $W_G$ must already have been deleted. At its first deletion all three original neighbors were present, being $W_G$ and two protected hexagons. It therefore flipped on its original sides, giving a forced creator in $C_G$.

### No deletion of a listed hexagon

Suppose $X\in X_G$ is deleted. Three creators are needed near $X$. There must be exactly three active groups including $G$, and the other two groups have no deleted listed hexagon, since the total budget is five. Hence the five creator centers consist of three within distance two of $X$ and one forced center in each of the other two groups.

At least one of those two forced centers is at distance at least eight from $X$. Indeed either its group is opposite $G$, or the other two groups are opposite one another. Such a center is more than four away from every other creator. Its group's $W$ is at least six away from $X$, so this $W$ consumes the group's two initial marks and its third mark must come from this isolated creator. The isolation prevents any other creator in that component. No initial terminal from any other group can join it either, since its first removal would have center in that group's $Q$ or $X$, at distance at least six from the isolated creator. But a component containing a net loss of two initial marks is impossible. Both final marks are untouched in the inactive group, and each component's net loss is a multiple of three.

### Counting the few possible connections

Thus every active group supplies two terminals to a common remover $W_G$, plus a distinct forced creator in $C_G$. In a component with net loss three the initial count is even and at most five, hence four. If there are two such components all four groups are active and at most one creator is unforced. Each of these components needs at least two creators on a path between its two $W$ centers since they are at distance at least eight. With five creators total, one such path uses exactly two. Those two positions are at most two and six from one endpoint, and six and two from the other. Neither can be a forced center by the intergroup distances. This exceeds the unforced budget.

Otherwise one component loses six, hence includes at least three groups. Choose two opposite groups in it and a simple path between their $W$ removers. The centers are distance sixteen apart, requiring four or five creators on the path. With four, each creator has distance at most fourteen to either endpoint and at most six to one. No forced center fits. With five, number the path vertices $0,\ldots,10$, starting and ending at the two $W$ removers. Only positions $1$ and $9$ can contain a forced center of the respective endpoint group. Only position $5$ can hold one from any other group, since it needs distance at least eight to both endpoints. The five-creator path exhausts the budget. Thus exactly three groups are active, and the forced creators occupy $1,5,9$ respectively. The third group's $W$ is off the path because it connects to two terminals and has only one flip neighbor. This accounts for all seven removers.

The creator at position $1$ sends one mark to position $0$. Both remaining marks must go to position $2$. Indeed any remover from position $4$ onwards is within distance twelve of the far endpoint, and the off-path $W$ is at least eight from this creator. The remover at position $2$ therefore has center adjacent to two of that creator's beneficiaries. By the local check, the center either equals the creator's own center or is in its group's $Q$ or $X$. The hexagons are excluded. Both other options have distance at least eight from the forced center at position $5$, but the intervening three edges permit only six. This is the final contradiction.

The proof applies to a fixed initial signed type even if the endpoint labeling or chart is free. The count of forced centers depends on its particular neighborhoods. A separate enumeration or structural estimate is needed for other sizes.
