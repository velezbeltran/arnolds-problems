"""Exact sign tests on eight directions, for attempts/10-separation.md."""
from itertools import product
from math import isqrt

# Dyadic enclosures for constants, including a four-dimensional inverse.
U = 1 << 176
N = 1 << 86
D = 1 << 38


class I:
    def __init__(self, lo, hi):
        assert lo <= hi
        self.lo, self.hi = lo, hi

    def __add__(self, b):
        if isinstance(b, Z):
            return NotImplemented
        b = interval(b)
        return I(self.lo+b.lo, self.hi+b.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, b):
        return self+(-b)

    def __rsub__(self, b):
        return b+(-self)

    def __mul__(self, b):
        if isinstance(b, Z):
            return NotImplemented
        b = interval(b)
        vals = [x*y for x in (self.lo, self.hi) for y in (b.lo, b.hi)]
        return I(min(vals)//U, -((-max(vals))//U))

    __rmul__ = __mul__

    def __truediv__(self, b):
        b = interval(b)
        assert b.lo*b.hi > 0
        return self*I(U**2//b.hi, -((-U**2)//b.lo))

    def sqrt(self):
        return I(isqrt(self.lo*U), isqrt(self.hi*U)+1)

    def rounded(self):
        a = (self.lo*N+U//2)//U
        assert (a-1)*U <= self.lo*N <= self.hi*N <= (a+1)*U
        return a


def interval(x):
    if isinstance(x, I):
        return x
    assert isinstance(x, int)
    return I(x*U, x*U)


class Z:
    def __init__(self, x, y=0):
        self.x, self.y = interval(x), interval(y)

    def __add__(self, b):
        if not isinstance(b, Z):
            b = Z(b)
        return Z(self.x+b.x, self.y+b.y)

    __radd__ = __add__

    def __neg__(self):
        return Z(-self.x, -self.y)

    def __sub__(self, b):
        return self+(-b)

    def __rsub__(self, b):
        return b+(-self)

    def __mul__(self, b):
        if not isinstance(b, Z):
            b = Z(b)
        return Z(self.x*b.x-self.y*b.y, self.x*b.y+self.y*b.x)

    __rmul__ = __mul__


def det(rows):
    if not rows:
        return interval(1)
    return sum((-1)**j*x*det(minor(rows, 0, j)) for j, x in enumerate(rows[0]))


def minor(rows, i, j):
    return [row[:j]+row[j+1:] for row in rows[:i]+rows[i+1:]]


# v=(1,t), opposite spatial direction (1,s). Return k*l as a
# linear form in the four binomial coefficients of the cubic part.
def weights(t, s):
    k = 2*s*t+t*t+s*t*t
    return [k, k*(s+2*t), k*(2*s*t+t*t), k*s*t*t]


p = Z(interval(3)/8, interval(247).sqrt()/8)
b = (Z(interval(67)/16)+p*p)*(interval(1)/2)
delta = b*b-4*p
assert delta.y.hi < 0
r = (delta.x*delta.x+delta.y*delta.y).sqrt()
root = Z(((r+delta.x)/2).sqrt(), -((r-delta.x)/2).sqrt())
z = [(-b+sign*root)*(interval(1)/2) for sign in (1, -1)]
# Bounds for |x+z_i y|^2 / (x^2+y^2), scaled by 100.
low, high = (72, 24), (300, 224)
for i, a in enumerate(z):
    t = a.x*a.x+a.y*a.y
    for n in (low[i], high[i]):
        assert ((100-n)*(100*t-n)-10000*a.x*a.x).lo > 0

rows = [weights(z[i], z[1-i]) for i in range(2)]
M = [[getattr(c, part) for c in row] for part in ('x', 'y') for row in rows]
den = det(M)
inv = [[(-1)**(i+j)*det(minor(M, j, i))/den for j in range(4)] for i in range(4)]
real = [[0,1,0,0], weights(interval(-1)/8, -2),
        weights(-2, interval(-1)/8), [0,0,1,0]]
maps = [[sum(x*y for x,y in zip(row,col)).rounded() for col in zip(*inv)]
        for row in real]


# Real and complex evaluations of P=S Q. Scale real rows by 4096.
lines = [(6,j) for j in range(-6,7)]+[(j,6) for j in range(-5,6)]


def evaluate(u, v, q):
    def poly(t, s):
        return (u[0]*t+u[1]*s)*(v[0]*t+v[1]*s)*(q[0]*t+q[1]*s)**2
    w = [poly(8,0),poly(8,-1),poly(8,-16),poly(0,8)]
    c = []
    for t in z:
        f = (u[0]+u[1]*t)*(v[0]+v[1]*t)
        g = q[0]+q[1]*t
        a = f*g*g
        x, y = a.x.rounded(), a.y.rounded()
        c.append((x,y,isqrt((abs(x)+1)**2+(abs(y)+1)**2)+1))
    return tuple(w), tuple(c)


def certificates(nested):
    a, b = ((-16,-8),(-1,-8)), ((0,-1),(1,0))
    c, d = (a[0],(-8,0)), (a[1],(0,-8))
    tests = [(a,b)] if nested else [(h,h) for h in (a,b,c,d)]
    sigma = [-1,-1,1,1] if nested else [-1]*4
    result = []
    for left,right in tests:
        block = []
        for q in lines:
            corners = []
            for u,v in product(left,right):
                if not nested:
                    u = (-u[0],-u[1])
                w,p = evaluate(u,v,q)
                w = tuple(x*s for x,s in zip(w,sigma))
                assert min(w) >= 0
                corners.append((w,p))
            block.append(corners)
        result.append(block)
    return sigma, result


def ok(block, bounds, complex_data):
    values=[]
    for corners in block:
        scores=[]
        for w, p in corners:
            value = sum(x*N*N//(4096*y) for x,y in zip(w,bounds))
            for (x,y,mag),(a,b,r,div) in zip(p,complex_data):
                value += 2*(x*a+y*b-abs(a)-abs(b)-r*mag)//div
            scores.append(value)
        if min(scores)>0:
            return True
        a,b,c,d=scores
        values.append((a,b,c,d,a+b,c+d,a+c,b+d,a+b+c+d))
    return all(any(min(v[i],v[4+i//2],v[6+i%2],v[8])>0 for v in values) for i in range(4))


def run(nested):
    sig, blocks = certificates(nested)
    leaves = [0,0,0]
    depth = 0
    for face in range(8):
        mid = [0]*4
        width = [D]*4
        mid[face%4] = D if face>=4 else -D
        width[face%4] = 0
        stack = [(mid,width,0)]
        while stack:
            m,w,d = stack.pop()
            assert sum(leaves) < 50000 and d < 92
            depth = max(depth,d)
            err = sum(abs(x)+r for x,r in zip(m,w))
            bounds = [sum(s*h*x+abs(h)*r for h,x,r in zip(row,m,w))+err
                      for s,row in zip(sig,maps)]
            if min(bounds) < 0:
                leaves[0] += 1
                continue
            data,bot,top = [],[],[]
            for i in (0,1):
                a,b = m[i],m[2+i]
                size = a*a+b*b
                r = isqrt(w[i]**2+w[2+i]**2)+1
                data.append((a,b,r,size-r*r))
                bot.append(isqrt(size)-r)
                top.append(isqrt(size)+1+r)
            if any(low[i]**2*bot[1-i] > high[1-i]**2*top[i] for i in (0,1)):
                leaves[1] += 1
                continue
            if min(bot)>0 and min(bounds)>0 and all(ok(block,bounds,data) for block in blocks):
                leaves[2] += 1
                continue
            j = max(range(4), key=lambda i:w[i]*(1/top[i%2]+.05/D))
            assert w[j] > 1
            child = w.copy()
            child[j] //= 2
            for direction in (-1,1):
                c = m.copy()
                c[j] += direction*child[j]
                stack.append((c,child,d+1))
    print(nested,depth,leaves)


if __name__=='__main__':
    run(False)
    run(True)

