"""Check the explicit quintic by rational signs. See proofs/00-ten.md.

Python 3.10+ with no third-party dependencies. All tests use integers
or fractions including every wall and the degree-thirty discriminant.
"""
from fractions import Fraction as Q
from math import lcm
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("leave assertions enabled")

sturm = run_path(str(Path(__file__).with_name("00-sturm.py")))
interpolate = sturm["interpolate"]
remainder = sturm["remainder"]
query = sturm["query"]

u, t, v, delta, r = map(Q, (".2", ".201", ".21", "1e-7", "1e-9"))
F = {(3, 1): Q(1, 3), (1, 3): Q(1, 3), (1, 2): -(u+t)/2,
     (1, 1): t*u-Q(1, 4), (2, 0): -t/2, (0, 4): -(2*u+t)/12,
     (0, 3): (u*u+2*t*u-1-delta)/6,
     (0, 2): ((t+u)/2 - t*u*u + v*delta)/2}
prod = [Q(1, 20)]
for j in range(1, 6):
    prod = [a+r*j*b for a, b in zip(prod+[0], [0]+prod)]
for j, c in enumerate(prod):
    F[j, 5-j] = c


def diff(f, k):
    return {(i-(k == 0), j-(k == 1)): c*(i, j)[k]
            for (i, j), c in f.items() if (i, j)[k]}


def mul(f, g):
    h = {}
    for (i, j), c in f.items():
        for (k, l), d in g.items():
            h[i+k, j+l] = h.get((i+k, j+l), 0) + c*d
    return h


A, B, C = [diff(diff(F, i), j) for i, j in [(0, 0), (0, 1), (1, 1)]]
H = mul(A, C)
for key, value in mul(B, B).items():
    H[key] = H.get(key, 0)-value
den = lcm(*(q.denominator for q in H.values()))
H = {ij: int(q*den) for ij, q in H.items()}
assert H[6, 0] < 0 and max(i+j for i, j in H) == 6


def inner(x, y):
    return sum(c*x**i*y**j for (i, j), c in H.items())


def outer(s, z, poly=H, d=6):
    # (x,y)=(1/(r^4 z),s/(r^3 z)). Multiply by (r^4 z)^d.
    return sum(c*(s*r)**j*(z*r**4)**(d-i-j)
               for (i, j), c in poly.items())


def wall(f):
    # Degree at most six, on 0 <= t <= 1.
    p = interpolate([f(j) for j in range(7)])
    assert p[0] < 0 and sum(p) < 0
    q = [j*c for j, c in enumerate(p)][1:]
    seq = [p]
    while q:
        seq.append(q)
        p, q = q, [-x for x in remainder(p, q)]

    def variation(values):
        signs = [v > 0 for v in values if v]
        return sum(a != b for a, b in zip(signs, signs[1:]))
    assert variation(g[0] for g in seq) == variation(sum(g) for g in seq)


def box(fn, lr, bt, pt):
    x, y = pt
    a, b = lr
    c, d = bt
    assert a < x < b and c < y < d and fn(x, y) > 0, pt
    for u0 in (a, b):
        wall(lambda t: fn(u0, c + t*(d-c)))
    for v0 in (c, d):
        wall(lambda t: fn(a + t*(b-a), v0))


def islands():
    left = Q(-5), Q(1, 4)
    box(inner, left, (-1, 0), (Q("-.5"), Q("-.5")))
    box(inner, left, (u, 2), (Q("-.5"), Q(".3")))
    ycuts = list(map(Q, [".01454", ".14030", ".2009999", ".24516"]))
    for lo, hi, x, y in zip(ycuts, ycuts[1:],
                             (".49995", ".50001", ".49999"),
                             (".1", ".18", ".22")):
        box(inner, (Q(1, 4), Q(3, 4)), (lo, hi), (Q(x), Q(y)))
    print("5 inner boxes pass")
    scuts = list(map(Q, ["-4.15", "-2.9", "-1.65", "2.5"]))
    for lo, hi, s, z in zip(scuts, scuts[1:],
                             ("-3.5", "-2.5", "0"), ("-4", "3", "-55")):
        zz = (Q(".001"), 500) if Q(z) > 0 else (-500, Q("-.001"))
        box(outer, (lo, hi), zz, (Q(s), Q(z)))
    print("3 outer boxes pass")
    for s, z, sign in [(-5, 45, -1), (4, 405, 1)]:
        assert (s < scuts[0] or s > scuts[-1]) and z > 0
        assert outer(s, z) > 0 and sign*outer(s, z, C, 3) > 0
    print("2 opposite definite tails pass")


def det(M):
    # Fraction-free elimination with row pivoting.
    last = sign = 1
    for k in range(len(M)-1):
        if not M[k][k]:
            i = next((j for j in range(k+1, len(M)) if M[j][k]), None)
            if i is None:
                return 0
            M[k], M[i] = M[i], M[k]
            sign = -sign
        for i in range(k+1, len(M)):
            for j in range(k+1, len(M)):
                a = M[k][k]*M[i][j]-M[i][k]*M[k][j]
                M[i][j], rem = divmod(a, last)
                assert not rem
        last = M[k][k]
    return sign*M[-1][-1]


def resultant(y):
    f = [0]*7
    for (i, j), c in H.items():
        f[i] += c*y**j
    g = [i*c for i, c in enumerate(f)][1:]
    rows = []
    for a in (f, g):
        for k in range(12-len(a)):
            rows.append([0]*k + a + [0]*(11-len(a)-k))
    assert len(rows) == 11
    return det(rows)


if __name__ == "__main__":
    islands()
    proj = interpolate([resultant(y) for y in range(31)])
    assert len(proj) == 31 and query(proj, [1]) == 20
    print("squarefree resultant of degree 30 with 20 real roots")
