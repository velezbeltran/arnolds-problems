"""Exact endpoint certificate for attempts/06-pockets.md, Python 3."""
from collections import defaultdict
from math import comb, prod


class P(dict):
    def __add__(a, b):
        c = P(a)
        if isinstance(b, int):
            b = {(0,)*7: b}
        for i, n in b.items():
            c[i] = c.get(i,0)+n
            if c[i] == 0:
                del c[i]
        return c

    __radd__ = __add__

    def __neg__(a):
        return a*(-1)

    def __sub__(a, b):
        return a+(-b)

    def __rsub__(a, b):
        return (-a)+b

    def __mul__(a, b):
        if isinstance(b, int):
            return P({i: v*b for i,v in a.items() if b})
        c = defaultdict(int)
        for (i,j,k,x,y,z,h), v in a.items():
            for (r,l,g,m,n,o,q), w in b.items():
                c[i+r,j+l,k+g,x+m,y+n,z+o,h+q] += v*w
        return P({i: v for i,v in c.items() if v})

    __rmul__ = __mul__



def derivative(a):
    return P({(i[0]-1,)+i[1:]: i[0]*v for i,v in a.items() if i[0]})


def first_charts(case):
    # x runs from p3 to q1 as z goes from 0 to 1.
    z,p,s,t,a,b,k = [P({tuple(int(i == j) for i in range(7)): 1}) for j in range(7)]
    j = 1-p
    x = 3-(1+s)*j-3*z
    Q = 27*(p-z)*(1-s*j-z)*(1-z)
    delta = 3*(1-s+s*s)*j*j
    R = 9*(z-p*(1-t))
    # Clear the denominator 16 in L, A, B and V.
    L = 27*40*k*z*(4-(1+11*a)*z)*(4-(1+11*b)*z)
    w = 3*x*x-delta
    A = L*Q
    B = L*R+16*(3*x*Q-w*w)
    C = 3*x*R+2*w
    V = 16*C*C+3*B
    Z = 2*V*derivative(A)-3*derivative(V)*A-B*(C*derivative(B)-2*B*derivative(C))
    out = defaultdict(int)
    for (l,i,h,*rest), value in Z.items():
        if l > 8:
            raise ValueError("octic degree exceeded")
        for n in range(l,9):
            for r in range(h+1):
                idx = (i+r,r) if case == 0 else (i,i+r)
                out[(n,*idx,*rest)] += value*comb(8-l,n-l)*comb(h,r)*(-1)**r
    return out


def last_chart():
    # Projective parametrization from 10-large-end.py, here c <= 40.
    z,A,u,q,t,c,H = [P({tuple(int(i==j) for i in range(7)):1}) for j in range(7)]
    x=1-A*z
    w=x+z
    delta=t*q*q
    d=(t-1)*q*q*q
    h=q+(1-q)*H
    R=3*(h*w-x)
    Q=x*x*x-delta*x*w*w+d*w*w*w
    D=(3*x*x-delta*w*w)*(3*x*x-delta*w*w)-3*x*Q
    L=c*z*(1-u*z)
    C=3*x*R+2*(3*x*x-delta*w*w)
    B=L*R-D
    V=C*C+3*B
    W=-27*L*Q-9*C*B-2*C*C*C
    Z={k:v for k,v in (3*derivative(V)*W-2*V*derivative(W)).items() if v}
    out = defaultdict(int)
    for (j,A,u,q,t,c,h), value in Z.items():
        for i in range(t+1):
            for r in range(q+1):
                out[j,r,i,h,A+u,u,c] += (value*comb(t,i)*12**(t-i)*(-9)**i
                                         *4**(4-t)*comb(q,r)*(-1)**r*40**c)
    return out


def write(case):
    coeff = first_charts(case) if case < 2 else last_chart()
    degrees = [(14,5,3,2,2,2), (9,14,3,2,2,2), (9,4,3,8,2,2)][case]
    n = prod(d+1 for d in degrees)
    stride = [prod(d+1 for d in degrees[j+1:]) for j in range(6)]
    polys = [[0]*n for _ in range(9)]
    for (j,*idx), value in coeff.items():
        if not value:
            continue
        if j > 8 or any(i > d for i,d in zip(idx,degrees)):
            raise ValueError("degree bounds exceeded")
        polys[j][sum(k*s for k,s in zip(idx,stride))] += value

    # Convert one variable at a time, descending so all inputs are intact.
    for d,step in zip(degrees,stride):
        for row in polys:
            for j in range(d,0,-1):
                for l in range(j):
                    weight = comb(d-l,j-l)
                    for offset in range(0,n,step*(d+1)):
                        for i in range(offset,offset+step):
                            row[i+j*step] += weight*row[i+l*step]
    div = [prod(comb(d,j//s % (d+1)) for d,s in zip(degrees,stride))
           for j in range(n)]
    print(case,*degrees)
    for row in polys:
        scale = 86-max(abs(x)//k for x,k in zip(row,div)).bit_length()
        print(' '.join(str((x << scale)//k) for x,k in zip(row,div)))


if __name__ == '__main__':
    for i in range(3):
        write(i)
