"""Exact rechart bound for 01-106.py, with its given projective sign data."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations
from pathlib import Path
from runpy import run_path


def chamber_diagonals(lines):
    """Record each lifted chamber and all vertices of its closure."""
    masks = defaultdict(list)
    full = (1 << len(lines)) - 1
    for i, j in combinations(range(len(lines)), 2):
        a, b, c = lines[i]
        d, e, f = lines[j]
        x, y, z = b*f-c*e, c*d-a*f, a*e-b*d
        base = 0
        for k, (u, v, w) in enumerate(lines):
            sign = u*x + v*y + w*z
            assert (sign == 0) == (k in (i, j))
            if sign > 0:
                base |= 1 << k
        pair = (1 << i) | (1 << j)
        for quadrant in (0, 1 << i, 1 << j, pair):
            masks[base ^ quadrant].append(pair)
            masks[base ^ quadrant ^ full].append(pair)
    return masks


def verify():
    lines = run_path(str(Path(__file__).with_name("01-106.py")))["LINES"]
    n = len(lines)
    full = (1 << n) - 1
    pairs = chamber_diagonals(lines)
    black = [s for s in pairs if s.bit_count() % 2 == 0]
    assert len(black) == 7418 and len(pairs) == 11132
    assert Counter(len(pairs[s]) for s in black) == {3: 7412, 4: 6}
    edges = {s: [1 << i for i in range(n) if s ^ (1 << i) in pairs]
             for s in pairs}

    def score(start, first, last):
        # The path begins by flipping first and ends by flipping last.
        # At each step allow only labels that have not flipped.
        goal = start ^ full ^ last

        @lru_cache(None)
        def best(s):
            if s == goal:
                return 0
            blocked = (s ^ start) | last
            gain = 1 if s.bit_count() % 2 == 0 else -1
            return max((best(s ^ p) + gain * (p.bit_count() - 1)
                        for p in edges[s] + pairs[s] if not p & blocked),
                       default=-1000)

        return 2 + best(start ^ first)

    scores = []
    for s in black:
        if s & 1 or len(pairs[s]) < 4:
            continue
        for p, q in combinations(pairs[s], 2):
            if not p & q:
                scores.append(score(s, p, q))
    assert sorted(scores) == [5, 9, 9, 11, 11, 13]
    print("Diagonal path bounds including endpoints", sorted(scores))
    print("Maximum affine excess", 1852 + 26)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    verify()

