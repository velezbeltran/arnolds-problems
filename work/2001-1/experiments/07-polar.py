"""Exact limiting spatial gradient residue test of 07-polar.md."""
from fractions import Fraction as F


def solve(rows):
    a = [list(map(F, row)) for row in rows]
    for i in range(len(a)):
        j = next(j for j in range(i, len(a)) if a[j][i])
        a[i], a[j] = a[j], a[i]
        a[i] = [x/a[i][i] for x in a[i]]
        for k, row in enumerate(a):
            if k != i:
                a[k] = [x-row[i]*y for x, y in zip(row, a[i])]
    return [row[-1] for row in a]


def prod(*factors):
    out = [1]
    for p in factors:
        z = [0]*(len(out)+len(p)-1)
        for i, x in enumerate(out):
            for j, y in enumerate(p):
                z[i+j] += x*y
        out = z
    return out


def test(r, a, b, y):
    h = [0, 0, -3, -2, 0, 0, -r*r]
    J = [a, a-1, 3*b, 2*b-r*y, 2*r*(r*a-y)]
    T = prod([-b, r*y], [a, a-1])
    T = [x-z for x, z in zip(T, prod([y, r*a], [y, r*a]))]
    rows = []
    for k, s in enumerate([4, 0, 0, -6/r**2]):
        rows.append(k*[0]+[3, 2, 0, 0, r*r]+(3-k)*[0]+[0])
        rows.append(k*[0]+[0, 0, 4, 4, 1]+(3-k)*[0]+[-F(s)/36])
    R = solve(rows)
    R.append(-(3*R[4]+2*R[5])/r**2)
    R[1] += F(5, 54)
    R[2] -= F(1, 18)

    def L(p):
        assert len(p) <= 9
        return sum(x*z for x, z in zip(p, R))

    def dx(p):
        return [(len(p)-1-i)*z for i, z in enumerate(p[:-1])]

    def ds(p):
        return [(i+1)*z for i, z in enumerate(p[1:])]

    _, m2, m3, m4 = [L([0]*i+J) for i in range(1, 5)]
    assert m4 > 0

    def B(c, d):
        C = [0, c, d, -(m2*c+m3*d)/m4]
        gamma = 6*L(prod(J, C))/a
        rhs = prod(J, C, C)
        # Set U_1=0, leaving U_2,...,U_5,V_0,...,V_5.
        cols = [[0]*i+dx(h)+[0]*(5-i) for i in range(2, 6)]
        cols += [[0]*i+ds(h)+[0]*(5-i) for i in range(6)]
        sol = solve(list(zip(*cols, rhs))[1:])
        U, V = [0, 0]+sol[:4], sol[4:]
        assert [x+z for x, z in zip(prod(dx(h), U), prod(ds(h), V))] == rhs
        return (2*L(prod(T, C, C))-L(prod(dx(J), U))-L(prod(ds(J), V))
                +(4*a*gamma**2*a/6+J[1]*(U[1]-gamma*c*a/3))/6)

    return m4, B(1, 0), B(0, 1), (B(1, 1)-B(1, 0)-B(0, 1))/2


if __name__ == "__main__":
    for s in (-1, 1):
        values = test(F(1, 10), F(2, 5), F(7, 10), F(s, 40))
        print(s, *values)
        assert values[1] < 0
