"""Check the skew-cell certificates in attempts/17-skew.md, Python 3.9+.

Integer arithmetic throughout. The reference scale in x,y is m=n=1.
"""
from collections import defaultdict
from fractions import Fraction as F

V = [[100, 0, -1], [-15, -7, 0], [-1, 2, 1]]
W = [[100, -2, 0], [-25, -4, 1], [2, 3, 1]]


def certificate(matrix):
    """D is the field norm weight and H is a quadratic in c (ascending)."""
    out = defaultdict(lambda: [0, 0])
    D = 0
    for i, row in enumerate(matrix):
        a = 2*i+1
        for j, r in enumerate(row):
            b = 2*j+1
            D += (a*a+b*b)*r*r
            out[a+2, b][0] += b*r
            out[abs(a-2), b][0] += (1 if a == 1 else -1)*b*r
            out[a, b+2][1] -= a*r
            out[a, abs(b-2)][1] += a*r
    H = [0, 0, 0]
    for (a, b), (u, v) in out.items():
        k = a*a+b*b-4
        H[0] += k*u*u
        H[1] += 2*k*u*v
        H[2] += k*v*v
    return D, H


def check(matrix, left, right, T):
    D, (A, B, C) = certificate(matrix)
    assert left < right and C >= 0
    margins = [-(4*D + T*T*(A+B*c+C*c*c)) for c in (left, right)]
    assert min(margins) > 0
    print(f"D={D}, H={[A,B,C]}, [{left},{right}], "
          f"T={T} pi/(mn), endpoint margins={tuple(map(str,margins))}")


if __name__ == "__main__":
    check(W, F(1, 2), F(3, 5), 5)
    check(V, F(3, 5), F(1), 5)
    D, (A, B, C) = certificate(V)
    assert C > 0 and 4*A+2*B+C == -2636 and A+B+C == -5260
