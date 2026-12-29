"""Saddle-end collars of the coupled hexagonal comparison."""
from pathlib import Path
from runpy import run_path
f = run_path(str(Path(__file__).with_name("17-positive.py")))
I,S,data = [f[k] for k in ("I","S","data")]


def test(r,third):
    B,z,M,W,H=data(r,True)
    w=W*z
    L=H*z/B
    J=W-L
    if J.a<=0:
        return False
    rows=((-3,1300,50),(-9,0,250),(7,4200,1030),(13,0,950))
    base=I(256)/25
    if third:
        rows=((-3,1500,50),(-9,0,250),(15,0,950))
        base=I(208)/25
    for n,p,q in rows:
        C=(p*z+q*(1-base*z))/1000
        D=n*n*(3*z/2).sq()*z/B-z+(1-w)*C-w*q/1000-L*C.sq()
        if n<0:
            if D.a<=0:
                return False
            continue
        G=2*(w-1+L*C)
        t=max(0,(-G.a*S)//(2*J.a))
        y=150*n*z-49
        if y.a>0:
            t=min(t,(49*z/I(y.a,y.a)).b)
        if D.a*S*S+G.a*S*t+J.a*t*t<=2*J.a:
            return False
    if third:
        t=(6*z).sq()
        a=1/(1+t*t*t)
        beta=(65-30*a)/100
        beta1=beta-(1-z)*180*a*(1-a)/100
        Y=M*beta
        J=Y*(W-H*Y)
        v=1-831*z/100
        C=(580*z*z+85*z*v+10*v*v)/100
        dC=(85*z+20*v)/100
        D=9*(3*z/2).sq()*z.sq()+B*((1-w)*C-z.sq()-w*dC)-H*C.sq()
        G=-z-(1-2*w)*(1-z)*beta+w*beta1+2*H*Y*C
        if J.a<=0 or D.a<=0 or min(0,G.a)**2>=4*J.a*D.a:
            return False
    return True


def split(a,b,third,depth=0):
    if test(I(a,b),third):
        return 1
    if depth>115 or b-a<2:
        raise ArithmeticError(a,b)
    m=(a+b)//2
    return split(a,m,third,depth+1)+split(m,b,third,depth+1)


if __name__=="__main__":
    print(split(S,100815*S//100000,False))
    print(split(S,102487*S//100000,True))

