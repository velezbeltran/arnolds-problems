"""Exact rational signs for 14 maxima on a ternary quartic. See proofs/00-fourteen.md."""
from fractions import Fraction as Q


def sign(s):
    if not s:
        raise ValueError("zero in sign test")
    return 1 if s > 0 else -1


def check(x):
    a = x*x + 3*x + Q(26, 3)
    d = Q(9)*(x*x + 1)
    da, dd = 2*x + 3, 18*x
    p = -288*x*x - Q(1688, 3)*x - Q(533, 2) - Q(1, 400)*(x-30)**2 - Q(1, 500000)*x**3
    j = p + 2*da*(a+d) + 2*dd*(a-d/3)
    k = 4*d*da + Q(4, 3)*dd*a
    norm = d*j*j - a*k*k
    if not all(isinstance(v, Q) for v in (p, j, k, norm)):
        raise TypeError("non-rational calculation")

    def radial(branch):
        return sign(j) if sign(j) == branch*sign(k) else sign(j)*sign(norm)

    return sign(p), sign(j), sign(k), sign(norm), radial(1), radial(-1)


if __name__ == "__main__":
    expected = { -9:-1, -3:1, -1:-1, 4:1, 12:-1, 30:1 }
    for x, direction in expected.items():
        row = check(x)
        if row[4] != direction:
            raise ValueError((x, row))
        print(x, *row)
    if [check(x)[0] for x in (-3,-1,0)] != [-1,1,-1]:
        raise ValueError("axis check failed")
