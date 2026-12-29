"""Independent Robinson test using evaluation coordinates and a second prime.

Run without -O. See proofs/09-robinson.md.
"""
from collections import Counter
from itertools import combinations, product
from math import prod

p, I = 97, 22
assert I**2 % p == p-1
nodes = [z for z in product((0, 1, -1), repeat=3)
         if z.count(0) <= 1 and next(x for x in z if x) == 1]
mon = [(i, j, k) for i in range(3) for j in range(i, 3) for k in range(j, 3)]


def substitution():
    # R(P) has degree at most 36. Use the integer squares of a,b,c.
    for t in range(37):
        u, v, w = (1-t*t)**2, -(1+t*t)**2, 4*t*t
        xyz = (u*(v-w)**2, v*(w-u)**2, w*(u-v)**2)
        assert 2*sum(x**3 for x in xyz) - sum(xyz)*sum(x*x for x in xyz) + 3*prod(xyz) == 0


def P(t):
    a, b, c = 1-t*t, I*(1+t*t), 2*t
    return tuple(x % p for x in (a*(b*b-c*c), b*(c*c-a*a), c*(a*a-b*b)))


def match():
    # Discover pairs directly by comparing projective images to nodes.
    d = {v: [] for v in nodes}
    for t in range(p):
        pt = P(t)
        a = next(u for u in pt if u)
        z = tuple((u*pow(a, -1, p)+1) % p - 1 for u in pt)
        if z in d:
            d[z].append(t)
            assert (z[0]*(1-t*t)+z[1]*I*(1+t*t)+z[2]*2*t) % p == 0
    assert all(len(row) == 2 for row in d.values())
    return list(d.values())


def dot(a, b):
    return sum(x*y for x, y in zip(a, b)) % p


def null(A):
    # Maintain a basis of vectors solving the constraints seen so far.
    n = len(A[0])
    V = [[int(i == j) for i in range(n)] for j in range(n)]
    for a in A:
        z = [dot(v, a) for v in V]
        k = next((k for k, x in enumerate(z) if x), None)
        if k is None:
            continue
        V = [[(z[k]*b-z[j]*c) % p for b, c in zip(v, V[k])] if z[j] else v
             for j, v in enumerate(V) if j != k]
    return V


def lagrange(x, r):
    return [prod((x-z)*pow(t-z, -1, p) % p for z in r if t != z) % p for t in r]


def monomial(x, t):
    return prod(x[i] for i in t) % p


def derivative_matrix(F):
    def grad(z):
        return [sum(v*sum(monomial(z, t[:k]+t[k+1:]) for k in range(3) if t[k] == i)
                    for v, t in zip(F, mon)) % p for i in range(3)]
    return list(map(grad, nodes))


def run():
    substitution()
    pairs = match()
    assert len(set(sum(pairs, []))) == 20
    assert not null([[monomial(x, t) for t in mon] for x in nodes])
    # Reconstruct ternary cubic coefficients using points off the nodes.
    samples = [i for i in range(p) if i not in sum(pairs, [])][:10]
    rows = [[monomial(P(x), t) for t in mon]+[-int(j == k) for k in range(10)]
            for j, x in enumerate(samples)]
    assert not null([r[:10] for r in rows])
    inverse = []
    for i in range(10):
        a, = null([r[:10]+[r[10+i]] for r in rows])
        inverse.append([v*pow(a[-1], -1, p) % p for v in a[:10]])
    sqrt = {i*i % p: i for i in range(1, p)}
    total = Counter()
    for m in range(10, 2, -1):
        for subset in combinations(pairs, m):
            u, v = map(list, zip(*subset))
            q = u+v

            def deriv(x):
                return prod(x-y for y in q if y != x) % p

            choices = []
            for j in range(m):
                sign = sqrt[(-deriv(v[j])*pow(deriv(u[j]), -1, p)) % p]
                line = lagrange(v[j], u)
                choices.append([[x+eps*sign*(i == j) for i, x in enumerate(line)]
                                for eps in (-1, 1)])

            def factor(x):
                return prod((x-i)*(x-j) for i, j in pairs if [i, j] not in subset) % p

            for matrix in product(*choices):
                ker = null(matrix)
                dim = len(ker)
                total[10-m, dim] += 1
                if dim != 2:
                    continue

                def restore(i, j):
                    def value(x):
                        row = lagrange(x, u)
                        return factor(x)*dot(ker[i], row)*dot(ker[j], row) % p
                    sampled = list(map(value, samples))
                    coeff = [dot(sampled, c) for c in zip(*inverse)]
                    for x in range(19):
                        assert dot(coeff, [monomial(P(x), t) for t in mon]) == value(x)
                    return derivative_matrix(coeff)

                A, B, C = restore(0, 0), restore(0, 1), restore(1, 1)
                assert not null([x+y for x, y in zip(A+B, B+C)])
    for k in range(8):
        print(k, [total[k, i] for i in range(4)])
    assert sum(total.values()) == 58848
    assert sum(total[k, 2] for k in range(8)) == 1128
    assert sum(total[k, 3] for k in range(8)) == 22
    assert max(h for k, h in total) <= 3


if __name__ == '__main__':
    run()
