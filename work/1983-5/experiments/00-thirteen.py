"""Exact rational check of 13 maxima of a ternary quartic.

Run with python3, see ../proofs/00-thirteen.md. Each of two square
coordinates is either active or zero. In each case the radial equation
is a cubic. Three sign changes certify three simple roots.
Quadratic range checks then justify all square and Hessian signs.
"""
from collections import Counter
from fractions import Fraction as Q


TAU = Q(1, 1000)
ETA = Q(1, 10**7)
U = (Q(-1, 100), Q(0), Q(1))
S = (Q(3, 8), Q(-1), Q(1, 2))
D = tuple(u - s for u, s in zip(U, S))
W = tuple(u + TAU * s for u, s in zip(U, S))


def value(p, x):
    a, b, c = p
    return a + x * (b + c * x)


def sign_on(p, left, right):
    """Return zero if the sign on the closed interval is uncertain."""
    values = [value(p, left), value(p, right)]
    if p[2]:
        turn = -p[1] / (2 * p[2])
        if left < turn < right:
            values.append(value(p, turn))
    return int(min(values) > 0) - int(max(values) < 0)


def cubic(terms, x):
    result = -ETA * (x - 3) * (x - 4) * (x - 5)
    for weight, p in terms:
        result -= 2 * weight * value(p, x) * (p[1] + 2 * p[2] * x)
    return result


def root(terms, active, inactive, left, right):
    fl, fr = cubic(terms, left), cubic(terms, right)
    if fl * fr >= 0:
        raise ValueError("missing strict sign change")
    negative = len(active) + int(fl > 0)
    for _ in range(80):
        if all(sign_on(p, left, right) > 0 for p in active):
            transverse = [sign_on(p, left, right) for p in inactive]
            if all(transverse):
                return negative + transverse.count(-1), left, right
        mid = (left + right) / 2
        fm = cubic(terms, mid)
        if not fm:
            left = right = mid
        elif fl * fm < 0:
            right = mid
        else:
            left = mid
    raise ValueError("failed to certify signs")


cases = [
    ("vz", [], [S, D], [], [2, "7/2", "9/2", 6]),
    ("z", [(TAU, S)], [U], [S], ["1/4", "3/4", "5/4", 2]),
    ("v", [(TAU / (1 + TAU), D)], [W], [D], [-3, -2, 0, 1]),
    ("axis", [(1, U), (TAU, S)], [], [U, W], ["-1/5", "-1/20", "1/20", "1/5"]),
]
indices = Counter()
for label, terms, active, inactive, split in cases:
    for a, b in zip(split, split[1:]):
        index, lo, hi = root(terms, active, inactive, Q(a), Q(b))
        count = 2 ** len(active)
        indices[index] += count
        print(label, lo, hi, "count", count, "index", index)
if indices != {1: 1, 2: 13, 3: 13}:
    raise ArithmeticError(indices)
print("Verified", sum(indices.values()), "real Morse critical points,", indices[3], "maxima.")
