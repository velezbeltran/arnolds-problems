"""Rational checks for reduced axis estimates in attempts/19-reduced.md."""
import runpy
from pathlib import Path

base = runpy.run_path(str(Path(__file__).with_name("16-diagonal.py")))
point, I, S, k0 = (base[name] for name in ("point", "I", "S", "k0"))

# order, multiplier, Chebyshev coefficients in thousandths
rows = ((4,I(1),3077,-4054,2815), (6,I(5)/3,2916,-3047,2705))


def verify(lo, hi):
    a = I(lo, hi)
    e = 1-a
    kl, el, ul = point(lo)
    kh, eh, uh = point(hi)
    k, E, u = I(kh.a, kl.b), I(eh.a, el.b), I(uh.a, ul.b)
    ja = a*(2*E-k)/(1-a.sq()) if hi < S else I(-S, 0)
    adot = -a/E
    Edot = ja*adot
    masslog = 1/k-1/E+a*ja/E.sq()
    P = 2*a.sq()/((1+a)*E.sq())+2*e/k.sq()
    if P.a <= 0:
        return False
    dP = 2*a*adot*(2+a)/((1+a).sq()*E.sq())-4*a.sq()*Edot/((1+a)*E*E.sq())-2*adot/k.sq()-4*e/(k*k.sq())
    B = (-adot+e*masslog-e*dP/P)/P
    eT = k0.sq()/(2*(1+a)*k.sq())


    x = 2*(k0+10)/(k+10)-1
    dx = -2*(k0+10)/(k+10).sq()
    for n, c, d0, d1, d2 in rows:
        f = (d0+d1*x+d2*(2*x.sq()-1))/1000
        df = (d1+4*d2*x)*dx/1000
        elam = e/2+f/u
        e2dl = e*df/u-f/u.sq()
        egap = e*(B+2*elam/P-c*k)
        eQ = n*n*eT-c*e-(elam.sq()+e2dl)/P-B*elam
        s = n*k0*50/37-k
        if eQ.a <= 0 or (egap+eQ*I(max(s.a,0),max(s.b,0))).a <= 0:
            return False
    return True


def count(lo, hi, depth):
    if verify(lo, hi):
        return 1
    if depth == 0:
        raise ValueError((lo, hi))
    mid = (lo+hi)//2
    return count(lo, mid, depth-1)+count(mid, hi, depth-1)


if __name__ == "__main__":
    assert point(S//2**22)[0].a >= 15*S
    endpoints = sorted([S//2**j for j in range(23)])
    print(sum(count(a, b, 25) for a, b in zip(endpoints, endpoints[1:])), "boxes passed")
