"""Exact arithmetic checks for attempts/00-bands.md. Python 3.10+."""
from math import isqrt


def steps(m):
    s, q = (m, 1-m), (m+1, -m)
    diag = (s[0]+q[0], s[1]+q[1])
    opp = [(-x, -y) for x, y in (s, q, diag)]
    return ((s, q, diag, *opp), (s, diag, opp[1]), (q, diag, opp[0]), (diag, s, q))


def pair(i, j, di, dj):
    k, l = i+di, j+dj
    if min(i, j, k, l) < 1:
        return
    v = ((i*(i-1)+k*(k-1))*(j*(j-1)+l*(l-1))-(i*j+k*l)**2)
    a, b = i+k, j+l
    t, delta = a+b, di+dj
    left = (t-2)*(t*di-delta*a)**2
    right = 2*a*b*(t*(t-2)+delta**2)
    if left-right != 4*t*v or v <= 0:
        raise ArithmeticError((i, j, k, l, v))


def counts(d, direct=False):
    numbers = [0]*4
    for r in range(2, d+1):
        b = isqrt(isqrt(r))
        lo, hi = max(2, b**4), min(d, (b+1)**4-1)
        m = 2+isqrt(hi-1)
        if direct:
            for i in range(1, r):
                for di, dj in steps(m)[0][:3]:
                    if r+di+dj <= hi:
                        pair(i, r-i, di, dj)
        if r < lo+2 or r > hi-2:
            continue
        for n, penalty in enumerate((4*m, 3*m, 3*m-1, 2*m-1)):
            value = max(0, r-1-penalty)
            if direct:
                sites = steps(m)[n]
                explicit = sum(all(0 < i+x and 0 < r-i+y and lo <= r+x+y <= hi
                                   for x, y in sites) for i in range(1, r))
                if explicit != value:
                    raise ArithmeticError((r, m, n, explicit, value))
            numbers[n] += value
    return numbers


if __name__ == "__main__":
    for d in (12, 40, 90, 127, 255, 256, 345, 626, 10**4, 10**5, 10**6):
        result = counts(d, d <= 626)
        print(d, result, sum(result))
