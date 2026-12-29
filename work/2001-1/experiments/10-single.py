"""Lower-loop Bernstein tests in attempts/10-single.md. Pipe to 10-single.cpp."""
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
from runpy import run_path

lib = run_path(str(Path(__file__).with_name("06-pockets.py")))
P, derivative = lib["P"], lib["derivative"]
X, e, g, K, a, b, s = [P({tuple(int(i == j) for i in range(7)): 1}) for j in range(7)]
x = 1 + X
q = -X * (X*X + 3*X + s)
r = 3 * (X - e)
C = -3*x*r - 2*derivative(q)


def export(sign, large):
    p = (K+5)*(X*X + sign*2*a*b*X + a*a)*(X-g)
    B = p*r - 3*x*q - derivative(q)*derivative(q)
    V = C*C + 3*B
    W = -27*p*q - 9*C*B - 2*C*C*C
    Z = 2*V*derivative(W) - 3*derivative(V)*W

    # Tensor order E, g or 1/g, scaled K, a/g, b, s/g or 4s/9.
    degrees = [4, 9 if large else 5, 2, 4, 2, 4]
    rows = [Counter() for _ in range(19)]
    for (i, j, u, l, v, w, t), coeff in Z.items():
        if not coeff:
            continue
        assert i <= 8 and coeff % 27 == 0 and j <= 3
        h = 9-j-u-v-i if large else j+u+v+t-2*l+i-4
        powers = [j, h, l, v, w, t]
        assert all(0 <= n <= d for n, d in zip(powers, degrees))
        # E=9e/(8g). Elevate only variables in bounded charts.
        c = (coeff//27)*(-1)**i * 8**j * 9**(3-j)
        if large:
            c *= 9**t * 4**(4-t)
        for J, H, B, T in product(range(j, 5), range(h, degrees[1]+1),
                                   range(w, 3), range(t, 5) if large else [t]):
            pos = 0
            for y, d in zip([J, H, l, v, B, T], degrees):
                pos = pos*(d+1)+y
            z = c*comb(degrees[1]-h, H-h)*comb(2-w, B-w)*comb(4-t, T-t)
            f = z*comb(4-j, J-j)
            m = 8*z*comb(3-j, J-j-1) if J > j else 0  # same term times 8E
            rows[i][pos] += f
            rows[17][pos] += 8*m if i == 8 else -3*f if i == 7 else 0
            rows[18][pos] += (-1)**i*((8-i)*(3*f-m)+8*m)

    for h in range(8):
        for i in range(9-h):
            for pos, c in rows[i].items():
                rows[9+h][pos] += c*comb(8-i, h)*(-1)**(i+h)
    entries = [(i, pos, c) for i, row in enumerate(rows) for pos, c in row.items() if c]
    assert max(abs(c) for i, pos, c in entries) < 2**55
    print(len(entries))
    for entry in entries:
        print(*entry)


for sign in (1, -1):
    for large in (False, True):
        export(sign, large)
