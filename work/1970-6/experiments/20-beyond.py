"""Quantitative upper frequency test using only integer intervals."""
from runpy import run_path
from pathlib import Path
from math import factorial
import sys
from hashlib import sha256

if not __debug__:
    raise RuntimeError("Assertions required")

if sys.argv[1:] == ['--green']:
    # Reuse the audited kernel, changing only the frequency and phase grid.
    src=Path(__file__).with_name('20-band-green.cpp').read_bytes()
    assert sha256(src).hexdigest()=='c889f17a10e25e3f322fd44f7236b4a7d6b2e272c4d1faf613b64ad724987467'
    code=src.decode()
    for old,new in [('I(567)/1000+(I(35)/1000/1000)*m','I(2259)/4000+(I(15)/100000)*m'),
                    ('I(1)/500/kap','I(15)/1000/kap'),('argc>1?1:5','argc>1?1:6'),
                    ('for(int m=0;m<count;m++)','for(int m=-5;m<count;m++)')]:
        assert code.count(old)==1
        code=code.replace(old,new)
    print(code,end='')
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
    assert len(lines)==11
    for j,line in enumerate(lines):
        col=list(map(int,line.split()))
        assert col[0]==j-5
        data.append([bound(col[i],col[i+1],2**49) for i in (1,3,5)])
    for i in range(2560):
        x=bound(i,i+1,256)
        norm1=0
        for j in range(11):
            a=I(1)
            for r in range(11):
                if r!=j:a=a*(x-r)/abs(j-r)
            norm1+=max(abs(a.a),abs(a.b))
        assert norm1<40*S
    ans=[]
    for vals in zip(*data):
        # Bound the interpolation polynomial on small subintervals
        pieces = []
        for i in range(2560):
            x=bound(i,i+1,256)
            # remove constant interval dependency by using differences
            v=vals[5]
            for j in range(11):
                if j==5:continue
                a=vals[j]-vals[5]
                for r in range(11):
                    if r!=j:
                        a=a*((x-r) if j>r else (r-x))/abs(j-r)
                v+=a
            pieces.append(v)
        ans.append(I(min(x.a for x in pieces),max(x.b for x in pieces))+bound(-5,5,1000))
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
band=int(sys.argv[2])
assert 0<=band<=16
phi=(bound(56400+5*band,56405+5*band,10**5) if band<4 else
     bound(56420+10*(band-4),56430+10*(band-4),10**5))
ampwidth=1 if band<4 else 2
d=I(3).root()/2
B0=2*pi/d
cf,sf=trig(mid(phi),-1)
l,k=trig(phi,-1)
kap=d*l
D=pi.sq()/12-pi*d/12
J=4*pi/9+d/3
Br=2+6/(pi*J)
A=2*k/(l*Br)
w=I(15)/1000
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
rf=1/(I(1)+(pi*eps/2).sq()/6+bound(0,1,10**7))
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
    return E+A0,B1,C0+12*B0*b.sq()*4*pi.sq()*(T+d/6)/(24*eps)+bound(-6,6,10000)
