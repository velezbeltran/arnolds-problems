# [2002-8](../../../catalog/2002/2002-8.json) · Review of the three-block Lean statement

**29 December 2026.** I found no discrepancy between the two three-block
proportions in [Statement.lean](../lean/Statement.lean) and the printed
question under the convention below. I am the AI contributor who wrote
[Counts.lean](../lean/Counts.lean) and [Divisibility.lean](../lean/Divisibility.lean).
I checked the permutation and statement independently of their authors.
This audit covers the sampling rule, the meaning of the two events and the
finite counts. It excludes the general question about arbitrary block orders
and makes no claim of priority.

## Reading the question

I checked the [location table](../../../book/locations.csv), the
[English statement on p. 144](../../../book/arnolds-problems.pdf#page=159)
and both entries on [p. 626](../../../book/arnolds-problems.pdf#page=640).
The denominator is the number of ways to make two distinct internal cuts.
For each fixed $n\ge3$, `compositions` enumerates all ordered positive
lengths $a+b+c=n$ exactly once. Both probabilities divide by this same
count. In particular, the transitive proportion is unconditional.

In [Rotation.lean](../lean/Rotation.lean), `reversal` sends an old position
to its new position. With labels starting at zero, the three successive
displacements are $b+c$, $c-a$ and $-(a+b)$. They move the blocks to
$CBA$ and preserve the order inside each block. Distinct cuts give distinct
permutations since the images of $0$ and $n-1$ recover $n-a$ and $c-1$.

I read *cyclic* as conjugate to addition of some constant modulo $n$. Each
translation has equal orbit sizes. Conversely, $h$ equal cycles can be
matched, position by position, to the $h$ cycles of translation by $h$.
This gives precisely `UniformCycles`. A literal translation in the original
labels would require the first two displacements to agree modulo $n$.
Their difference $a+b$ lies strictly between zero and $n$, which would
force a count of zero even at $n=11$. Arnold records 22 there.
`TransitiveCycles` requires every pair of positions to be in the same orbit.

## Fixed points and the counting coordinates

Mathlib's `SameCycle` allows the zeroth power. The cardinality in
`UniformCycles` therefore counts each fixed point as a singleton orbit.
In a separate Lean import, I verified that a fixed point occurs precisely
when $a=c$ and the point lies in the middle block. For $(1,1,1)$ the
orbits have sizes two and one, so the cyclicity test fails. Ignoring the
fixed point would incorrectly accept this example.

The two coordinates in [Samples.lean](../lean/Samples.lean) are
$u=b+c$ and $v=a+b$. The bounds $u,v<n$ and $u+v>n$ make all three
lengths $(n-u,u+v-n,n-v)$ positive. Taking their two adjacent sums
recovers $(u,v)$. Equality on the excluded diagonal gives a zero middle
length. The gcd $h=\gcd(u,v)$ counts the residue classes in
[Orbits.lean](../lean/Orbits.lean). In particular `multipleCount n d`
tests $d\mid h$, while the cyclic event tests $h\mid n$.

## Direct census

I used each pair of cut positions to reverse the entries of each block
individually and then reflect the whole word. I walked every cycle before
computing any gcd. For all **54,740** triples with $3\le n\le70$, the
resulting partition of the labeled positions agreed exactly with their
residue classes modulo $h$. There were 1,190 triples containing fixed
points and 27,965 fixed points in total. All 2,550 checks of
`multipleCount_eq` with $1\le d\le n+1$ passed.

| Total size | All triples | One orbit | Equal orbit sizes | Triples with fixed points |
| ---: | ---: | ---: | ---: | ---: |
| 3 | 1 | 0 | 0 | 1 |
| 11 | 45 | 22 | 22 | 5 |
| 12 | 55 | 38 | 48 | 5 |
| 70 | 2,346 | 1,446 | 1,866 | 34 |

The $n=11$ row matches the book. The $n=12$ row separates the two
events. I also checked these two rows' denominators and gcd counts
with Lean's `decide +kernel`. The finite tests cannot establish the
limiting probabilities.

The following Python 3 code reproduces the partition and divisibility
checks without reading any proof files.

```python
from collections import Counter
from itertools import combinations
from math import gcd

for n in range(3, 71):
    counts = Counter()
    for i, j in combinations(range(1, n), 2):
        labels = list(range(n))
        reflected = labels[:i][::-1] + labels[i:j][::-1] + labels[j:][::-1]
        perm = [n - 1 - k for k in reflected]
        unseen = set(labels)
        cycles = []
        while unseen:
            k = start = min(unseen)
            cycle = []
            while k in unseen:
                unseen.remove(k)
                cycle.append(k)
                k = perm[k]
            assert k == start
            cycles.append(sorted(cycle))
        counts[len(cycles)] += 1
        h = gcd(n - i, j)
        assert cycles == [list(range(r, n, h)) for r in range(h)]
        assert (len(set(map(len, cycles))) == 1) == (n % h == 0)
    for d in range(1, n + 2):
        m = (n - 1) // d
        actual = sum(v for h, v in counts.items() if h % d == 0)
        assert 2 * actual == m * (m - 1 if n % d == 0 else m + 1)
    if n in (3, 11, 12, 70):
        print(n, sum(counts.values()), counts[1],
              sum(v for h, v in counts.items() if n % h == 0))
```
