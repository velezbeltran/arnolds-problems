"""Expand strict tests in attempts/10-nested.md into unnormalized Bernstein rows."""
from collections import Counter
from math import comb
from pathlib import Path
from runpy import run_path

lib = run_path(str(Path(__file__).with_name("06-pockets.py")))
P, derivative = lib["P"], lib["derivative"]
z,a,b,c,d,h,K = [P({tuple(int(i==j) for i in range(7)):1}) for j in range(7)]
v = 1-z
X = 3+(a-1)*v
Q = (1+a*v)*z
w = 3+2*(a-1)*v-a*v*v
R = 3*(h*v-1)
C = X*R+2*w
L = -(5+K)*(1+a*b*v)*(1+a*c*v)*(1-d*v)
B = L*R+X*Q-w*w
V = C*C+3*B
W = -27*L*Q-9*C*B-2*C*C*C
Z = 2*V*derivative(W)-3*derivative(V)*W
rows = [P() for _ in range(9)]
for (i,*idx),m in Z.items():
    rows[i][(0,*idx)] = m


def at(u):
    x = a-1-3*a*u
    y = 3*a*u*u-2*(a-1)*u-1
    return y*y-x*u*(1-u)*(1+a*u), 3*x*(h+a*u)+2*a*y


D1,C1 = at(b)
D2,C2 = at(c)
diff = D1*C2*C2-D2*C1*C1
ratio = P()
for (i,j,r,s,l,m,n),f in diff.items():
    if r>s:
        for t in range(r-s):
            ratio += P({(i,j,r-1-t,s+t,l,m,n):f})
assert ratio*(b-c) == diff
rows += [ratio, 3*(5+K)*(1-b)*(1-c)*(a+d)*(a+h)-(1+a)*(1+a),
         1-a+3*a*c, 2*a-3*(a-1)*h, b-c]
rows += [(8-i)*h*rows[i]-(i+1)*(1-h)*rows[i+1] for i in range(8)]

rows += [sum(((-1)**(j-i))*comb(j,i)*rows[j] for j in range(i,9)) for i in range(8)]

rows += [sum(((-3)**(j-i))*comb(j,i)*rows[j] for j in range(i,9)) for i in range(8)]

# Additional tests if every root of the octic belongs to (-1,0).
rows += [comb(8,i)*rows[8]-rows[i] for i in range(8)]
rows += [(-1)**i*rows[i+22] for i in range(8)]


def check_guard():
    # On the small box of chart 3 the numerator W stays positive.
    # Use z here for the coordinate x-q2. All parameters are in [0,1].
    m=128000
    X=3*m*z+125*a-m
    q=z*(1-z)*(m*z+125*a)
    w=m*(3*z*z-2*z)+125*a*(2*z-1)
    r=3*(m*(z-1)+125*h)
    p=(5*m+125*K)*(m*z+125*a*b)*(m*z+125*a*c)*(m*z-128*(599+2*d))
    C=-X*r+2*m*w
    B=p*r-m**3*(X*q+w*w)
    W=-27*m**2*p*q-9*C*B-2*m*C*C*C
    degs=list(map(max,zip(*W)))
    assert degs == [6,3,1,1,1,3,1]
    for axis,M in enumerate(degs):
        R=Counter()
        for idx,u in W.items():
            i=idx[axis]
            for j in range(i,M+1):
                R[idx[:axis]+(j,)+idx[axis+1:]]+=u*comb(M-i,j-i)
        W=R

    def check(row,depth):
        if min(row)>0:
            return
        assert depth>0
        for old in (row,row[::-1]):
            check([sum(old[i]*comb(6-i,j-i) for i in range(j+1))*2**(6-j)
                   for j in range(7)],depth-1)

    from itertools import product
    for idx in product(*(range(k+1)for k in degs[1:])):
        check([W[(j,)+idx] for j in range(7)],2)


check_guard()
# Compactify a and K by independent u/(1-u) substitutions. Both have
# already been put into the unnormalized basis by clearing denominators.
for index,row in enumerate(rows):
    if index != 9:
        row = (1+a)*row
    result = Counter()
    for (i,j,r,s,l,m,n),f in row.items():
        assert i == 0 and j<=6 and r<=3 and s<=3 and l<=2 and m<=4 and n<=2
        for U in range(r,4):
            for V in range(s,4):
                for D in range(l,3):
                    for H in range(m,5):
                        k = ((((j*4+U)*4+V)*3+D)*5+H)*3+n
                        result[k] += (f*comb(3-r,U-r)*comb(3-s,V-s)
                                      *comb(2-l,D-l)*comb(4-m,H-m))
    for k,f in result.items():
        if f:
            print(index,k,f)
