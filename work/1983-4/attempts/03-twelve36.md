# [1983-4](../../../catalog/1983/1983-4.json) · Twelve intrusions at 36

Candidate reduction using [03-ten36](03-ten36.md), [02-thirtysix](02-thirtysix.md) and their notation. We consider a putative affine excess 218 with a balanced split having $\mu=12$. The argument studies this restricted case only.

## A small ledger

We have $k=0$, $a\ge3$, $b\ge2$, $a+b+2g=12$, $g\le3$ as before. All nine doubles on infinity are opposite new pairs. Indeed if there are $r$ opposite pairs at least $9-r$ old singles need marks, since a similarly oriented pair cannot serve any. The triangle there would cut its old line in opposite affine ends with a retained point between, requiring opposite directional derivatives on it (observation of 05). For $r=0$ at most four marks can be interior or at singleton misses, and there are at most three multiple misses. At $r=1$ there are at most two singleton marks by the residual all-positive interval argument. At $2\le r\le5$ the three multiple misses do not suffice. At $r=6,7$ the necessary $9-r$ marks of depth at least $r$ exceed twelve intrusions, and eight is above the maximum possible depth seven. This proves the claim. In particular every missed chamber, of depth at most seven, is disjoint from infinity even in its closure.

Write $s,R$ for white and black singles and $\alpha,\gamma,u,\beta$ for odd white, odd black, even white, even black multiple misses. Use $w$ for the unused initial capacity and $Q$ for the noninitial white singles. Then
$$
 w\le2,\quad z=s+R+\alpha+\gamma+u+\beta,\quad
 Q=s-2b+w,\quad
 2z/3=P_T+P_L\ge 2b-2\lfloor w/2\rfloor+Q.
$$
The first bound follows by [02-level](02-level.md), $12\ge 7.5+2w$. The identity is the exterior count as $D=v=M=0$. Here the uniqueness estimate used for $b\ge2$ does not matter for this identity.

For the inequality call a new line slack if it has fewer initial slots occupied than incident adverse crossings. At most two lines are slack. Each adverse crossing except possibly the intersection of two slack lines gives two pure new triangles. On a nonslack incident line neither flanking gap has old hits, so each black sector has a new side to another new crossing, forcing a pure triangle. Each such triangle has a unique adverse apex. Also $P_L\ge Q$. In a singleton chamber all old arcs run from its separating side to the opposite chain, so the old crossings act as adjacent swaps throughout that chamber. At an internal white rank (white from inside $B$), the triangle immediately outside the side closes at the first swap there, giving an initial vertex. Every further swap there closes the black face opened at the previous swap at that rank. All its corners are old because its two boundary wires connect between swaps through this chamber, giving a pure old triangle. Every white single occurs at one of these ranks by its inward color.

For reproducibility the following integer calculation retains five rows. The bound on $Q$ uses the outgoing charge and $B_2=0$ at $a=3$. The other bound specific to $a=3$ is the free-ray count.

```python
from itertools import product

for g in range(4):
    for a in range(3, 11-2*g):
        b = 12-2*g-a
        for R, al, ga, u, be in product(range(g+1), repeat=5):
            if R+al+2*ga+u+be > g or (R < g and not al+ga+u+be):
                continue
            s = a+b+R-al+ga
            z = s+R+al+ga+u+be
            if z%3 or (a == 3 and 2*(s+al+u)-(R+ga+be) > 9):
                continue
            for w in range(3):
                Q = s-2*b+w
                if 0 <= Q <= (1 if a == 3 else 2)*R and 2*z//3 >= 2*b-2*(w//2)+Q:
                    print(a,b,g,s,R,al,ga,u,be,w)
```

## The two rows with a black singleton

Here $a=4,b=2,g=3$, with a black singleton $R$, a white triple and a double. The six singleton whites include two successors of $R$. As at ten, on a six-hit support the four middle wires are $A,F,G,D$ in that order. The two initial swaps $X=AF,Y=GD$ precede $R=AD$, followed by $S=FD,T=AG$. The old incoming black face of $R$ is a quadrilateral by the interior triangle at $FG$. Its outgoing face has at least five sides by the complementary diagonals argument. Thus they spend all $D_L=3$.

