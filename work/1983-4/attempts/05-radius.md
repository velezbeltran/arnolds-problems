# [1983-4](../../../catalog/1983/1983-4.json) · The 85-triple neighborhood at 106

29 December 2026 UTC. **Candidate finite result**, strengthening [05-neighborhood](05-neighborhood.md). Let $\chi$ be the signed determinant table of [05-repaired](../experiments/05-repaired.py). For **simple straight projective arrangements on 106 lines with excess 1854**, there are precisely three signed tables at Hamming distance at most **85** from $\chi$ on increasing triples. They are the tables in [05-types](05-types.md). In particular, after arbitrary relabeling and orientation choices, a different perfect projective type would have to change at least 86 signs. The result does not decide which affine charts are realizable for these three types.

## Search changes

Use the untouched-label and sorting-word proofs of 05-neighborhood with 85 replacing 49. The original majority color still has at least $3710-4\cdot3\cdot85>1856$ faces persisting by the pair-intersection argument. In the proof that positive triple incidence $d_i$ is at least three, the auxiliary cut need avoid at most $5+85<106$ labels. Thus at most 85 labels are touched by the disagreements.

[05-radius.cpp](../experiments/05-radius.cpp) partitions the search by the **largest** untouched label $E$, necessarily in $20,\ldots,105$. Every label above $E$ is required to be touched. At each swap maintain the union of the labels in the disagreements already counted by the first decision of their triple. In addition to the budget check of 05-neighborhood apply the following tests.

* The union of touched and required labels has size at most 85.
* Every required but as yet untouched label needs at least three future disagreement incidences. Their number of labels is at most the remaining budget since each future disagreement contributes three incidences in all.
* A required label with all of its crossings complete must already have been touched. Every triple involving it has had its first decision. This test only needs to be applied at the very swap completing its last crossing.

For speed the algorithm accumulates the forced prefix bound as the proposed center $j$ increases. Just before using center $j$ the sum covers exactly the pairs of slots $(i,i+1)$ with $i$ even and $0\le i<j-2$. These slots stay put during this block. The values of their individual lower bounds depend only on their two labels and those labels' pending crossings, which also stay unchanged during the block. The first future block meeting such a pair must have center $i+2$ if either label still needs a crossing. In fact the only other center meeting it is $i$, and reaching that center from $j$ requires first using $i+2$ by the drop rule. Therefore the sum is a lower bound on **future** disagreements after this block, by the unique-middle-label argument in 05-neighborhood. If it exceeds the budget even before the block we can also discard all higher centers, since all summands are nonnegative.

In the recursive call with lower endpoint $l=\max(2,j-2)$ the passed sum covers $i<l$ when $l>2$. Remove the term $i=l-2$ before trying the first center $l$, or start afresh with zero for $l=2$. Each increase of two to a new proposed center $j$ adds the single term $i=j-4$. This explains both updates of the running bound. The lowered rank-104 block never invalidates the pair estimate, since $i<j-2$ implies $i+2\le102$.

## Eliminating the extra words

At $E=105$ the search gives the following multiplicities. All other cuts give zero words with the required incidences.

| Hamming distance | 0 | 18 | 50 | 52 | 56 | 58 | 70 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Words | 1 | 2 | 1 | 2 | 1 | 1 | 2 |

[05-radius.py](../experiments/05-radius.py) reads the words and reconstructs every changed triple by recording when pairs cross. It also verifies equality of the first three tables with the three realized examples. For each other word the program prints the signed table on a subset of 30 labels, in increasing order of labels and then lexicographic order of triples. If all changed triples lie below 53, use the evens from 0 to 40, odds from 41 to 51, and 53, 54, 105. Otherwise use 33 through 48, 66 through 78, and 105.

In each restriction the [01-nine](../proofs/01-nine.md) checker produces an integer contradiction. Indeed, a real realization of the whole table would realize every restriction. At each pivot $e$ the identity
$$
[eac][ebd]=[eab][ecd]+[ead][ebc]
$$
forces the log absolute product on the left to exceed that of the last term whenever all products have the same nonzero sign. Summing a nonempty family of such strict linear inequalities with positive integral multipliers yields the contradiction $0>0$ when the coefficient vector vanishes. The checker tests this last condition with exact integers. Here all brackets in the input tables are nonzero, so no equality elimination is needed. The smaller dimension only improves the integer bounds in 01-nine.

## Reproduction

Run in the experiments directory with assertions enabled. The two textual replacements only adjust the size of the restriction and the number of input rows. The temporary directory should be empty.

    tmp=$(mktemp -d)
    python3 05-types.py
    python3 -c 'import runpy; [print(*r) for r in runpy.run_path("05-repaired.py")["LINES"]]' > "$tmp/rows"
    clang++ -std=c++17 -O3 -Wall -Wextra -Werror 05-radius.cpp -o "$tmp/search"
    "$tmp/search" < "$tmp/rows" > "$tmp/words"
    python3 05-radius.py < "$tmp/words" > "$tmp/signs"

    sed -e 's/constexpr int n=33/constexpr int n=30/' -e 's/cases<25/cases<7/' 01-nine.cpp > "$tmp/cert.cpp"
    clang++ -std=c++17 -O3 -ftrapv "$tmp/cert.cpp" -o "$tmp/cert"
    "$tmp/cert" < "$tmp/signs"

Require success throughout, one verification per cut from 105 through 20, and seven certified restrictions. The integer determinant bounds are those of 05-neighborhood. All masks have at most 105 positions, and each ordinary local cost is at most 103 plus at most one rejection charge of 86. Even summing 52 prefix bounds of at most $3\cdot104$ stays below 17000.

### Run record

The first completed run of the search used the development version with a visited-state counter and cut histograms, taking 606 CPU seconds. The saved checker c47ca172fa47 uses the same recursion with per-cut count assertions. The word stream SHA-256 was
`e2677ecc1684841850aec621e26de158f99a546aa0a6c302b1a96c52d975319c`.
The script 9abb24c709f9 gave signs of SHA-256
`040e18084fb9d5aab6950ec0abf69371036cc9e495a60b5a376bda32f6cadf08`.
Adapting 01-nine.cpp dfe973eb6e36 as shown certified all seven with 5215, 8195, 7765, 7523, 4776, 4776, 4776 positive multipliers respectively. The support sizes may depend on numerical discovery, while acceptance checks an exact integer equation.
A second run using the saved checker c47ca172fa47 with
`-ftrapv` completed all 86 cuts and reproduced the same
word stream SHA-256.
