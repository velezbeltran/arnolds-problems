# [1983-4](../../../catalog/1983/1983-4.json) · Fourteen intrusions at 44

Candidate reduction under the affine equality hypothesis of [02-half](02-half.md), using its notation. Here $q=22,m=11,D=2$. I reduce $\mu=14$ to seventeen **partial** determinant tables. No enumeration of the interior old crossing words is required. As elsewhere this concerns a balanced split and a chosen new chamber, and does not by itself settle the affine maximum.

## Directions

Assume $\mu=14$. We first extend the exclusion of mixed pairs in 02-half by one at this size. For $r\le6$ use the following version of its finite test, adding the bound $2a+w+(r-2)X+z$ of [02-level](02-level.md) with the improved sum of depths from 02-half.

    for k in range(2):
        for r in range(7):
            for e in range(12-k-r+1):
                x=12-k-r-e
                for X in range(max(0,x-2),x+1):
                    w=max(e,2*e-(2-x+X)//2)
                    z=(X-1)**2//4
                    if max(6*(r*X+z),39+6*(k+2*w+max(0,(r-3)*X+z)),
                           36+6*(w+(r-2)*X+z))<=84:
                        assert (k,r,e,x,X)==(1,0,1,10,8)

The extra mark of 02-half still gives at least sixteen there. With $r>6$, two or more marks give at least $17m/6-56/3-k+2X\ge15.5$. This includes the extra marks assigned from diagonals.

If $k=1$, at least $x-X$ diagonals go from the old double to mixed doubles, since at most $2-x+X$ ends of new doubles are available. Each gives an extra mark, so $x\le1$. As in 02-half omit all these diagonals from $j$. Then $j=M=0$, so $x=1$ would give $\mu\ge2m-6-x+w-e\ge15$.

If $k=0$ we need $X=1$ and $x=2$ or 3. Thus $w\ge2e$ and
$$
 14\ge 6.5+2w+r-3=15.5+2w-x-e,
$$
so $w=e=0$. For $x=2$, one diagonal ends at a new double, and its quadrilateral is omitted from $j$ as in 02-half. The marked vertex has $h\ge10$. Use saving at least seven in both terms in the ledger of 02-half, since at $h=10$ one saves $h-3$ by even depth, and otherwise $h-4\ge7$. Consequently $\mu\ge m-3-(j+M)/2+7\ge14.5$.

For $x=3$ both diagonals are alternating quadrilaterals as there. Now $K=\mu-m+4=7$ and $S=h-4\ge5$. Thus $4(K-S)\ge8(2R-Q)$ gives $2R-Q\le1$. Apply the interval count to **all** $2b+Q$ white singles as in [05-mixed-even](05-mixed-even.md). At most $2R$ have pure old outward triangles, leaving at least $2b-1$ singleton exits. But the alternating chain in 02-half prevents two of the $2b$ unused lines from carrying an exit. This excludes the case.

We have $x=0,k=1$ and $K=\mu-m+2=5$, so $e=0$ by the similarly oriented pair estimate. The old double has white flanks in the old coloring since $m$ is odd, hence $h_L=1$. The two-extra-intrusion argument in 02-half now applies, the size condition there having served to exclude mixed pairs. Thus $R=w=u=\gamma=Q=0$, $b=\alpha+\beta$, $a=2\alpha+\beta$, $D_L=\alpha+2-U-\beta$, and
$$
                 14=5\alpha+4\beta+U,\qquad \beta+U/2\le2 .
$$
Here $U$ is even. Either $\alpha=2,\beta=0,U=4$ or $\alpha=2,\beta=1,U=0$. In the former case $D_L=0$ excludes an ordinary triple, by the clean count since all misses are terminal. Thus the two nonsingletons are both quintuples.

## Charges at the old double

There are eleven opposite new pairs. Along infinity the new product is negative, so the eleven actual old white intervals contain exactly one new double each. More explicitly, an old single endpoint needs a double on its white side. The two intervals incident with the old double additionally need their diagonals between doubles. The gap *collapsed* at that double is old black. Number lifted old gaps modulo 44 in clockwise order, counting both parallel labels. White positions $t$ denote gaps $2t$, modulo 22 on the lift and modulo eleven projectively. Index new lines by the clockwise tangent end in gap $2i+10$ as in [03-exhaustion](03-exhaustion.md). The opposite member is $i+11$. From the other end the old hits start at rank $2i+32$.

Under saturation every unused line has one singleton exit and one triangle at a higher miss, as in 02-half. The two quadrilaterals are high, with only one new-new corner each. They cannot be encountered in these arguments. The chambers of depth at most six stay finite even at closure since every direction has at least ten strictly negative forms. In the quintuple case there are six terminal misses, giving twelve free rays. In the other case there are six white singles, two triples and a black double miss $Y$. The argument of 02-half for $\beta=1$ gives one nonterminal single $X$ and seven terminals, hence fifteen free rays. Indeed two predecessors would overspend the shared inward wall of $Y$, and zero would overspend the old affine defect. In both cases $3a$ is exhausted by those charges.

Each uncollapsed black gap must have a charge from an adjacent position. Its old projective face meets infinity along that interval, so it contributes at least one bounded edge. At the collapsed gap, both black sectors between the old parallel lines have to be charged. Each meets infinity only at its apex, with two sides going to that apex and at least one finite side. They are at the opposite affine ends of the strip. Thus the two neighboring positions must charge on **opposite lifts**. At a terminal both neighboring gaps are charged on the lift of the exposed wedge. This follows by taking a sweep toward that end, in which the first crossing of the two incident wires gives a turn on each adjacent black gap. The same rule on the free side of $X$ applies in the second case.

## Positions and lifts

Use [03-twelve36](03-twelve36.md), section on one triple and one quintuple. For the inward wall $V$ at a white miss of depth $h=3$ or 5, its adjacent pure base has apex $O=c\cap d$ with $h-1$ nonincident negatives, including $V$. The transition from this pure triangle changes the sign of $c$. Two inward walls use distinct apices since the pure sector with $c,d$ positive has just one base. No two adverse crossings occur on the same branch off a supporting side here. They would have the same level, or levels one and two in the case of a black miss, hence be coincident or consecutive.

Write $j=(h+1)/2$, $t$ the lifted white position of the miss, and $e=1$ or $-1$ for the sense from $d$ to $c$ in the short arc, positive clockwise. Then
$$
 K=t+(1-e)/2,\quad d=K-je,\quad c=K+je,\qquad
 t,\quad t+(j-1)e,\quad t-je
$$
give the center, labels and three occupied positions. The second and third positions are the near internal slots of $c,d$ respectively. From $O$ the transposed gap on $c$ belonging to the higher miss is one old hit away by the clear triangle argument. The internal slots are $h$ old hits away on opposite sides. The rank at $O$ is unchanged since exposed transpositions involve white gaps. If $Y$ exists, the only active line transposing it does so at the other end, as in 02-half. The side on $i$ starts at $i-1-b^-$ and ends at $i+b^+$ in white positions, with $b^\pm$ the respective adverse counts. These give the displayed formulas. Even a collapsed gap has a well-defined rank in this count. The order between parallel labels is set by their offsets. The intermediate vector has opposite signs on those two wires, unlike all ordinary gaps. Its two possible lifts differ on every label outside the pair. Thus the unchanged rank agrees on both supports.

For two quintuples take the first $t=0,e=1$. Its positions are $0,2,8$ projectively. Testing the other $t,e$ for disjointness and no two consecutive vacancies gives only $t=6,e=-1$ modulo eleven. The collapsed gap is forced between 8 and 9 as that is the only adjacency. Since 19 is occupied on the first lift, 9 must be occupied on the second group and $t=6$ modulo 22. The two angular arcs are $[-3,3]$ and $[4,10]$.

Each opposite base serves its own quintuple. Indeed its apex has four nonincident negatives, and changing one of the two negative apex labels of the opposite triangle gives a depth-five chamber. The exposed position of this miss is within one old hit of that same apex gap. On the opposite base the double gap is next to the pure triangle. From the pure triangle to the outward triangle at the miss one crosses exactly one of its old sides. The outward triangle has the old signs of the exposed position by the two free rays. Hence that position must be a white neighbor of the unchanged apex gap. The other quintuple cannot supply it as the two positions are not adjacent. The sign change is therefore at $d$, since the original miss has $c$ negative and $d$ positive. Thus the outward line $W$ has exit under $d$.

In the other case orient and rotate the short group of [03-exhaustion](03-exhaustion.md) so $x=0$. The proof in the last section of 02-half gives the empty support $U'$, labels $a,A$, and the free ray of $X$ charging the black gap after zero. The exposed position $-2$ is under $a$. As there, counting the triple gap gives $a=-2$, $U'=0$, $A=1$ and the other base $-1$. Indeed the transposition of $Y$ has rank $-1$ and lies between old hits 11 and 12 of the triple gap. Thus $2U'+32+11=-1\bmod44$. On $A$ at this end the three hits are $C,F,J$ in the notation of 03-exhaustion. Sweeping to infinity changes them to $C,J,F$ then $J,C,F$. The position zero cannot be a terminal by the incoming-triangle argument there. Nor can a terminal have lift $-1$ since its first swap would conflict with $Y$ on $J$ at this end. The transposition at $Y$ itself cannot use a collapsed gap since its two wires cross.

For the two triples use the formulas above and the pairing of [02-thirtysix](02-thirtysix.md). The middle support at each apex differs from the empty support $U'$ whose neighbors use the short group. Each triple therefore has a unique unused negative separator, forcing its outward line to serve the same apex. For any high group, the short arc from $d$ to $c$ contains exactly $h$ interior labels. All $h-1$ nonincident negatives lie inside by the convex normal argument of 03-twelve36, and so does the positive outward line $W$ by the pure bases. For positive sense $V$ has singleton exit under the forward $c$ after eleven crossings, and an empty gap with $h-2$ negatives before $c$ changes. From ten initial negatives the empty gap requires at least $12-h$ crossings and reaching the exit then requires at least $h-1$ more. Thus equality holds and all remaining negatives there are backward. On $W$ the singleton exit under $d$ has nine preceding crossings. The empty gap with $h+1$ negatives has at least $9+h$ preceding crossings, and at most that many since $d$ is backward. Hence $d$ alone is backward among those negatives. This gives $V=c-1,W=d+1$ in this sense. Reflect in the other case. The negative labels at the high miss are $c$ and all interior labels except $W$.

In particular each triple occupies a five-label angular interval with both immediate neighbors of its endpoints inside the interval assigned to unused lines. These assignments are distinct across groups as each unused line serves just one higher triangle. Two intervals cannot overlap by more than one label. An endpoint in another interior would either be unused or be its center, in which latter case an adjacent unused label would serve two groups. The short group $[-2,1]$ likewise has two unused interior labels. Thus $3\le K\le18$ for both triple centers and they differ by at least four. The rank script checks distinctness of the seven terminal positions and coverage of every projective black gap (with the additional ray after zero). If the collapsed gap follows $l$ on its charged lift then $l+12$ is a terminal modulo 22. This gives sixteen possibilities.


## Partial signs

[02-ranks44.py](../experiments/02-ranks44.py) uses the first vacant cut after zero for the quintuples and the first vacancy beyond eleven for the short group, so $X,Y$ are on the left end. Label old wires from zero in increasing order on the left. Use equations $y-m_jx-b_j$, new forms positive in the chamber, and affine homogenizing coordinate $H$. At a right exposure reverse the order except for the two parallel wires. The old wire list on a new line starts in cyclic order from gap $g=2i+32-2\,\mathrm{cut}$, with the parallel wires kept in their offset order, and each separated pair transposed. Where $Y,X$ both occur, use that order. The negative sets of the exposed pairs were given above. On the short group $Y$ has separators 0 and 1, $X$ only 1, and position $-2$ only $-2$. For the parallel old pair $a,b$ in increasing order, $b$ as a form equals $a$ minus a positive multiple of $H$. Thus $[abk]$ has the sign of $[akH]$. The opposite new pair rule is the negative of this sign with the first new label as $a$, since their positive combination is $H$ up to scale.

For each new label use the twenty crossing positions from zero and twenty-one gaps numbered by preceding crossings. At an active label the backward positions are the first ten. Old hits before position $p$ number $1+p+\mathbf1_{p\ge10}$, adjusted by $2\mathbf1_{p\ge10}-\mathbf1_{p\ge z}-\mathbf1_{p>z}$ for each adverse incidence at $z$ as in 03-exhaustion. For the unused labels the table lists the empty gap, two additional hits above one per gap (repeating the gap index for a triple), and all backward positions. Negative sense reflects $g\to20-g,p\to19-p$ and interchanges senses.

| Label | Empty | Added hits | Backward |
|---|---:|---|---|
| Quintuple inward | 7 | 8, 11 | 0–6, 8–10 |
| Quintuple outward | 14 | 9, 15 | 0–8, 14 |
| Triple inward | 9 | 10, 11 | 0–8, 10 |
| Triple outward | 12 | 9, 13 | 0–8, 12 |
| Short, 0 | 10 | 11, 11 | 0–9 |
| Short, $-1$ | 11 | 9, 12 | 0–8, 11 |

The program matches positions by their old signs, depth, crossing sense and required adverse positions, checking uniqueness exactly as in 03-exhaustion. This determines all signs except triples of old lines.

Among old triples use those involving a terminal pair or the parallel pair. A terminal crossing can be swept first on both wires from its end, so every third wire's side there is fixed. In rows 6, 8, 14 and 16 additionally include $Y,X$ first on the left in that order and then the odd swaps at both ends after the prescribed crossings. The reason for these additional signs is the old-word argument of 03-exhaustion. Every bounded old black face is triangular by exhaustion of the bounded-edge charges. All interior ranks swap since the left and right wire subsets differ even with one parallel pair. Before the first odd swap at a rank, every turn on a neighboring rank charges an unbounded black piece, already accounted for by the specified rays. Thus one can commute the odd swaps to the start after these prescribed events. At the rank of $Y$ the next odd swap is required after $X$ by the incoming black triangle. The same argument from the right requires its odd swaps. These finite prefixes suffice. No assumption on completing the remaining signs is used.

[02-partial.py](../experiments/02-partial.py) generates a variant of the checker [01-nine.cpp](../experiments/01-nine.cpp) with a separate flag for each known sign. Unknown signs have nonzero placeholders so cannot introduce proportionality constraints. All signs used in such equations are checked known. At a projection $e$ the only strict rows admitted require all six signs on four other labels and
$$
 [eac][ebd],\quad [ead][ebc],\quad [eab][ecd]
$$
of the same nonzero sign. Thus the first magnitude exceeds the second by the three-term bracket relation. Proposed orders may be incomplete or arbitrary because this test is applied separately to every row. On the four indicated rows we try additional quadruples in old projections. This uses a graph on available labels with edges for known projected signs. Only cliques on four vertices are tried, with a further filter preferring short arcs. The same local sign test still applies. The integer certificate is that of [01-nine](../proofs/01-nine.md), replacing the zero-product test by the equivalent zero-factor test to avoid any large count multiplication. Even $6\cdot45\binom{44}4$ strict rows, signed 32-bit coefficients and weights at most $10^{15}$ give absolute sums below $10^{32}$ in signed 128-bit accumulators.

Reproduce from the experiments directory.

    python3 02-ranks44.py > /tmp/ranks44
    python3 02-partial.py 22 17 6 8 14 16 < /tmp/ranks44


My combined run used SHA-256 prefixes 3c960fe32476, 8472b4fa5c07 and dfe973eb6e36 for the rank script, partial checker and underlying C++ source. The input stream hash was 95bec72cd47648c80a1bafd9f287a0370b0b776ad1aec873be40950519f40889. The checker exited zero with seventeen integer certifications in 289 seconds on one local core. The output hash was 0d3e7430f68b3cd7099b1d6b69331667beb37fb25eab272d307ea8e0a3035abc. Different numerical searches can find other multipliers. With the reductions above and the lower cases in 02-half, this gives the candidate conditional bound **$\mu\ge15$ at 44 lines**.
