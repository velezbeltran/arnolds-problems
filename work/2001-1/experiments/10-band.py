"""2001-1. Harmonic leading forms with a singular limit on a double line."""
from itertools import chain
from math import comb, gcd, factorial
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Assertions required")
# The original checks also run. Their counts precede those for the new family.
base = run_path(str(Path(__file__).with_name("10-collisions.py")))
form, u, v, convert, pm, split, witnesses = (
    base[name] for name in "form u v convert pm split witnesses".split()
)


def coeff(data, start):
    """Ordinary coefficients by Newton interpolation at consecutive integers."""
    values = list(data)
    out = [0]*len(values)
    p = [1]
    while values:
        for i, z in enumerate(p):
            out[i] += z*values[0]
        p = [y-start*x for x, y in zip(p+[0], [0]+p)]
        h = len(p)-1
        diffs = [y-x for x, y in zip(values, values[1:])]
        assert all(z % h == 0 for z in diffs)
        values = [z//h for z in diffs]
        start += 1
    return out


def bern(rows, left, right):
    """Clear (1+s)^D after substituting (left+right*s)/(1+s)."""
    D = len(rows)-1
    ans = [rows[D]]
    for i in range(D-1, -1, -1):
        z = [0]*len(rows[i])
        ans = [[left*a+right*b+comb(D-i, j)*c for a, b, c in zip(x, y, rows[i])]
               for j, (x, y) in enumerate(zip(ans+[z], [z]+ans))]
    return ans


def top(k):
    return k+5, k+1, k*(k+1), k*(5*k+1)


def signs(k):
    _, U = form(top(k), 2+u, 0, 0, 1, 1)
    E, L, R = 2*k*(k+1), 4*k, (k+1)**2
    B = sum(z*(-L-R*v)**i*(E*(1+v))**(6-i)*u**j for (i, j, _), z in U.items())
    return ([U.get((i, j, 0), 0)*(-1 if i in (1, 2, 3) else 1)
             for i in range(7) for j in range(3)] +
            [B.get((0, j, i), 0) for i in range(7) for j in range(3)])


for index, col in enumerate(zip(*(signs(k) for k in range(13, 32)))):
    assert min(coeff(col, 0)) >= 0
    if index % 3 == 0:
        assert col[0] > 0


def tzero(k):
    L, D = (k+1)**2+8*k, 2*k*(k+1)
    T, _ = form(top(k), L+(2*D-L)*u, v, 0, D, 1-v)
    return T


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


def select():
    for i in [1, 84, 94, 686, 687, 688, 699, 709, 1122, 1131, 1141, 1151, 1182,
              1230, 1887, 2038, 2043, 2050, 2092, 2118, 2127, 2128, 2137, 2403,
              2412, 2441, 2508, 2520, 2529, 2560, 2637, 2668, 2861, 2868, 2869,
              2878, 2927, 2946, 3038, 3039, 3083, 3251, 3332, 3408, 3411]:
        mat, j = W[i]
        yield ([[(i, w) for i, w in enumerate(row) if w] for row in mat],
               (j+1)*(11-j), j*(10-j))


terms = list(select())


def excludes(rows):
    for mat, g, h in terms:
        s = 0
        for z in rows:
            p, q, r = [sum(z[k]*w for k, w in row) for row in mat]
            if g*p*r <= h*q*q or p*s < 0:
                break
            s = p
        else:
            return True
    return False


def grid(left, right):
    values = [convert(tzero(k)) for k in range(13, 34)]
    rows = []
    for z in zip(*values):
        Q = []
        for w in zip(*z):
            t = [coeff(y, 13) for y in zip(*w)]
            Q.extend(bern(list(zip(*t)), left, right))
        rows.append(Q)
    return rows


def transpose(B):
    blocks = [[row[i:i+21] for i in range(0, len(row), 21)] for row in B]
    return [list(chain.from_iterable(col)) for col in zip(*blocks)]


def verify(rows, depth=0):
    if excludes(list(chain.from_iterable(rows))):
        return 1, depth
    assert depth < 20
    left, right = split(rows)
    a, b = verify(transpose(left), depth+1)
    c, e = verify(transpose(right), depth+1)
    return a+c, max(b, e)


for left, right in [(13, 25), (25, 50), (50, 100), (100, 200), (200, 400)]:
    print("zero", left, right, verify(grid(left, right)), flush=True)


def extract(k):
    a, b, c, d = top(k)
    T, _ = form(top(k), a+2*u, a+3*u, 2*b, b, b)
    rows = list(pm(T))[4:8]
    return [[r.get((0, j, 0), 0)*k**j for j in range(65)] for r in rows]


def trim(rows):
    low = 0
    while not any(rows[0]):
        rows = rows[1:]
        low += 1
    while not any(rows[-1]):
        rows.pop()
    return rows, low


def compress(rows):
    """Divide by 1+k as many times as possible."""
    while True:
        q = [rows[0]]
        for r in rows[1:]:
            q.append([x-y for x, y in zip(r, q[-1])])
        if any(q[-1]):
            g = gcd(*(x for row in rows for x in row))
            return [[x//g for x in row] for row in rows]
        rows = q[:-1]


def minors():
    values = [extract(k) for k in range(11, 300)]
    for r in zip(*values):
        matrix = [coeff(z, 11) for z in zip(*r)]
        matrix, i = trim(matrix)
        matrix, _ = trim(list(zip(*matrix)))
        yield compress(matrix), i


def prepare(rows, left, right, end):
    for r, i in rows:
        X = bern(r, left, right)
        grid = []
        for w in X:
            d = len(w)-1
            grid.append([sum(w[j]*end**(j+i)*4**(d-j)*comb(d-j, k-j)*factorial(k)*factorial(d-k)
                             for j in range(k+1)) for k in range(d+1)])
        yield list(zip(*grid))


def cut(q):
    low, high = [], []
    while q:
        low.append([v << (len(q)-1) for v in q[0]])
        high.append([v << (len(q)-1) for v in q[-1]])
        q = [[x+y for x, y in zip(a, b)] for a, b in zip(q, q[1:])]
    return low, high[::-1]


def test(grid, depth=0):
    if any(all(max(r) < 0 for r in g) for g in grid):
        return 1, depth
    assert depth < 24
    left, right = zip(*(cut(g) for g in grid))
    a, b = test(left, depth+1)
    c, e = test(right, depth+1)
    return a+c, max(b, e)


rows = list(minors())
for left, right in [(13, 20), (16, 64), (64, 400)]:
    print("one", left, right,
          [test(list(prepare(rows, left, right, end))) for end in (-1, 2)])
