"""Exact coefficient tests at a triangular elliptic center. See 17-critical.md."""
from fractions import Fraction as F
from math import comb


class Laurent(dict):
    def __add__(self,b):
        q=Laurent(self)
        for j,v in b.items():
            q[j]=q.get(j,0)+v
        return q
    def __neg__(self):
        return self*(-1)
    def __sub__(self,b):
        return self+(-b)
    def __mul__(self,b):
        if not isinstance(b,Laurent):
            return Laurent({j:a*b for j,a in self.items()})
        q=Laurent()
        for j,a in self.items():
            for k,d in b.items():
                q[j+k]=q.get(j+k,0)+a*d
        return q
    __rmul__=__mul__
    def __pow__(self,n):
        return self**(n-1)*self if n else one


def op(q,j):
    return Laurent({m:v*F(m)**j for m,v in q.items() if m})


def conj(q):
    return Laurent({-m:v for m,v in q.items()})


one=Laurent({0:F(1)})
x=Laurent({1:F(1,2),-1:F(1,2)})
y=Laurent({1:F(1,2),-1:F(-1,2)})
Y=-y*y


def quantities(l):
    D=9-6*l*l+5*l**4
    t=(l-1)/(l+1)
    a=(l-1)**3*(l+3)*l**3/(48*D)
    p=x**3-3*x*Y*l**-2
    W4=-F(2,3)*l*((12-3*l*l)*x**4*F(1,192)+3*x*x*Y*F(1,32)+3*Y**2*F(1,64)*l**-2)
    W5= -l*F(1,15)*((x**5+30*x**3*Y*l**-2+45*x*Y**2*l**-4)*F(1,16)-x**5)
    W6=l*F(1,1080)*((l**3*x**6+45*l*x**4*Y+135*x*x*Y**2*l**-1+27*Y**3*l**-3)*F(1,32)+(3*l-l**3)*x**6*F(1,2))
    assert (-2*W4+6*a*p*p)[0]==F(1,16)
    B=(-2*W6-16*a*p*W5+8*W4**2-80*a*p*p*W4+80*a*a*p**4)[0]
    gamma=F(6,256)-3*B
    q=-W4+F(5,2)*a*p*p-one*F(1,32)
    j=op(3*p,-1)
    b=op(4*q+2*a*p*p,-1)
    w=x+y*l**-1
    Z=[w,p*w-j*op(w,1),q*w-a*j*op(p*w,1)+(a*j*op(j,1)-b)*op(w,1)+F(1,2)*a*j*j*op(w,2)]
    U=[op(z,1) for z in Z]
    V=[(i+1)*z for i,z in enumerate(Z)]
    def pair(f,g):
        return l*(f[0]*conj(g[2])+a*f[1]*conj(g[1])+f[2]*conj(g[0]))
    A=pair(U,U)
    G=pair(V,V)
    W=pair(U,V)
    C=(W-conj(W))*F(1,2)
    data=[(1,1,F(1)),(1,3,F(-1)),(-1,1,t),(-1,3,-t),(3,3,-t/3),(-3,3,-t*t/3)]
    I=F(0)
    for m,i,v in data:
        for n,j,w in data:
            h=n-m
            I+=v*w*(i*j*A.get(h,0)+m*n*G.get(h,0)+(m*j-i*n)*C.get(h,0))/(i+j+2)
    gain=I-8*gamma+F(1,24)-t*t/12-t**4/96
    return (A+G)*F(1,2),(A-G)*F(1,2)+C,gain


def bern(y):
    # Values at i/n, converted using the falling-factorial basis.
    n=len(y)-1
    power=[F(0)]*(n+1)
    term=[F(1)]
    for k in range(n+1):
        for i,x in enumerate(term):
            power[i]+=y[0]*x
        y=[b-a for a,b in zip(y,y[1:])]
        term=[(n*b-k*a)/(k+1) for a,b in zip(term+[0],[0]+term)]
    return [sum(power[k]*comb(i,k)/comb(n,k) for k in range(i+1)) for i in range(n+1)]


def check(n=32):
    rows=[]
    for i in range(n+1):
        l=1+F(17*i,100*n)
        t=(l-1)/(l+1)
        D=9-6*l*l+5*l**4
        u,v,g=quantities(l)
        assert all(abs(j)<=12 for j in [*u,*v])
        den=l**2*D
        rows.append([-(g+F(22,1000)*t*t)*den*D*(l+1)**4,den]+
                    [den*q.get(j,0) for q in (u,v) for j in range(-12,13)])
    coeffs=list(zip(*(bern(list(col)) for col in zip(*rows))))
    for i,(gain,den,*modes) in enumerate(coeffs):
        assert gain==0 if i<2 else gain>0
        assert sum(map(abs,modes))<F(35,1000)*den
    t=F(17,217)
    assert F(35,1000)*F(117,100)*((1+t*t)/(1-t*t))**2*(1+t*t)/2<F(22,1000)
    print('All',n+1,'Bernstein rows pass.')


if __name__=='__main__':
    check()
