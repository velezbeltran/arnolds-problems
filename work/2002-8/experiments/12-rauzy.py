"""Finite stress checks for 2002-8 §§7–8. Run with python3, assertions enabled."""
from itertools import combinations
from math import gcd


def replay(k, path):
    """Update the actual two rows and multiply inverse branches on the right."""
    labels = list(range(k))
    rows = [labels[:], labels[::-1]]
    matrix = [[int(i == j) for j in labels] for i in labels]
    for side in path:
        winner, other = rows[side], rows[1 - side]
        w, l = winner[-1], other.pop()
        other.insert(other.index(w) + 1, l)
        for row in matrix:
            row[l] += row[w]
    assert rows == [labels, labels[::-1]]
    return matrix


def loops(k):
    A = [0] * (k - 1)
    paths = [A[:i] + [1] * (k - 1 - i) + A[i:] for i in range(k - 1)] + [A]
    positive = replay(k, sum(paths, []))
    assert min(map(min, positive)) > 0
    for i, path in enumerate(paths):
        matrix = replay(k, path)
        if i < k - 1:
            # Multiply B_i by A^{-1}, over Z.
            for row in matrix:
                for j in range(k - 1):
                    row[j] -= row[-1]
        for r in range(k):
            for j in range(k):
                expected = int(r == j)
                if r == i and j != i:
                    expected += -1 if j < i < k - 1 else 1
                assert matrix[r][j] == expected


def cycles(a):
    n = sum(a)
    shifts = []
    t = 0
    for length in a:
        shifts.extend([n - 2 * t - length] * length)
        t += length
    unseen = set(range(n))
    lengths = []
    while unseen:
        start = x = min(unseen)
        size = 0
        while x in unseen:
            unseen.remove(x)
            size += 1
            x += shifts[x]
        assert x == start
        lengths.append(size)
    return lengths, gcd(*shifts)


def counts(k, limit):
    total = exceptions = transitive = 0
    first = None
    for n in range(k, limit + 1):
        for cuts in combinations(range(1, n), k - 1):
            a = tuple(y - x for x, y in zip((0,) + cuts, cuts + (n,)))
            total += 1
            rows, g = cycles(a)
            d = gcd(*a)
            lifted = len(cycles([x // d for x in a])[0]) == 1
            assert lifted == (len(rows) == g and n % g == 0)
            if lifted:
                assert len(set(rows)) == 1
            elif len(set(rows)) == 1:
                exceptions += 1
                first = first or a
            if len(rows) == 1:
                transitive += 1
                assert sum(x % 2 for x in a) in (1, 2)
    print(k, total, transitive, exceptions, first)


if __name__ == '__main__':
    for k in range(4, 41):
        loops(k)
    print('k, tested, transitive, cyclic exceptions, first exception')
    for k in range(3, 10):
        counts(k, 18)
