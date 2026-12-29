"""Enumerate equality at p=14,t=22 and emit exact GP solver inputs.

See attempts/04-dyadic.md for signs and reduction. Pass --solver to emit
the adapted C++ checker, or no arguments to emit the sign lists.
"""
from itertools import combinations
from pathlib import Path
import sys


def checker():
    src = Path(__file__).with_name("01-nine.cpp").read_text()
    for before, after in (
        ("constexpr int n=33;", "constexpr int n=36;"),
        ("for(int e=0;e<n;e++){", "for(int e=0;e<22;e++){"),
        ("cases<25", "cases<3"),
    ):
        assert src.count(before) == 1
        src = src.replace(before, after)
    print(src)


def signs(columns):
    """Reconstruct signs from the entire crossing word."""
    where = []
    time = {}
    order = list(range(22))
    for j, row in enumerate(columns):
        where.append([order.index(i) for i in range(22)])
        slots = list(range(j % 2, 21, 2))
        for x in row:
            slots.extend([x, x - 1, x + 1])
        for i in slots:
            a, b = order[i:i+2]
            assert a < b
            time[a, b] = len(time)
            order[i:i+2] = [b, a]
    assert len(time) == 231
    out = []
    for a, b, c in combinations(range(36), 3):
        if c < 22:
            out.append(1 if time[a, b] < time[b, c] else -1)
        elif b < 22:
            cut = where[c-22]
            out.append(1 if cut[a] < cut[b] else -1)
        else:
            out.append(int(a < 22))  # zeros are placeholders never used
    return tuple(out)


def canonical(columns):
    cycle = columns + [[20-x for x in row] for row in columns]
    cycle += cycle
    return min(signs(cycle[i:i+14]) for i in range(0, 28, 2))


def reversals():
    columns = [[] for _ in range(14)]

    def column(w, j, outer, inner, left):
        if j == 14:
            if not left:
                assert w == list(reversed(range(22)))
                yield canonical(columns)
            return
        outer |= (1 << w[0]) | (1 << w[-1])
        if outer & inner or outer.bit_count() > 14:
            return
        w = w.copy()
        for i in range(j % 2, 21, 2):
            if w[i] > w[i+1]:
                return
            w[i], w[i+1] = w[i+1], w[i]
        yield from blocks(w, j, outer, inner, left, 4)

    def blocks(w, j, outer, inner, left, lo):
        yield from column(w, j+1, outer, inner, left)
        if left == 0:
            return
        for i in range(max(4, lo), 17):
            if (i+j) % 2 == 0:
                continue
            a, b, c, d = w[i-1:i+3]
            if b > c or a > c or b > d:
                continue
            u = outer | (1 << b) | (1 << c)
            v = inner | (1 << a) | (1 << d)
            if u & v or u.bit_count() > 14 or v.bit_count() > 8:
                continue
            columns[j].append(i)
            q = w[:i-1] + [c, a, d, b] + w[i+3:]
            yield from blocks(q, j, u, v, left-1, i-2)
            columns[j].pop()

    yield from column(list(range(22)), 0, 0, 0, 28)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    if sys.argv[1:] == ["--solver"]:
        checker()
    else:
        rows = list(reversals())
        cases = sorted(set(rows))
        assert (len(rows), len(cases)) == (28, 3)
        for row in cases:
            print(*row)
