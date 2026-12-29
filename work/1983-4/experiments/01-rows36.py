"""Pair up 112 labeled sign lists by directly verified relabelings.

Read output of 02-ranks36.py. Emit 55 lists for the log-bracket test.
See ../proofs/01-rows36.md. The two omitted rows are equivalent to
each other. This script makes no claim about their realizability.
"""
from itertools import combinations
from sys import stdin

TRIPLES = list(combinations(range(37), 3))
INDEX = {t: j for j, t in enumerate(TRIPLES)}


def actions():
    # Each signed permutation fixes the infinity label, zero-based 36.
    for step, a, b, cutoff in [(-1, 7, 13, 8), (1, 12, 5, 6)]:
        for change in (0, 1):
            perm = ([(a + step*i) % 18 for i in range(18)] +
                    [18 + (b + step*i + 9*change) % 18 for i in range(18)] +
                    [36])
            signs = [(-1)**(change + int(i >= cutoff)) for i in range(18)]
            signs.extend([step]*19)
            assert sorted(perm) == list(range(37))
            transform = []
            for i, j, k in TRIPLES:
                x, y, z = perm[i], perm[j], perm[k]
                s = signs[i]*signs[j]*signs[k]
                s *= (-1)**((x > y) + (y > z) + (x > z))
                transform.append((INDEX[tuple(sorted((x, y, z)))], s))
            inverse = [None]*len(transform)
            for u, (v, s) in enumerate(transform):
                inverse[v] = (u, s)
            yield inverse

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    rows = [tuple(map(int, line.split())) for line in stdin if line.strip()]
    assert len(rows) == len(set(rows)) == 112
    assert all(len(row) == len(TRIPLES) and set(row) == {-1, 0, 1}
               for row in rows)
    ids = {r: i for i, r in enumerate(rows, 1)}
    seen = set()
    transforms = list(actions())
    for i, row in enumerate(rows, 1):
        if i in seen:
            continue
        mates = {ids.get(tuple(row[t]*s for t, s in f)) for f in transforms}
        mates.discard(None)
        j, = mates
        assert j > i and j not in seen
        seen.update((i, j))
        if i == 34:
            assert j == 48
        else:
            print(*row)
    assert len(seen) == 112

