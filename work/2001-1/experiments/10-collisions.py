"""Exact checks for the two exceptional line collisions in 10-collisions.md."""
if not __debug__:
    raise RuntimeError("Assertions required")
from math import comb
from itertools import product

class P(dict):
    """Integer polynomials in t,u,v."""

    def __init__(self, d=0):
        if type(d) == int:
            d = {(0, 0, 0): d}
        super().__init__(((k, v) for k, v in d.items() if v))

    def __add__(self, y):
        z = dict(self)
        for k, v in P(y).items():
            z[k] = z.get(k, 0) + v
        return P(z)
    __radd__ = __add__

    def __neg__(self):
        return P({k: -v for k, v in self.items()})

    def __sub__(self, y):
        return self + -y

    def __rsub__(self, y):
        return -self + y

    def __mul__(self, y):
        z = {}
        for (i, j, k), v in self.items():
            for (l, m, n), w in P(y).items():
                q = (i + l, j + m, k + n)
                z[q] = z.get(q, 0) + v * w
        return P(z)
    __rmul__ = __mul__

    def __pow__(self, n):
        return self * self ** (n - 1) if n else P(1)
t = P({(1, 0, 0): 1})
u = P({(0, 1, 0): 1})
v = P({(0, 0, 1): 1})

def form(ff, A, E, g, scale, den):
    a, b, c, d = ff
    x = -scale
    y = A + 2 * scale * t
    a = a + 2 * b * t
    d = 2 * c * t + d * t * t
    c = c * t * t
    p = b * b - a * c
    q = b * c - a * d
    r = c * c - b * d
    H = a * x ** 3 + 3 * b * x * x * y + 3 * c * x * y * y + d * y ** 3
    C = (a * x * x + 2 * b * x * y + c * y * y) * (q * x + 2 * r * y) - (b * x * x + 2 * c * x * y + d * y * y) * (2 * p * x + q * y)
    D = q * q - 4 * p * r
    Q = E + g * t
    U = p * x * x + q * x * y + r * y * y
    T = b * b * H ** 2 * den ** 4 - 2 * b * C * scale ** 3 * Q ** 2 * den ** 2 + scale ** 6 * D * Q ** 4
    return (T, U)
from math import lcm

def convert(T):
    """Bernstein coefficients on the unit square, scaled by M squared."""
    assert all((i <= 10 and j <= 6 and (k <= 4) for i, j, k in T))
    M = lcm(*(comb(n, i) for n in [4, 6] for i in range(n + 1)))
    B = [[[0] * 11 for _ in range(5)] for _ in range(7)]
    for (i, j, k), x in T.items():
        for a, b in product(range(j, 7), range(k, 5)):
            B[a][b][i] += x * comb(a, j) * comb(b, k) * M ** 2 // (comb(6, j) * comb(4, k))
    return B

def split(B):
    n = len(B) - 1
    L = []
    R = []
    for r in range(n + 1):
        L.append([[x << n - r for x in row] for row in B[0]])
        R.append([[x << n - r for x in row] for row in B[-1]])
        B = [[[x + y for x, y in zip(row, row2)] for row, row2 in zip(a, b)] for a, b in zip(B, B[1:])]
    return (L, R[::-1])

def witnesses():
    for n in [0, 1, -1, 2, -2, 3, -3, 4, -4, 5, -5, 6, -6, 8, -8, 10, -10, 15, -15, 24, -24, 48, -48]:
        for d in (1, 2, 4, 8, 16):
            if d > 1 and n % 2 == 0:
                continue
            a = [[comb(i, j) * n ** (i - j) * d ** (10 - i) if i >= j else 0 for i in range(11)] for j in range(11)]
            for j in range(1, 10):
                yield (a[j - 1:j + 2], j)
W = list(witnesses())
for d in [2, 4, 8]:
    for n in range(-4 * d, d, 1):
        if n % 2 == 0:
            continue
        for m in [-4, -2, -1, 0, 1, 2]:
            a = [[sum((comb(i, k) * n ** (i - k) * m ** k * comb(10 - i, j - k) * d ** (10 - i - j + k) for k in range(max(0, j - 10 + i), min(i, j) + 1))) for i in range(11)] for j in range(11)]
            for j in range(1, 10):
                W.append((a[j - 1:j + 2], j))
W.extend([(x, 10 - j) for x, j in [(list(reversed([list(reversed(row)) for row in mat])), k) for mat, k in W[:5 * 9 * 23]]])
W = [W[i] for i in [58, 62, 65, 71, 74, 175, 179, 188, 197, 296, 299, 305, 307, 457, 458, 515, 578, 582, 600, 632, 633, 634, 636, 639, 643, 646, 655, 659, 661, 665, 673, 700, 709, 726, 733, 903, 1064, 1065, 1068, 1084, 1093, 1120, 1137, 1141, 1147, 1150, 1169, 1217, 1219, 1680, 1843, 1986, 1995, 2005, 2059, 2064, 2065, 2087, 2107, 2141, 2441, 2443, 2445, 2906, 3115, 3347, 3401]]

