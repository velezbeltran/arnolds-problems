"""Independent terminal check of the Euler six-row trial.

Use Python 3.10+ with assertions, then give 33 or 48 and a table path.
All decisions, including the cosine and parameter bounds, use integers.
See proofs/00-nodal.md for the proof and input obligations.
"""
from math import isqrt
from pathlib import Path
import sys

if not __debug__:
    raise ValueError("enable assertions")
n, T, Q = 240, 1 << 40, 1 << 72


def cosines():
    # sqrt(3)*sqrt(10+2sqrt(5)) + sqrt(5)-1 = 8 cos(pi/15)
    c = isqrt(5*Q*Q)
    def start(c, upper):
        y = isqrt(3*Q*(10*Q+2*c)) + upper
        z = (y+c-Q)//8 + upper
        for _ in range(4):
            z = isqrt(Q*(Q+z)//2) + upper
        return z
    a, b = start(c, 0), start(c+1, 1)
    assert 0 < a < b < Q and b-a <= 6
    co = [Q, a]
    for i in range(2, n+1):
        co.append(2*a*co[-1]//Q - co[-2])
    assert abs(Q+co[n]) < 8*n*n
    return co + co[-2:0:-1]


cos = cosines()
delta = 8*n*n
# Linear transforms only along true rows and true columns. No second rounding.
weights = [[(1 if j in (0, n) else 2)*cos[(i*j) % (2*n)]
            for j in range(n+1)] for i in range(1, n+1)]

def line_errors(lines):
    totals = [0]*7
    for line in lines:
        for j, data in enumerate(zip(*line, strict=True)):
            total = sum(i*i*abs(sum(a*b for a, b in zip(w, data)))
                        for i, w in enumerate(weights, 1))
            totals[j] = max(totals[j], total)
    # Discard the extra endpoint half for the highest coefficient.
    add = (2*n*512*T*delta) * sum(i*i for i in range(1, n+1))
    return [1+10*(z+add)//(8*n**3*Q) for z in totals]


def krange(h, t, up):
    # All values in units 1/Q. Apply monotonicity in both arguments.
    assert 3*Q <= 4*h <= 4*Q and 0 <= 100*t <= 63*Q
    s = isqrt(Q*Q+t*t)+(0 if up else 1)
    return t*Q*(2*h-s)//(Q*Q-t*t) + int(up)


def cover():
    assert 100*krange(3*Q//4, 39*Q//100, False) > 19*Q
    # Exact rational subdivision of the low upper edge. At most 2^20 parts.
    def visit(a, b, depth):
        t = 62*Q//100 - (17*(b-3*Q//4)+4)//5
        k = krange(a, t, False)
        if 125*a*a+293*k*k > 100*Q*Q:
            return 1
        assert depth < 20
        m = (a+b)//2
        return visit(a, m, depth+1) + visit(m, b, depth+1)
    return visit(3*Q//4, (867*Q+999)//1000, 0)

def retained(high):
    a, b = (7870, 370) if high else (8085, 585)
    for i in range(n):
        left = max(3*Q//4, (Q*a+b*(cos[i+1]-delta))//10000)
        right = (Q*a+b*(cos[i]+delta)+9999)//10000
        lo = 39*Q//100 if high else 62*Q//100-(17*(right-3*Q//4)+4)//5
        hi = 39*Q//100+1 if high else 62*Q//100+1-17*(left-3*Q//4)//5
        for j in range(n):
            t = lo*max(0, Q+cos[j+1]-delta)//(2*Q)
            u = hi*min(2*Q, Q+cos[j]+delta)//(2*Q)+1
            k = krange(left, t, False)
            l = krange(right, u, True)
            if high:
                if 100*k <= 19*Q and (100*right >= 78*Q or 100*l >= 6*Q):
                    yield i, j
            elif 125*left*left+293*k*k <= 100*Q*Q:
                if 1000*right >= 823*Q or 100*l >= 19*Q:
                    yield i, j


def main(family, file):
    assert family in ('33', '48')
    high = family == '48'
    rows = [tuple(map(int, r.split())) for r in Path(file).read_text().splitlines()]
    assert len(rows) == (n+1)**2
    assert all(len(r) == 7 and max(map(abs, r)) < 512*T for r in rows)
    grid = [rows[k:k+n+1] for k in range(0, len(rows), n+1)]
    print('coverage intervals', cover(), flush=True)
    x, y = line_errors(zip(*grid, strict=True)), line_errors(grid)
    error = [11*T//1000+1+min(7*s+t, s+7*t) for s,t in zip(x, y)]
    print('line errors x', x, 'y', y, 'combined', error, flush=True)
    lower = (80, 80, 20, 8, 200, 10000) if high else (100, 100, 40, 20, 1200, 90000)
    used = 0
    worst = None
    for i, j in retained(high):
        used += 1
        # The upper estimate is convex in the seven interpolated values.
        for r in (i, i+1):
            for s in (j, j+1):
                z = grid[r][s]
                score = z[0]+error[0]
                for a, b, L in zip(z[1:], error[1:], lower, strict=True):
                    score += (abs(a)+b)**2//(L*T)+1
                if worst is None or score > worst[0]:
                    worst = (score, i, j, r, s)
    print(family, 'rectangles', used, 'worst with cell & node', worst, 'unit', T)
    assert used and worst[0] < 0


if __name__ == '__main__':
    main(*sys.argv[1:])
