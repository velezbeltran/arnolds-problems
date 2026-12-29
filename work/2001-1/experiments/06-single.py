"""Integer lower bounds for attempts/06-single.md."""
from math import comb, lcm, prod
from pathlib import Path
from runpy import run_path

lib = run_path(str(Path(__file__).with_name("06-pockets.py")))
P, derivative = lib["P"], lib["derivative"]
one = P({(0,)*7: 1})


def value(poly, point):
    ans = P()
    for (i, *exps), coefficient in poly.items():
        term = P({(0, *exps): coefficient})
        for _ in range(i):
            term *= point
        ans += term
    return ans


def rows(case):
    X,a,b,g,e,D,K = [P({tuple(int(i == j) for i in range(7)):1}) for j in range(7)]
    d = b if case == 3 else one
    a *= d
    j = a*b if case == 0 else 0
    c = [0,a*b,a+(2-a)*b,1+d,a+(2-a)*b][case]
    # X=d-x. Q,R,L,C multiply their originals by 4.
    Q = (c-X)*(D+(3*d-c-2*X)*(3*d-c-2*X))
    w = -derivative(Q)
    R = 12*(e+X-c)
    x = d-X
    L = 4*(5+K)*(a-X)*(j-X)*(g+X)
    C = 3*x*R+2*w
    B = L*R+12*x*Q-w*w
    A = 4*L*Q
    V = C*C+3*B
    # Derivatives in X produce the required minus sign.
    Z = -2*V*derivative(A)+3*derivative(V)*A+B*(C*derivative(B)-2*B*derivative(C))
    assert max(index[0] for index in Z) <= 8
    for power in range(9):
        yield P({(0,*i):v for (l,*i),v in Z.items() if l == power})
    for u in ([a,j],[a,c],[c,a],[c,a],[c,a])[case]:
        cc = value(C,u)
        bb = value(B,u)
        yield cc
        yield -bb
        yield 27*(K+4)*(cc*cc+4*bb)-K*cc*cc
    yield value(Z,a)
    yield value(Z,j)
    if case == 2:
        W = -27*A-9*C*B-2*C*C*C
        yield 27*value(W,one)-27*32*value(V,one)+4*32**3
    if case == 4:
        yield 6*cc*cc+25*bb


def bounds(poly):
    sizes = (10,10,3,4,5,3)
    vals = [0]*prod(sizes)
    for (l,*exps), coeff in poly.items():
        assert l == 0
        pos = 0
        for i,n in zip(exps,sizes):
            assert 0 <= i < n
            pos = pos*n+i
        vals[pos] = -coeff
    for axis,n in enumerate(sizes):
        stride = prod(sizes[axis+1:])
        m = max(index[axis+1] for index in poly)
        d = n-1
        multiplier = lcm(*(comb(d,i) for i in range(n)))
        factors = [multiplier//comb(d,i) for i in range(n)]
        matrix = [[factors[i]*comb(d-(j if axis<2 else m),i-j)
                   for j in range(i+1)] for i in range(n)]
        for start in range(0,len(vals),stride*n):
            for i in reversed(range(n)):
                target = start+i*stride
                vals[target:target+stride] = [
                    sum(c*vals[start+j*stride+k] for j,c in enumerate(matrix[i]))
                    for k in range(stride)]
    scale = max(map(abs,vals))
    return [(x<<60)//scale for x in vals]


if __name__ == "__main__":
    for case in range(5):
        for row in rows(case):
            print(*bounds(row))
