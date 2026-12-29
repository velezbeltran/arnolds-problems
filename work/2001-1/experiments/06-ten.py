"""Verify the ten-oval quintic by projection, using exact integer arithmetic."""
from fractions import Fraction as F
from math import gcd, lcm, comb

if not __debug__:
                raise RuntimeError("Run without -O so assertions are checked.")



def product(p,q):
    v=[0]*(len(p)+len(q)-1)
    for i,r in enumerate(p):
        for j,s in enumerate(q):
            v[i+j]+=r*s
    return v


def curve(u,t,n,m):
    eps=F(1,10**n);rho=F(1,10**m)
    a,c,d=-t,-(u+t),u*t-F(1,4)
    f,h,i=-(2*u+t),u*u+2*u*t-1-eps,-t*u*u+(t+u)/2+F(21,100)*eps
    lead=[F(1,20)]
    for r in (1,2,3,4,5):lead=product(lead,[1,rho*F(r)])
    rows=[[i/2,d,a/2],[h/6,c/2,0,0],[f/12,F(1,3),0,F(1,3),0],lead]
    # Rows are ordered by increasing x exponent, degrees two through five.
    terms=[(i,k-i,c) for k,row in enumerate(rows,2) for i,c in enumerate(row) if c]
    den=lcm(*(c.denominator for i,j,c in terms))
    terms=[(i,j,int(c*den))for i,j,c in terms]
    p=[[0]*(7-i)for i in range(7)]
    for i,j,u in terms:
        for k,l,v in terms:
            w=i*(i-1)*l*(l-1)-i*j*k*l
            if w:p[i+k-2][j+l-2]+=w*u*v
    common=gcd(*(x for row in p for x in row))
    return [[x//common for x in row]for row in p]


def det(mat):
    # Bareiss elimination with pivot and division checks.
    a=1
    for k,row in enumerate(mat):
        b=row[k]
        assert b
        for other in mat[k+1:]:
            for j in range(k+1,len(mat)):
                other[j],rem=divmod(b*other[j]-other[k]*row[j],a)
                assert not rem
        a=b
    return b


def val(p,r):
    a,b=r.numerator,r.denominator
    s=p[-1];t=1
    for c in p[-2::-1]:
        t*=b
        s=s*a+c*t
    return s


def specialize(p,y):
    return [val(c,y)*y.denominator**i for i,c in enumerate(p)]


def resultant(p,k):
    q=specialize(p,k)
    r=[i*x for i,x in enumerate(q)][1:]
    return det([[0]*j+q+[0]*(4-j)for j in range(5)] +[[0]*j+r+[0]*(5-j)for j in range(6)])


def primitive(p):
    g=gcd(*p)
    return [n//g for n in p]


def discriminant(p):
    # 30-degree resultant. Newton forward differences times factorial.
    q=[resultant(p,k)for k in range(32)]
    h=[1]
    out=[0]*32
    fact=1
    for i in range(32):
        assert q[0]%fact==0
        for j,c in enumerate(h):out[j]+=q[0]//fact*c
        q=[b-a for a,b in zip(q,q[1:])]
        h=product(h,[-i,1])
        fact*=i+1
    assert out[-1]==0 and out[-2]
    return primitive(out[:-1])


def var(p):
    s=0;count=0
    for n in p:
        if n:
            count+=int(s*n<0)
            s=1 if n>0 else -1
    return count


def count(q):
    assert q[0] and q[-1]
    v=var(q)
    if v<2:return v
    n=len(q)-1
    assert sum(q)!=0
    # Split at one using t=u/(2+u) and t=1+2u.
    left=[sum(q[i]*comb(n-i,j-i) for i in range(j+1)) for j in range(n+1)]
    right=[sum(q[i]*comb(i,j) for i in range(j,n+1)) for j in range(n+1)]
    return count([x<<(n-j)for j,x in enumerate(left)])+count([x<<j for j,x in enumerate(right)])


def variations(q,a,b,sign=1):
    if a is None and b is None:return variations(q,F(0),None,-1)+variations(q,F(0),None)
    if a is None:return variations(q,b,None,-1)
    x,a0=a.numerator,a.denominator
    if b is None:v,w=sign,0
    else:v,w=b.numerator,b.denominator
    r=[q[-1]]
    t=[1]
    for z in q[-2::-1]:
        t=product(t,[a0,w])
        r=[a+b*z for a,b in zip(product(r,[x,v]),t)]
    assert r[-1]*r[0]
    return count(r)


def counts(q,xs):
    return [variations(q,a,b)for a,b in zip([None]+xs,xs+[None])]

# Left height, right height, left count, right count, pair index,
# then interval separators for the side with the larger count.
DATA="""
-2.4e28 -2.3e28 0 2 0 5e36
-1.7e28 -1.6e28 2 4 2 3.4e36 5e36 6.6e36
-3e26 -2.9e26 4 2 2 4e34 1e35 1.4e35
-1e26 -9e25 2 4 0 -1e35 -4e34 1e34
-0.73 -0.72 4 6 2 -2e35 -5e33 -0.8 -0.1 0.8
-0.26 -0.25 6 4 2 -2e35 -5e33 -0.5 0.02 0.52
0.0042 0.0043 4 2 2 -2e35 -5e33 0.50006
0.028 0.029 2 4 2 -2e35 -5e33 0.49994
0.11 0.12 4 2 2 -2e35 -5e33 0.49997
0.17 0.18 2 4 2 -2e35 -5e33 0.50001
0.19 0.2 4 2 2 -2e35 -5e33 0.500005
0.2005 0.2006 2 4 2 -2e35 -5e33 -0.5
0.2009 0.201 4 6 4 -2e35 -5e33 -0.5 0.01 0.5000000002
0.23 0.24 6 4 4 -2e35 -5e33 -0.5 0.08 0.49999
0.25 0.26 4 6 4 -2e35 -5e33 -0.5 0.1 0.50003
1.5 1.6 6 4 2 -2e35 -5e33 -1.4 -0.3 1
1.2e26 1.3e26 4 2 2 -3e35 -4e34 1e34
3.8e26 3.9e26 2 4 2 -5e35 -2e35 -1.1e35
1.8e27 1.9e27 4 2 0 -1.4e36 -9e35 -5e35
3.5e28 3.6e28 2 0 0 -9.9e36
"""


def squarefree(q):
    # At this prime each nonzero remainder drops exactly one degree.
    a=[x%53 for x in q]
    assert a[-1]
    b=[i*x%53 for i,x in enumerate(a)][1:]
    while b:
        assert len(b)==len(a)-1 and b[-1]
        while len(a)>=len(b):
            d=len(a)-len(b)
            c=a[-1]*pow(b[-1],-1,53)
            for i,k in enumerate(b):
                a[i+d]=(a[i+d]-c*k)%53
            assert a.pop()==0
        a,b=b,a
    assert len(a)==1 and a[0]


def verify():
    p=curve(F(1,5),F(201,1000),7,9)
    transpose=[[row[i]for row in p if i<len(row)] for i in range(7)]
    D=discriminant(p)
    squarefree(D)
    squarefree([row[-1] for row in p])
    bounds=[]
    last=0
    for row in DATA.strip().splitlines():
        a,b,l,r,j,*cuts=map(F,row.split())
        assert l.denominator==r.denominator==j.denominator==1
        l,r,j=int(l),int(r),int(j)
        bounds.extend([a,b])
        assert abs(l-r)==2 and last==l and j%2==0 and 0<=j<=min(l,r)
        last=r
        assert all(x<y for x,y in zip(cuts,cuts[1:]))
        high,low=(a,b)if l>r else (b,a)
        assert counts(specialize(p,high),cuts)==[1]*max(l,r)
        reduced=cuts[:j]+cuts[j+1:]
        for x in reduced:
            assert not variations(specialize(transpose,x),a,b)
        assert counts(specialize(p,low),reduced)==[1]*j+[0]+[1]*(min(l,r)-j)
    assert last==0 and len(bounds)==40
    assert all(a<b for a,b in zip(bounds,bounds[1:]))
    assert counts(D,bounds)==[0,1]*20+[0]
    print("20 simple folds, all rank indices even")

if __name__=='__main__':
    verify()
