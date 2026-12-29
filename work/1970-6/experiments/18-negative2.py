"""1970-6. Scalar negative order two on both types of cell."""
from pathlib import Path
from runpy import run_path

helper = run_path(str(Path(__file__).with_name("18-deltoid.py")))
I,S,endpoint = (helper[k] for k in ("I","S","endpoint"))


def x(r):
    return (r*r-1)/2 if h else (1-r*r)/2


def field(r):
    q = x(r)
    B = r*r*(3-r)*(1+r)/4
    if h:
        z = (r+3)*(r+3)*(r+3)*(r-1)/(16*r*r*r)
        alpha = (12*r*r*r).root()/12
        L = 3*q/(2*r*r)
        F = (3-r)*(3-r)*(1+r)/(2*r*r*(r+3))
    else:
        z = (3+r)*(3+r)*(3+r)*(1-r)/((3-r)*(3-r)*(3-r)*(1+r))
        alpha = (3*(3-r)*(3-r)*(3-r)*(1+r)).root()/12
        L = 2*q/((3-r)*(1+r))
        F = 8*r/((3-r)*(3+r))
    a = z.root()
    lo,p0 = endpoint(a.a)
    hi,p1 = endpoint(min(S,a.b))
    speed = alpha*I(lo.a,hi.b)
    Y = 1-L-F*I(p0.a,p1.b)/2
    BG = q*q+r*((1 if h else -1)*r*(1+r)*(Y-1)+2*q).sq()/3
    W = 4*speed.sq()-B*2*speed/((2*speed+I(33)/100)*ratio)
    return q,B,Y,BG,W


def box(a,b):
    return I(min(a,b),max(a,b))

def step(a,b,c,depth=0):
    if depth>60:
        raise ArithmeticError(a,b,c.a)
    q,B,Y,BG,W = field(box(a,b))
    if c is None:
        if W.a>0:
            return None,1
    else:
        dq = x(I(b,b))-x(I(a,a))
        if dq.a>0 and B.a>0 and dq.b*5<q.a:
            G = BG/B
            V = W/B
            target = c+dq*(eps-V-c*Y+G*c.sq())/q
            m = (target.a+target.b)//2
            end = I(m,m)
            C = box(c.a,m)
            A = V+C*Y+q*(end-c)/dq-G*C.sq()
            if A.a>0 and A.b<4*eps.b:
                if m<0 and W.a>0:
                    return None,1
                return end,1
    m = (a+b)//2
    t,n = step(a,m,c,depth+1)
    u,j = step(m,b,t,depth+1)
    return u,n+j


if __name__=="__main__":
    for h in (True,False):
        ratio = I(1) if h else I(34)/100
        eps = I(3)/1000
        a = S+(1 if h else -1)*S//10**9
        q,B,Y,BG,W = field(box(S,a))
        c = I(1) if h else I(2)
        assert (W+B*Y*c-BG*c.sq()).a>0
        u,n = step(a,3*S if h else 0,c)
        assert u is None
        print(h,n,flush=True)

