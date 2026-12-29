"""Exact eliminants and parameter sign tests for 09-infinity.md. Poly and resultant from 08-inflections.py. Run with assertions."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb, factorial, gcd

if not __debug__:
    raise RuntimeError("Run without -O")


class Poly(dict):
    """Integer polynomials in y,e indexed by the two exponents."""
    def __add__(self, other):
        if isinstance(other, int):
            other = {(0, 0): other}
        out = defaultdict(int, self)
        for key, value in other.items():
            out[key] += value
        return Poly({k: v for k, v in out.items() if v})

    __radd__ = __add__

    def __mul__(self, other):
        if isinstance(other, int):
            other = {(0, 0): other}
        out = defaultdict(int)
        for (i, j), v in self.items():
            for (k, l), w in other.items():
                out[i + k, j + l] += v * w
        return Poly({k: v for k, v in out.items() if v})

    __rmul__ = __mul__

    def __neg__(self):
        return self * -1

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __pow__(self, n):
        return self * self ** (n - 1) if n else Poly({(0, 0): 1})

    def D(self):
        return Poly({(i - 1, j): i * v for (i, j), v in self.items() if i})

    def divide(self, other):
        remainder = self
        quotient = Poly()
        i, j = max(other)
        while remainder:
            a, b = max(remainder)
            if a < i or b < j or remainder[a, b] % other[i, j]:
                return None
            p = Poly({(a - i, b - j): remainder[a, b] // other[i, j]})
            quotient += p
            remainder -= p * other
        return quotient

    def specialize(self, t):
        return [sum(v * t ** j for (i, j), v in self.items() if i == k)
                for k in range(max(self)[0] + 1)]


def resultant(v):
    """Sylvester determinant of v and v' by fraction-free elimination."""
    n = len(v) - 1
    w = [i * x for i, x in enumerate(v) if i]
    rows = [[0]*i + v + [0]*(n - 2 - i) for i in range(n - 1)]
    rows += [[0]*i + w + [0]*(n - 1 - i) for i in range(n)]
    size = len(rows)
    divisor = sign = 1
    for j in range(size - 1):
        pivot = next((i for i in range(j, size) if rows[i][j]), None)
        if pivot is None:
            return 0
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], rows[j]
            sign = -sign
        a = rows[j][j]
        for i in range(j + 1, size):
            b = rows[i][j]
            for k in range(j + 1, size):
                value = a * rows[i][k] - b * rows[j][k]
                assert value % divisor == 0
                rows[i][k] = value // divisor
        divisor = a
    return sign * rows[-1][-1]


def norm(x, z):
    return 3*a*z*z + 6*B*x*z - h*h*x*x


def primitive(n):
    content = gcd(*n.values())
    return Poly({k: v // content for k, v in n.items()})


y = Poly({(1, 0): 1})
e = Poly({(0, 1): 1})
A, h, a, B = y*y - 1, y - e, 12*(2*y*y + 1), y*y - 2*e*y+1
alpha= -36*y*6*B+3*a*6*(2*y-e*(y*y+1))
beta=-36*y*h*h+3*a*h*(e*y-1)
n1=primitive(norm(alpha,beta).divide(A**2))
assert n1 == e**2*h*(2*y*y+1)*(2*e*y*y-3*y+e)
# g'=(alpha T+beta)/(9 a A² sqrt T)
# g'' numerator [U T+V] + a A (alpha T-beta) T'/2T
U=a*A*alpha.D()-(a.D()*A+2*a*A.D())*alpha
V=a*A*beta.D()-(a.D()*A+2*a*A.D())*beta
c3=12*U*a-3*a*A*alpha*a.D()
c2=12*(V*a-U*B)+a*A*(6*alpha*B.D()+3*beta*a.D())
c1=-12*V*B+a*A*(2*alpha*h-6*beta*B.D())
c0=-2*beta*h*a*A
x,z=c3,c2
for power,c in enumerate((c1,c0),1):
 x,z=6*B*x+3*a*z,h*h*x+(3*a)**power*c
n2=primitive(norm(x,z).divide(A**3))

n2=n2.divide(e**2*h**3*(2*y*y+1)**5)
assert max(n2)==(8,1) and n2[8,1]==216
assert n2.specialize(0)==[0,30,0,-210,0,-486,0,-486,0]
# Interpolate Res_y(n2,n2') using y as temporary e.
deg=(2*max(n2)[0]-1)*max(j for i,j in n2)
values=[resultant(n2.specialize(t)) for t in range(deg+1)]
p,basis=Poly(),y**0
for k in range(deg+1):
    assert values[0]%factorial(k)==0
    p+=basis*(values[0]//factorial(k))
    values=[a-b for a,b in zip(values[1:],values)]
    basis*=y-k
assert p
for v in (y*y-1,y):
    while (q:=p.divide(v)) is not None:
        p=q
d=max(p)[0]
coeff=[sum(v*comb(d-i,k-i) for (i,j),v in p.items() if i<=k) for k in range(d+1)]
assert d==36 and min(coeff)>0
print("parameter test passed")

def evaluate(p,t):
    return sum(c*t**i for i,c in enumerate(p.specialize(F(2,3))))

for t in (F(1,4),F(2)):
    print(t,evaluate(alpha,t),evaluate(beta,t))

for k in (-173347,440154,645476,2882122):
    lo,hi=F(k,10**6),F(k+1,10**6)
    assert evaluate(n2,lo)*evaluate(n2,hi)<0
    signs=[]
    for p in (x,z):
        # Taylor coefficients of p(lo+u) for 0 <= u <= hi-lo
        v=p.specialize(F(2,3))
        terms=[sum(v[i]*comb(i,j)*lo**(i-j) for i in range(j,len(v)))*(hi-lo)**j
               for j in range(len(v))]
        assert abs(terms[0])>sum(map(abs,terms[1:]))
        signs.append(1 if terms[0]>0 else -1)
    print(k, -signs[0]*signs[1])
p=Poly({(i,0):v for i,v in enumerate(n2.specialize(1))})
q=p.divide((y-1)**2)
assert q and resultant(q.specialize(0))
