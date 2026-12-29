"""1988-24. Expand both sides over Z in independent real coordinates.

This checks the identities in sections 5 and 6; it does not prove minimality.
Python 3, standard library only. Run without -O to enable assertions.
"""
from itertools import count


class Poly(dict):
    """A monomial has four bits per exponent. Total degree never exceeds 12."""

    def __add__(self, other):
        p = Poly(self)
        for m, c in other.items():
            p[m] = p.get(m, 0) + c
            if not p[m]:
                del p[m]
        return p

    def __neg__(self):
        return Poly((m, -c) for m, c in self.items())

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        p = Poly()
        for m, c in self.items():
            for n, d in other.items():
                p[m+n] = p.get(m+n, 0) + c*d
        return Poly((m, c) for m, c in p.items() if c)

    def __rmul__(self, n):
        return Poly((m, n*c) for m, c in self.items()) if n else Poly()


zero, one = Poly(), Poly({0: 1})


def variables():
    for k in count():
        yield Poly({1 << (4*k): 1})


def det(a):
    if len(a) == 1:
        return a[0][0]
    return sum(((-1)**j * x * det([r[:j] + r[j+1:] for r in a[1:]])
                for j, x in enumerate(a[0])), zero)


def norm(v):
    return sum((x*x for x in v), zero)


def matmul(a, b, mul, add):
    return [[add(mul(x,y) for x,y in zip(row, col))
             for col in zip(*b)] for row in a]


def gram(a, mul, add, real):
    n = len(a)
    powers = [n*one]
    g = a
    for k in range(1, 2*n-1):
        if k > 1:
            g = matmul(g, a, mul, add)
        powers.append(sum((real(g[i][i]) for i in range(n)), zero))
    return det([powers[i:i+n] for i in range(n)])


# Hamilton product, basis 1, i, j, k. Real and complex embed in this algebra.
def prod(u, v):
    a,b,c,d = u
    e,f,g,h = v
    return (a*e-b*f-c*g-d*h, a*f+b*e+c*h-d*g,
            a*g-b*h+c*e+d*f, a*h+b*g-c*f+d*e)


def conj(u):
    return (u[0], -u[1], -u[2], -u[3])


def scale(s, u):
    return tuple(s*x for x in u)


def addq(vecs):
    return tuple(sum(col, zero) for col in zip(*vecs))


def scalar(x):
    return (x, zero, zero, zero)


def size_three(d):
    it = variables()
    s,b = next(it), next(it)
    q,u,v = [tuple(next(it) if j < d else zero for j in range(4))
             for _ in range(3)]
    A = [[scalar(s), conj(u), conj(v)],
         [u, scalar(b), q], [v, conj(q), scalar(-b)]]
    delta = gram(A, prod, addq, lambda x: x[0])
    h = b*b + norm(q)
    p = norm(u+v)
    y = addq((scale(b,u), prod(q,v)))
    z = addq((prod(conj(q),u), scale(-b,v)))
    B = (b,)+q[:d]
    X = (norm(u)-norm(v),)+scale(2*one,prod(u,conj(v)))[:d]
    if d == 1:
        W = (zero,zero,B[0]*X[1]-B[1]*X[0])
        B += (zero,)
        X += (zero,)
    else:
        def term(x, w):
            return prod(prod(x,(zero,one,zero,zero)),conj(w))
        def w(x, a, other_a, other_x):
            return addq((term(x,other_a), scale(-one,term(a,other_x))))
        diag = w(y,u,u,y)
        assert diag == scalar(diag[0])
        assert w(z,v,v,z) == scale(-one,diag)
        W = (diag[0],)+w(y,u,v,z)[:d]
    first = addq((scale(2*h-p,u+v),scale(2*s,y+z)))
    second = addq((scale(s,X),scale(2*h-2*s*s-p,B)))
    assert not any(first[d:4]+first[4+d:])
    assert len(second) == len(W)
    # Compare irrational and rational parts of the squared norm separately.
    assert not sum((x*y for x,y in zip(second,W)),zero)
    assert delta == 4*norm(first) + norm(second) + 27*norm(W)
    print('n=3, d=%d, %d squares verified, %d monomials' %
          (d, 2*d + len(W), len(delta)))


def real_gram(a):
    return gram(a, Poly.__mul__, lambda terms: sum(terms,zero), lambda x:x)


def size_four():
    it = variables()
    a = [[zero]*4 for _ in range(4)]
    for i in range(4):
        for j in range(i+1):
            if i != 3 or j != 3:
                a[i][j] = a[j][i] = next(it)
    a[3][3] = -sum((a[k][k] for k in range(3)),zero)
    # Columns e0^ej + *(e0^ej), with the same scale in the target basis.
    # Its first three exterior coordinates give the anti-self-dual image.
    T = [[zero]*3 for _ in range(3)]
    for j,k,l in [(1,2,3),(2,3,1),(3,1,2)]:
        for i in range(1,4):
            T[i-1][j-1] = (a[i][j] + (a[0][0] if i==j else zero)
                           + (a[0][k] if i==l else zero)
                           - (a[0][l] if i==k else zero))
    G = matmul(list(zip(*T)), T, Poly.__mul__, lambda terms: sum(terms,zero))
    delta = real_gram(a)
    assert delta == real_gram(G)
    print('n=4, d=1, reduction verified, %d monomials' % len(delta))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('assertions required')
    for dimension in (1,2,4):
        size_three(dimension)
    size_four()
