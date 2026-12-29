"""Expand strict tests in attempts/10-upper.md into unnormalized Bernstein rows."""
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
L = -(K)*(1+a*b*v)*(1+a*c*v)*(1-d*v)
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
rows += [ratio, 3*(K)*(1-b)*(1-c)*(a+d)*(a+h)-(1+a)*(1+a),
         1-a+3*a*c, 2*a-3*(a-1)*h]
# K denotes k here. Row 13 enforces the chart-dependent constraint.
rows.append(P())
rows += [sum((-1)**(j-i)*comb(j,i)*rows[j] for j in range(i,9))
         for i in range(8)]
for poly, degree in [(V,4),(W,6)]:
    for i in range(degree+1):
        rows.append(P({(0,)+key[1:]:m*(-1)**i
                       for key,m in poly.items() if key[0]==i}))
assert len(rows)==34


def chart(high):
    print(high)
    for j,row in enumerate(rows):
        r=P()
        for (zero,i,u,l,f,m,n),coef in row.items():
            assert zero==0
            if high:
                # (kdh-3) = K/(1-K), with d unchanged
                for g in range(n+1):
                    r+=P({(0,i,u,l,f+2-n,m+2-n,g):coef*comb(n,g)*3**(n-g)})
            else:
                # New d = 5/k and new K = kdh/3
                r+=P({(0,i,u,l,f+2-n,m+2-f,f):coef*5**(n+2-f)*3**f})
        if j==13:
            r=3+K-5*d*h if high else 5*h-3*d*K
        # Convert to the unnormalized Bernstein basis.
        for axis,degree in enumerate([0,6,3,3,2,5,2]):
            out=Counter()
            for key,v0 in r.items():
                e=key[axis]
                assert 0<=e<=degree
                if high and axis==6:
                    out[key]+=v0
                    continue
                for new in range(e,degree+1):
                    out[key[:axis]+(new,)+key[axis+1:]]+=v0*comb(degree-e,new-e)
            r=out
        for (_,i,u,l,f,m,n),coef in r.items():
            if coef:
                print(j,(((((i*4+u)*4+l)*3+f)*6+m)*3+n),coef)
    print(-1,0,0)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    chart(0)
    chart(1)
