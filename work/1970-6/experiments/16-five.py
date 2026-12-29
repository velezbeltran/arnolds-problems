"""1970-6, 29 December 2026. Use Python 3, no dependencies.
Exact Gram enumeration for normalized five-row shells with
shortest reciprocal length >= 1/5 and an occupied second row.
See attempts/16-five.md for the dual test and coverage argument.
"""

from fractions import Fraction
from itertools import combinations, product


def det(x, y, z):
    return sum(x[i] * (y[i-2]*z[i-1] - y[i-1]*z[i-2]) for i in range(3))


points = [(m, n) for n in range(3) for m in range(-6, 7) if n or m > 0]
directions = [(1, 0), (0, 1), (-1, 1)]


def gram_forms():
    forms = set()
    for triple in combinations(points, 3):
        if triple[-1][1] != 2:
            continue
        x, y, z = zip(*[(m*m, 2*m*n, n*n) for m, n in triple])
        d = det(x, y, z)
        if not d:
            continue
        u = (1, 1, 1)
        a = Fraction(det(u, y, z), d)
        b = Fraction(det(x, u, z), d)
        c = Fraction(det(x, y, u), d)
        if 0 <= 2*b <= a <= c and 25*a >= 1:
            forms.add((a, b, c))
    return sorted(forms)


def pair(x, y):
    return x[0]*y[1] - x[1]*y[0]


def add(x, y):
    return (x[0] + y[0], x[1] + y[1])


def signs(x):
    return (x, (-x[0], -x[1]))


def coefficient(k, p, q, norm):
    base = (1/norm(k) - 1) * pair(p, k)**2 * pair(q, k)**2
    for r, t in product(signs(p), signs(q)):
        if add(r, t) == (0, 0):
            continue
        h = norm(add(k, add(r, t)))
        if h == 0:
            continue
        amp = pair(r, k)*pair(t, add(r, k)) + pair(t, k)*pair(r, add(t, k))
        base += (1/h - 1)*amp**2/(8*(1 + (r == t)))
    return base


def prove(matrices, vertices, depth=0):
    if any(all(x > 0 for row in g for x in row) for g in matrices):
        return 1
    if depth >= 24:
        raise ArithmeticError("subdivision limit")
    count = range(len(vertices))
    _, i, j = max((sum((x-y)**2 for x, y in zip(vertices[i], vertices[j])), i, j)
                  for i, j in combinations(count, 2))

    def child(r):
        new_vertices = vertices.copy()
        new_vertices[r] = [(x+y)/2 for x, y in zip(vertices[i], vertices[j])]
        new_matrices = []
        for g in matrices:
            h = [row.copy() for row in g]
            for a in count:
                h[a][r] = (h[a][i] + h[a][j])/2
            for a in count:
                h[r][a] = (h[i][a] + h[j][a])/2
            new_matrices.append(h)
        return prove(new_matrices, new_vertices, depth+1)

    return child(i) + child(j)


def check(a, b, c):
    def norm(p):
        x, y = p
        return a*x*x + 2*b*x*y + c*y*y

    shell = [p for p in points if norm(p) == 1]
    matrices = [[[coefficient(k, p, q, norm) for q in shell] for p in shell]
                for k in directions]
    return prove(matrices, [[Fraction(p == q) for p in shell] for q in shell])


if __name__ == "__main__":
    leaves = [check(*form) for form in gram_forms()]
    print(len(leaves), sum(leaves), max(leaves))
