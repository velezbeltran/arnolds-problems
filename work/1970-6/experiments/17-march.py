"""Piecewise-affine scalar flux comparisons on the symmetric triple."""
from pathlib import Path
from runpy import run_path
f=run_path(str(Path(__file__).with_name("17-positive.py")))
I,S,data=[f[k] for k in ("I","S","data")]


def boxes(h,n,N,xmin=310):
    x = (4*S if h else S//2)
    norm=I(3)/(2 if h else 4)
    ret=[]
    y=x*(N-1)//N
    while True:
        r=(1+I(2*y,2*x)).root() if h else (1-I(2*y,2*x)).root()
        r=I(min(r.a,3*S),min(r.b,3*S))
        B,z,M,W,H=data(r,h)
        if (1000*n*norm*z).b<=xmin*S:
            return ret
        w=W*z
        if h:
            t=(6*z).sq()
            a=1/(1+t*t*t)
            beta=(65-30*a)/100
            beta1=beta-(1-z)*180*a*(1-a)/100
        else:
            a=1/(1+(4*z).sq().sq())
            beta=(205-65*a)/100
            beta1=beta-(1-z)*260*a*(1-a)/100
        Y=M*beta
        J=Y*(W-H*Y)
        G=-(1-2*w)*(1-z)*beta+w*beta1
        if J.a<=0:
            assert x-y>1
            y=(x+y)//2
            continue
        ret.append((x,y,B,z,H,w,G,J,Y,n*norm))
        x=y
        y=x*(N-1)//N


def verify(seq,p,lo,hi):
    C=S
    fac=I(1000)/p
    for k,(x,y,B,z,H,w,G,J,Y,freq) in enumerate(seq):
        g=1000*freq*z-lo
        if g.b<=0:
            return True
        left=(lo*B*z/I(g.b,g.b)).a
        g=1000*freq*z-hi
        right=(hi*B*z/I(g.a,g.a)).b if g.a>0 else None
        z2=z.sq()
        D=freq.sq()*z2.sq()-fac*B*z2
        E=B*(1-w)
        F=G-fac*z
        H2=2*H*Y
        def score(v):
            c=I(v,v)*z2
            d=D+E*c-H*c.sq()
            b=(F+H2*c).a
            t=max(left,(-b*S)//(2*J.a))
            if right is not None:
                t=min(t,right)
            return (d.a*S*S+b*t*S+J.a*t*t-2*J.a)//(S*S)
        top=score(C)
        if k<=5:
            if top<=0:
                raise ArithmeticError(k)
            continue
        den=B*z2
        step=min(top*(x-y)*S//(x*den.b if top>0 else y*den.a),100*S-C)
        for _ in range(10):
            a=min(top,score(C+step))
            limit=a*(x-y)*S//(x*den.b if a>0 else y*den.a)
            if step<=limit:
                break
            step=limit-(abs(limit)//1000+1)
        else:
            return False
        C+=step
        if C< -1000*S:
            return False
    return True

if __name__=="__main__":
    for h,n in [(True,5),(False,4)]:
        seq=boxes(h,n,640)
        print("steps",h,len(seq))
        for lo,p,q in [(320,565,295),(330,575,300)]:
            frac=p if h else q
            if not verify(seq,frac,lo,lo+10):
                raise ArithmeticError(n,lo,frac)
            print("passed",n,lo,lo+10,frac)

