"""Exact rational intervals verifying a sevenfold arrangement of 28 lines."""
from fractions import Fraction as Q
from itertools import combinations

class Interval:
    def __init__(self, a, b=None):
        self.a, self.b = a, a if b is None else b

    def __mul__(self, other):
        p = [x*y for x in (self.a,self.b) for y in (other.a,other.b)]
        return Interval(min(p),max(p))

    def __sub__(self, other):
        return Interval(self.a-other.b,self.b-other.a)

    def sign(self):
        if self.a > 0:
            return 1
        if self.b < 0:
            return -1
        raise ArithmeticError("interval touches zero")

def cubic(x):
    return 8*x**3 + 4*x**2 - 4*x - 1

a = Q("0.62348980185873")
b = Q("0.62348980185874")
assert cubic(a)<0<cubic(b)
c = Interval(a,b)
one = Interval(Q(1))
squared = one-c*c
lines = []
for u,w in [(2642,-59),(0,10000),(0,-9315),(-2228,-422)]:
    x,y = one,Interval(Q(u,10000))
    for j in range(7):
        lines.append((x,y,Interval(Q(w,10000))))
        x,y = c*x-squared*y, x-Interval(-1)*c*y

# Graph x as a function of y. Every pair outside the prescribed
# parallel list produces exactly one crossing at an interior rank.
counts = [15,14]
for i,j in combinations(range(28),2):
    if 7<=i<14 and j==i+7:
        continue
    r,s,t = lines[i]
    u,v,w = lines[j]
    D = r*v-s*u
    X,Y = t*v-s*w, r*w-t*u
    below = 0
    for h,(A,B,C) in enumerate(lines):
        if h!=i and h!=j:
            below += (C*D-A*X-B*Y).sign()*A.sign()*D.sign()<0
    counts[(below+1)%2] += 1
print(counts, abs(counts[0]-counts[1]))
