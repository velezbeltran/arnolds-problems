"""Exact rational interval checks for attempts/16-axis.md. Python 3.10+."""
import runpy
from pathlib import Path

base = runpy.run_path(str(Path(__file__).with_name("16-diagonal.py")))
point, I, S, k0 = (base[name] for name in ("point", "I", "S", "k0"))
coef = {
    2: (8235, 1341, 1482),
    3: (13852, 5535, 2226),
    4: (17806, 12563, 2112),
}


def verify(lo, hi):
    a = I(lo, hi)
    e = 1-a
    kl, el, ul = point(lo)
    kh, eh, uh = point(hi)
    k, E, u = I(kh.a, kl.b), I(eh.a, el.b), I(uh.a, ul.b)
    g = k0/k
    if hi >= 518*S//1000:
        # Positive order 1, margin divided by g*(1-a).
        c = I(54)/100
        j = 4*(1+a)*E/k0  # flux J divided by 1-a
        root = a.root()
        p = 1-c*(e/(1+a)).sq()
        ga = g*E/(a*k)
        if (p*j/(32*a*root)-c*e/(1+a).sq()-c*e*j*ga/((1+a).sq()*(1+a))).a <= 0:
            return False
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

    for n, (a0, a1, a2) in coef.items():
        limit = n*k0*50/37
        if k.a >= limit.b:
            continue
        x = 2*(k-k0)/(limit-k0)-1
        f = (a0+a1*x+a2*(2*x.sq()-1))/10000
        df = (a1+4*a2*x)*2/(limit-k0)/10000
        l = f/u
        G = B+2*l/P-k
        eQ = n*n*eT-e-(l.sq()+e*df/u-f/u.sq())/P-B*l
        if G.a <= 0 or (eQ*(limit-k)+G*e).a <= 0:
            return False

    for n, top in ((5,455), (6,480), (7,500)):
        limit = n*k0*50/37
        if n < 7 and k.a >= limit.b:
            continue
        d = I(top)/1000
        ramps = []
        if k.a <= 213*S//100:
            ramps.append((I(0), I(0)))
        if k.b >= 213*S//100 and k.a <= 280*S//100:
            ramps.append((d*(100*k-213)/67, d*100/67))
        if k.b >= 280*S//100:
            ramps.append((d, I(0)))
        for lam, dl in ramps:
            G = B+2*e*lam/P-k
            eQ = n*n*eT-e-e.sq()*(lam.sq()+dl)/P-e*B*lam
            if k.a <= (n*k0).b and (eQ*(n*k0-k)+G*e).a <= 0:
                return False
            if k.b >= (n*k0).a and G.a <= 0:
                return False
            if n < 7 and (eQ*(limit-k)+G*e).a <= 0:
                return False
            if n == 7 and eQ.a <= 0:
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
    endpoints = sorted([S//2**j for j in range(23)]+[518*S//1000])
    print(sum(count(a, b, 25) for a, b in zip(endpoints, endpoints[1:])), "boxes passed")
