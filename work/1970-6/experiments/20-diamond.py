"""Exact audit of the five-function Gram matrix of 18-odd.md. Python 3."""
from fractions import Fraction as Q
from itertools import product


def terms(amp, r, s, phase=0):
    # Negative input denotes a sine of the absolute frequency.
    # A term is amp * i**phase * exp(i*(m*r+n*s)).
    for a,b in product((-1,1), repeat=2):
        sign=(a if r<0 else 1)*(b if s<0 else 1)
        yield (Q(amp*sign,4), (phase-(r<0)-(s<0))%4, a*abs(r), b*abs(s))


def basis(x,y):
    def make(*seq):
        return [t for triple in seq for t in terms(*triple)]
    def G(m):
        return make((1,-m,0),(-x*y,0,-m),(y,-m,-1,1),(-y,-1,-m,1))
    return [
        make((1,-1,1),(-x*y,1,-1),(-x,0,1,1),(x,1,0,1)),
        G(2), G(4),
        make((1,-2,1),(-x*y,1,-2)),
        make((1,1,3,1),(-1,3,1,1))
    ]


def gram_entry(f,h,p):
    # p substitutes for the zero-frequency integral pi.
    def integral(m):
        return p if m==0 else Q(2*(0,1,0,-1)[m%4],m)
    return sum(a*b*(1,0,-1,0)[(i-j)%4]*Q(k*r+l*s-2,2)*
               integral(k-r)*integral(l-s)
               for a,i,k,l in f for b,j,r,s in h)


def expected(x,y,p):
    w=1+x*x*y*y
    return [
        [x*x*(8-p*p/2),-4*w/3,8*w/15,0,p*x/3],
        [0,p*p*(w/2+3*y*y/4),0,p*w,0],
        [0,0,p*p*(7*w/2+15*y*y/4),0,0],
        [0,0,0,3*p*p*w/8,0],
        [0,0,0,0,2*p*p]
    ]


def verify():
    # Each expression has degree <=2 separately in x,y,p. Tensor interpolation
    # verifies a polynomial identity after evaluating at three distinct values.
    for x,y,p in product(map(Q,(-1,0,1)),repeat=3):
        hs=basis(x,y)
        matrix=expected(x,y,p)
        for i in range(5):
            for j in range(i,5):
                assert gram_entry(hs[i],hs[j],p)==matrix[i][j], (x,y,p,i,j)
    print("All 15 symbolic entries agree.")


def upper():
    x,y,lo,p,pl,w,wl=[Q(a,100000) for a in
                     (32493,72655,32491,314160,314159,105575,105570)]
    a,b,c,d=[Q(n,1000) for n in (223,-10,-189,-17)]
    bound=x*x*(8-pl*pl/2)+p*p*(a*a*(w/2+3*y*y/4)+b*b*(7*w/2+15*y*y/4)
            +c*c*3*w/8+d*d*2)+2*(-4*a*wl/3+8*b*wl/15+pl*lo*d/3+pl*wl*a*c)
    assert bound < -Q(22,10000)
    print("Upper bound for lambda=5",bound)


if __name__=="__main__":
    verify()
    upper()
