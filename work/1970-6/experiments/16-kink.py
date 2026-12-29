# 1970-6. Positive island test at h=77/100, k=3/20. Python 3.
from pathlib import Path
from math import isqrt

d = 10**8
S = 4*(2*d*d)**2
freq = 40612159

def add(t, i, j, a, b):
    x,y = t.get((i,j), (0,0))
    t[i,j] = x+a,y+b

def read():
    q,p,r = {},{},{}
    for line in Path(__file__).with_suffix('.txt').read_text().splitlines():
        m,n,*coeff = map(int,line.split())
        for t,a in zip((q,p,r),coeff):
            if a:
                for j in (1,-1):
                    if m<0:
                        add(t,-j*m,n,0,-j*a)
                    else:
                        add(t,j*m,n,a,0)
    return q,p,r

def mul(t,u):
    # W if u=0, H+h-1/5 otherwise, scaled by d
    z={}
    for (m,n),(x,y) in t.items():
        for i in (-1,1):
            for j in (-1,1):
                a,b=(d//2,0) if u else (0,(n*i-m*j)*(d//4))
                add(z,m+i,n+j,a*x-b*y,a*y+b*x)
            a,b=(77,15*i) if u else (-15*n,77*n*i)
            add(z,m+2*i,n,(a*x-b*y)*(d//200),(a*y+b*x)*(d//200))
        if u:
            add(z,m,n,57*x*(d//100),57*y*(d//100))
    return z

def term(*parts):
    z={}
    for c,t in parts:
        for (m,n),(x,y) in t.items():
            l=(m*m+3*n*n) if c is None else c
            add(z,m,n,l*x,l*y)
    return z

def product(z,f,g):
    for (m,n),(a,b) in f.items():
        for (l,k),(x,y) in g.items():
            j=1 if l>=m else -1
            add(z,abs(l-m),abs(k-n),a*x+b*y,j*(a*y-b*x))

def energy():
    q,p,r=read()
    w,f,z=mul(q,0),mul(p,1),mul(r,0)
    Q=term((1,w),(freq,q))
    T=term((None,Q),(-4,w))
    U=term((None,f),(2,T),(-8,z))
    V=term((4,z),(4*freq,r))
    bulk=sum(x*a+y*b for k,(x,y) in Q.items() for a,b in [T[k]])
    c={}
    product(c,f,U)
    product(c,z,V)
    return bulk,c

B=1<<180
N=4096
def atan(x):
    for _ in range(5):
        x=x*B//(B+isqrt(B*B+x*x))
    assert abs(x)<=B//8
    t=x
    y=0
    for i in range(36):
        y+=t//(2*i+1)
        t=(-t*x*x)//(B*B)
    return 32*y

def root(l,r):
    def f(x):
        return 10000*B*B*(B*B+x*x)-(10*x*x+15*x*B-67*B*B)**2
    l*=B
    r*=B
    assert f(l)<0<f(r)
    while abs(l-r)>1:
        m=(l+r)//2
        if f(m)<0:
            l=m
        else:
            r=m
    return r

def seq(a,b,n):
    x,y=B,0
    z=[(x,y)]
    for _ in range(n):
        x,y=(x*a-y*b)//B,(x*b+y*a)//B
        z.append((x,y))
    return z

def check():
    bulk,c=energy()
    assert max(m for m,n in c)<=60 and max(n for m,n in c)<=31
    assert sum(abs(x)+abs(y) for x,y in c.values())<100001*S
    p=16*atan(B//5)-4*atan(B//239)
    a,b=root(-13,-11),root(10,8)
    u=-(3*B+a+b)//2
    v=(10000-67**2)*B**4//(-100*a*b)-u*u
    assert 45*B*B<100*v<55*B*B and abs(u)<B//5
    cs=0
    ps=0
    h=0
    for j in range(10):
        h=isqrt(B*(B+h)//2)
    for j,(x,y) in enumerate(seq(h,isqrt(B*B-h*h),N//2)):
        z=(a+b+(b-a)*x//B)//2
        w=(b-a)*y//(2*B)
        A=B*B+z*z
        r=isqrt(A)
        R=isqrt(v+(z-u)**2)
        ps+=(1 if j in (0,N//2) else 2)*(5*B*B//R)
        if j in (0,N//2):
            continue
        e=seq(B*B//r,z*B//r,60)
        t=(10*z*z+15*z*B-67*B*B)//(100*r)
        l=w*R//(10*r)
        assert 4*t>=-3*B
        g=[2*atan(l*B//(B+t))]+[j0//i for i,(_,j0) in enumerate(seq(t,l,31)) if i]
        cs+=sum((r0*e[m][0]-i0*e[m][1])*g[n] for (m,n),(r0,i0) in c.items())*w//A
    print('frequency floor',N*B*10**10//(2*ps))
    ans=10**10*(bulk*N*p+2*cs)//(S*N*p)
    print('energy floor',ans)
    assert N*B*10**10//(2*ps)>100*freq+3 and ans < -10**6

if __name__=='__main__':
    check()
