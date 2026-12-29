"""Generate coefficients for 06-folds.cpp. Variable order X, e, g, k-5, a, b, s."""
from collections import defaultdict


class P(dict):
    def __add__(self, other):
        p = P(self)
        for i, k in scalar(other).items():
            p[i] = p.get(i, 0) + k
        return p

    def __mul__(self, other):
        if isinstance(other, int):
            return P({i: k * other for i, k in self.items()})
        c = defaultdict(int)
        for i, k in self.items():
            for j, ell in other.items():
                c[tuple(x+y for x, y in zip(i, j))] += k * ell
        return P(c)

    __radd__ = __add__
    __rmul__ = __mul__

    def __neg__(self):
        return self * (-1)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other


def scalar(b):
    return b if isinstance(b, P) else P({(0,)*7: b})


def derivative(p):
    return P({(i[0]-1,)+i[1:]: i[0]*k for i, k in p.items() if i[0]})


X, e, g, K, a, b, s = [P({tuple(int(i == j) for i in range(7)): 1}) for j in range(7)]
x = 1 + X
q = -X * (X*X + 3*X + s)
r = 3 * (X - e)
p = (K + 5) * (X+a) * (X+b) * (X-g)
A = p*q
B = p*r - 3*x*q - derivative(q)*derivative(q)
C = -3*x*r - 2*derivative(q)
V = C*C + 3*B
W = -27*A - 9*C*B - 2*C*C*C
Z = 2*V*derivative(W) - 3*derivative(V)*W
Z = {i: c for i, c in Z.items() if c}
assert len(Z) == 1127 and list(map(max, zip(*Z))) == [8, 3, 2, 2, 2, 2, 4]
for i, c in Z.items():
    print(*i, c*(-1)**i[0])
