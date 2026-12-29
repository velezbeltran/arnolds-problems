"""Quantitative upper frequency test using only integer intervals."""
from runpy import run_path
from pathlib import Path
from math import factorial
import sys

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
    # |x|<1
    u,v=I(0),I(0)
    y=x.sq()*m
    for j in range(18,-1,-1):
        u=u*y+I(1)/factorial(2*j)
        v=v*y+I(1)/factorial(2*j+1)
    return u+expand(1), v*x+expand(1)

def gramfile():
    lines=Path(sys.argv[1]).read_text().splitlines()
    data=[]
    assert len(lines)==5
    for j,line in enumerate(lines):
        col=list(map(int,line.split()))
        assert col[0]==j
        data.append([bound(col[i],col[i+1],2**49) for i in (1,3,5)])
    ans=[]
    for vals in zip(*data):
        # Bound the interpolation polynomial on small subintervals
        pieces = []
        for i in range(256):
            x=bound(i,i+1,64)
            # remove constant interval dependency by using differences
            v=vals[2]
            for j in range(5):
                if j==2:continue
                a=vals[j]-vals[2]
                for r in range(5):
                    if r!=j:
                        a=a*((x-r) if j>r else (r-x))/abs(j-r)
                v+=a
            pieces.append(v)
        ans.append(I(min(x.a for x in pieces),max(x.b for x in pieces))+bound(-1,1,1000))
    return ans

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
phi=bound(56700,56714,100000)
d=I(3).root()/2
B0=2*pi/d
cf,sf=trig(mid(phi),-1)
l,k=trig(phi,-1)
kap=d*l
D=pi.sq()/12-pi*d/12
J=4*pi/9+d/3
Br=2+6/(pi*J)
A=2*k/(l*Br)
w=I(1)/500
eps=w/kap
L=pi/d
T=2*pi/3
T0=pi/6
a=1/(6*kap)
b=eps/(12*d)
ga=L.sq()*2*D/(3*l)
gb=2*pi*l*J/3
la=L/ga
lb=2*l*A/gb
cx,sx=trig(eps*phi)
ct,st=trig(pi*eps/2)
rf=1/(I(1)+(pi*eps/2).sq()/6+bound(0,4,10**12))
rA=L*(cx-ct+2*d*A*sx)/(ct*w)
rB=l*(rf*sx/d+2*A*(rf*cx-1))/w
mu=l*(3/(2*D)-2-4*k.sq()/(l.sq()*Br))
report("parameters",rA,rB,mu/w,l,k,eps,A)


def entries():
    # homogeneous part
    E=I(0)
    y=eps.sq()
    for m in range(1,1000,2):
        c=I(1) if m%3==0 else -I(1)/2
        z=m*m+y
        E-=4*eps*(T0+c*d/2)/(m*m*z)
        E-=2*((m*m-y)/z.sq()+c/(2*z))/m
    E=12*B0*a.sq()*(E+bound(-2,2,10**6))
    # regular terms
    A0,B1,C0=gramfile()
    report("regular",A0,B1,C0)
    return E+A0,B1,C0+bound(-16,16,1000)
def waves(N):
    ee=[(I(1),I(0)),(-I(1)/2,d),(-I(1)/2,-d)]
    z=scale(mul((cf,sf),(cf,sf)),-1)
    base=[ee[0],z]
    phase={0:ee[0]}
    for j in range(1,N+1):
        if j>1:
            base.append(mul(base[j//2],base[(j+1)//2]))
        phase[j]=add(base[j],(bound(-14*j,14*j,100000),)*2)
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
            yield n*n,row(m,Aseq),row(m,Bseq),(-2*I(j)/(3*n),2*A/(3*n))
        for r in range(1,n):
            for m in ((n,r,0),(r,n,0)):
                yield n*n-n*r+r*r,row(m,Aseq),row(m,Bseq),G
N=256
E,H,F=entries()
z0=z1=zz=I(0)
allwaves=list(waves(N))
for n,x,y,v in allwaves:
    if n==1:t=-I(3)
    else:
        t=I(3)/(n*(n-1))
        z0+=3*mul(x,v)[0]/(n-1)
        z1+=3*mul(y,v)[0]/(n-1)
        zz+=3*norm(v)/(n-1)
    E+=t*norm(x)
    H+=t*dot(x,y)
    F+=t*norm(y)
report("E H F",E,H,F)
report("z",z0,z1,zz)
r0=rA-z0-la*E-lb*H
r1=rB-z1-la*H-lb*F
lead=mu/w+2*la*(rA-z0)+2*lb*(rB-z1)-la.sq()*E-2*la*lb*H-lb.sq()*F-zz-4*pi.sq()*(1+A.sq())/9
report("res,lead",r0,r1,lead)


# E00, H01, F11 are finite parts. Allow independent row entry perturbations.
assert max(abs(E.a),abs(E.b),abs(H.a),abs(H.b),abs(F.a),abs(F.b)) < 6*S
P=ga/w+E
Q=gb/w+F
D2=P*Q-H.sq()
u=la+(Q*r0-H*r1)/D2+err(I(1)/10**7)
v=lb+(P*r1-H*r0)/D2+err(I(1)/10**7)
lead+=r0*(u-la)+r1*(v-lb)+I(1)/10**5
report("u v lead",u,v,lead)
tot=U2=U1=Dlow=I(0)
for n,x,y,z in allwaves:
    if n==1: continue
    value=add(add(scale(conj(x),u),scale(conj(y),v)),z)
    t1=norm(value)/(n-1)**2
    Dlow+=3*n*t1
    U2+=3*t1
    U1+=3*t1.root()
Dt=1200
U4=(U2.root()*U1).root()+(I(16*Dt**2)/(3*N*N)).root().root()
report("L2,L1,Dlow,L4",(U2+I(4*Dt)/(3*N*N)).root(),U1,Dlow,U4)


assert P.a>3000*S and P.b<3100*S and Q.a>1450*S and Q.b<1500*S
assert abs(H.a)<3*S and abs(H.b)<3*S
assert max(abs(r0.a),abs(r0.b),abs(r1.a),abs(r1.b))<6*S
assert 0<u.a<u.b<588*S//1000 and 0<v.a<v.b<231*S//1000
assert (u.sq()*3100+v.sq()*1500+6*u*v+I(1)).b<Dt*S
assert lead.b<-43*S//100
assert (U2+I(4*Dt)/(3*N*N)).b<(I(1825)/1000).sq().a
assert U4.b<114*S//10
assert (b*v+a/10**6).b<(32*w/1000).a
assert (4*pi.sq()*(1+A.sq())/9).b<52*S//10
assert (A-I(407)/1000).b<0
assert (12*B0*a.sq()*pi.sq()/2*(T-T0)/eps).a>12000*S
assert (12*B0*a.sq()*pi.sq()/2*(T-T0)/eps).b<14000*S
assert (4*I(Dt)*(8*(1+A.sq())/(9*N**3))).b<(I(19)/1000).sq().a