Consider the opposite old black face on $XS$. It differs from both faces just charged, since it is opposite the incoming face at $X$ and the outgoing face at $S$. It must be triangular. At $X$ the face turns inward along $A$, encountering a finite vertex before the retained segment ends. Thus the triangle with the two finite sides there is bounded. At $S$ the face turns outward along $D$. The third vertex therefore follows $S$ on this ray and must be black in the missed-vertex classification (a white-to-white edge cannot border a black triangle, by 03-nearseparation). The same argument on $YT$ forces a further black vertex on the outgoing ray of $A$ from $T$. These cannot coincide since $A,D$ already meet at $R$. This is impossible. The observation about the extra bounded edge at $X$ is due to 05.

## Three black doubles

Here $a=b=g=3$ and six initial singleton whites accompany three doubles. Each double receives one incoming charge and each white with a nonfree ray has its other ray free by the strong incoming rule at $D_L=0$. Indeed $2\cdot6-3=9$ makes all charges necessary. The doubles have no successors, since a further miss must contain both negative labels, hence have the same separating pair, and a black-to-black outward edge would force a third multiple vertex on the outgoing ray of the first double. To spell out this last point, the old triangle on that edge has a finite inward edge at the second double, so is bounded. The third vertex is also on an inward edge from the second double and outward from the first. All three vertices have the same separator pair. In the sweep of a common separator the third vertex would then be a middle black swap in a triangle of three black swaps, impossible by alternation along the shared wire.

There are six unused lines, each carrying one singleton exit and another interval just as in 02-thirtysix. For each nonterminal singleton $X$ and its double the intervening wall $U$ thus has a triple gap and supports with an empty side. This side is the base of a pure triangle at an adverse pair $A,a$, with $A$ the separator of $X$. The supporting end next to $U$ on $A$ uses $X$ in its nearest slot. These assignments use distinct adverse pairs because the adverse apex has just $U$ negative among the nonincident forms in its affine lift. Consequently the corresponding first slot on $a$ is terminal. Indeed if it too came from a nonterminal it would require another unused empty side at this end or at the other end of $a$. The former is impossible by uniqueness of the adjacent support, and the latter would require a second adverse incidence on $a$, giving two distinct slots at opposite ends. In particular the three terminal slots so assigned are distinct.

As in 03-ten36, each resulting group has a position $x$ for the nonterminal, a sense $e=\pm1$, and a terminal at $x-2e$. The comparison uses the unchanged gap at the adverse apex. Indeed no singleton transposes this gap, and any double separating one of these supporting lines is attached to that line's singleton from the same or opposite end, transposing an old black gap. More explicitly each double has its own unused wall and active separator, so only these double transpositions can occur, with a single preceding swap each. The three black intervals charged by a group are therefore
$$
 x+(e-1)/2,\qquad x-2e-1,\qquad x-2e
 \quad\pmod9
$$
indexing black intervals by the preceding white position. No three such sets tile the nine black intervals. By rotation and reflection take $x=0,e=1$ in the first set. The remaining indices are $1,2,3,4,5,8$. The only further set inside this remainder containing 8 is $\{8,1,2\}$. No set has the remaining three consecutive indices.

## Three white triples

Here $a=4,b=2,g=3,w=1$, with three initial singletons and three white triples. All are terminal, since no black vertex can receive an incoming charge. Their twelve bounded-edge charges exhaust $D_{a,L}$, so their six distinct projective white positions among nine have exactly three adjacent pairs. Indeed every old black interval contains at least one finite edge in one of the two opposite affine pieces, and all such edges are charged. Thus no two unoccupied white positions can be consecutive.

