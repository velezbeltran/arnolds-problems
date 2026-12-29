[1983-4](../../../catalog/1983/1983-4.json) · 29 December 2026 · Exact straight-line witness

# Attaining 172 at 32 lines

The integer rows in [02-thirtytwo.py](../experiments/02-thirtytwo.py) define distinct lines $a x+b y+c=0$. They attain **346 and 174 regions** in the two colors. Together with the upper bound $\lfloor32\cdot65/12\rfloor-1=172$ in the [paper](../paper.tex) this gives $M(32)=172$ for the unrestricted affine problem.

Run the exact check from the repository root.

    python3 -B work/1983-4/experiments/02-thirtytwo.py

The script forms homogeneous intersections by the cross product, checking that no pair coincides and no third line contains an intersection. For a finite vertex $(x,y,z)$ evaluate every nonincident line there and multiply by $z$ for the affine sign. All four choices of the two incident signs occur in open sectors at the vertex. An open sign vector determines one region by convexity. Parity of its positive count alternates between adjacent regions. Nine pairs are parallel, so the 520 vectors found account for all $1+32+\binom{32}2-9$ regions. Independent runs with [04-even](../experiments/04-even.py) after substituting $x\mapsto x+10y$ and [05-count](../experiments/05-count.py) on the original rows give the same imbalance.

## How the coordinates were found

The search used the two-group geometry in [02-thirtysix](02-thirtysix.md) and [03-exhaustion](03-exhaustion.md). Keep the first sixteen lines as the old group. Use two copies of the triple cluster of the nine-intrusion search. In each cluster a central old vertex lies beyond three new walls, and two other old vertices each beyond just one. The old line group has one parallel pair. The new lines form eight pairs of opposite normals enclosing the origin.

In the notation of 03-exhaustion the lifted triple positions with senses were $(9,+1)$ and $(4,-1)$ modulo sixteen. The cut was at white position five. The old swap list uses positions $9,10,7,4,3,6$ to assign terminal swaps. Position $v$ uses rank $2((v-5)\bmod8)$ at the beginning if $5\le v<13$, and the complementary rank at the end otherwise. Between the initial and final swaps use the eight odd ranks in order followed by blocks $(i,i-1,i+1)$ at

    4 2 6 8 6 4 10 8 12 10 8 6 4 2 14 12 10 8 6 4 2 6 4 10 8 12 10 8 6 14 12 10 8 6 4

This pattern came from adapting the old-word enumeration and new-line rank checks of 03. I then adapted the nonlinear fitting method of 01. Parameterize each normal by angle, sharing angles within the prescribed parallel pairs up to an optional half-turn. Vary the angles and offsets to penalize violations of the desired signs of three-row determinants and of angular gaps. A damped least-squares iteration gave a strict realization, rounded after multiplication by 10,000. Neither search completeness nor floating optimization enters the exact check.

The six old crossings with their separating new walls, one-based, are

| Old pair | New walls |
|---|---|
| 2, 3 | 24 |
| 4, 5 | 24 |
| 8, 9 | 26, 27, 28 |
| 10, 11 | 28 |
| 12, 13 | 20 |
| 14, 15 | 20, 21, 22 |

In particular $\mu=10$. The 171 bound under complete separation at this split remains valid. The positive example here does not depend on the proposed exclusion below ten.
