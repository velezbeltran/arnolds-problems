"""Quantitative low frequency lower bound using only integer intervals."""
from runpy import run_path
from pathlib import Path
from math import factorial
import sys
from hashlib import sha256

if not __debug__:
    raise RuntimeError("Assertions required")

if sys.argv[1:] == ['--green']:
    # Reuse the audited kernel, specializing time, quadrature and phase ranges.
    src=Path(__file__).with_name('20-band-green.cpp').read_bytes()
    assert sha256(src).hexdigest()=='c889f17a10e25e3f322fd44f7236b4a7d6b2e272c4d1faf613b64ad724987467'
    s=src.decode()
    start=s.index("    I phi=")
    end=s.index("    I B0=",start)
    s=s[:start]+"""    int i=m/11,j=m%11;
    I center=I(i<14?2+4*i:55)/100;
    I node=cs((pi/22)*(2*min(j,10-j)+1))*(j>5?-1:1);
    I phi=center+node/50;
    I k=sn(phi),l=cs(phi),kap=d*l,eps=I(0,S)*I(7)/1000;
"""+s[end:]
    s=s.replace('N=120','N=63').replace('?-1:1))/8;', '?-1:1))/6;').replace('weights[a],2)/8','weights[a],2)/6')
    s=s.replace("int main(int argc,char**){","int main(int argc,char**argv){").replace("int count=argc>1?1:5;","int count=argc>1?atoi(argv[1]):165;").replace("for(int m=0;m<count;m++)evaluate(m);","for(int m=argc>2?atoi(argv[2]):0;m<count;m++)evaluate(m);")
    print('#include <cstdlib>')
    print(s,end='')

    sys.exit(0)
mod = run_path(str(Path(__file__).with_name('16-diagonal.py')))
I, S = mod['I'], mod['S']
pi = 2*mod['k0']
def mid(x):
    return I((x.a+x.b)//2,(x.a+x.b)//2)
def err(x):
    y=max(abs(x.a),abs(x.b))
    return I(-y,y)
def expand(x):
    return I(-x,x)
def bound(a,b,n=1):
    return I(a*S//n,-(-b*S//n))
def report(name,*a):
    print(name,*(f"[{x.a/S:.7f},{x.b/S:.7f}]" for x in a),flush=True)

def mul(a,b):
    return a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]
def conj(a):
    return a[0],-a[1]
def add(a,b):
    return a[0]+b[0],a[1]+b[1]
def scale(a,s):
    return a[0]*s,a[1]*s
def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]
def norm(a):
    return a[0].sq()+a[1].sq()
def trig(x,m=1):
    # abs(x)<=1.58. Taylor degree 42.
    u,v=I(0),I(0)
    y=x.sq()*m
    for j in range(21,-1,-1):
        u=u*y+I(1)/factorial(2*j)
        v=v*y+I(1)/factorial(2*j+1)
    return u+expand(1), v*x+expand(1)

def verify_gauss():
    # Legendre polynomial roots bracketed with exact integer signs
    D=10**22
    n=16
    def pol(p):
        a,b=1,p
        for j in range(2,n+1):
            a,b=b,(2*j-1)*p*b-(j-1)**2*D*D*a
        return a,b
    seeds=[556983210268551,531748465242010,487307045064264,425254876497702,
           347833403006603,257840523648315,158528705794459,53487287987539]
    weights=[15285475761121,35045618401574,53569479719300,70159873563248,
             84215054936306,95226654714327,102796583994112,106651212331319]
    F=2**49
    for z,w in zip(seeds,weights):
        a,b=(z-1)*D//F,(z+2)*D//F
        assert pol(a)[1]*pol(b)[1]<0
        while b-a>1:
            m=(a+b)//2
            if pol(a)[1]*pol(m)[1]<0:b=m
            else:a=m
        assert (z-2)*D<=a*F and b*F<=(z+2)*D
        r,s=pol(a)[0],pol(b)[0]
        dg=n*(n-1)*factorial(n-1)*D**(n-2)
        lo,hi=min(abs(r),abs(s))-dg,max(abs(r),abs(s))+dg
        def weight(x,y):
            return 2*F*(D*D-x*x)*(D**(n-2)*factorial(n-1))**2//(n*n*y*y)
        assert w-2<=weight(b,hi)<=weight(a,lo)<w+2

