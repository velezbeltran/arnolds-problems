[1983-4](../../../catalog/1983/1983-4.json) · 2026-12-29 UTC · Candidate propagation bounds at other sizes

The [mutation graph](00-flips.md) with [reserved initial marks](04-flips.md) gives these lower bounds for reaching the unrestricted integer ceiling by individual projective triangle flips, with free chart changes. The initial data are the specific [40 and 80](../experiments/02-forty.py) and [48](../experiments/05-fortyeight.py) integer witnesses. These are lower bounds on path length, without any implication that a ceiling arrangement exists.

| Lines | Initial score | Candidate target | Black marks initially | At target | Flips required |
|---:|---:|---:|---:|---:|---:|
|40|267|269|12|0|18|
|48|384|387|12|0|22|
|80|1065|1072|32|2|42|

Run with Python 3.10 or newer and assertions enabled.

    python3 work/1983-4/experiments/04-propagation.py

The [verifier](../experiments/04-propagation.py) uses integer and rational arithmetic. It computes the initial projective sign vectors and their neighbors $N$ exactly as in 00-flips. Every initial mark is a separate black quadrilateral. The target counts follow from the [ceiling equality conditions](../attempts/03-projective.md) for multiples of four. If black becomes the minority, the necessary change in signed projective excess already exceeds twice the displayed bounds. Otherwise for $a$ creators the total number of flips is $2a$ plus the mark decrease divided by three.

Group consecutive marks in increasing canonical binary order into pairs $G_i$, indexing groups from zero. Put $U_i=\bigcup_{x\in G_i}N(x)$ and let $Q_i$ be the white quadrilaterals in $U_i$. Each such quadrilateral neighbors both members. Reserve initial marks until the first deletion of an original neighboring white. A group is active if any of its original marks is removed. An inactive group accounts for two final marks. A first deletion affecting group $i$ removes some white $w\in U_i$, before either member of $G_i$ can disappear. It therefore requires at least $|N(w)|-3$ distinct original black neighbors outside $G_i$ to have already disappeared. This gives a quantitative certificate even if different groups share such black neighbors.

## Weighted counts for 40 and 80

Give each black label $b\in N(w)\setminus G_i$ for $w\in Q_i$ owner $i$, verified unambiguous. For any $w\in U_i$ discard labels belonging to other owners from $N(w)\setminus G_i$. Let $d$ be $|N(w)|-3$ minus the number discarded. The verifier checks $d>0$. For each remaining label set its weight at $i$ to the maximum of $1/d$ from all such choices of $w$, or zero if none. Every active group receives total weight at least one from the initial black labels ever deleted, since at least $d$ eligible neighbors had to disappear. The weight sum across all groups at any one black label is at most one, checked directly.

Thus at least six and fifteen creators respectively are needed. At equality all creators delete distinct original labels of weight sum exactly one, comprising a subset of the saturated set $S$. Every active group gets exactly one and there are exactly zero and one inactive groups respectively. All final marks are accounted for by inactive groups.

For this equality case write $W$ for the initial whites $w$ with $|N(w)\setminus S|\le3$. Every initial white ever deleted lies in $W$. Every original black $b$ first deleted must still have every original neighbor in $N(b)\setminus W$. Thus the three bits toggled in creating its white center include all those corresponding to these forced neighbors. If there are more than three forced neighbors, deletion is impossible. Otherwise a lower bound for distance of the center from a test vector is the distance after toggling the forced bits minus the number of remaining toggles.

The verifier identifies group 1 at 40 and group 12 at 80 with the following properties. At 80 it also finds group 15 with $U_{15}\cap W$ empty, so the designated group must be active at both sizes.

* $U_i\cap W=Q_i$ is nonempty. The first white deletion affecting the group consumes both terminal marks at once. It requires deletion of a triangle $b$ owned by the group.
* Each such saturated owned label is a triangle with only one neighbor in $W$. Its three original sides still apply at the required deletion. Since each owned label has weight one at this group, only one of them is ever deleted.
* The resulting forced creator center has distance greater than four from any possible other creator center by the forced-bit bound. Its distance to every initial terminal outside the group exceeds three.

A creator can connect to another creator through one remover only at distance at most four, and can connect directly through a remover to an initial terminal only at distance at most three. The component of the isolated creator therefore has no other creator and can consume only these two initial marks. To see that it must consume them, the remover of their common quadrilateral receives a third mark. It cannot receive any other original mark because only those two initial quadrilaterals neighbor it. It must therefore receive a created mark. The forced creator is within two of this remover and every other creator is more than four from the forced center, so the source can only be the forced creator. With all final marks already elsewhere, this violates divisibility by three. This gives $a\ge7,16$ respectively.

## Separation at 48

Here all six groups are active. Set $E_i$ equal to $U_i$ together with the neighbors of every original black triangle next to a member of $Q_i$, and let $C_i$ be the centers of the flips of these triangles on their original sides. If any initial white in $E_i\setminus Q_i$ is deleted, reserve three creators for this group (two for group 5). Indeed its degree is at least six (five for group 5), and one can use the last deletions of the missing original black neighbors before this white first disappears. Their centers lie within distance two of this white. Otherwise reserve just one creator with center in $C_i$ as in [04-flips](04-flips.md). Reservations are disjoint since different $E_i$ are separated by at least four, so have disjoint sets of neighboring black labels.

Suppose $a\le8$. Call a creator spare if not reserved. From a group 5 terminal a path must reach another group, since both initial marks of group 5 together cannot have a positive loss divisible by three. Such a path runs from a remover in $E_5$ to a remover in some $E_j$, $j\ne5$. Along the path consecutive creators have centers within four, and the end creators lie within two of the end remover centers.

The sets $E_5,C_5$ are separated by at least twelve from $E_j,C_j$ for each other $j$. If seven or more creators are reserved then at most one is spare, and only one group can have multiple reservations. Thus the group 5 reservations and all others have distance at least ten, too far to connect even through one spare. Starting or ending the path without a reservation on the corresponding side would also require spanning at least ten with just one spare.

If exactly six creators are reserved, each is in $C_i$ for its own group. The path must use the reserved group 5 creator, both spare creators and another reserved creator in that order. Indeed without one of the two end reservations it can span at most ten before meeting the opposite side, and fewer than two spares cannot bridge twelve between reservations. Thus both spares lie within eight of $C_5$. But $Q_2\cup C_2$ lies at distance at least twenty from $Q_5\cup C_5$, and the $Q_i\cup C_i$ for distinct groups have mutual distance at least eight. Hence the group 2 remover cannot connect to any creator except its own, which cannot connect to another creator or any other group's terminal remover. Again the two group 2 marks cannot be consumed in isolation. This proves $a\ge9$.
