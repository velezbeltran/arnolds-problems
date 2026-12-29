"""Integer certificate for the common-null-direction root separation lemma.

All univariate polynomials use ascending coefficient order. The certificate
uses 12 dyadic intervals and 13 nonnegative weight vectors, found numerically.
Only integer arithmetic is needed for verification.
"""
from math import comb, factorial

# Interpolation knots (multiples of 1/128). Entries weight the paired
# coefficients 1,...,5 of the transformed J, then those of the transformed E.
WEIGHTS = {
    0: [1000000, 0, 0, 0, 0, 125000, 0, 0, 0, 0],
    1: [1000000, 252918, 1300, 15877, 41, 123872, 26378, 0, 4783, 54],
    2: [1000000, 475576, 4902, 29221, 144, 120523, 49985, 0, 9590, 209],
    4: [1000000, 788811, 16370, 46529, 428, 108624, 84055, 0, 17842, 725],
    8: [1000000, 970018, 40868, 53358, 892, 77832, 105415, 0, 26451, 1886],
    16: [1000000, 799765, 69957, 41442, 1578, 29987, 87078, 69, 28065, 3192],
    32: [1000000, 600831, 120474, 42686, 7908, 2, 60789, 9394, 29586, 5587],
    48: [1000000, 675100, 215533, 90076, 24481, 1, 67846, 28310, 47709, 16148],
    64: [1000000, 861499, 396569, 225862, 79113, 13, 86071, 59970, 82008, 37923],
    72: [850338, 1000000, 625849, 492541, 213675, 239471, 141960, 64560, 29304, 7687],
    80: [839826, 1000000, 778002, 697772, 328759, 325580, 178763, 84522, 24562, 1],
    96: [544729, 742162, 893548, 1000000, 520991, 347330, 212333, 118393, 34701, 2],
    128: [438412, 695953, 883105, 1000000, 521185, 146137, 231984, 294368, 333333, 173728],
}


def mul(*args):
    product = [1]
    for factor in args:
        if isinstance(factor, int):
            factor = [factor]
        result = [0] * (len(product)+len(factor)-1)
        for i,u in enumerate(product):
            for j,v in enumerate(factor):
                result[i+j] += u*v
        product = result
    return product


def add(*args):
    assert len(set(map(len, args))) == 1
    return [sum(x) for x in zip(*args)]


def forms(y, W):
    """Return half the sum of coefficients k and 10-k after transformation."""
    b,c,d,e,f,g = W
    a = y*y-1
    A,B,D = [a,0,3], [0,2*a,0], [3,0,a]
    P,Q,R = [e,3*d,3*c,b], [f,3*e,3*d,c], [g,3*f,3*e,d]
    L = add(mul(A,R), mul(P,D), mul(-2,B,Q))
    h = add(mul(A,D),mul(-1,B,B))
    k = add(mul(P,R),mul(-1,Q,Q))
    J = add(mul(L,L),mul(-4,h,k))

    # Res_x(Ax^2+Bx+D, Sx^3+Rx^2+Qx+P), reversing the direction.
    P,Q,R,S = [g,2*f,e], [3*f,6*e,3*d], [3*e,6*d,3*c], [d,2*c,b]
    B = mul(2,B)
    E = add(mul(A,A,A,P,P), mul(-1,A,A,B,P,Q), mul(A,A,D,Q,Q),
            mul(-2,A,A,D,P,R), mul(A,B,B,P,R), mul(-1,A,B,D,Q,R),
            mul(A,D,D,R,R), mul(3,A,B,D,P,S), mul(-2,A,D,D,Q,S),
            mul(-1,B,B,B,P,S), mul(B,B,D,Q,S), mul(-1,B,D,D,R,S),
            mul(D,D,D,S,S))[::-1]

    # (1-z)^10 T(r(1+z)/(1-z)) with r^2=(10-9y)/10.
    # Pairing reciprocal coefficients leaves only even powers of r.
    # Multiply by 10^5 throughout.
    return [sum(T[j]*(10-9*y)**(j//2)*10**(5-j//2) *
                sum(comb(j,i)*comb(10-j,k-i)*(-1)**(k-i)
                    for i in range(max(0,k+j-10),min(j,k)+1))
                for j in range(0,11,2))
            for T in (J,E) for k in range(1,6)]


N = 11
# Upper triangles of the two parity blocks, in order.
PAIRS = [(i,j) for s in (0,1) for i in range(s,6,2) for j in range(i,6,2)]


def gram(y):
    """Flatten the 12 matrix entries, 10 forms per entry, scaled by 4."""
    I = [[int(i == j) for i in range(6)] for j in range(6)]
    out = []
    for i,j in PAIRS:
        plus = forms(y, add(I[i],I[j]))
        minus = forms(y, add(I[i],mul(-1,I[j])))
        out.extend(a-b for a,b in zip(plus,minus))
    return out


def combine(a,U,b,V):
    return [a*x+b*y for x,y in zip(U,V)]


def bernstein():
    """Power to Bernstein by exact interpolation, scaled by (N!)^2."""
    values = [gram(j) for j in range(N+1)]
    power = [[0]*120 for _ in range(N+1)]
    falling = [1]
    for j in range(N+1):
        for i,t in enumerate(falling):
            power[i] = combine(1,power[i],t*(factorial(N)//factorial(j)),values[0])
        values = [combine(-1,x,1,y) for x,y in zip(values,values[1:])]
        falling = mul(falling,[-j,1])
    return [[sum(power[i][k]*comb(j,i)*(factorial(N)//comb(N,i))
                 for i in range(j+1)) for k in range(120)] for j in range(N+1)]


def split(G):
    """Half-interval Bernstein controls, scaled by 2^N."""
    L,R = [],[]
    for i in range(N+1):
        L.append([x*2**(N-i) for x in G[0]])
        R.append([x*2**(N-i) for x in G[-1]])
        G = [combine(1,x,1,y) for x,y in zip(G,G[1:])]
    return L,R[::-1]


def weighted(A,w):
    return [sum(x*y for x,y in zip(A[k:k+10],w)) for k in range(0,120,10)]


def certify(M):
    for k in (0,6):
        a,b,c,d,e,f = M[k:k+6]
        assert a < 0 and a*d > b*b
        assert a*d*f+2*b*c*e-a*e*e-b*b*f-c*c*d < 0


def check(G,l,r):
    if any(l < x < r for x in WEIGHTS):
        assert (l+r)%2 == 0
        mid = (l+r)//2
        L,R = split(G)
        return check(L,l,mid)+check(R,mid,r)
    # Product of a degree-N Bernstein matrix with linear weights, scaled by N+1.
    for i in range(N+2):
        M = combine(N+1-i,weighted(G[i%(N+1)],WEIGHTS[l]),
                    i,weighted(G[i-1],WEIGHTS[r]))
        if l == 0 and i == 0:
            assert not any(M)
        else:
            certify(M)
    return 1


if __name__ == '__main__':
    assert all(len(w)==10 and min(w)>=0 and max(w)>0 for w in WEIGHTS.values())
    count = check(bernstein(),0,128)
    print(count, 'intervals,', count*(N+2)-1, 'negative definite controls and one zero')
