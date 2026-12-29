"""Rational coverage of the two negative low orders. See 19-negative.md."""
from fractions import Fraction as F
from math import isqrt

N = 10**9
km = F(1570796326,N)
kp = km + F(1,N)


def bounds(x, y, depth=5):
    """Enclose K and E by the normalized Landen recurrences."""
    if not depth:
        return km, kp/x, km/2, F(1)

    def fl(t):
        return isqrt(4*t*N*N // (1+t)**2)

    low,high,e,f = bounds(F(fl(x),N), min(F(1),F(fl(y)+1,N)), depth-1)
    low = 2*low/(1+y)
    high = 2*high/(1+x)
    return (low, high, low*x/(1+x)+e*(1-y)/(1+y)**2,
            high*y/(1+y)+f*(1-x)/(1+x)**2)


def lower(x,y,l,r,e,f,z,w):
    """Enclosures [x,y] for a, [l,r] for 1/K, [e,f] for E, [z,w] for s."""
    rp = max(F(32,25)*r*r, 2*r*r-x/(2*f*f))
    p, q = 1-y*y, 1-x*x
    # Lower bounds for (1-a²) T and -(1-a²) m'/m, upper for (1-a²)/R.
    P = (km*l)**2/2
    Q = p/f + x*x*max(0,1/r-2*f)/(f*f) - q*r
    T = y*(1+y)/(e*e) + q*rp
    # Bounds for B_1 and upper bound for (1-a²) B_1'.
    one = (3905+126*z-6390*w*w+2490*z**3)/10000
    two = (3905+126*w-6390*z*z+2490*w**3)/10000
    if one <= 0:
        return -1
    dy = (126-12780*z+7470*w*w)/10000
    db = dy*(q*(1-z)**2/(2*km) if dy>0 else p*(1-w)**2/(2*kp))
    first = P+min(Q*one,Q*two)-T*two*two-db-q*(1-z)/(1-z+F(4,5)*(1+z))
    b = F(78,100)
    second = 4*P+b*Q-b*b*T-q*(1-z)/(1-z+F(1,10)*(1+z))
    # Additional sharp frame comparison at omega = .74, order -1.
    t = max(F(0), 1-kp*r)
    v = 1-km*l
    sharp_cost = 2*y*y/(e*e) + 2*q*r*r
    small = (3925+220*t+40*t*t-4100*v**3)/10000
    big = (3925+220*v+40*v*v-4100*t**3)/10000
    if small <= 0:
        return -1
    deriv = (220+80*v-12300*t*t)/10000
    db = deriv*(q*kp*r*r if deriv>0 else p*km*l*l)
    sharp = P+min(Q*small,Q*big)-sharp_cost*big*big-db-q*kp*r/(kp*r+F(74,100))
    return min(first,second,sharp)


def cover(x, y, tail=False, depth=0):
    if tail:
        val = lower(F(0), F(1,10000), (1-y)/(kp*(1+y)), (1-x)/(km*(1+x)),
                    km/2, F(1), x, y)
    else:
        l,r,e,f = bounds(x,y)
        val = lower(x,y,1/r,1/l,e,f,max(F(0),(l-kp)/(l+kp)),(r-km)/(r+km))
    if val > 0:
        return 1
    if depth >= 40:
        raise ArithmeticError((x,y,val))
    mid = (x+y)/2
    return cover(x,mid,tail,depth+1) + cover(mid,y,tail,depth+1)


if __name__ == '__main__':
    print('Tail leaves:', cover(F(65,100), F(1), True))
    print('Main leaves:', cover(F(1,10000), F(1)))
