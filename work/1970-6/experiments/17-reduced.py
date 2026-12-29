"""Reduced cost comparison for the negative first hexagonal character."""
from pathlib import Path
from runpy import run_path
f = run_path(str(Path(__file__).with_name("17-positive.py")))
I,S,data = [f[k] for k in ("I","S","data")]


def test(r, hexagon):
    B,z,M,W,H = data(r, hexagon)
    w = W*z
    if hexagon:
        norm = I(3)/2
        j = (6*z).sq()
        a = 1/(1+j*j*j)
        beta = (65-30*a)/100
        beta1 = beta - (1-z)*180*a*(1-a)/100
        rows = [(4,100,0,0,1480,340,31,600,69),
                (5,65,33,40,1717,604,9,588,96),
                (5,70,40,49,1743,611,14,586,71),
                (11,50,0,0,4100,430,100,0,0)]
    else:
        norm = I(3)/4
        a = 1/(1+(4*z).sq().sq())
        beta = (205-65*a)/100
        beta1 = beta - (1-z)*260*a*(1-a)/100
        rows = [(4,38,33,40,4977,34,1583,288,483),
                (4,42,40,49,4925,456,1602,183,1805),
                (7,29,0,34,5900,3400,1750,0,0),
                (7,36,0,0,5900,3400,1750,0,0)]
    Y = M*beta
    J = Y*(W-H*Y)
    if J.a <= 0:
        return False
    G0 = -z - (1-2*w)*(1-z)*beta + w*beta1


    for n,frac,lo,hi,p,q,l,a,b in rows:
        fac = I(100)/frac
        t = 1-z
        d = t-a*z/100
        d = I(max(d.a,0),max(d.b,0))
        C = (p*z*z+q*z*t+l*t*t+b*d*d)/1000
        dC = (q*z+2*l*t+2*b*d)/1000
        D = n*n*norm.sq()*z.sq().sq()+B*((1-w)*C-fac*z.sq()-w*dC)-H*C.sq()
        G = G0-(fac-1)*z+2*H*Y*C
        v=max(0,(-G.a*S)//(2*J.a))
        if hi:
            gap=n*norm*100*z-lo
            if gap.b<=0:
                continue
            v=max(v,(lo*B*z/I(gap.b,gap.b)).a)
            gap=n*norm*100*z-hi
            if gap.a>0:
                v=min(v,(hi*B*z/I(gap.a,gap.a)).b)
        if D.a*S*S+G.a*v*S+J.a*v*v<=2*J.a:
            return False
    return True


def split(a,b,hexagon,depth=0):
    if test(I(a,b),hexagon):
        return 1
    if depth>=118 or b-a<2:
        raise ArithmeticError(a,b,hexagon)
    m=(a+b)//2
    return split(a,m,hexagon,depth+1)+split(m,b,hexagon,depth+1)


if __name__=="__main__":
    print("triangle",split(0,S,False))
    print("hexagon",split(S,3*S,True))

