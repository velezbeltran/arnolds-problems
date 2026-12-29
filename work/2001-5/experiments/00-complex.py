"""Independent finite checks of the compact angular/depth model in 2001-5.

Compute cellular Betti numbers over F_2 by enumerating every combinatorial
cell, without using the analytic gap lemma or the discrete Fourier proof.
This checks the proposed combinatorics only. Run in Python 3 with assertions.
"""
from collections import Counter
from itertools import product


def levels(support, capacity):
    """Ordered nonempty levels, each listing anchors with repetition."""
    yield ()
    for take in product(*(range(c+1) for c in capacity)):
        if not any(take):
            continue
        row = tuple(x for x, k in zip(support, take) for _ in range(k))
        rest = tuple(c-k for c, k in zip(capacity, take))
        for tail in levels(support, rest):
            yield (row,)+tail


def cells(n):
    for mask in range(1 << (2*n)):
        s = tuple(i for i in range(2*n) if mask >> i & 1)
        if len({i % 2 for i in s}) != 2:
            continue
        # A cluster ends at index i if the gap after slot i is positive.
        sizes = tuple((x-s[i-1]) % (2*n) for i, x in enumerate(s))
        for h in levels(s, tuple(k//2 for k in sizes)):
            used = Counter(x for row in h for x in row)
            real = tuple(k-2*used[x] for k, x in zip(sizes, s))
            assert min(real) >= 0
            least = sum(k % 2 for k in real)//2
            most = sum(real)//2
            assert 1 <= least <= most <= n
            for infinity in range(1+bool(h)):
                yield (s, h, infinity), (len(s)+len(h)-infinity-2,
                                         least, most, max(real) > 1)


def facets(cell):
    s, h, fixed = cell
    for i, x in enumerate(s):
        ss = s[:i]+s[i+1:]
        if len({j % 2 for j in ss}) != 2:
            continue
        # If gap x closes, depth marks pass to the following cluster.
        nxt = s[(i+1) % len(s)]
        hh = tuple(tuple(sorted(nxt if j == x else j for j in row))
                   for row in h)
        yield ss, hh, fixed
    if len(h) <= fixed:
        return
    yield s, h[1:], fixed
    if not fixed:
        yield s, h, 1
    for i in range(1, len(h)):
        yield s, h[:i-1]+(tuple(sorted(h[i-1]+h[i])),)+h[i+1:], fixed


def check(n):
    dim = 2*n-2
    data = dict(cells(n))
    rows = sorted(data, key=lambda c: data[c][0])
    index = {c: i for i, c in enumerate(rows)}
    info = [data[c]+(c[-1],) for c in rows]
    del data
    boundary = []
    seams = Counter()
    for i, cell in enumerate(rows):
        d = info[i][0]
        face = tuple(index[c] for c in facets(cell))
        assert len(set(face)) == len(face)
        assert all(info[j][0] == d-1 for j in face)
        if d == dim:
            seams.update(face)
        twice = Counter(k for j in face for k in boundary[j])
        assert all(mult == 2 for mult in twice.values())
        boundary.append(face)
    assert all(seams[i] == 2-inf for i, (d, _, _, _, inf) in enumerate(info)
               if d == dim-1)
    del index, rows

    def test(predicate, expected):
        sub = {i for i, args in enumerate(info) if predicate(*args)}
        b = [0]*(dim+1)
        pivots = {}
        for i in sorted(sub):
            d = info[i][0]
            assert sub.issuperset(boundary[i])
            col = set(boundary[i])
            while col:
                lead = max(col)
                if lead not in pivots:
                    pivots[lead] = col
                    b[d-1] -= 1
                    break
                col ^= pivots[lead]
            else:
                b[d] += 1
        assert b == [expected.count(d) for d in range(dim+1)], (n, b, expected)
        return len(sub)

    total = test(lambda *args: True, [0])
    top = test(lambda d, a, b, r, f: f, [0, dim-1])
    discr = test(lambda d, a, b, r, f: r, [0, dim-1])
    for m in range(1, n):
        for k in range(m, n+1):
            test(lambda d, a, b, r, f: a <= m and b >= k, [0, 2*m-1])
        test(lambda d, a, b, r, f: r and a <= m <= b, [0, 2*m-1])
    print(n, total, top, discr, 'OK', flush=True)


if __name__ == '__main__':
    print('N, cells, depth-one cells, discriminant cells, mod-2 checks')
    for degree in range(2, 6):
        check(degree)
