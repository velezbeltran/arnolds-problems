"""Exact rank certificate for proofs/15-critical-lines.md (1983-5)."""
from itertools import combinations_with_replacement, product
from math import prod

prime = 1009


def reduce_rows(matrix):
    """Reduced row echelon form and pivot columns over the prime field."""
    rows = [row[:] for row in matrix]
    pivots = []
    for col in range(len(matrix[0])):
        n = len(pivots)
        pivot = next((i for i in range(n, len(rows)) if rows[i][col] % prime), None)
        if pivot is None:
            continue
        rows[n], rows[pivot] = rows[pivot], rows[n]
        scale = pow(rows[n][col], -1, prime)
        rows[n] = [a * scale % prime for a in rows[n]]
        for i, row in enumerate(rows):
            if i != n:
                rows[i] = [(a - row[col]*b) % prime for a, b in zip(row, rows[n])]
        pivots.append(col)
    return rows, pivots


def evaluate(exponent, point, *partials):
    """A monomial differentiated in each indicated coordinate."""
    powers = list(exponent)
    factor = 1
    for i in partials:
        factor *= powers[i]
        if not factor:
            return 0
        powers[i] -= 1
    return factor * prod(x**k for x, k in zip(point, powers))


def verify():
    grid = list(product(range(-1, 2), repeat=3))
    points = [grid[i] for i in (2, 3, 4, 8, 14, 15, 18, 20, 24)]
    cubics = [e for e in product(range(3), repeat=3) if sum(e) <= 3]
    quadratics = [e for e in cubics if sum(e) <= 2]
    rows, pivots = reduce_rows([[evaluate(e, x) for e in cubics] for x in points])
    basis = []
    for j in range(len(cubics)):
        if j not in pivots:
            vector = [0] * len(cubics)
            vector[j] = 1
            for i, k in enumerate(pivots):
                vector[k] = -rows[i][j]
            basis.append(vector)

    matrix = []
    pairs = [(j, k) for j in range(len(basis)) for k in range(j + 1)]
    for x in points:
        def derivative(j, *indices):
            return sum(a * evaluate(e, x, *indices) for a, e in zip(basis[j], cubics))

        # U = sum(y_i^4/4 - y_i^2/2), H its diagonal Hessian.
        h = [3*t*t - 1 for t in x]
        g = [[derivative(j, i) * pow(h[i], -1, prime) % prime for i in range(3)]
             for j in range(len(basis))]
        # Value and first derivatives of 2D - grad(C)^t H^{-1} grad(C).
        matrix.append([2*evaluate(e, x) for e in quadratics] +
                      [-sum(g[j][t]*g[k][t]*h[t] for t in range(3)) for j, k in pairs])
        for i in range(3):
            matrix.append([2*evaluate(e, x, i) for e in quadratics] +
                          [6*x[i]*g[j][i]*g[k][i]
                           - sum(derivative(j, i, t)*g[k][t] + derivative(k, i, t)*g[j][t]
                                 for t in range(3)) for j, k in pairs])

    # Eliminate the coefficients of D, then multiply the remaining
    # quadrics by each variable. Off-diagonal products occur twice.
    reduced, columns = reduce_rows(matrix)
    if columns[:10] != list(range(10)):
        raise ArithmeticError(columns)
    indices = range(len(basis))
    location = {t: i for i, t in enumerate(combinations_with_replacement(indices, 3))}
    multiplied = []
    for row in reduced[10:]:
        for i in indices:
            coefficients = [0] * len(location)
            for value, (j, k) in zip(row[10:], pairs):
                index = location[tuple(sorted((i, j, k)))]
                coefficients[index] = (1 if j == k else 2) * value
            multiplied.append(coefficients)
    ranks = len(pivots), len(columns), len(reduce_rows(multiplied)[1])
    if ranks != (9, 36, 120):
        raise ArithmeticError(ranks)
    print("Ranks modulo", prime, "are", *ranks)


if __name__ == "__main__":
    verify()
