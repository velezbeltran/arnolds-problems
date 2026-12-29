"""Independent face-sign check in Z[2 cos(2 pi/7)]. Standard Python 3."""
from itertools import combinations
from fractions import Fraction

# d = 2 cos(2 pi/7) is the root above 1 of D(d) = d³+d²−2d−1.
def D(t):
    return t*t*t+t*t-2*t-1

def const(a):
    return a, 0, 0

def sub(p, q):
    return tuple(x-y for x,y in zip(p,q))

def mul(p, q):
    c=[0]*5
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            c[i+j]+=a*b
    for j in (4,3):
        c[j-1]-=c[j]
        c[j-2]+=2*c[j]
        c[j-3]+=c[j]
    return tuple(c[:3])

def sign(p):
    if not any(p):
        return 0
    a,b=Fraction(1),Fraction(2)
    for _ in range(256):
        # x is positive throughout this isolating interval.
        if all(p[0]+p[1]*x+p[2]*y*y>0 for x in (a,b) for y in (a,b)):
            return 1
        if all(p[0]+p[1]*x+p[2]*y*y<0 for x in (a,b) for y in (a,b)):
            return -1
        t=(a+b)/2
        if D(t)>0:
            b=t
        else:
            a=t
    raise ArithmeticError("insufficient refinement")

lines=[]
for offset, intercept in [(2642,-59),(0,10000),(0,-9315),(-2228,-422)]:
    x,y,z=const(10000),const(offset),const(intercept)
    for i in range(7):
        lines.append((x,y,z))
        x,y,z=(sub(mul((0,2,0),x),mul((4,0,-1),y)),
               sub(mul(const(4),x),mul((0,-2,0),y)),mul(const(4),z))
    assert (x,y,z)==tuple(const(a*4**7) for a in (10000,offset,intercept))

faces=set()
parallel=[]
for i,j in combinations(range(28),2):
    a,b,c=lines[i]
    r,s,t=lines[j]
    den=sub(mul(a,s),mul(b,r))
    x=sub(mul(c,s),mul(b,t))
    y=sub(mul(a,t),mul(c,r))
    if not any(den):
        assert any(x) or any(y)
        parallel.append((i,j))
        continue
    scale=sign(den)
    mask=0
    for k,(u,v,w) in enumerate(lines):
        if k in (i,j):
            continue
        val=scale*sign(sub(sub(mul(w,den),mul(u,x)),mul(v,y)))
        assert val
        if val>0:
            mask|=1<<k
    faces.update((mask,mask|1<<i,mask|1<<j,mask|1<<i|1<<j))
assert parallel==[(i,i+7) for i in range(7,14)]
odd=sum(bin(x).count('1')%2 for x in faces)
print(len(parallel),len(faces),len(faces)-odd,odd,abs(len(faces)-2*odd))
