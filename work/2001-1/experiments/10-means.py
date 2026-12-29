"""Exact tests for 10-means.md, using rational arithmetic."""
from fractions import Fraction as F
from functools import cache
from math import comb
m, l = (50, 543)
M = l * l + m * m
X, V = (F(-376, 25), F(1, 2))

def a(u, t, r=1):
    R = r * r - t * t
    I = 2 * r * t
    p = R * l + I * m
    q = I * l - R * m
    x = X * M * r * r + u * p + V * q
    y = u * q - V * p
    # Return M^2 times the scaled octic.
    br = -m * q - l * p
    bi = m * p - l * q
    return (r * r + t * t) ** 2 * (x * x + y * y) + r * r * y * (br * y - bi * x)

def coeff(f, n):
    row = [f(F(i)) for i in range(n + 1)]
    out = [0] * (n + 1)
    basis = [F(1)]
    for j in range(n + 1):
        for k, b in enumerate(basis):
            out[k] += b * row[0]
        row = [y - x for x, y in zip(row, row[1:])]
        basis = [(x - j * y) / (j + 1) for x, y in zip([0] + basis, basis + [0])]
    return out

def bern(f, n, a0=0, a1=1):
    z = coeff(lambda s: f(a0 + (a1 - a0) * s), n)
    return [sum((z[k] * F(comb(i, k), comb(n, k)) for k in range(i + 1))) for i in range(n + 1)]
# Each complex number is an exact pair.

def add(z, w):
    return (z[0] + w[0], z[1] + w[1])

def mul(z, w):
    return (z[0] * w[0] - z[1] * w[1], z[1] * w[0] + z[0] * w[1])

def twice(z):
    return add(z, z)

def norm(z):
    return z[0] ** 2 + z[1] ** 2

def trace(S, P, L, R):
    # The two roots have sum S and product P.
    # Reduce (1+t^2)(L+tR) to g+h*t, then multiply by g+h*(S-t).

    def shift(g, h):
        r, i = mul(P, h)
        return ((-r, -i), add(g, mul(S, h)))
    j, k = shift(*shift(L, R))
    g, h = (add(L, j), add(R, k))
    p = add(g, mul(S, h))
    scale = add(mul(g, p), mul(P, mul(h, h)))
    z = (p, (-h[0], -h[1]))

    def part(z):
        w = add(twice(z[0]), mul(S, z[1]))
        return w[0] * scale[0] + w[1] * scale[1]
    z1 = shift(*z)
    z2 = shift(*z1)
    z3 = shift(*z2)
    z4 = shift(*z3)
    return (norm(scale),part(z1),part(z2),part(z3),part(z4),part(z))

@cache
def moments(u):
    A = trace((m, 0), (1 - l, 0), (X + u, 0), (V, 0))
    B = trace((-m, 0), (1 + l, 0), (X - u, 0), (-V, 0))
    C = trace((0, l), (1, m), (X, V), (0, -u))

    def total(i):
        return A[i] * B[0] * C[0] + A[0] * B[i] * C[0] - 2 * A[0] * B[0] * C[i]
    return (A[0] * B[0] * C[0], total(1), total(2), total(3), total(4), total(5))

def positive(f, n):
    assert min(bern(f, n, -3, -2)) > 0
if not __debug__:
    raise RuntimeError('Assertions required')
for j, s in enumerate([-1, -1, 1, 1, -1, -1, 1, 0, 1]):
    v = bern(lambda u: coeff(lambda t: a(u, t), 8)[j], 2, -3, -2)
    assert min((s * x for x in v)) > 0 if s else not any(v)
for t in (-20, -1, 1, 40):
    positive(lambda u: (1 if abs(t) == 1 else -1) * a(u, t), 2)
for x, y in [(-20, -1), (-1, F(-1, 10)), (F(-1, 10), F(-1, 50)), (F(-1, 50), 0), (0, 40)]:
    for j in range(9):
        positive(lambda u: bern(lambda t: (550 * t * M) ** 2 - a(u, t), 8, x, y)[j], 2)
# At -34 the possible coefficient for an additional affine singularity.
t = -34
p = (1 - t * t) * l + 2 * t * m
q = 2 * t * l - (1 - t * t) * m
positive(lambda u: 3 * (1 + t * t) * (u * q - V * p) + (m * p - l * q) * (X - u - t * V), 1)
positive(lambda u: moments(u)[0], 12)
positive(lambda u: 20 * moments(u)[1] + moments(u)[2], 12)
positive(lambda u: moments(u)[0] - 10 * moments(u)[2], 12)

def delta(br, bi, w):
    # M^8 times the binary determinant discriminant.
    A = w * M * M + br
    B = -bi
    C = -br
    D = bi
    return (B * C - A * D) ** 2 - 4 * (B * B - A * C) * (C * C - B * D)
d0 = delta(m * m - l * l, 2 * m * l, 1)
di = delta(l * l - m * m, -2 * m * l, 0)
assert d0 > 0 > di
positive(lambda u: (-a(u, 0)) ** 3 * -di - 4 ** 16 * a(u, 1, 0) ** 3 * d0, 6)
print('Signs, normalized moments, octic bound and product ratio passed.')

# The complete pencil.
left, right = (F(-176, 25), F(49, 25))
mid = F(139, 5000)

def check(f, n, x, y, allow_ends=False):
    row = bern(f, n, x, y)
    assert min(row) >= 0 and max(row) > 0
    if not allow_ends:
        assert min(row[0], row[-1]) > 0

def evalS(u, t, j):
    D, h1, h2, h3, h4, h0 = moments(u)
    H = (h0, h1, h2, h3, h4)
    return 22 * t * H[j] + (t - 22) * H[j + 1] - H[j + 2]
for x, y in [(left, -3), (mid, right)]:
    check(lambda u: moments(u)[0], 12, x, y, True)
    for t in [-10, 60]:
        check(lambda u: -evalS(u, t, 2), 12, x, y, True)
check(lambda u: moments(u)[0], 12, -2, F(69,2500))
check(lambda u: moments(u)[0], 12, F(69,2500), mid)
check(lambda u: -a(u, -22), 2, left, right)
for t in (40, F(1, 20), F(1, 4)):
    check(lambda u: (1 if t == F(1, 4) else -1) * a(u, t), 2, -2, mid)
check(lambda u: -evalS(u, F(1, 20), 0), 12, -2, mid)
check(lambda u: -moments(u)[4], 12, -2, F(69, 2500))
check(lambda u: -moments(u)[4] - 100 * moments(u)[3] - 2500 * moments(u)[2], 12, F(69, 2500), mid)
import itertools

def variations(r, s, x, y, N):

    def signs(j):
        row = bern(lambda u: bern(lambda t: a(u, t), 8, r, s)[j], 2, x, y)
        return [1] if min(row) >= 0 and max(row) > 0 else [-1] if max(row) <= 0 and min(row) < 0 else [-1, 1]
    row = [signs(j) for j in range(9)]
    mv = max((sum((a != b for a, b in zip(v, v[1:]))) for v in itertools.product(*row)))
    if mv <= N:
        return 1
    if y - x < F(1, 100):
        raise ValueError(x, y, row)
    z = (x + y) / F(2)
    return variations(r, s, x, z, N) + variations(r, s, z, y, N)
assert variations(-34, -16, left, right, 2) == 4
assert variations(-10, F(1, 20), -2, mid, 1) == 1
assert variations(F(1, 20), 60, -2, mid, 3) == 3
print('Pencil separation and 4 + 1 + 3 variation panels passed.')
