"""1970-6. Positive-order comparisons. See attempts/17-deltoid.md."""
from pathlib import Path
from runpy import run_path

helper = run_path(str(Path(__file__).with_name("18-deltoid.py")))
I, S, endpoint = [helper[k] for k in ("I", "S", "endpoint")]


def data(r, hexagon):
    x = (r*r-1)/2 if hexagon else (1-r*r)/2
    B = r*r*(3-r)*(1+r)/4
    if hexagon:
        A = (r*r*r/27).root()
        c = (3+r)*(3+r)*(3+r)/(8*r*r*r*(1+r))
        L, F = 3/(2*r*r), (3-r).sq()*(1+r)/(2*r*r*(3+r))
        V = 4*(r*r+3*r+9)/(27*r*r*(1+r))
        mB = (3-r).sq()/(4*r*r*r*r*r)
    else:
        A = ((3-r)*(3-r)*(3-r)*(1+r)/27).root()
        c = 2*(3+r)*(3+r)*(3+r)/((3-r)*(3-r)*(3-r)*(1+r).sq())
        L, F = 2/((3-r)*(1+r)), 8*r/((3-r)*(3+r))
        V = 4*(18-8*r+r*r)/(27*(3-r)*(1+r))
        mB = 64*r/((3-r).sq().sq()*(1+r).sq())
    a = (x*c).root()
    a = I(a.a, min(a.b,S))
    v0, p0 = endpoint(a.a)
    v1, p1 = endpoint(a.b)
    v = I(v0.a, v1.b)
    z = A*v
    M = V/(1+A) + A*mB*I(S//4, S)
    if B.a:
        L0 = (1-z)/B
        M = I(max(M.a,L0.a),min(M.b,L0.b))
    X = x/z if z.a else I(0, ((x/c).root()/A).b)
    J = I((p1/v1).a, (p0/v0).b if a.a else S*637//1000)
    W = L*X + F*J/(2*A)
    H = X.sq() + r*(2*X + (-1 if hexagon else 1)*r*(1+r)*W).sq()/3
    return B,z,M,W,H


def test(r, hexagon):
    B,z,M,W,H = data(r, hexagon)
    w = W*z
    if hexagon:
        norm = I(3)/2
        j = (6*z).sq()
        a = 1/(1+j*j*j)
        beta = (65-30*a)/100
        beta1 = beta - (1-z)*180*a*(1-a)/100
        rows = [(2,744,-161,35),(4,1138,583,0),
                (5,1840,546,24),(6,2190,463,36)]
    else:
        norm = I(3)/4
        a = 1/(1+(4*z).sq().sq())
        beta = (205-65*a)/100
        beta1 = beta - (1-z)*260*a*(1-a)/100
        rows = [(1,1240,161,-3870),(2,2370,895,1280),(3,3600,600,1500)]
    Y = M*beta
    J = Y*(W-H*Y)
    if J.a <= 0:
        return False
    G0 = -z - (1-2*w)*(1-z)*beta + w*beta1

    def check(n,p,q,l,mult=I(1),full=False,second=False):
        fac = (I(20)/17 if (n==5 or n>=11 or (not hexagon and n>=4)) else (I(10)/9 if n==1 else I(1)))
        t = 1-mult*z
        C = (p*z*z+q*z*t+l*t*t)/1000
        dC = (q*z+2*l*t)/1000
        if second:
            C -= 340*(1-5*z).sq()/1000
            dC -= 680*(1-5*z)/1000
        D = n*n*norm.sq()*z.sq().sq()+B*((1-w)*C-fac*z.sq()-w*dC)-H*C.sq()
        G = G0-(fac-1)*z+2*H*Y*C
        if full:
            lim = 0
        else:
            gap = n*norm*100*z/49-1
            if gap.b <= 0:
                return True
            lim = max(0,(B*z/I(gap.b,gap.b)).a)
        v = max(lim, (-G.a*S)//(2*J.a))
        return D.a*S*S + G.a*v*S + J.a*v*v > 2*J.a

    for row in rows:
        if not check(*row):
            return False
    if not hexagon:
        return check(4,4800,0,1750,full=True)
    if 5*z.b >= S and not check(3,1048,248,42):
        return False
    if 5*z.a <= S and not check(3,1048,248,42,second=True):
        return False
    m = I(31)/10
    if (m*z).b >= S and not check(7,0,0,0,full=True):
        return False
    if (m*z).a <= S and not check(7,0,830,100,m,True):
        return False
    if (m*z).b >= S and not check(11,0,0,0,full=True):
        return False
    if (m*z).a <= S and not check(11,0,830,100,m,True):
        return False
    return True


def split(a,b,hexagon,depth=0):
    if test(I(a,b),hexagon):
        return 1
    if depth>=74 or b-a<2:
        raise ArithmeticError(a,b,hexagon)
    m=(a+b)//2
    return split(a,m,hexagon,depth+1)+split(m,b,hexagon,depth+1)


if __name__=="__main__":
    print("triangle",split(0,S,False))
    print("hexagon",split(S,3*S,True))

