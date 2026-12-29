"""Rational enclosures for the nine isolated Hessian points in 08-nine.md."""
from fractions import Fraction as F
from math import isqrt


class I:
    def __init__(self, a, b=None):
        self.a, self.b = F(a), F(b if b is not None else a)
        assert self.a <= self.b

    def __add__(self, r):
        if not isinstance(r, I):
            r = I(r)
        return I(self.a+r.a, self.b+r.b)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.b, -self.a)

    def __sub__(self, r):
        return self+(-r)

    def __rsub__(self, r):
        return r+(-self)

    def __mul__(self, r):
        if not isinstance(r, I):
            r = I(r)
        ends = [x*y for x in (self.a, self.b) for y in (r.a, r.b)]
        return I(min(ends), max(ends))

    __rmul__ = __mul__

    def __truediv__(self, r):
        if not isinstance(r, I):
            r = I(r)
        assert r.a > 0
        return self*I(1/r.b, 1/r.a)

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        return I(1) if n == 0 else self*(self**(n-1))

    def sign(self):
        assert self.a > 0 or self.b < 0
        return 1 if self.a > 0 else -1


def root(n):
    den = 10**20
    m = isqrt(n*den**2)
    return I(F(m, den), F(m+1, den))


s = root(3)/2
Q = I(5)/root(7)
u, v = I(77)/(100*root(3)), root(24071)/(100*root(3))
# L=-i Q (s d^2+d)/3,  c=-Q (s+d)/6,  d=u+iv.
lr = Q*(2*s*u*v+v)/3
li = -Q*(s*(u*u-v*v)+u)/3
cr, ci = -Q*(s+u)/6, -Q*v/6


def coordinates(t):
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)


def P(t):
    x, y = coordinates(t)
    return s+2*(Q*x+u*(x*x-y*y)-2*v*x*y)


def radial(x, y):
    # Re(L w Z5) on |w|=1. Combine the conjugate second harmonics.
    r, j = x*x-y*y, 2*x*y
    br = 24*(lr*cr+li*ci)+4*s*v
    bi = 24*(li*cr-lr*ci)-2*(2*s*u+Q*Q)
    return (-2*Q*Q*s*v+br*r-bi*j
            -4*u*v*(r*r-j*j)-4*(u*u-v*v)*r*j)


def variation(x, y, degree, j):
    i = degree-j
    a = i*(i-1)*x**(i-2)*y**j if i >= 2 else I(0)
    b = i*j*x**(i-1)*y**(j-1) if i*j else I(0)
    c = j*(j-1)*x**i*y**(j-2) if j >= 2 else I(0)
    return a+c-(lr*y+li*x)*(a-c)-2*(lr*x-li*y)*b


def det(mat):
    if len(mat) == 1:
        return mat[0][0]
    return sum((-1)**j*x*det([r[:j]+r[j+1:] for r in mat[1:]])
               for j, x in enumerate(mat[0]))


if __name__ == "__main__":
    points = []
    for n in (-996870615, 932286803, 1249006394, 2355213909):
        l, r = F(n, 10**9), F(n+1, 10**9)
        assert P(I(l)).sign()*P(I(r)).sign() == -1
        x, y = coordinates(I(l, r))
        assert radial(x, y).b < F(-1, 250)
        assert (s+2*(-Q*x+u*(x*x-y*y)-2*v*x*y)).sign()
        points.append((x, y))
    print("Four simple roots, no antipodes, negative radial coefficients.")
    for degree in (4, 5):
        matrix = [[variation(x, y, degree, j) for j in range(4)]
                  for x, y in points]
        print("Degree", degree, "determinant sign", det(matrix).sign())


def check_family(x):
    """Specialize the three multiplication-matrix identities of 08-nine.md."""
    from itertools import combinations
    q = (7-x)/(1+x)
    m = (x+2)/(2*q)
    n2 = x-m*m
    h = q-2*m*q/x
    A = [h*h, 2*h*q, q*q+2*h*m-4*n2*q/x, 2*q*m, x]
    b0 = 8*q*(1+m)/3-6
    c0 = 4*q*((1+m)**2-n2)/3-6*m-2*q
    J = [-2*q*n2+n2*b0-x*c0*h/(2*q),
         -2*n2-x*(c0*q-2*m*h)/(2*q),
         -x*(n2*b0+c0*m-2*m*q)/(2*q), x*x/q]

    def matrix(P):
        rows = []
        for _ in range(4):
            rows.append(P)
            P = [-P[3]*A[0]/x]+[P[j-1]-P[3]*A[j]/x for j in range(1, 4)]
        return rows

    discr = det(matrix([j*A[j] for j in range(1, 5)]))
    M = matrix(J)
    e2 = sum(M[i][i]*M[j][j]-M[i][j]*M[j][i]
             for i, j in combinations(range(4), 2))
    f = 3*x**4+26*x**3+124*x*x-54*x-27
    g = -624-3880*x+856*x*x+36*x**3+16*x**4-4*x**5
    r = 19*x**4+130*x**3+243*x*x-1276*x+128
    assert discr == 256*n2**2*(7-x)**4*(x-1)**6*f/(x**6*(1+x)**9)
    assert e2 == n2*(x-1)**3*g/(9*x*(1+x)**3)
    assert det(M) == 16*n2**2*(x-1)**9*r/(81*x*x*(1+x)**5)


if __name__ == "__main__":
    for i in range(8, 409):
        check_family(F(i))
    print("Three family identities, 401 rational specializations each.")
