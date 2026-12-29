"""Lower-pair certificate for attempts/06-nested.md. Pipe into 06-pockets.cpp in nested mode."""
from math import comb, prod
from pathlib import Path
from runpy import run_path

base = run_path(str(Path(__file__).with_name("06-pockets.py")))
P, derivative = base["P"], base["derivative"]
X, e, g, K, S, T, s = [P({tuple(int(i == j) for i in range(7)): 1}) for j in range(7)]
x = 1 + X
q = -X * (X*X + 3*X + s)
r = 3 * (X - e)
p = (K + 5) * (X*X+S*X+T) * (X-g)
A = p*q
B = p*r - 3*x*q - derivative(q)*derivative(q)
C = -3*x*r - 2*derivative(q)
V = C*C + 3*B
W = -27*A - 9*C*B - 2*C*C*C
Z = 2*V*derivative(W) - 3*derivative(V)*W

degrees = (3, 2, 2, 2, 2, 4)
intervals = [(-3, 0, 5), (-3, 0, 2), (0, 1, 1), (2, 3, 1), (4, 9, 4), (8, 9, 4)]


def trans(i, n, a, b, w, fractional):
    """Unnormalized Bernstein coefficients after affine substitution and clearing w^n.
    In the fractional case K = v/(1-v), multiply by (1-v)^n.
    """
    if fractional:
        return [int(k == i) for k in range(n+1)]
    return [
        sum(comb(i,r)*a**(i-r)*b**r*comb(n-i,k-r)*w**(n-i)
            for r in range(min(i,k)+1))
        for k in range(n+1)
    ]


def write():
    stride = [prod(d+1 for d in degrees[j+1:]) for j in range(6)]
    n = prod(d+1 for d in degrees)
    rows = [[0]*n for _ in range(9)]
    for (j,*idx), value in Z.items():
        if j > 8 or any(i > d for i,d in zip(idx,degrees)):
            raise ValueError("degree bounds exceeded")
        index = sum(i*m for i,m in zip(idx,stride))
        for k in range(j,9):
            rows[k][index] -= value*2**(8-j)*comb(8-j,k-j)*(-1)**(k-j)
    for axis,(d,m,interval) in enumerate(zip(degrees,stride,intervals)):
        matrix = [trans(i, d, *interval, axis == 2) for i in range(d+1)]
        for row in rows:
            for start in range(0,n,m*(d+1)):
                for i in range(start,start+m):
                    old = row[i:i+m*(d+1):m]
                    for j in range(d+1):
                        row[i+j*m] = sum(old[k]*matrix[k][j] for k in range(d+1))

    print(3, *degrees)
    div = [prod(comb(d,j//m % (d+1)) for d,m in zip(degrees,stride))
           for j in range(n)]
    for row in rows:
        scale = 86 - max(abs(x)//k for x,k in zip(row,div)).bit_length()
        print(" ".join(str((x << scale)//k) for x,k in zip(row,div)))


if __name__ == "__main__":
    write()
