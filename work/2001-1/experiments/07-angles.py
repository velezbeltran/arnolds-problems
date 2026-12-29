"""Exact sign-cone check for 07-repeated.md. Each pair represents a+b sqrt(3)."""
from itertools import permutations
from math import comb, gcd

def times(x, y):
    a,b=x; c,d=y
    return a*c+3*b*d,a*d+b*c

def diff(x,y):
    return x[0]-y[0],x[1]-y[1]

def sign(x):
    a,b=x
    if a*b>=0: return int(a+b>0)-int(a+b<0)
    return sign((a if a*a>3*b*b else b,0))

def dot(row, col):
    pairs=[times(x,y) for x,y in zip(row,col)]
    return tuple(map(sum,zip(*pairs)))

def coefficients():
    # 32 t^5 [z^k] (1+s z)^3 (1+v z)^2, 0<=k<=5
    columns=[]
    for k in range(6):
        V=[(0,0)]*11
        for i in range(4):
            j=k-i
            if not 0<=j<=2: continue
            for l in range(i+1):
                for m in range(j+1):
                    h=5+2*(l+m)-k
                    a,b=V[h]
                    x=((2**(5-k))*comb(3,i)*comb(2,j)*comb(i,l)*comb(j,m),0)
                    for _ in range(m): x=times(x,(-2,1))
                    for _ in range(j-m): x=times(x,(-2,-1))
                    V[h]=a+x[0],b+x[1]
        columns.append(V)
    return list(zip(*columns))

def lin(coef):
    return tuple(dot(row,[(k,0) for k in coef]) for row in zip(*P))

P=coefficients()
def check(knot):
    A=[lin([knot**j * 100**(10-j) * comb(10-j,i-j) if j<=i else 0 for j in range(11)]) for i in range(11)]
    B=[lin([knot**j * 100**(10-j) * comb(j,i) if j>=i else 0 for j in range(11)]) for i in range(11)]
    tests=[lin([(-p)**j*q**(10-j) for j in range(11)]) for p,q in ((1,1),(1,2),(2,1))]
    tests=[P[0],P[4],lin([-int(j==5) for j in range(11)]),P[6]]+tests
    forms=tests+P+A+B
    n=len(tests)
    def det(M):
        a=b=0
        for p in permutations(range(len(M))):
            x=((-1)**sum(i>j for k,i in enumerate(p) for j in p[k+1:]),0)
            for i,j in enumerate(p): x=times(x,M[i][j])
            a+=x[0]; b+=x[1]
        return a,b

    def normalize(ray):
        a,b=next(x for x in ray if x!=(0,0))
        # positive multiplier
        k=sign((a,-b))
        ray=[times(x,(k*a,-k*b)) for x in ray]
        g=gcd(*(v for x in ray for v in x))
        return tuple((x//g,y//g) for x,y in ray)

    def start():
        M=forms[:6]
        d=sign(det(M))
        assert d
        R=[]
        for i in range(6):
            col=[]
            for j in range(6):
                x=det([row[:j]+row[j+1:] for row in M[:i]+M[i+1:]])
                col.append(times(x,(d*(-1)**(i+j),0)))
            r=normalize([dot(row,col) for row in forms])
            assert [sign(x) for x in r[:6]]==[int(i==j) for j in range(6)]
            R.append(r)
        return R

    def sgns(R):
        return [[sign(x) for x in row]for row in zip(*R)]

    def halves(R,S,k,active):
        # active facets determine adjacency of extreme rays
        Z=[r for r,s in zip(R,S[k]) if s==0]
        L=[i for i,s in enumerate(S[k]) if s<0]
        H=[i for i,s in enumerate(S[k]) if s>0]
        ids=[sum(1<<j for j in active if S[j][i]==0) for i in range(len(R))]
        for i in L:
            for j in H:
                m=ids[i]&ids[j]
                if any((z&m)==m for l,z in enumerate(ids) if l!=i and l!=j):
                    continue
                a,b=R[i],R[j]
                Z.append(normalize([diff(times(x,b[k]),times(y,a[k])) for x,y in zip(a,b)]))
        return Z+[R[i] for i in H],Z+[R[i] for i in L]

    def variations(S):
        # Allow any sign actually attained and omit a forced zero.
        a=b=-1
        for s in S:
            if min(s)==max(s)==0: continue
            a,b=(max(a,b+1) if max(s)>0 else -99),(max(b,a+1) if min(s)<0 else -99)
        return max(a,b)
    count=[0,0,0]
    def rec(R,active):
        count[0]+=1
        S=sgns(R)
        if any(max(row)<=0 for row in S[:4]): return
        i,j,k=[variations(S[l:l+11]) for l in (n,n+11,n+22)]
        if i<8 or j+k<8:
            count[1]+=1
            return
        candidates=[l for l in range(n,len(S)) if min(S[l])<0<max(S[l])]
        if not candidates:
            print('failure',i,j,k,[''.join('+' if max(s)>0 else '-' if min(s)<0 else '.' for s in S[l:l+11])for l in (n,n+11,n+22)])
            count[2]+=1
            return
        l=candidates[0]
        for piece in halves(R,S,l,active):
            rec(piece,active+[l])

    R=start()
    S=sgns(R)
    assert min(S[6])<0<max(S[6])
    if min(S[6])<0:
        R=halves(R,S,6,list(range(6)))[0]
    rec(R,list(range(7)))
    print(knot, count)
    assert count[2] == 0
if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    for k in range(100,111):
        check(k)