verify_gauss()
d=I(3).root()/2
B0=2*pi/d
D=pi.sq()/12-pi*d/12
J=4*pi/9+d/3
L=pi/d
T=2*pi/3
T0=pi/6
N=20
eps=bound(0,7,1000)
alpha=bound(0,13,100)
ct,st=trig(pi*eps/2)
rf=1/(I(1)+(pi*eps/2).sq()/6+bound(0,1,10**9))
b=eps/(12*d)
def waves(N,phi):
    cf,sf=trig(mid(phi),-1)
    l,k=trig(phi,-1)
    cx,sx=trig(eps*phi)
    w=eps*d*l
    ee=[(I(1),I(0)),(-I(1)/2,d),(-I(1)/2,-d)]
    z=scale(mul((cf,sf),(cf,sf)),-1)
    base=[ee[0],z]
    phase={0:ee[0]}
    for j in range(1,N+1):
        if j>1:
            base.append(mul(base[j//2],base[(j+1)//2]))
        phase[j]=add(base[j],(bound(-2*j,2*j,1000),)*2)
        phase[-j]=conj(phase[j])
    Aseq={0:(I(0),I(0))}
    Bseq={0:(I(0),I(1)/3)}
    for h in (-1,1):
        e=(l,k*h)
        Aseq[h]=scale(e,-h*L*(cx+h*sx)/(3*ct))
        Bseq[h]=scale(e,-(l*rf*(cx+h*sx)+l/2-h*k*d)/(3*d))
        G=(I(0),I(0))
        factor=mul(e,(I(0),2*w/d))
        beta=scale(mul(e,(I(0),I(1))),-4*l*b)
        start=(-I(1)/2,d)
        P=[scale(mul(add(ee[0],scale(phase[h*j],-1)),conj(e)),1/(2*l)) for j in range(N+1)]
        for n in range(2,N+1):
            u=mul(Aseq[h],P[n])
            v=add(Bseq[0],mul(add(Bseq[h],scale(Bseq[0],-1)),P[n]))
            for j in range(1,n):
                f=scale(mul(P[n-j],factor),I(1)/j)
                u=add(u,mul(f,Aseq[h*j]))
                delta=add(start,scale(mul(conj(start),phase[h*j]),-1))
                v=add(v,add(mul(f,Bseq[h*j]),scale(mul(P[n-j],mul(beta,delta)),I(1)/j)))
            Aseq[h*n]=u
            Bseq[h*n]=v

    def row(m,seq):
        v=(I(0),I(0))
        for j in range(3):
            z=mul(phase[m[j-1]],conj(ee[j]))
            v=add(v,mul(z,seq[m[(j+1)%3]-m[j-1]]))
        return v
    for n in range(1,N+1):
        for j in (1,-1):
            m=(n*j,0,0)
            yield n*n,row(m,Aseq),row(m,Bseq),(I(-2*j)/(3*n),I(2)/(3*n))
        for r in range(1,n):
            for m in ((n,r,0),(r,n,0)):
                yield n*n-n*r+r*r,row(m,Aseq),row(m,Bseq),G

def wave_bounds(phi):
    l,k=trig(phi,-1)
    a=1/(d*l*6)
    E=I(6)-12*B0*a.sq()*I(149)/100
    H=bound(-24,24,10)
    F=I(5)/10+I(7)/100
    X=Y=Z=W=I(0)
    for n,x,y,v in waves(N,phi):
        if n==1:
            t=I(-3)
        else:
            t=3*(1+alpha)/(n*(n-1-alpha))
            X+=3*x[0]*v[0]/(n-1-alpha)
            Y-=3*x[1]*v[1]/(n-1-alpha)
            Z+=3*y[0]*v[0]/(n-1-alpha)
            W-=3*y[1]*v[1]/(n-1-alpha)
        E+=t*norm(x)
        H+=t*dot(x,y)
        F+=t*norm(y)
    return [E,H,F,X,Y,Z,W]

# Roots of T_11. Verify the sum of absolute interpolation weights
# on the whole normalized interval by the product formula.
def cheb(i):
    u=trig(pi*(2*min(i,10-i)+1)/22,-1)[0]
    return -u if i>5 else u

def check_interp():
    nodes=[cheb(i) for i in range(11)]
    den=[]
    for i,u in enumerate(nodes):
        t=I(1)
        for j,v in enumerate(nodes):
            if i!=j:t=t*(u-v)
        den.append(t if i%2==0 else -t)
    step=2048
    for k in range(-step,step):
        x=bound(k,k+1,step)
        l1=0
        for i,u in enumerate(nodes):
            t=I(1)
            for j,v in enumerate(nodes):
                if i!=j:t=t*(x-v)
            v=t/den[i]
            l1+=max(abs(v.a),abs(v.b))
        assert l1<3*S

def check_table(lines):
    vals=[list(map(int,line.split())) for line in lines]
    assert len(vals)==165
    for i,v in enumerate(vals):
        assert len(v)==7 and v[0]==i
        assert all(v[j]<=v[j+1] for j in [1,3,5])
    for i in range(15):
        q=vals[i*11:i*11+11]
        for j,target in [(1,I(6)),(3,I(24)/10),(5,I(5)/10)]:
            left=min(v[j] for v in q)
            right=max(v[j+1] for v in q)
            assert abs(left+right)+3*(right-left)<((target-I(3)/10).a*2**50)//S

def check_waves():
    for j in range(282):
        E,H,F,X,Y,Z,W=wave_bounds(bound(j,j+1,500))
        assert E.b < -12*S//100
        assert F.b < 37*S//100
        for t,cap in zip([H,X,Y,Z,W],[372,106,51,26,51]):
            assert max(abs(t.a),abs(t.b)) < cap*S//100

if __name__=='__main__':
    check_waves()
    check_interp()
    check_table(Path(sys.argv[1]).read_text().splitlines())
    print("Passed 282 Fourier intervals and 15 interpolation panels.")
