"""Small exact tests of the two trace matrices in 1983-5/exact.tex.

Use python3 25-traces.py. No external libraries. This tests the real-zero
subroutine, not the huge threshold matrices for maximizing over coefficients.
"""
from functools import cache
from itertools import product


def add_term(p, e, c):
    if c:
        p[e] = p.get(e, 0) + c
        if not p[e]:
            del p[e]


def plus(a, b):
    return tuple(x + y for x, y in zip(a, b, strict=True))


def square(p):
    result = {}
    for i, a in p.items():
        for j, b in p.items():
            add_term(result, plus(i, j), a * b)
    return result


def accumulate(p, left, right):
    """Add the product of two elements of Z[t,b] to p."""
    for (i, j), a in left.items():
        for (k, l), b in right.items():
            add_term(p, (i + k, j + l), a * b)


def signature(matrix):
    """Characteristic coefficients by the Faddeev-LeVerrier recurrence."""
    n = len(matrix)
    previous = [[{(0, 0): 1} if i == j else {} for j in range(n)] for i in range(n)]
    signs = [1]
    for k in range(1, n + 1):
        current = [[{} for _ in range(n)] for _ in range(n)]
        for i, row in enumerate(matrix):
            for m, left in enumerate(row):
                if left:
                    for j, right in enumerate(previous[m]):
                        if right:
                            accumulate(current[i][j], left, right)
        coeff = {}
        for i in range(n):
            for e, a in current[i][i].items():
                add_term(coeff, e, -a)
        for e in coeff:
            assert coeff[e] % k == 0
            coeff[e] //= k
        # Exponents are ordered with t first, then b.
        signs.append(0 if not coeff else 1 if coeff[max(coeff)] > 0 else -1)
        for i in range(n):
            for e, a in coeff.items():
                add_term(current[i][i], e, a)
        previous = current
    assert all(not p for row in previous for p in row)

    def changes(values):
        nonzero = [s for s in values if s]
        return sum(a != b for a, b in zip(nonzero, nonzero[1:]))

    return changes(signs) - changes((-1)**j * s for j, s in enumerate(signs))


def test(n, h):
    """Input h is a sparse dict from length-n exponent tuples to integers."""
    assert all(len(e) == n and min(e) >= 0 for e in h)
    h2 = square(h)
    degree = max((sum(e) for e, c in h.items() if c), default=0)
    d = 2 * degree + 1
    box = list(product(range(d), repeat=n))
    zero = (0,) * n
    # Weights have keys (t power, b power, variable powers...).
    w = {(0, 1) + zero: 1}
    for e, a in h2.items():
        add_term(w, (2, 0) + e, -(d + 1) * a)
    for i in range(n):
        e = tuple(d + 1 if j == i else 0 for j in range(n))
        add_term(w, (0, 0) + e, -1)

    @cache
    def diagonal(e, target):
        """Return the target coefficient of the normal form of X^e."""
        for i in range(n):
            if e[i] >= d:
                p = {}
                for a, c in h2.items():
                    if a[i] == 0:
                        continue
                    # Subtract d for the factor and one for differentiation.
                    b = list(plus(e, a))
                    b[i] -= d + 1
                    for t, v in diagonal(tuple(b), target).items():
                        add_term(p, t + 2, -c * a[i] * v)
                return p
        return {0: 1} if e == target else {}

    @cache
    def trace(e):
        p = {}
        for a in box:
            for j, v in diagonal(plus(e, a), a).items():
                add_term(p, j, v)
        return p

    def weighted(weight):
        @cache
        def entry(exponent):
            p = {}
            for e, c in weight.items():
                for j, v in trace(plus(exponent, e[2:])).items():
                    add_term(p, (j + e[0], e[1]), c * v)
            return p
        return [[entry(plus(a, b)) for b in box] for a in box]

    s, u = (signature(weighted(p)) for p in (w, square(w)))
    return len(box), s, u, int(s + u > 0)


if __name__ == "__main__":
    cases = [
        ("0", 1, {}, (1, 1, 1, 1)),
        ("1", 1, {(0,): 1}, (1, -1, 1, 0)),
        ("X^2-1", 1, {(2,): 1, (0,): -1}, (5, 1, 3, 1)),
        ("X^2", 1, {(2,): 1}, (5, 1, 1, 1)),
        ("X^2+1", 1, {(2,): 1, (0,): 1}, (5, -1, 1, 0)),
        ("X+Y", 2, {(1, 0): 1, (0, 1): 1}, (9, 1, 1, 1)),
        ("X^2+Y^2", 2, {(2, 0): 1, (0, 2): 1}, (25, 1, 1, 1)),
    ]
    print("h            order    w   w^2   bit")
    for name, n, h, expected in cases:
        result = test(n, h)
        assert result == expected, (name, result, expected)
        print(f"{name:12} {result[0]:5} {result[1]:4} {result[2]:5} {result[3]:5}")
