"""1970-6, exact Riccati comparisons. Run with Python 3 and assertions enabled."""
from fractions import Fraction as F

assert __debug__
scale = 10**12


def large_orders():
    a = F(0)
    d = F(8,35)
    for i in range(1460,3000):
        x, v = F(i,1000), F(i+1,1000)
        w = min(F(71,20)/r-v/(r-v) for r in (F(157,40), F(121,5)))
        lower = w/(d*(x if w < 0 else v)**3)

        def rhs(y):
            return lower+(7-4/x)*y-7*y*y

        slope = rhs(a)
        for _ in range(10):
            b = min(F(33,50),F(((a+slope/1000)*scale).__floor__(),scale))
            if 1000*(b-a) <= min(rhs(a),rhs(b)):
                break
            slope = rhs(b)-F(1,10**8)
        else:
            raise ArithmeticError
        assert 0 <= b <= 1
        a = b
    assert a == F(33,50)
    print("large orders", a)


def coefficient(i,n,j,small):
    # numerator and denominator for D at k=i/n
    if j == 3:
        c = 100 if i<10*n else 79 if small else 60
        d = 382 if i<5*n else 350 if i<6*n else 335
        return i**3*c, n**3*10*d
    if i<8*n:
        return i*i,22*n*n
    return i*i*140,2005*n*n


def propagate(j,t):
    # T=t/1000, a=scale*A
    big = t==80000
    n = 1024 if t<12000 else 256 if t<20000 else 64
    small = t<16000
    gamma = scale*(1065 if j==3 else 1400)//100
    a = 0
    last = 40*n if big else ((t-150)*n+999)//1000
    for i in range(4*n,last):
        p,q = coefficient(i,n,j,small)
        G = 1040 if i<5*n else 1008 if i<8*n else 1001
        rem = t*n-1000*(i+1)
        assert rem>0
        base = gamma+(-scale*(i+1)*t)//rem

        def rhs(y):
            linear = (i-n)*y//i if y>=0 else (G*(i+1)-1000*n)*y//(1000*(i+1))
            return base+linear+(-1000*q*y*y)//(p*t*scale)

        slope = rhs(a)
        for _ in range(12):
            b = a+slope//n
            bound = min(rhs(a),rhs(b))
            if (b-a)*n <= bound:
                break
            slope = bound-scale//100000
        else:
            raise ArithmeticError
        a = b

    D = F(*coefficient(last,n,j,small))
    k = F(last,n)
    if big:
        assert F(a,scale)>D*k*F(4,5)
        return
    beta = F(68 if j==3 else 81,100)
    assert k >= (F(1145,100) if j==3 else F(1935,100))
    if j==3 and not small:
        assert k>=F(158,10)

    def valid(w):
        P = F(w,1000)
        assert P>k
        return F(a,scale) >= P*D*(beta-1/(P-k))

    lo,hi = t, 16001 if small and j==3 else 80001
    while hi-lo>1:
        mid = (lo+hi)//2
        if valid(mid):
            lo = mid
        else:
            hi = mid
    assert lo>t and valid(lo)
    return lo


large_orders()
for order,start in [(3,11775),(5,19625)]:
    count = 0
    while start<80000:
        start = propagate(order,start)
        count += 1
    assert start==80000
    propagate(order,start)
    print("order",order,"finite intervals",count,"and infinite interval")
