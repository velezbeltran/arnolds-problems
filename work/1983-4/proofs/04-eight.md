# [1983-4](../../../catalog/1983/1983-4.json) · Further eight-pair exclusions by exact dependencies

29 December 2026. Candidate finite check on the remaining extensions of [01-eight](01-eight.md). The inputs are its 33 groups, each given by the full sign lists on 36 lines and the chosen line at infinity. I use the original search identifiers from its exception table and number the lines of output **from zero** within a group. An identifier and a string of digits specify one test on that subset, for example `486 23` means the third and fourth full extensions printed by `python3 01-eight.py 486`.

## Exact test

For each tuple $(e,a,b,c,d,w,z)$ use the products
$$
 A=[eac][ebd],\qquad B=[ead][ebc],\qquad C=[eab][ecd].
$$
If all three have the same nonzero sign, then $A=B+C$ gives two strictly positive log differences $u=\log|A/B|$ and $v=\log|A/C|$. For nonnegative integer weights $w,z$ with $w+z>0$, the contribution $wu+zv$ is strictly positive. Conversely, a zero bracket $[eab]$ gives
$$
 \log|[eai]|+\log|[ebj]|-\log|[ebi]|-\log|[eaj]|=0
$$
when all four brackets are nonzero. Treat the logs of unordered nonzero brackets as formal variables.

[04-tuples.py](../experiments/04-tuples.py) checks every sign, weight and the exact cancellation of a nonempty sum of the strict rows modulo these equations. It takes one nonzero reference coordinate $i$ for each coincidence and varies $j$. It only uses equations on the given input, checking unit pivots in integer elimination. Cancellation implies an impossibility for any real realization. Verification is repeated independently for each sign extension in the subset. Thus the search need not guess a correct cyclic order, nor find all possible relations, nor meet any prescribed numerical tolerance.

## Discovery and reproduction

[04-gplp.py](../experiments/04-gplp.py) in strict mode proposes tuples from the order of projected directions on the first extension of a subset, retaining the ones whose three product signs agree in every extension. It eliminates parallel equations and gauge degrees of freedom as in [04-log36](04-log36.md). For the matrix $A$ of the first log differences only, it uses the homogeneous alternative between $Ax>0$ and $A^T y=0$, $y\ge0$, $y\ne0$. The search requests $Ax\ge1$ by homogeneity and minimizes the sum of the components of $Ax$. Large trial dual weights from [04-gplp.cpp](../experiments/04-gplp.cpp), after rescaling to maximum one, can give a useful approximate dependency even when the iteration fails. [04-polish.py](../experiments/04-polish.py) adapts the dependency repair in [01-eight-build.py](../experiments/01-eight-build.py) to print candidate integer weights. The [driver](../experiments/04-eight.py) recovers the original labels and calls the independent integer test.

Use macOS Accelerate and assertions enabled in the experiments directory. Different floating-point implementations may fail to rediscover the weights. Only successful exact checks count. The optional `--save` flag on the driver writes a fresh tuple file for direct reuse with 04-tuples.py.

```sh
set -e
D=$(mktemp -d)
clang++ -O3 -std=c++17 -framework Accelerate 04-gplp.cpp -o "$D/search"
python3 04-polish.py > "$D/polish.cpp"
clang++ -O3 -std=c++17 -ftrapv "$D/polish.cpp" -o "$D/polish"
python3 01-eight.py 61 > "$D/group"
python3 04-eight.py "$D" 0123 < "$D/group"
```

## Subsets

The following 46 tests exclude 86 of the 140 input rows. Each subset on a line uses one dependency. These leave at most **54 extensions over 24 groups**, 15 groups on the first type and nine on the second, before any entropy test. A remaining extension has not been shown realizable by this calculation. The result concerns the two specified projective types only.

Run after the build commands above. Each invocation must finish successfully. The loop regenerates each relevant group once.

```sh
set -e
count=0
while read -r id first second third
do
    python3 01-eight.py "$id" > "$D/group"
    for digits in "$first" "$second" "$third"
    do
        if [ -z "$digits" ]; then continue; fi
        python3 04-eight.py "$D" "$digits" < "$D/group"
        count=$((count + ${#digits}))
    done
done <<'GROUPS'
61 0123
486 23
498 01
514 0123
520 01 2
521 0 2
533 0123
560 01 23
587 01
588 01 3
604 01 23
630 0 23
636 0123
645 0123
650 0 2
658 1 3
1244 1 3
1253 0123
1260 0 2
1269 01 3
1270 0 2
1275 0123
1285 01 2
1308 0 2
1309 0
1335 01 23
1336 0 23
1343 4567 1 23
GROUPS
test "$count" -eq 86
```

The extensions outside those tests are listed for follow-up. Digits still start at zero.

| Group | Remaining digits |
|---|---|
| 486 | `01` |
| 498 | `23` |
| 512 | `0123` |
| 520 | `3` |
| 521 | `13` |
| 560 | `4567` |
| 587 | `23` |
| 588 | `2` |
| 594 | `0123` |
| 605 | `0123` |
| 629 | `0123` |
| 630 | `1` |
| 650 | `13` |
| 658 | `02` |
| 659 | `0123` |
| 1244 | `02` |
| 1260 | `13` |
| 1269 | `2` |
| 1270 | `13` |
| 1285 | `3` |
| 1308 | `13` |
| 1309 | `123` |
| 1336 | `1` |
| 1343 | `0` |

I reran all 46 tests with the driver using the complete extensions regenerated from 01-eight.py. They verified 86 distinct extensions. In particular the final test on group 1343 with digits 23 recovered a dependency on 19390 tuples after the floating-point factorization failed. The integer verification succeeded on both original rows.