def dot(p, q):
    return sum((x * y for x, y in zip(p, q)))

def detect(B):
    rows = sum(B, [])
    mid = list(map(sum, zip(*rows)))
    for ii, (mat, j) in enumerate(W):
        a, b, c = (dot(row, mid) for row in mat)
        g = j * (10 - j)
        h = (j + 1) * (11 - j)
        if a * c * g <= b * b * h:
            continue
        s = 1 if a > 0 else -1
        low = min((s * dot(row, mat[0]) for row in rows))
        if low <= 0:
            continue
        high = min((s * dot(row, mat[2]) for row in rows))
        if high <= 0:
            continue
        y = max((abs(dot(row, mat[1])) for row in rows))
        if low * high * g > y * y * h:
            W.insert(0, W.pop(ii))
            return True
    return False

def verify(T):
    stack = [(convert(T), 0, 0, 0)]
    n = 0
    dmax = 0
    while stack:
        B, d, a, b = stack.pop()
        if detect(B):
            n += 1
            dmax = max(d, dmax)
            continue
        if d > 35 or n > 50000:
            raise AssertionError('box limit')
        if d % 2:
            B = list(map(list, zip(*B)))
        for i, M in enumerate(split(B)):
            if d % 2:
                stack.append((list(map(list, zip(*M))), d + 1, a, b * 2 + i))
            else:
                stack.append((M, d + 1, a * 2 + i, b))
    print('ok', n, dmax)

def pm(T):
    """Leading principal minors via fraction-free elimination and interpolation."""
    assert all((i <= 9 and 2 <= j <= 6 and (k == 0) for i, j, k in T))
    p = [[0] * 5 for i in range(10)]
    for (i, j, k), m in T.items():
        p[i][j - 2] = m

    def vals(x):
        r = [sum((c * x ** j for j, c in enumerate(row))) for row in p]
        q = [(i + 1) * r[i + 1] for i in range(9)] + [0]
        A = [[sum((r[i + j + 1 - k] * q[k] - q[i + j + 1 - k] * r[k] for k in range(max(0, i + j - 8), min(i, j) + 1))) for i in range(9)] for j in range(9)]
        den = 1
        out = []
        for i in range(9):
            y = A[i][i]
            assert y
            out.append(y)
            for j in range(i + 1, 9):
                for k in range(i + 1, 9):
                    A[j][k] = (y * A[j][k] - A[i][k] * A[j][i]) // den
            den = y
        return out
    samples = [vals(i + 1) for i in range(73)]
    for j, col in enumerate(zip(*samples)):
        a = P(0)
        prod = P(1)
        for i in range(73):
            a += prod * col[0]
            prod *= u - (i + 1)
            assert all(((y - x) % (i + 1) == 0 for x, y in zip(col, col[1:])))
            col = [(y - x) // (i + 1) for x, y in zip(col, col[1:])]
        assert not col
        yield a
from math import factorial

def checkpsd(T, end):
    rows = []
    for q in pm(T):
        m = min((j for _, j, _ in q))
        d = max((j for _, j, _ in q))
        row = [0] * (d - m + 1)
        for (_, j, _), z in q.items():
            for r in range(j - m, d - m + 1):
                row[r] += z * end ** j * 16 ** (d - j) * comb(r, j - m) * factorial(j - m) * factorial(d - j)
        rows.append(row)

    def cut(q):
        low = []
        high = []
        while q:
            low.append(q[0] << len(q) - 1)
            high.append(q[-1] << len(q) - 1)
            q = [x + y for x, y in zip(q, q[1:])]
        return (low, high[::-1])

    def rec(rows, d):
        if any((max(z) < 0 for z in rows)):
            return (1, d)
        assert d < 30
        l, r = zip(*(cut(row) for row in rows))
        a, b = rec(l, d + 1)
        c, e = rec(r, d + 1)
        return (a + c, max(b, e))
    print(rec(rows, 0))
for f, X, Y, W0, R in [((67, 16, 16, 16), 18, 40, 8, 2), ((519, 248, 2048, 6144), 9, 24, 16, 1)]:
    a, b, c, d = f
    _, U = form(f, Y + u, 0, 0, 8, 1)
    assert all((z * (-1 if i in [1, 2, 3] else 1) > 0 for (i, j, k), z in U.items()))
    B = sum((z * (-1 - W0 * R * v) ** i * (1 + v) ** (6 - i) * W0 ** (6 - i) * u ** j for (i, j, k), z in U.items()))
    assert min(B.values()) > 0 and B.get((0, 0, 0), 0) > 0
    T, _ = form(f, X + (Y - X) * u, v, 0, 8, 1 - v)
    verify(T)
    T, _ = form(f, a + 2 * u, a + 3 * u, 2 * b, b, b)
    for end in [b * X - 8 * a, b * Y - 8 * a]:
        checkpsd(T, end)