Apply the local maximum proof of 03-ten36 separately to each triple $P$ on its inward wall $V$. That proof up to the last charge contradiction needs no zero old defect. It uses empty adverse flanks, $P_L=0$, terminality, and $w\le1$, all present here. Each of the two neighboring minima is either a singleton exit or a pure base. Every nonempty minimum forces the separator of its singleton to have an occupied slot. If both minima are empty at least one of the two labels has such a slot by $w\le1$. Each such slot, via the clear-segment argument, forces a neighboring terminal singleton next to $P$ in the cyclic white positions. If both labels have slots these are distinct adjacencies. Indeed at $V$ the two ends of the double gap head toward opposite bounding wires of the pair through $P$, and at each endpoint that nearer wire gives the first off-side hit on the corresponding support. Hence these use opposite ends of the transported pair.

Thus exactly the three triple-singleton adjacencies occur. Each triple has at least one neighboring pure minimum, since otherwise both labels have slots. That minimum, on the inward wall $V$, gives a pure base with an adverse apex whose two forms are positive in the pure triangle. Among the two sectors at any one adverse crossing only one can so arise in the affine chart, since the apex has only two nonincident negatives. Hence two triples share the same base. They use the two opposite gap ends, since the adjacent double gap serves just one inward triangle. On $V$ their two double gaps are separated only by the empty base, giving two adjacent terminal triple positions upon sweeping outward. This contradicts the exhaustion of adjacencies.

## One triple and one quintuple

Here $a=4,b=2,g=3,w=0$, with four initial singleton whites. All six misses are terminal and again no two of the remaining white positions are consecutive. By saturation the four unused lines carry a singleton exit each and one of the four triangles at the higher misses, in separate double gaps. We use the angular convention of the last section of 02-thirtysix. The following details explain the changes needed at the quintuple.

Take a miss $P$ of depth $h=3$ or $5$ with inward wall $V$. The transition of 02-four gives a pure base on $V$ at an adverse apex $O=c\cap d$, with singleton exit under $c$ and the chamber of $P$ obtained by flipping $c$ from the pure triangle. At the apex there are $h-1$ negative nonincident labels, including $V$. The two inward walls therefore use distinct adverse apices. At the opposite base $W$ both $c,d$ are negative. Flipping one of them gives a chamber of depth $h$ (the outward wall $W$ itself remains positive), so this other base must serve the same $P$ on its outward side. Hence its singleton exit is under $d$.

No two adverse crossings can occur on the same branch off the supporting side of one active line. They would occur at the two positions of levels two and four, with just one crossing between. That crossing would involve an unused line serving as the base for both pure triangles on that branch. This is impossible since each unused line has only one empty gap. Thus the slots near the ends of supports at the two adverse pairs are distinct.

Reflect if necessary to take the quintuple with $d$ before $c$ clockwise in the shorter arc. For now take this same sense for any $h$. At $c$ from its supporting side toward $O$ exactly $h-1$ lines cross before $d$, the last being $V$. There are $h-2$ off-side hits, the last gap before $d$ being empty. As in 02-four the clear triangle at $V\cap c$ puts the nearer hit at $P$ immediately before that empty gap, with its partner at the next old hit back toward the supporting side. No transposition changes the old gap of the apex since all swaps in outward sweeps use white gaps and the apex gap is black.

Putting $m=(h+1)/2$ and $t$ the lifted white position of $P$, we obtain
$$
 c=t+m,\qquad d=t-m,\qquad
 \text{singleton positions }t+m-1,\quad t-m.
$$
Indeed the position of $P$ is one hit from the apex on $c$, and the corresponding singleton is $h$ hits from the apex there. On $d$ its singleton is $h$ hits from the apex in the other sense. The angular indices follow because the supporting side of $c$ begins at $c-2$ and that of $d$ ends at $d+1$, by 02-thirtysix. With negative sense $e=-1$, reflection gives the formula in both senses
$$
 K=t+(1-e)/2,\quad c=K+em,\quad d=K-em,\quad
 \text{positions }t,\ t+e(m-1),\ t-em .
$$

