# [1983-4](../../../catalog/1983/1983-4.json) · External audit of the sevenfold case

**2026-12-29 UTC, v1 · review of a computer-assisted candidate proof.** I checked the claimed maximum 120 for 28 distinct straight affine lines invariant under a rotation of order seven. The book asks for the unrestricted maximum as a function of the number of lines, p. 50, with Tabachnikov's comment on p. 423. The first unresolved extension of this sweep is five or more free orbits. I found no gap invalidating the stated four-orbit obstruction.

Reviewed versions, identified by the first twelve hexadecimal digits of their SHA-256 digests, are [03-angular.md](03-angular.md) `d7c4cbda79eb`, [03-angular.cpp](../experiments/03-angular.cpp) `9c5a49b2db34`, [03-seven.py](../experiments/03-seven.py) `ca09fa52c5e4`.

## Exhaustiveness and boundary cases

* A generic change of the independent positive offsets preserves each finite vertex order and the order in parallel classes. A vertex from two nonparallel lines in distinct orbits has radius strictly larger than either offset unless it is a foot, a linear coincidence. A same-orbit vertex has radius a fixed factor strictly greater than one times that offset. A birth from any unused orbit has its own independent offset. These observations justify removing birth ties without assuming that distinct vertex orbits have distinct radii.
* Radius ties of simple vertices occupy disjoint angular slots modulo one period. Reusing a slot would mean the same physical point after rotation. A face gaining its last possible corner cannot extend past its farthest vertices if bounded. In particular if several tied swaps are processed in sequence, a surviving arc that is about to disappear still has an endpoint event to pay for. A newly opening middle face cannot be an old face orbit. Radius attains a local minimum at the event in the closure of the new face, hence a global minimum by convexity. A disappearing orbit was already present below that radius.
* For a tied terminal position, the faster branch must stay on the left at finite radius by strict monotonicity of the difference. The sign of the velocity correction in `finish` agrees with this and its magnitude difference is at most eight against unit spacing ten. Unrestricted phase ranks are sufficient because only like signs are compared. With paired directions and opposite central and generic-infinite colors there is precisely one oppositely oriented orbit pair. Fixing the equal pair at zero leaves the other phases \(u,u+1/2\), \(0<u<1/2\). The possible comparisons across the shift \(7/2\) cannot change anywhere inside that interval. Both phase ties and antipodal ties persist at \(u=1/4\).
* At a birth just after an old period, let \(l_1,l_0\) be the lifts of the old plus and minus branches of orbit zero. The new plus must finish to the right of that plus, and the new minus to the left of the next minus. The loose lift range \([l_1,l_0+1]\) follows just from phases lying in one period. The original code tightens both ends by the terminal comparisons. For the wrap swap it uses the successor in the next period, subtracts one from the lift moved to position zero, and rebases. Only relative lifts matter.
* The gap labels alternate in color. Consequently at most four ordinary black names are active and a fresh name never conflicts with 7. When the old gap closes and its name can be reused, the new count starts at one. Omitting the final upper-bound test on an orbit that disappears, or allowing four central corner orbits already at smaller sizes, only relaxes rejection. An actual bounded quadrilateral needs a third corner while active, consuming the one extra charge even when the fourth comes at the same radius.

## Second computation

I ran the original C++ program with undefined-behavior and bounds sanitizers and the original Python checker. I also wrote [a second enumeration](../experiments/08-angular.cpp), re-anchoring before each operation, comparing final positions and velocity ties separately, using the wider lift range, and encoding active orbit membership by bit masks. Its independent recursion guard is 60. Both enumerations gave the following rows, including exact agreement on reachable state counts.

| Case | Phase lists | States | Maximal depths for one to four orbits |
|---|---:|---:|---|
| White center | 75 | 987403 | 2, 10, 27, 49 |
| Black center | 75 | 285592 | 1, 8, 20, 37 |
| Quadrilateral allowance | 12 | 714108 | 3, 14, 29, 53 |

The lower depth bound \(ph^2/2-1\) from finite crossing orbits and births exceeds the relevant maxima. I separately checked the witness by [field arithmetic and sign vectors](../experiments/08-seven.py). With \(d=2\cos(2\pi/7)\), the relation \(d^3+d^2-2d-1=0\) follows from summing seventh roots of unity. It is irreducible by the rational root test, with one root above 1 by monotonicity there. The second program reduces all determinants in the integer basis \(1,d,d^2\) before isolating their signs. It finds exactly seven parallel pairs and no triple. Every face has a finite vertex since the directions span the plane. Enumerating four sectors at each vertex and identifying equal sign vectors counts each region once by convexity. The counts are 140 and 260.

From the repository root run

```sh
c++ -std=c++17 -O3 work/1983-4/experiments/08-angular.cpp -o /tmp/audit08
/tmp/audit08
python3 work/1983-4/experiments/08-seven.py
```

## Degeneracies and arithmetic

I checked the [projective identity](../attempts/03-projective.md) by the cone section and edge count given there. A projective pencil is harmless. Seven lines through the rotation center cost at least \((21+7-3)/3\) in the upper bound, and all affine faces then have full orbits. Otherwise the signed difference is congruent to plus or minus one modulo seven. A single orbit of finite triples can be resolved in either direction by varying an orbit represented once at a triple. All seven old local patterns are rotated copies, so the new triangles can all be chosen favorable. At infinity triple hits instead force positive slack in the projective identity. The remaining parallel-pair counts 0, 7, 14 give the exclusions in the reviewed proof. In particular the intermediate bound \(3\Delta\le382\) for seven pairs requires both even parity and the residue restriction to conclude 120.

For the [unrestricted 28-line certificate](../experiments/05-count.py) I separately enumerated vertex sign vectors on the integer input. The result was seven parallel pairs and 266 versus 134 regions, giving the stated comparison with 132.
