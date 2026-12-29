"""Perfect projective sign tables obtained by varying only the nine-label set."""
from functools import lru_cache
from itertools import combinations
from pathlib import Path
from runpy import run_path

# Decone at E and negate all nine forms except the first.
ORDER = (0, 41, 34, 30, 28, 24, 20, 16, 4)
E = 105
BITS = {t: 1 << i for i, t in enumerate(combinations(range(9), 3))}


def moves(p):
    for m, (a, b) in enumerate(zip(p, p[1:])):
        if a < b:
            yield m, p[:m] + (b, a) + p[m+2:]


@lru_cache(None)
def score(p):
    return max((m % 2 + score(q) for m, q in moves(p)), default=0)


@lru_cache(None)
def tables(p):
    flags = set()
    for m, q in moves(p):
        if m % 2 + score(q) != score(p):
            continue
        a, b = p[m:m+2]
        mask = sum(BITS[a, b, c] for c in p[m+2:] if c > b)
        flags.update(f | mask for f in tables(q))
    return flags or {0}


def certify():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    first = run_path(str(Path(__file__).with_name("05-repaired.py")))
    other = run_path(str(Path(__file__).with_name("05-types.py")))
    det = first["determinant"]
    base = first["LINES"]
    outside = sorted(set(range(106)) - set(ORDER) - {E})
    for k in outside:
        assert len({det(base, (i,j,k))*det(base, (i,j,E)) > 0
                    for i,j in combinations(ORDER, 2)}) == 1

    samples = set()
    for lines in (base, other["SECOND"], other["THIRD"]):
        for t in combinations(range(106), 3):
            if not set(t).issubset(ORDER):
                assert det(lines, t)*det(base, t) > 0

        def bracket(i, j, k):
            labels = ORDER[i], ORDER[j], ORDER[k] if k < 9 else E
            flips = sum(0 < t < 9 for t in (i, j, k))
            return det(lines, labels) * (-1)**flips

        assert all(bracket(*t) for t in combinations(range(9), 3))
        count = 0
        for i, j in combinations(range(9), 2):
            assert bracket(i, j, 9) < 0
            below = sum(bracket(i, j, k) < 0 for k in range(9) if k not in (i, j))
            count += below % 2
        assert count == 25
        samples.add(sum(bit for t, bit in BITS.items() if bracket(*t) > 0))

    start = tuple(range(9))
    assert score(start) == 25
    assert tables(start) == samples and len(samples) == 3
    print(score(start), len(samples))


if __name__ == "__main__":
    certify()