In positive sense the two unused lines lie in $(d,c)$ by the short-arc observation of 03-exhaustion. Moreover all $h-1$ negative nonincident labels at $O$ have normals in this arc. To see this put the origin in $B$, write forms as $1-n_i\cdot x$ and use the strict convex hull vertices $n_c,n_d$ corresponding to supporting sides. A normal satisfying $n_i\cdot O>1$ outside the arc would put one of $n_c,n_d$ inside the triangle of the origin and the other two normals, by intersecting its segment to the other endpoint with the line $n\cdot O=1$. There are exactly $h$ positions in the arc. Thus these negatives and $W$ fill it.

On $V$ the empty gap has $h-2$ negatives other than $V$, those of the apex except for $V$ itself. The next gap changes $c$ to negative, reaching $h-1$ at the double gap inward of $P$. The singleton exit, with only $c$ negative, has nine preceding crossings and occurs later. Thus the empty gap has at most $9-1-(h-2)=10-h$ preceding crossings. Starting at level eight it has at least $8-(h-2)=10-h$. Equality forces all the other $h-2$ negatives backward. On $W$ the singleton exit under $d$ has seven preceding crossings, before the empty gap in which $h+1$ forms including $d$ are negative. There are at least $7+h$ crossings up to this gap and at most $8+(h+1)-2=7+h$ since $d$ is backward. Thus $d$ alone is backward among these negatives. This yields $W=d+1$ and $V=c-1$. The same reasoning gives the full prescribed lists of changes. At $V$ the first $10-h$ crossings are backward, followed by $c$ forward, then $h-2$ backward before the exit. At $W$ the first seven are backward and the last backward is $d$ just after the empty gap.

Normalize the quintuple at projective position zero and take positive sense. Its three occupied positions modulo nine are $0,2,6$. The other set $t,t+e,t-2e$ must be disjoint and leave no two consecutive unoccupied positions. Trying $1\le t\le8$ and both signs leaves $(5,-1)$ alone. Take the first unused cut $y=1$ and quintuple lift $X=9$ on the left. The second lift $5$ would have $K=6$ and put its base at 7, already used by the quintuple. Thus only lift $14$ is possible with $K=15$. The two short arcs now have disjoint interiors. The labels separating each higher miss are exactly $c$ and the interior labels except $W$.

## Exact checks

The [word search](../experiments/03-words36.cpp) and [rank recovery](../experiments/03-ranks36.py) are the corresponding programs from 02-thirtysix with the above slot substitutions. The six terminal swaps, nine first odd swaps and 46 remaining three-swap blocks are justified as there because all twelve finite-edge charges are spent at terminals. In the quintuple cluster the empty gap of $V$ is 5, inward double 6, exit double 9, with backward positions 0 through 4 and 6 through 8. The empty gap of $W$ is 12, exit double 7 and outward double 13, with backward positions 0 through 6 and 12. The two fixed adverse crossings on their supports have levels four and two respectively. The remaining rank checks are unchanged. All reconstructed signs include infinity.

Run in the experiments directory with assertions enabled. The only changes to the exact [01 obstruction checker](../proofs/01-nine.md) are the number of labels including infinity and the number of cases.

    c++ -O3 -std=c++17 03-words36.cpp -o /tmp/w12
    /tmp/w12 | python3 03-ranks36.py > /tmp/s12
    shasum -a 256 /tmp/s12
    sed 's/constexpr int n=33/constexpr int n=37/;s/cases<25/cases<28/' 01-nine.cpp > /tmp/g12.cpp
    c++ -O3 -std=c++17 /tmp/g12.cpp -o /tmp/g12
    /tmp/g12 < /tmp/s12

The expected sign file has 28 rows and hash `be793c4d7b2402be425bf3cbee9d435f37f0b628ed20cb4bce0d3ca0d88a42c9`. Each candidate admits a positive integer certificate of infeasibility by the log bracket inequalities. Subject to the foregoing reduction this would exclude exactly twelve intrusions. It does not address unrestricted 36-line arrangements or complete the separate ten-intrusion exclusion.
