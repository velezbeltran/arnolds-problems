# [1983-4](../../../catalog/1983/1983-4.json) · Potential charts at 217

29 December 2026. Finite necessary condition on the two [gallery types](00-gallery.md). This candidate proof restricts a chart of excess 217 to **at most 21 sets of parallel pairs** on the type in [02-projective36](../experiments/02-projective36.py) and **at most 12** on the type in [04-thirtysix](../experiments/04-thirtysix.py), under fixed identifications of their projective lines with the reference labels. An actual realization at 217 is unknown here. The previously checked [nine-pair obstruction](01-cuts36.md) concerns 218.

In both types the projective excess is 209. Even changing all split signs could not reverse which color is the majority because there are at most 18 double hits on infinity. Write $k$ for their number and $G$ for the number with black flanks. The singleton intervals cancel in pairs around infinity, so $2G-k=8$. Each favorable double requires two singleton neighbors. Indeed the line at infinity cannot cross a black triangle between two of its vertices, and a singleton cannot serve two black sectors as its flanks have opposite colors. Thus $2G\le36-2k$, forcing $k=G=8$ by parity.

## Enumeration

Start in a white interval. A half-turn consists of eight blocks singleton–double–singleton, with two more blocks of two singletons. Every label occurs once. Use the antipodal lift positive on label zero and start with the block containing label zero. As in [the nine-pair check](01-cuts36.md), the current sign vector permits single moves to neighboring chambers and double moves at vertices. A superset of possible walks suffices. From the initial signs $s_i$ and the crossing ranks $r_i$, the signs of brackets $[ijH]$ with infinity are $s_i s_j\operatorname{sgn}(r_j-r_i)$ up to a common sign. Normalize this common sign consistently within each group by using the first available nonzero entry whose first label belongs to the least double mask.

[01-eight.py](../experiments/01-eight.py) finds 6624 and 5480 walks, 3312 and 2740 distinct normalized extensions, grouped into 774 and 649 sets of paired labels respectively. In each group retain the signs shared by every member, writing 2 for unknown. The logarithmic contradiction uses only shared signs, so a successful test rules out the entire group.

## Logarithmic test

The checker generator [01-eight-build.py](../experiments/01-eight-build.py) adapts [01-nine.cpp](../experiments/01-nine.cpp). At an input pivot $e$, drop $H$ from the list of projected labels if any $[eHj]$ is unknown. At pivot $H$, drop any label $a$ for which some $[Haj]$ is unknown. Thus the strict rows only involve known signs. Equality rows for coincident directions are known as well. At an input pivot the only coincidence can involve $H$, and at pivot $H$ each of the two retained labels has all its signs known. The bounds from [01-nine](01-nine.md) apply with at most $37\cdot36\cdot33/2=21978$ strict rows. The second search budget additionally uses numerical projections after removing negative components. This only proposes coefficients. Acceptance still requires the exact integer contradiction from 01-nine.

The first search certified 1071 groups. A retry certified 319 of the remaining 352. The public scripts reproduce the two successful subsets, ordering by the masks of paired labels instead of the original search order. I checked exact equality of the input multisets against the original run, and of all 140 residual extension records against the 33 retained groups. The original run required about one CPU hour. Different floating-point arithmetic may affect discovery, so use the same compiler settings.

Run from the experiments directory with assertions and signed overflow checks.

    D=$(mktemp -d)
    for mode in first retry
    do
        python3 01-eight.py "$mode" > "$D/$mode.in"
        shasum -a 256 "$D/$mode.in"
        python3 01-eight-build.py "$mode" > "$D/$mode.cpp"
        clang++ -O3 -std=c++17 -ftrapv "$D/$mode.cpp" -o "$D/$mode"
        "$D/$mode" < "$D/$mode.in" > "$D/$mode.out" || exit 1
        tail -1 "$D/$mode.out"
    done

The two input hashes are respectively

    64aefbec3f9be85628e24c5badb29dcb2b297a8eb66274b6919016e34c3391dd
    7b983cef0633da5fa4ecc5f61ac7ca3fa5067e333d42b8420147a561f456723f

The final rows must say `Certified 1071` and `Certified 319`. The default output of 01-eight.py gives all 1423 merged rows in canonical order. In its `exception` mapping, each key is the original search identifier, each value the one-based canonical position. The 21 positions at most 774 are on the first type. Pass a key as argument, for example `python3 01-eight.py 61`, to obtain every full sign extension in that group for further tests.
