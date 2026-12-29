"""1970-6. All positive triangle orders at least two, all frequencies."""
from pathlib import Path
from runpy import run_path

helper = run_path(str(Path(__file__).with_name("17-positive.py")))
I,S,data = (helper[k] for k in ("I","S","data"))


def check(r):
    B,z,M,W,H = data(r,False)
    w = W*z
    a = 1/(1+(4*z).sq().sq())
    beta = (205-65*a)/100
    beta1 = beta-(1-z)*260*a*(1-a)/100
    Y = M*beta
    J = Y*(W-H*Y)
    if J.a<=0:
        return False
    t = 1-z
    C = (2490*z*z+256*z*t+1850*t*t)/1000
    dC = (256*z+3700*t)/1000
    D = 9*z.sq().sq()/4+B*((1-w)*C-z.sq()-w*dC)-H*C.sq()
    G = -z-(1-2*w)*(1-z)*beta+w*beta1+2*H*Y*C
    return D.a>0 and 4*D.a*J.a>min(0,G.a)**2


def split(a,b,depth=0):
    if check(I(a,b)):
        return 1
    if depth>=74 or b-a<2:
        raise ArithmeticError(a,b)
    m = (a+b)//2
    return split(a,m,depth+1)+split(m,b,depth+1)


if __name__=="__main__":
    print("triangle",split(0,S))