def waves(N):
    ee=[(I(1),I(0)),(-I(1)/2,d),(-I(1)/2,-d)]
    z=scale(mul((cf,sf),(cf,sf)),-1)
    base=[ee[0],z]
    phase={0:ee[0]}
    for j in range(1,N+1):
        if j>1:
            base.append(mul(base[j//2],base[(j+1)//2]))
        phase[j]=add(base[j],(bound(-6*j*ampwidth,6*j*ampwidth,100000),)*2)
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
u=la+(Q*r0-H*r1)/D2+err(I(1)/10**6)
v=lb+(P*r1-H*r0)/D2+err(I(1)/10**6)
lead+=r0*(u-la)+r1*(v-lb)+I(1)/1000
report("u v lead",u,v,lead)
assert 390*S<P.a<=P.b<420*S and 180*S<Q.a<=Q.b<210*S
assert -3*S<H.a<=H.b<3*S
assert -6*S<min(r0.a,r1.a) and max(r0.b,r1.b)<6*S
assert 0<u.a<=u.b<605*S//1000 and 0<v.a<=v.b<231*S//1000
assert (v*b+a/10**4).b < (32*w/1000).a
U2=U1=Dlow=I(0)
for n,x,y,z in allwaves:
    if n==1: continue
    value=add(add(scale(conj(x),u),scale(conj(y),v)),z)
    t1=norm(value)/(n-1)**2
    Dlow+=3*n*t1
    U2+=3*t1
    U1+=3*t1.root()
Dt=150
U4=(U2.root()*U1).root()+(I(16*Dt**2)/(3*N*N)).root().root()
report("L2,L1,Dlow,L4",(U2+I(4*Dt)/(3*N*N)).root(),U1,Dlow,U4)
assert (U2+I(4*Dt)/(3*N*N)).root().b<1829*S//1000
assert Dlow.b<45*S and U4.b<10*S



# A trial for i L^{-1}, selected by a few integer CG steps.
# Its verification needs no numerical convergence assumption.
def span(k):
    x,y=k
    return max(0,x,y)-min(0,x,y)
def shell(j):
    for h in [1,-1]:
        yield (j*h,0,0)
    for r in range(1,j):
        yield (j,r,0)
        yield (r,j,0)
def ind(k,r):
    x,y,z=k[r:]+k[:r]
    return x-z,y-z
def cminus(x,y):
    return x[0]-y[0],x[1]-y[1]
def norm2(k):
    return k[0]**2+k[1]**2-k[0]*k[1]
def basis(r):
    return [(I(1),I(0)),(-I(1)/2,d),(-I(1)/2,-d)][r%3]

sn=44
zero=(I(0),I(0))
# standard Fourier coefficients
def powers(maximum):
    center=trig(2*mid(phi)/3,-1)
    out={0:basis(0)}
    raw=basis(0)
    for m in range(1,2*maximum+1):
        raw=scale(mul(raw,center),-1)
        out[m]=add(raw,(bound(-2*m*ampwidth,2*m*ampwidth,100000),)*2)
        out[-m]=conj(out[m])
    return out
def Vwave():
    vals={}
    H2=I(0);H1=I(0)
    pw=powers(sn+1)
    j=0
    for m in range(1,N+1):
        for kk in shell(m):
            n,x,y,z=allwaves[j];j+=1
            assert n==norm2(ind(kk,0))
            u0=add(scale(conj(x),u),scale(conj(y),v))
            V0=z if n==1 else add(z,scale(add(u0,z),I(1)/(n-1)))
            if m<=sn+1:
                q=mul(pw[sum(kk)],V0)
                for r in range(3):
                    vals[ind(kk,r)]=mul(q,basis(-r))
            else:
                H2+=3*norm(V0)
                H1+=3*norm(V0).root()
    return vals,H2,H1

q0=scale(conj(trig(phi/3,-1)),-d/2)
edges=[]
for s in [1,-1]:
    for x,y in [(s,0),(0,s),(-s,-s)]:
        edges.append((x,y,q0 if s==1 else conj(q0)))

def choose(vals):
    # Numerical choice in unscaled integer units, rounded at will
    J=10**11
    keys=list(vals)
    pos={k:i for i,k in enumerate(keys)}
    m=len(pos)
    adj=[]
    def approx(a):
        return (a.a+a.b)*J//(2*S)
    for i,(x,y) in enumerate(keys):
        if span((x,y))>sn: continue
        for a,b,z in edges:
            c=a*y-b*x
            if c:
                adj.append((i,pos[(x+a,y+b)],c*approx(z[0]),c*approx(z[1])))
    for i,k in enumerate(keys):
        if span(k)<=sn: adj.append((i,i,0,15*J//1000))
    def act(w,dual=False):
        z=[0]*(2*m)
        for i,j,x,y in adj:
            if dual:i,j,y=j,i,-y
            z[2*j]+=x*w[2*i]-y*w[2*i+1]
            z[2*j+1]+=x*w[2*i+1]+y*w[2*i]
        return [a//J for a in z]
    normlist=[norm2(k) for k in keys for _ in (1,2)]
    def pre(v):
        return [a//b for a,b in zip(v,normlist)]
    def ip(a,b):
        return sum(x*y for x,y in zip(a,b))
    r=act([approx(t) for k in keys for t in vals[k]],True)
    p=pre(r)
    rr=ip(r,p)
    f=[0]*(2*m)
    for _ in range(180):
        g=act(act(p),True)
        dd=ip(g,p)
        if dd<=0:break
        f=[x+y*rr//dd for x,y in zip(f,p)]
        r=[x-y*rr//dd for x,y in zip(r,g)]
        z=pre(r)
        nn=ip(r,z)
        if nn<=0:break
        p=[x+y*nn//rr for x,y in zip(z,p)]
        rr=nn
    return {k:(I(f[2*i])/J,I(f[2*i+1])/J) for i,k in enumerate(keys) if span(k)<=sn}

vals,h2,h1=Vwave()
raw=choose(vals)
assert max(norm(c).b for c in raw.values())<10**6*S
test={}
for (x,y) in raw:
    kk=x,y,0
    avg=zero
    for r in range(3):
        avg=add(avg,mul(raw[ind(kk,r)],basis(r)))
    test[x,y]=scale(avg,I(1)/3)
Lf={k:mul(test.get(k,zero),(I(0),w)) for k in vals}
for (x,y),btest in test.items():
    for a1,b1,z in edges:
        c=a1*y-b1*x
        if c:
            i=(x+a1,y+b1)
            Lf[i]=add(Lf[i],scale(mul(z,btest),c))

sk=I(0)
lo2=lo1=I(0)
for k,X0 in vals.items():
    y0=Lf[k]
    f1,f2=test.get(k,zero)
    sk+=dot(cminus(scale(X0,2),y0),(-f2,f1))
    diff=cminus(X0,y0)
    lo2+=norm(diff);lo1+=norm(diff).root()
base=lo2+h2
Wt=(I(4*Dt)/(3*N*N)).root()+(8*(1+A.sq())/(3*N)).root()
W4=(I(16*Dt**2)/(3*N*N)).root().root()+I(2)

W2=(base+Wt.sq()).root()
W4+=(base.root()*(lo1+h1)).root()
cost=sk+12*W2.sq()+I(4)*W4.sq()/1000
report("skew",sk,W2,W4,cost,lead+cost*w)
Du=u*(ga/w*la+rA-z0)+v*(gb/w*lb+rB-z1)+2*(u*z0+v*z1)+zz-Dlow+U2
report("Dhi",Du)

assert sum(norm(q).root().b for q in test.values())<1000*S
assert W2.b<S and W4.b<9*S and Du.b<140*S
assert (lead+cost*w).b < -32*S//1000
