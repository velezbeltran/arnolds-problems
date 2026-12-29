"""Check 05-radius.cpp words and emit their seven 30-line restrictions.

See ../attempts/05-radius.md. The cut is label 105.
"""
from functools import cmp_to_key
from itertools import combinations
from math import prod
from pathlib import Path
from runpy import run_path
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled")
base = run_path(str(Path(__file__).with_name("05-repaired.py")))
examples = run_path(str(Path(__file__).with_name("05-types.py")))
det = base["determinant"]
lines = base["LINES"]


def sign(t):
    d = det(lines, t)
    assert d
    return 1 if d > 0 else -1


eps = [1] + [sign((0, i, 105)) for i in range(1, 105)]
common = prod(eps)
eps = [e * common for e in eps]


def compare(i, j):
    if i == j:
        return 0
    return -sign((i, j, 105)) * eps[i] * eps[j]


order = sorted(range(105), key=cmp_to_key(compare))
assert order[0] == 0
assert all(compare(i, j) == -1 for i, j in combinations(order, 2))


def differences(centers):
    pairs = {}
    seq = order.copy()

    def swap(p):
        i, j = seq[p - 1:p + 1]
        assert compare(i, j) == -1
        pairs[i, j] = len(pairs)
        seq[p - 1], seq[p] = j, i

    for p in range(1, 105, 2):
        swap(p)
    assert len(centers) == 1803
    for j in centers:
        assert 2 <= j <= 104 and j % 2 == 0
        swap(j)
        swap(j - 1)
        if j < 104:
            swap(j + 1)
    assert seq == order[::-1] and len(pairs) == 5460
    delta = set()
    for i, j, k in combinations(order, 3):
        new = 1 if pairs[j, k] < pairs[i, j] else -1
        old = eps[i] * eps[j] * eps[k] * sign((i, j, k))
        if new != old:
            delta.add(tuple(sorted((i, j, k))))
    return frozenset(delta)


def changes(other):
    return frozenset(t for t in combinations(range(106), 3)
                     if sign(t) * det(other, t) < 0)


words = [list(map(int, row.split())) for row in sys.stdin]
assert sorted(row[0] for row in words) == [0, 18, 18, 50, 52, 52, 56, 58, 70, 70]
found = set()
for distance, *word in words:
    change = differences(word)
    assert len(change) == distance
    if distance <= 18:
        found.add(change)
        continue
    if all(k < 53 for i, j, k in change):
        subset = [i for i in range(53) if i % 2 == int(i > 40)] + [53, 54, 105]
    else:
        subset = list(range(33, 49)) + list(range(66, 79)) + [105]
    assert len(subset) == 30
    print(*(sign(t) * (-1 if t in change else 1) for t in combinations(subset, 3)))
assert found == {frozenset(), changes(examples["SECOND"]), changes(examples["THIRD"])}
