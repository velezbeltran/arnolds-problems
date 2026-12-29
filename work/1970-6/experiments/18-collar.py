"""1970-6. Weighted collar constants for the triangular triple."""
from pathlib import Path
from runpy import run_path

helper = run_path(str(Path(__file__).with_name("18-deltoid.py")))
I, S, endpoint = (helper[key] for key in ("I", "S", "endpoint"))


def check(r, hexagon):
    sigma = 1 if hexagon else -1
    x = sigma*(r*r-1)/2
    B = r*r*(3-r)*(1+r)/4
    if hexagon:
        a0 = (r*r*r/27).root()
        c = (r+3)*(r+3)*(r+3)/(8*r*r*r*(1+r))
        L = 3/(2*r*r)
        F = (3-r)*(3-r)*(1+r)/(2*r*r*(r+3))
        V = 4*(r*r+3*r+9)/(27*r*r*(1+r))
        mb = (3-r)*(3-r)/(4*r*r*r*r*r)
    else:
        a0 = ((3-r)*(3-r)*(3-r)*(1+r)/27).root()
        c = 2*(3+r)*(3+r)*(3+r)/((3-r)*(3-r)*(3-r)*(1+r)*(1+r))
        L = 2/((3-r)*(1+r))
        F = 8*r/((3-r)*(3+r))
        V = 4*(18-8*r+r*r)/(27*(3-r)*(1+r))
        mb = 64*r/((3-r)*(3-r)*(3-r)*(3-r)*(1+r)*(1+r))
    z = c*x
    a = z.root()
    lo, p0 = endpoint(a.a)
    hi, p1 = endpoint(min(S,a.b))
    v = I(lo.a, hi.b)
    u = a0*v
    if x.a>0 and v.a>0:
        X = x/u
    else:
        X = I(0, ((x/c).root()/a0).b)
    if lo.a>0:
        pv_upper = (p0/lo).b
    else:
        pv_upper = 637*S//1000
    pv = I((p1/hi).a, pv_upper)
    W = L*X+F*pv/(2*a0)
    den = X.sq()+r*(2*X-sigma*r*(1+r)*W).sq()/3
    lhs = B*W.sq()
    if (lhs-7*den/10).a<=0:
        M = V/(1+a0)+a0*mb*I(S//4,S)
        if B.a>0:
            M = I(M.a,min(M.b,((1-u)/B).b))
        if u.a<=0 or (W.sq()*u-2*M*den/5).a<=0:
            return False
    if u.a*(430 if hexagon else 215)>100*S:
        return True
    if (lhs-3*den/5).a<=0:
        return False
    a,b = 4-sigma*x, I(1)/2+sigma*x
    if min(a.a,b.a,W.a)<=0:
        return False
    g = u-(1-sigma*x/a+sigma*x/b)/W+sigma*(1-sigma*x)*X/(a*b*W.sq())
    if g.a < -(620 if hexagon else 2500)*S//1000:
        return False
    if u.a*(175 if hexagon else 47) <= S:
        if g.b> -(58 if hexagon else 200)*S//100:
            return False
        if (lhs-74*den/100).a<=0:
            return False
    return True


def split(a,b,h,depth=0):
    if check(I(a,b),h):
        return 1
    if depth>=80:
        raise ArithmeticError(a,b,h)
    m=(a+b)//2
    return split(a,m,h,depth+1)+split(m,b,h,depth+1)


if __name__=="__main__":
    print("triangle",split(0,S,False))
    print("hexagon",split(S,3*S,True))

