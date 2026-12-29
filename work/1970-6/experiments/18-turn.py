"""1970-6. Exact sign check for an interior period derivative.
See attempts/18-turn.md for the inequalities and coverage argument.
"""
from functools import lru_cache
from math import isqrt

U = 10**12


def mul(x, y):
    return x * y // U


def mup(x, y):
    return -mul(-x, y)


def div(x, y):
    return x * U // y


def dup(x, y):
    return -div(-x, y)


@lru_cache(None)
def mean(i):
    """Lower bound for K(m)/K'(m) + 2m - 1 at m=i/4096."""
    m = i * (U // 4096)
    lo = hi = U
    derivative = 0
    value = U
    for n in range(1, 257):
        top = (2*n - 1)**2
        bot = 4*n*n
        lo = mul(lo, m) * top // bot
        hi = -(-hi * top // bot)
        derivative += n * hi
        hi = mup(hi, m)
        value += lo
        if hi < 100:
            break
    tail = dup(m**n // U**(n-1) + 1, U - m)
    return div(value, derivative + tail) + 2*m - U


def trial(a, b, c, d, z):
    """One rational choice of z on [a,b] x [c,d]."""
    if not 0 < z < a:
        return False
    r = U - mup(b, b) - mup(d, d) + mul(z, z)
    R = U - mul(a, a) - mul(c, c) + mup(z, z)
    if not 0 < r <= R < U:
        return False
    y = div(a-z, U-r)
    Y = dup(b-z, U-R)
    if Y + z >= max(2*U-b, 1414213562373 + c):
        return False
    j = r - mup(2*z, Y)
    J = R - mul(2*z, y)
    if j <= 0:
        return False
    root = isqrt(mul(r, j)*U)
    Root = isqrt(mup(R, J)*U) + 1
    if not root:
        return False
    t = 4*z - 2*Y + mul(2*z, div(j, U-r))
    D = mul(2*z, j) + mul(r if t > 0 else R, t)
    if D <= 0:
        return False
    A = mul(z+y, z+y) - mup(z, z) - 2*R
    m4 = dup(-A, root if A < 0 else Root) + 2*U
    i = -(-m4*1024 // U)
    if not 0 < i < 4096:
        return False
    lhs = mup(Root, 6*z + mup(2*(z+Y), dup(J, U-R)))
    return lhs < mul(D, mean(i))


def check(a, b, c, d, n, candidate=0):
    # Skip boxes containing no point strictly below the bifurcation.
    if (4*a*a - U**2 + 4*c*c)**3 >= 27*d*d*U**4:
        return 0, candidate
    if candidate and trial(a, b, c, d, candidate):
        return 1, candidate
    for i in (51, 49, 53, 47, 45, 43, 41, 39, 37, 55, 35, 57, 33, 31):
        z = i * U // 100
        if trial(a, b, c, d, z):
            return 1, z
    if n <= 0:
        raise ArithmeticError((a, b, c, d))
    if b-a > d-c:
        m = (a+b)//2
        x, candidate = check(a, m, c, d, n-1)
        y, candidate = check(m, b, c, d, n-1, candidate)
    else:
        m = (c+d)//2
        x, candidate = check(a, b, c, m, n-1)
        y, candidate = check(a, b, m, d, n-1, candidate)
    return x+y, candidate


if __name__ == "__main__":
    for box in ((600, 612, 0, 250), (612, 625, 0, 290),
                (625, 635, 0, 340), (635, 708, 0, 450)):
        count, _ = check(*(x * (U//1000) for x in box), 30)
        print(box, count)
