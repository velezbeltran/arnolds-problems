"""Exact eliminants and parameter sign tests for 08-triple.md. Run with assertions."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb, factorial, gcd
if not __debug__:
    raise RuntimeError("Keep assertions enabled")



class Poly(dict):
    """Integer polynomials in y,e indexed by the two exponents."""
    def __add__(self, other):
        if isinstance(other, int):
            other = {(0, 0): other}
        out = defaultdict(int, self)
        for key, value in other.items():
            out[key] += value
        return Poly({k: v for k, v in out.items() if v})

    __radd__ = __add__

    def __mul__(self, other):
        if isinstance(other, int):
            other = {(0, 0): other}
        out = defaultdict(int)
        for (i, j), v in self.items():
            for (k, l), w in other.items():
                out[i + k, j + l] += v * w
        return Poly({k: v for k, v in out.items() if v})

    __rmul__ = __mul__

    def __neg__(self):
        return self * -1

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __pow__(self, n):
        return self * self ** (n - 1) if n else Poly({(0, 0): 1})

    def D(self):
        return Poly({(i - 1, j): i * v for (i, j), v in self.items() if i})

    def divide(self, other):
        remainder = self
        quotient = Poly()
        i, j = max(other)
        while remainder:
            a, b = max(remainder)
            if a < i or b < j or remainder[a, b] % other[i, j]:
                return None
            p = Poly({(a - i, b - j): remainder[a, b] // other[i, j]})
            quotient += p
            remainder -= p * other
        return quotient

    def specialize(self, t):
        return [sum(v * t ** j for (i, j), v in self.items() if i == k)
                for k in range(max(self)[0] + 1)]


def resultant(v):
    """Sylvester determinant of v and v' by fraction-free elimination."""
    n = len(v) - 1
    w = [i * x for i, x in enumerate(v) if i]
    rows = [[0]*i + v + [0]*(n - 2 - i) for i in range(n - 1)]
    rows += [[0]*i + w + [0]*(n - 1 - i) for i in range(n)]
    size = len(rows)
    divisor = sign = 1
    for j in range(size - 1):
        pivot = next((i for i in range(j, size) if rows[i][j]), None)
        if pivot is None:
            return 0
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], rows[j]
            sign = -sign
        a = rows[j][j]
        for i in range(j + 1, size):
            b = rows[i][j]
            for k in range(j + 1, size):
                value = a * rows[i][k] - b * rows[j][k]
                assert value % divisor == 0
                rows[i][k] = value // divisor
        divisor = a
    return sign * rows[-1][-1]


def check_parameter(n, expected):
    """Interpolate using y as temporary parameter, then put y=t/(1+t)."""
    deg = (2 * max(n)[0] - 1) * max(j for i, j in n)
    values = [resultant(n.specialize(t)) for t in range(deg + 1)]
    assert values[0]
    p, basis = Poly(), y**0
    for k in range(deg + 1):
        assert values[0] % factorial(k) == 0
        p += basis * (values[0] // factorial(k))
        values = [a - b for a, b in zip(values[1:], values)]
        basis *= y - k
    while (quotient := p.divide(y*y - 1)) is not None:
        p = quotient
    d = max(p)[0]
    coeff = [sum(v * comb(d - i, k - i) for (i, j), v in p.items() if i <= k)
             for k in range(d + 1)]
    assert all(coeff)
    signs = ''.join('+' if v > 0 else '-' for v in coeff)
    assert signs == expected
    print('parameter test', d, signs.count('+'), signs.count('-'))


def norm(x, z):
    return 3*a*z*z + 6*B*x*z - h*h*x*x


def primitive(n):
    content = gcd(*n.values())
    return Poly({k: v // content for k, v in n.items()})


y = Poly({(1, 0): 1})
e = Poly({(0, 1): 1})
A, h, a, B = y*y - 1, y - e, 12*(2*y*y + 1), 3 - y*y - 2*e*y
alpha = a*(10*A - 4*h*A.D()) + a.D()*h*A
beta = 6*(B*(4*A - 2*h*A.D()) + B.D()*h*A)
n1 = primitive(norm(alpha, -beta).divide(A**2))
u, v = A*alpha.D() - 2*A.D()*alpha, A*beta.D() - 2*A.D()*beta
# Coefficients in descending powers of T.
c3 = 12*u*a - 9*A*alpha*a.D()
c2 = A*(18*alpha*B.D() + 3*beta*a.D()) - 12*(u*B + v*a)
c1 = A*(6*alpha*h - 6*beta*B.D()) + 12*v*B
c0 = -2*beta*A*h
x, z = c3, c2
for power, c in enumerate((c1, c0), 1):
    x, z = 6*B*x + 3*a*z, h*h*x + (3*a)**power*c
n2 = primitive(norm(x, z).divide(A**3 * (2*y*y + 1)**2 * h))
assert n1.specialize(0) == [54, 0, 38, 0, 74, 0, -10]
assert n2.specialize(0) == [0, 216, 0, 208, 0, -224, 0, -128, 0, -72]
assert {j: v for (i, j), v in n1.items() if i == 6} == {0: -10}
assert {j: v for (i, j), v in n2.items() if i == 9} == {0: -72, 2: -234, 4: -180}
check_parameter(n1, '+' * 25)
check_parameter(n2, '+' * 82 + '-' * 5)

t = F(19, 20)
for j, r in enumerate((-3, 0, F(1, 4), F(11, 10), F(6, 5), F(5, 4))):
    assert (-1)**j * sum(v*r**i for i, v in enumerate(n2.specialize(t))) > 0
for p in (x, z):
    # y=(11/10 + 5w/4)/(1+w) in [11/10,5/4].
    v = p.specialize(t)
    d = len(v) - 1
    for k in range(d + 1):
        assert sum(c * comb(i, l) * F(11, 10)**(i - l) * F(5, 4)**l *
                   comb(d - i, k - l) for i, c in enumerate(v)
                   for l in range(min(i, k) + 1) if k - l <= d - i) > 0
print('five root intervals and negative sheet checks passed')
