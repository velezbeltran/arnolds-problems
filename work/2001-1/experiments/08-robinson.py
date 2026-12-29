"""Matching spaces and integrability for the Robinson sextic, 08-robinson.md.

Standard library. The reduction and lift arguments are in the proof note.
"""
from collections import Counter
from itertools import combinations, product
from math import prod

p = 73
imaginary = 46
assert imaginary**2 % p == p-1
roots = {z*z % p: z for z in range(1, p)}
nodes = ([(1, j, k) for j, k in product((-1, 1), repeat=2)]
         + [(1, j, 0) for j in (-1, 1)] + [(1, 0, j) for j in (-1, 1)]
         + [(0, 1, j) for j in (-1, 1)])


def preimages(node):
    result = []
    for t in range(p):
        a, b, c = 1-t*t, imaginary*(1+t*t), 2*t
        if sum(x*y for x, y in zip(node, (a, b, c))) % p:
            continue
        im = (a*(b*b-c*c), b*(c*c-a*a), c*(a*a-b*b))
        scale = im[node.index(1)] % p
        assert scale and all((z-scale*y) % p == 0 for z, y in zip(im, node))
        result.append((t, scale))
    assert len(result) == 2
    return result


pairs = list(map(preimages, nodes))
assert len({t for pair in pairs for t, _ in pair}) == 20


def kernel(matrix):
    """Basis for the right kernel by row reduction modulo p."""
    n = len(matrix[0])
    a = [row[:] for row in matrix]
    pivots = []
    for j in range(n):
        i = len(pivots)
        for k in range(i, len(a)):
            if a[k][j] % p:
                break
        else:
            continue
        a[i], a[k] = a[k], a[i]
        inv = pow(a[i][j], -1, p)
        a[i] = [(z*inv) % p for z in a[i]]
        for k, row in enumerate(a):
            if k != i and row[j]:
                c = row[j]
                for t in range(j, n):
                    row[t] = (row[t]-c*a[i][t]) % p
        pivots.append(j)
    out = []
    for j in range(n):
        if j in pivots:
            continue
        vector = [0]*n
        vector[j] = 1
        for k, i in enumerate(pivots):
            vector[i] = -a[k][j] % p
        out.append(vector)
    return out


def dot(a, b):
    assert len(a) == len(b)
    return sum(x*y for x, y in zip(a, b)) % p


def powers(t, degree):
    return [pow(t, i, p) for i in range(degree+1)]


def monomials(d):
    return [(i, j, d-i-j) for i in range(d+1) for j in range(d-i+1)]


cubics = monomials(3)
quadrics = monomials(2)
evaluation = [[prod(x**j for x, j in zip(node, mon)) % p for mon in cubics]
              for node in nodes]
assert not kernel(evaluation)
basis = []
for i in range(10):
    z, = kernel([row+[int(i == j)] for j, row in enumerate(evaluation)])
    assert z[-1] == 1
    polynomial = [-x % p for x in z[:-1]]
    assert [dot(polynomial, row) for row in evaluation] == [int(j == i) for j in range(10)]
    basis.append(polynomial)
inverse = list(zip(*basis))


def factor(K, u):
    return prod(u-t for j in K for t, _ in pairs[j]) % p


def lift(K, space):
    """Cubic entries by their ten node values."""
    values = []
    for (u, h), _ in pairs:
        scalar = pow(h, -3, p)*factor(K, u)
        x, y = [dot(powers(u, len(s)-1), s) for s in space]
        values.append([scalar*x*x % p, scalar*x*y % p, scalar*y*y % p])
    return [[dot(row, col) for row in inverse] for col in zip(*values)]


def derivative(f):
    return [[(v[j]+1)*f[cubics.index(tuple(x+(j == i) for i, x in enumerate(v)))] % p
             for j in range(3)] for v in quadrics]


def verify(K, counts):
    J = [j for j in range(10) if j not in K]
    d = len(J)-1

    def slope(x):
        return prod(x-t for j in J for t, _ in pairs[j] if t != x) % p

    choices = []
    for j in J:
        (u, h), (v, l) = pairs[j]
        ratio = pow(l*pow(h, -1, p), 3, p)*factor(K, u)*pow(factor(K, v), -1, p) % p
        assert (ratio*slope(u)+slope(v)) % p == 0
        root = roots[ratio]
        choices.append([[(a-sign*root*b) % p for a, b in zip(powers(v, d), powers(u, d))]
                        for sign in (-1, 1)])
    for matrix in product(*choices):
        space = kernel(matrix)
        counts[len(space)] += 1
        if len(space) == 2:
            A, B, C = map(derivative, lift(K, space))
            test = [a+b for a, b in zip(A+B, B+C)]
            assert len(test) == 12 and len(test[0]) == 6
            assert not kernel(test)


if __name__ == '__main__':
    total = Counter()
    for k in range(8):
        counts = Counter()
        for K in combinations(range(10), k):
            verify(K, counts)
        assert max(counts) <= 3
        print(k, *(counts[j] for j in range(4)))
        total.update(counts)
    print("Systems", sum(total.values()), "full derivative rank", total[2])
