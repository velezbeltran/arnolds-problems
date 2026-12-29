"""Negative angular modes on the three symmetric triangular-lattice cells.
Run with python3. All arithmetic uses enclosing intervals from 16-diagonal.
"""
from functools import lru_cache
from pathlib import Path
from runpy import run_path

helper = run_path(str(Path(__file__).with_name("16-diagonal.py")))
I, S = helper["I"], helper["S"]


@lru_cache(None)
def endpoint(index):
    """AGM(1,a) and its derivative in log-log coordinates."""
    if not index:
        return I(0), I(0)
    x, y, p, t = I(1), I(index, index), I(0), I(1)
    for _ in range(10):
        p, t = (x*p + y*t)/(x+y), (p+t)/2
        x, y = (x+y)/2, (x*y).root()
    return I(y.a, x.b), I(p.a, t.b)


def check(r, hexagon, shift=False):
    x = (r*r - 1)/2 if hexagon else (1 - r*r)/2
    B = r*r*(3-r)*(1+r)/4
    if hexagon:
        z = (r+3)*(r+3)*(r+3)*(r-1)/(16*r*r*r)
        alpha = (12*r*r*r).root()/4
        L = 3*x/(2*r*r)
        F = (3-r)*(3-r)*(1+r)/(2*r*r*(r+3))
    else:
        z = (3+r)*(3+r)*(3+r)*(1-r)/((3-r)*(3-r)*(3-r)*(1+r))
        alpha = (3*(3-r)*(3-r)*(3-r)*(1+r)).root()/8
        L = 2*x/((3-r)*(1+r))
        F = 8*r/((3-r)*(3+r))
    a = z.root()
    lo, p0 = endpoint(a.a)
    hi, p1 = endpoint(min(S, a.b))
    speed = alpha*I(lo.a, hi.b)*(1 if hexagon else 2)/3
    Y = 1 - L - F*I(p0.a, p1.b)/2
    ratio = 1 + r*((1 if hexagon else -1)*r*(1+r)*(Y-1)/x + 2).sq()/3 if shift and not hexagon and x.a > 0 else None
    BG = x*x + r*((1 if hexagon else -1)*r*(1+r)*(Y-1) + 2*x).sq()/3

    def sign(n, omega, c, dc=I(0)):
        potential = n*speed/(n*speed+omega) if omega else I(1)
        return (n*n*speed*speed + B*(c*Y + x*dc - potential) - c*c*BG).a > 0

    if shift == 33:
        if hexagon:
            return (49*speed.sq()+B*(2*Y-I(40)/23)-4*BG).a>0
        if not sign(1,I(32)/100,I(4)/5+2*x/5,I(2)/5):
            return False
        for n,c,dc in ((2,I(205)/100,I(8)/10),(5,I(345)/100,I(58)/10)):
            c = c+x*dc
            v = n*speed/(n*speed+I(33)/100) if n==2 else I(1)
            if (n*n*speed.sq()+B*(c*Y+x*dc-v*50/(19 if n==2 else 17))-c*c*BG).a<=0:
                return False
        return True
    if shift == 49:
        if x.a <= 1125*S//10000 and speed.b >= 49*S//100:
            return False
        if x.b >= 19*S//100 and speed.a <= 56*S//100:
            return False
        if x.b >= 1125*S//10000:
            if ratio is None or (ratio*961/10000).b>=S:
                return False
            if (4*speed.sq()*545/1000-B*2*speed/(2*speed+I(49)/100)).a<=0:
                return False
            if (speed.sq()-3*B/10).a<=0:
                return False
        for j,amp,cut in ((2,I(7)/10,I(185)/1000),(5,I(19)/10,I(11)/100)):
            if x.a <= cut.b:
                c = amp*(1-x/cut)
                base = B*(c*Y-amp*x/cut)-c*c*BG
                V = 2*speed/(2*speed+I(49)/100) if j==2 else I(1)
                if (j*j*speed.sq()+base-B*10*V/7).a<=0:
                    return False
            if x.b>=cut.a and (j*j*speed.sq()-B*10/7).a<=0:
                return False
        return True
    if shift:
        if hexagon:
            return (49*speed.sq()+B*(I(3)*Y/2-I(20)/17)-I(9)*BG/4).a>0
        cut = I(185)/1000
        if x.a <= cut.b:
            c = 7*(1-x/cut)/10
            if speed.b >= 56*S//100:
                return False
            base = B*(c*Y-7*x/(10*cut))-c*c*BG
            if (4*speed.sq()+base-B*20*speed/(7*(2*speed+I(56)/100))).a<=0:
                return False
            c = 19*(1-x/cut)/10
            base = B*(c*Y-19*x/(10*cut))-c*c*BG
            if (25*speed.sq()+base-B*10/7).a<=0:
                return False
        if x.b>=cut.a:
            if ratio is None or ratio.b>=25*S//4 or (speed.sq()-45*B/100).a<=0:
                return False
            if (4*speed.sq()-B*10/7).a<=0:
                return False
        return True
    if not hexagon:
        return sign(1, I(49)/100, I(4)/5) and sign(2, 0, I(3)/2)
    c = (I(23600) + 13440*x - 1095*x*x)/160000
    dc = (I(13440) - 2190*x)/160000
    if not (sign(1, I(3)/2, c, dc) and
            sign(2, I(49)/100, I(3)/5) and sign(3, 0, I(11)/10)):
        return False
    if x.a <= S//2:
        if not sign(5, 0, 5*(1-2*x)/4, -I(5)/2):
            return False
        if speed.b >= 49*S//100:
            return False
    if x.b >= S//2 and not sign(5, 0, I(0)):
        return False
    return True


def split(a, b, hexagon, depth=0, shift=False):
    if check(I(a, b), hexagon, shift):
        return 1
    if depth >= 85 or b-a < 2:
        raise ArithmeticError(a, b, hexagon)
    m = (a+b)//2
    return split(a, m, hexagon, depth+1, shift) + split(m, b, hexagon, depth+1, shift)


if __name__ == "__main__":
    print("triangle", split(0, S, False))
    print("hexagon", split(S, 3*S, True))
    print("shift triangle", split(0,S,False,shift=True))
    print("shift hexagon", split(S,3*S,True,shift=True))
    print("shift 49",split(0,S,False,shift=49))
    print("projected hexagon",split(S,3*S,True,shift=33))
    print("projected triangle",split(0,S,False,shift=33))
